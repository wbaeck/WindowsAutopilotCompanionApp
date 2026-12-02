// -----------------------------------------------------------------------------
// File:        test/authentication_flow_test.dart
// Module:      Tests / UI / Authentication methods and settings
// Description: Widget tests for the selectable authentication methods:
//              * Settings page: method selection, "save credentials" switch
//                (off by default), deletion of saved credentials.
//              * Sign-in page: fields per method, validation, requests sent to
//                the token endpoint (password grant / client credentials),
//                app-only sessions without /me, and the rule that secrets are
//                only stored when the user switched saving on.
//              All Microsoft endpoints and the secret store are fakes.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-24 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-24 | Wolfgang Bäck                     | User name and
// |         |            |                                   | password sign-in
// |         |            |                                   | without tenant ID
// |         |            |                                   | and app ID.
// -----------------------------------------------------------------------------

import 'dart:convert';
import 'dart:math';

import 'package:autopilot_companion/data/auth_service.dart';
import 'package:autopilot_companion/data/settings_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/main.dart';
import 'package:autopilot_companion/ui/device_code_dialog.dart';
import 'package:autopilot_companion/ui/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/test_support.dart';

const username = 'alex@contoso.com';
const password = 'Pa55w0rd-TEST';
const clientSecret = 'client-secret-TEST';

/// Fake Microsoft backend that records every request.
class Backend {
  final requests = <http.Request>[];

  /// Password sign-in is rejected with "MFA required" (AADSTS50076).
  bool mfaOnPassword = false;

  /// The device code is completed on the Microsoft page (MFA done).
  bool approved = false;

  /// OAuth error returned while polling instead of "authorization_pending".
  String? pollError;

  late final client = MockClient((request) async {
    requests.add(request);
    if (request.url.host == 'login.microsoftonline.com') {
      if (request.url.path.endsWith('/devicecode')) {
        return http.Response(
          jsonEncode({
            'device_code': 'DEVICE-123',
            'user_code': 'ABCD1234',
            'verification_uri': 'https://microsoft.com/devicelogin',
            'expires_in': 900,
            'interval': 1,
          }),
          200,
        );
      }
      final grant = Uri.splitQueryString(request.body)['grant_type'];
      if (grant == 'password' && mfaOnPassword) {
        return http.Response(
          jsonEncode({
            'error': 'interaction_required',
            'error_description': 'AADSTS50076: MFA needed.',
          }),
          400,
        );
      }
      if (grant == 'urn:ietf:params:oauth:grant-type:device_code' &&
          !approved) {
        return http.Response(
          jsonEncode({'error': pollError ?? 'authorization_pending'}),
          400,
        );
      }
      return http.Response(
        jsonEncode({
          'access_token': 'AT',
          'refresh_token': 'RT',
          'expires_in': 3600,
        }),
        200,
      );
    }
    if (request.url.path == '/v1.0/me') {
      return http.Response('{"displayName":"Alex Admin"}', 200);
    }
    return http.Response('{"value":[]}', 200);
  });

  /// Form fields of the last token request.
  Map<String, String> get tokenForm => Uri.splitQueryString(
    requests.lastWhere((r) => r.url.host == 'login.microsoftonline.com').body,
  );

  /// URL of the last token request.
  Uri get tokenUrl =>
      requests.lastWhere((r) => r.url.host == 'login.microsoftonline.com').url;

  bool get calledMe => requests.any((r) => r.url.path == '/v1.0/me');

  /// Number of device code polls so far.
  int get polls => requests
      .where(
        (r) =>
            r.url.host == 'login.microsoftonline.com' &&
            r.url.path.endsWith('/token') &&
            Uri.splitQueryString(r.body)['grant_type'] ==
                'urn:ietf:params:oauth:grant-type:device_code',
      )
      .length;
}

CompanionApp app(
  Backend backend,
  SettingsRepository settings, {
  PageLauncher? pageLauncher,
}) => CompanionApp(
  client: backend.client,
  settings: settings,
  pageLauncher: pageLauncher,
  auth: AuthService(
    backend.client,
    sessionFactory: (_) async => FakeSession(),
    random: Random(1),
    // Short real-time wait so the widget tests can step through the polling.
    delay: (_) => Future<void>.delayed(const Duration(milliseconds: 50)),
  ),
);

/// Lets time pass so device code polling and dialogs make progress. A plain
/// pumpAndSettle cannot be used while the progress indicator animates.
Future<void> pumpFor(WidgetTester tester, {int steps = 6}) async {
  for (var i = 0; i < steps; i++) {
    await tester.pump(const Duration(milliseconds: 60));
  }
}

/// Answers clipboard writes like a device does and returns the last value.
ValueNotifier<String?> mockClipboard(WidgetTester tester) {
  final copied = ValueNotifier<String?>(null);
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (call) async {
      if (call.method == 'Clipboard.setData') {
        copied.value = (call.arguments as Map)['text'] as String?;
      }
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      null,
    ),
  );
  return copied;
}

Future<void> tapText(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text));
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

Future<void> openSettings(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Settings'));
  await tester.pumpAndSettle();
}

Future<void> enterIds(WidgetTester tester) async {
  await tester.enterText(find.byType(TextFormField).at(0), tenantA);
  await tester.enterText(find.byType(TextFormField).at(1), clientId);
}

/// Controllers of all obscured text fields.
List<String> obscuredValues(WidgetTester tester) => tester
    .widgetList<EditableText>(find.byType(EditableText))
    .where((field) => field.obscureText)
    .map((field) => field.controller.text)
    .toList();

void main() {
  late Backend backend;
  late MemorySecretStore secrets;
  late SettingsRepository settings;

  setUpAll(loadAppFonts);
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    backend = Backend();
    secrets = MemorySecretStore();
    settings = SettingsRepository(secrets: secrets);
  });

  group('SettingsScreen', () {
    Future<void> pumpSettings(WidgetTester tester) async {
      setSurface(tester, const Size(900, 1200));
      await tester.pumpWidget(hostFor(SettingsScreen(settings: settings)));
      await tester.pumpAndSettle();
    }

    testWidgets('offers the four methods, interactive selected', (
      tester,
    ) async {
      await pumpSettings(tester);
      expect(find.text('User sign-in (browser)'), findsOneWidget);
      expect(find.text('User sign-in with code (MFA)'), findsOneWidget);
      expect(find.text('User name & password'), findsOneWidget);
      expect(find.text('Enterprise app (client secret)'), findsOneWidget);
      expect(
        find.byIcon(Icons.radio_button_checked_rounded),
        findsOneWidget,
        reason: 'exactly one selected method',
      );
      // Only the password and enterprise methods show a warning.
      expect(find.textContaining('Microsoft discourages'), findsNothing);
      expect(find.textContaining('app-wide access'), findsNothing);
    });

    testWidgets('selecting a method stores it and shows its warning', (
      tester,
    ) async {
      await pumpSettings(tester);
      await tester.tap(find.text('User name & password'));
      await tester.pumpAndSettle();
      expect(await settings.loadMethod(), AuthMethod.password);
      expect(find.textContaining('Microsoft discourages'), findsOneWidget);

      await tester.tap(find.text('Enterprise app (client secret)'));
      await tester.pumpAndSettle();
      expect(await settings.loadMethod(), AuthMethod.enterpriseApp);
      expect(find.textContaining('app-wide access'), findsOneWidget);
      expect(find.textContaining('Microsoft discourages'), findsNothing);
    });

    testWidgets('restores the stored method', (tester) async {
      await settings.saveMethod(AuthMethod.enterpriseApp);
      await pumpSettings(tester);
      expect(find.textContaining('app-wide access'), findsOneWidget);
    });

    testWidgets('the group permission switch is off, stored and browser only', (
      tester,
    ) async {
      await pumpSettings(tester);
      final group = find.widgetWithText(
        SwitchListTile,
        'Add new devices to groups',
      );
      expect(tester.widget<SwitchListTile>(group).value, isFalse);
      await tester.tap(group);
      await tester.pumpAndSettle();
      expect(await settings.loadGroupAccess(), isTrue);
      expect(tester.widget<SwitchListTile>(group).value, isTrue);

      // The other sign-in methods do not request scopes, so no switch there.
      await tester.tap(find.text('User name & password'));
      await tester.pumpAndSettle();
      expect(find.text('Add new devices to groups'), findsNothing);
    });

    /// The "Save credentials" switch (the page has more than one switch).
    Finder rememberSwitch() => find.descendant(
      of: find.widgetWithText(
        SwitchListTile,
        'Save credentials on this device',
      ),
      matching: find.byType(Switch),
    );

    testWidgets('saving credentials is off by default and nothing is stored', (
      tester,
    ) async {
      await pumpSettings(tester);
      expect(tester.widget<Switch>(rememberSwitch()).value, isFalse);
      expect(find.text('No credentials are saved.'), findsOneWidget);
      final delete = find.widgetWithText(
        OutlinedButton,
        'Delete saved credentials',
      );
      expect(tester.widget<OutlinedButton>(delete).onPressed, isNull);
      expect(secrets.keys, isEmpty);
    });

    testWidgets('the switch persists and switching off deletes secrets', (
      tester,
    ) async {
      await settings.setRemember(true);
      await settings.saveCredentials(
        const SavedCredentials(username: username, password: password),
      );
      await pumpSettings(tester);
      expect(tester.widget<Switch>(rememberSwitch()).value, isTrue);
      expect(
        find.text('Credentials are saved on this device.'),
        findsOneWidget,
      );

      await tester.tap(rememberSwitch());
      await tester.pumpAndSettle();
      expect(await settings.loadRemember(), isFalse);
      expect(secrets.keys, isEmpty);
      expect(find.text('No credentials are saved.'), findsOneWidget);
      expect(find.text('Saved credentials were deleted.'), findsOneWidget);
    });

    testWidgets('delete button removes secrets but keeps the switch', (
      tester,
    ) async {
      await settings.setRemember(true);
      await settings.saveCredentials(
        const SavedCredentials(password: password),
      );
      await pumpSettings(tester);
      await tester.tap(find.text('Delete saved credentials'));
      await tester.pumpAndSettle();
      expect(secrets.keys, isEmpty);
      expect(await settings.loadRemember(), isTrue);
      expect(find.text('Saved credentials were deleted.'), findsOneWidget);
    });

    testWidgets('shows the language row', (tester) async {
      await pumpSettings(tester);
      expect(find.text('Language'), findsWidgets);
      expect(tester.takeException(), isNull);
    });
  });

  group('sign-in page', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    testWidgets('defaults to the browser sign-in with only the user name', (
      tester,
    ) async {
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      expect(find.text('Authentication: User sign-in'), findsOneWidget);
      expect(find.byType(TextFormField), findsOneWidget);
      expect(find.text('User name (UPN)'), findsOneWidget);
      expect(find.text('Own app registration (optional)'), findsOneWidget);
      expect(find.text('Sign in with Microsoft'), findsOneWidget);
    });

    testWidgets('settings change the method and the sign-in fields', (
      tester,
    ) async {
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();

      await openSettings(tester);
      await tester.tap(find.text('User name & password'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Authentication: User name & password'), findsOneWidget);
      // Only user name and password: tenant and app ID are not needed.
      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(find.text('User name (UPN)'), findsOneWidget);
      expect(find.text('Password'), findsOneWidget);

      await openSettings(tester);
      await tester.tap(find.text('Enterprise app (client secret)'));
      await tester.pumpAndSettle();
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Authentication: Enterprise app'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(3));
      expect(find.text('Client secret value'), findsOneWidget);
      expect(find.text('Connect with enterprise app'), findsOneWidget);
    });

    testWidgets('the "Change" shortcut opens the settings', (tester) async {
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await tapText(tester, 'Change');
      expect(find.byType(SettingsScreen), findsOneWidget);
    });

    testWidgets('password and client secret are hidden until toggled', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).at(1), password);
      expect(obscuredValues(tester), [password]);
      await tester.tap(find.byTooltip('Show'));
      await tester.pumpAndSettle();
      expect(obscuredValues(tester), isEmpty);
      expect(find.byTooltip('Hide'), findsOneWidget);
    });

    testWidgets('password method validates the required fields', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await tapText(tester, 'Sign in with Microsoft');
      expect(find.text('This field is required.'), findsNWidgets(2));
      expect(backend.requests, isEmpty);
    });

    testWidgets('password method needs a user name with a domain', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).at(0), 'alex');
      await tester.enterText(find.byType(TextFormField).at(1), password);
      await tapText(tester, 'Sign in with Microsoft');
      expect(
        find.text(
          'Enter the user name as name@company.com so the tenant can be found.',
        ),
        findsOneWidget,
      );
      expect(backend.requests, isEmpty);
    });

    testWidgets('password sign-in needs no tenant ID or app ID', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      expect(find.text('Directory (tenant) ID'), findsNothing);
      expect(find.text('Application (client) ID'), findsNothing);
      expect(find.byType(TextFormField), findsNWidgets(2));
    });

    testWidgets('password sign-in uses the password grant', (tester) async {
      await settings.saveMethod(AuthMethod.password);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).at(0), username);
      await tester.enterText(find.byType(TextFormField).at(1), password);
      await tapText(tester, 'Sign in with Microsoft');

      expect(backend.tokenForm['grant_type'], 'password');
      expect(backend.tokenForm['username'], username);
      expect(backend.tokenForm['password'], password);
      // Tenant from the user name domain, built-in public client, scopes.
      expect(backend.tokenUrl.path, '/contoso.com/oauth2/v2.0/token');
      expect(backend.tokenForm['client_id'], defaultPublicClientId);
      expect(backend.tokenForm['scope'], AuthService.scopes.join(' '));
      expect(find.text('Alex Admin'), findsOneWidget);
      expect(find.text('Autopilot devices'), findsOneWidget);
      // The IDs of the other methods are not touched.
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(tenantIdKey), isNull);
      expect(prefs.getString(clientIdKey), isNull);
    });

    testWidgets('nothing is stored while saving is switched off', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).at(0), username);
      await tester.enterText(find.byType(TextFormField).at(1), password);
      await tapText(tester, 'Sign in with Microsoft');
      expect(secrets.keys, isEmpty);
      final prefs = await SharedPreferences.getInstance();
      expect(
        prefs.getKeys().map((k) => '${prefs.get(k)}').join(),
        isNot(contains(password)),
      );
    });

    testWidgets('credentials are stored after sign-in when saving is on', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      await settings.setRemember(true);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      expect(find.textContaining('saved securely'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).at(0), username);
      await tester.enterText(find.byType(TextFormField).at(1), password);
      await tapText(tester, 'Sign in with Microsoft');

      final saved = await settings.loadCredentials();
      expect(saved.username, username);
      expect(saved.password, password);
      expect(saved.clientSecret, isEmpty);
    });

    testWidgets('a failed sign-in stores nothing even when saving is on', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      await settings.setRemember(true);
      final failing = MockClient(
        (_) async => http.Response(
          jsonEncode({
            'error': 'invalid_grant',
            'error_description': 'AADSTS50126: Error validating credentials.',
          }),
          400,
        ),
      );
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(
        CompanionApp(
          client: failing,
          settings: settings,
          auth: AuthService(failing, random: Random(1)),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).at(0), username);
      await tester.enterText(find.byType(TextFormField).at(1), 'wrong');
      await tapText(tester, 'Sign in with Microsoft');
      expect(find.text('Invalid user name or password.'), findsOneWidget);
      expect(secrets.keys, isEmpty);
    });

    testWidgets('saved credentials are restored into the fields', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      await settings.setRemember(true);
      await settings.saveCredentials(
        const SavedCredentials(username: username, password: password),
      );
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      expect(find.text(username), findsOneWidget);
      expect(obscuredValues(tester), [password]);
    });

    testWidgets('saved credentials are ignored when saving is off', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      await secrets.write(SettingsRepository.passwordKey, password);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      expect(obscuredValues(tester), ['']);
    });

    testWidgets('enterprise app uses client credentials and no /me call', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.enterpriseApp);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await enterIds(tester);
      await tester.enterText(find.byType(TextFormField).at(2), clientSecret);
      await tapText(tester, 'Connect with enterprise app');

      expect(backend.tokenForm['grant_type'], 'client_credentials');
      expect(backend.tokenForm['client_secret'], clientSecret);
      expect(backend.tokenForm['scope'], AuthService.applicationScope);
      expect(backend.calledMe, isFalse);
      expect(find.text('Enterprise app $clientId'), findsOneWidget);
      expect(find.text('Autopilot devices'), findsOneWidget);
    });

    testWidgets('enterprise secret is only stored when saving is on', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.enterpriseApp);
      await settings.setRemember(true);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await enterIds(tester);
      await tester.enterText(find.byType(TextFormField).at(2), clientSecret);
      await tapText(tester, 'Connect with enterprise app');
      final saved = await settings.loadCredentials();
      expect(saved.clientSecret, clientSecret);
      expect(saved.password, isEmpty);
    });

    testWidgets('the browser sign-in never stores secrets', (tester) async {
      await settings.setRemember(true);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), username);
      await tapText(tester, 'Sign in with Microsoft');
      expect(find.text('Alex Admin'), findsOneWidget);
      expect(secrets.keys, isEmpty);
    });

    testWidgets('clear configuration deletes saved credentials', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      await settings.setRemember(true);
      await settings.saveCredentials(
        const SavedCredentials(username: username, password: password),
      );
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings));
      await tester.pumpAndSettle();
      await tapText(tester, 'Clear configuration');
      expect(secrets.keys, isEmpty);
      expect(find.text(username), findsNothing);
      expect(obscuredValues(tester), ['']);
    });

    testWidgets('a failing secure store is reported after sign-in', (
      tester,
    ) async {
      await settings.saveMethod(AuthMethod.password);
      await settings.setRemember(true);
      final broken = SettingsRepository(secrets: _FailingWrites());
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, broken));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).at(0), username);
      await tester.enterText(find.byType(TextFormField).at(1), password);
      await tapText(tester, 'Sign in with Microsoft');
      // The sign-in itself succeeded; end the session to see the notice.
      expect(find.text('Autopilot devices'), findsOneWidget);
      await tester.tap(
        find.byTooltip('End app session (does not sign out of Windows)'),
      );
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Credentials could not be saved or read securely on this device.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('layout fits a phone for every method', (tester) async {
      setSurface(tester, const Size(390, 844));
      for (final method in AuthMethod.values) {
        await settings.saveMethod(method);
        await tester.pumpWidget(app(backend, settings));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: method.name);
        await tester.pumpWidget(const SizedBox());
      }
    });
  });

  group('device code sign-in (MFA)', () {
    const mfaNote =
        'This account requires multi-factor authentication, so the sign-in continues with a code.';

    Future<void> pumpApp(
      WidgetTester tester, {
      AuthMethod method = AuthMethod.deviceCode,
      PageLauncher? launcher,
    }) async {
      await settings.saveMethod(method);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(backend, settings, pageLauncher: launcher));
      await tester.pumpAndSettle();
    }

    testWidgets('needs only a user name: no tenant ID, app ID or password', (
      tester,
    ) async {
      await pumpApp(tester);
      expect(find.byType(TextFormField), findsOneWidget);
      expect(find.text('User name (UPN)'), findsOneWidget);
      expect(find.text('Directory (tenant) ID'), findsNothing);
      expect(find.text('Application (client) ID'), findsNothing);
      expect(find.text('Password'), findsNothing);
      expect(find.text('Sign in with code'), findsOneWidget);
      expect(
        find.text('Authentication: Sign-in with code (MFA)'),
        findsOneWidget,
      );
    });

    testWidgets('validates the user name before contacting Microsoft', (
      tester,
    ) async {
      await pumpApp(tester);
      await tapText(tester, 'Sign in with code');
      expect(find.text('This field is required.'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField), 'alex');
      await tapText(tester, 'Sign in with code');
      expect(
        find.text(
          'Enter the user name as name@company.com so the tenant can be found.',
        ),
        findsOneWidget,
      );
      expect(backend.requests, isEmpty);
    });

    testWidgets('shows the code and signs in once MFA is done', (tester) async {
      final copied = mockClipboard(tester);
      final opened = <Uri>[];
      await pumpApp(
        tester,
        launcher: (url) async {
          opened.add(url);
          return true;
        },
      );
      await tester.enterText(find.byType(TextFormField), username);
      await tester.tap(find.text('Sign in with code'));
      await pumpFor(tester);

      expect(find.byType(DeviceCodeDialog), findsOneWidget);
      expect(find.text('ABCD1234'), findsOneWidget);
      expect(find.textContaining('microsoft.com/devicelogin'), findsOneWidget);
      expect(find.text(mfaNote), findsNothing);
      expect(
        find.text('Waiting for you to finish the sign-in …'),
        findsOneWidget,
      );

      await tester.tap(find.text('Copy code'));
      await pumpFor(tester, steps: 2);
      expect(find.text('Code copied.'), findsOneWidget);
      expect(copied.value, 'ABCD1234');

      await tester.tap(find.text('Open sign-in page'));
      await pumpFor(tester, steps: 2);
      expect(opened, [Uri.parse('https://microsoft.com/devicelogin')]);

      backend.approved = true;
      await pumpFor(tester, steps: 12);
      await tester.pumpAndSettle();

      expect(find.byType(DeviceCodeDialog), findsNothing);
      expect(find.text('Alex Admin'), findsOneWidget);
      expect(find.text('Autopilot devices'), findsOneWidget);
      // Tenant from the user name; no password or secret was ever sent.
      final start = backend.requests.firstWhere(
        (r) => r.url.path.endsWith('/devicecode'),
      );
      expect(start.url.path, '/contoso.com/oauth2/v2.0/devicecode');
      expect(
        backend.requests.map((r) => r.body).join(),
        isNot(contains('password=')),
      );
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(tenantIdKey), isNull);
    });

    testWidgets('cancel closes the dialog and stops polling', (tester) async {
      await pumpApp(tester);
      await tester.enterText(find.byType(TextFormField), username);
      await tester.tap(find.text('Sign in with code'));
      await pumpFor(tester);
      expect(find.byType(DeviceCodeDialog), findsOneWidget);

      await tester.tap(find.text('Cancel'));
      await pumpFor(tester, steps: 4);
      expect(find.byType(DeviceCodeDialog), findsNothing);
      final polls = backend.polls;
      await pumpFor(tester, steps: 10);
      expect(backend.polls, lessThanOrEqualTo(polls + 1));
      // Back on the sign-in page, no session was opened.
      await tester.pumpAndSettle();
      expect(find.text('Sign in with code'), findsOneWidget);
      expect(find.text('Autopilot devices'), findsNothing);
    });

    testWidgets('the system back button cannot dismiss the dialog', (
      tester,
    ) async {
      await pumpApp(tester);
      await tester.enterText(find.byType(TextFormField), username);
      await tester.tap(find.text('Sign in with code'));
      await pumpFor(tester);
      await tester.binding.handlePopRoute();
      await pumpFor(tester, steps: 2);
      expect(find.byType(DeviceCodeDialog), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await pumpFor(tester, steps: 4);
    });

    testWidgets('a declined sign-in shows a clear error', (tester) async {
      backend.pollError = 'authorization_declined';
      await pumpApp(tester);
      await tester.enterText(find.byType(TextFormField), username);
      await tester.tap(find.text('Sign in with code'));
      await pumpFor(tester, steps: 8);
      await tester.pumpAndSettle();
      expect(find.byType(DeviceCodeDialog), findsNothing);
      expect(find.text('The sign-in was declined.'), findsOneWidget);
    });

    testWidgets('an expired code shows a clear error', (tester) async {
      backend.pollError = 'expired_token';
      await pumpApp(tester);
      await tester.enterText(find.byType(TextFormField), username);
      await tester.tap(find.text('Sign in with code'));
      await pumpFor(tester, steps: 8);
      await tester.pumpAndSettle();
      expect(find.byType(DeviceCodeDialog), findsNothing);
      expect(
        find.text(
          'The code expired before the sign-in was completed. Try again.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('only the user name is saved when saving is on', (
      tester,
    ) async {
      await settings.setRemember(true);
      backend.approved = true;
      await pumpApp(tester);
      await tester.enterText(find.byType(TextFormField), username);
      await tester.tap(find.text('Sign in with code'));
      await pumpFor(tester, steps: 12);
      await tester.pumpAndSettle();
      final saved = await settings.loadCredentials();
      expect(saved.username, username);
      expect(saved.password, isEmpty);
      expect(saved.clientSecret, isEmpty);
    });

    testWidgets('a password account with MFA continues with a code', (
      tester,
    ) async {
      backend.mfaOnPassword = true;
      await settings.setRemember(true);
      await pumpApp(tester, method: AuthMethod.password);
      await tester.enterText(find.byType(TextFormField).at(0), username);
      await tester.enterText(find.byType(TextFormField).at(1), password);
      await tester.tap(find.text('Sign in with Microsoft'));
      await pumpFor(tester);

      // Microsoft asked for MFA: the dialog explains why a code is used.
      expect(find.byType(DeviceCodeDialog), findsOneWidget);
      expect(find.text(mfaNote), findsOneWidget);
      expect(find.text('ABCD1234'), findsOneWidget);

      backend.approved = true;
      await pumpFor(tester, steps: 12);
      await tester.pumpAndSettle();
      expect(find.text('Alex Admin'), findsOneWidget);

      // The password was tried once, then only the code flow was used.
      final grants = backend.requests
          .where((r) => r.url.host == 'login.microsoftonline.com')
          .map((r) => Uri.splitQueryString(r.body)['grant_type'])
          .toSet();
      expect(grants, containsAll(['password']));
      // The password that triggered MFA is not saved.
      final saved = await settings.loadCredentials();
      expect(saved.username, username);
      expect(saved.password, isEmpty);
    });

    testWidgets('a password account without MFA signs in directly', (
      tester,
    ) async {
      await pumpApp(tester, method: AuthMethod.password);
      await tester.enterText(find.byType(TextFormField).at(0), username);
      await tester.enterText(find.byType(TextFormField).at(1), password);
      await tapText(tester, 'Sign in with Microsoft');
      expect(find.byType(DeviceCodeDialog), findsNothing);
      expect(find.text('Alex Admin'), findsOneWidget);
    });

    testWidgets('other password errors do not start a code sign-in', (
      tester,
    ) async {
      final failing = MockClient(
        (_) async => http.Response(
          jsonEncode({
            'error': 'invalid_grant',
            'error_description': 'AADSTS50126: wrong password.',
          }),
          400,
        ),
      );
      await settings.saveMethod(AuthMethod.password);
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(
        CompanionApp(
          client: failing,
          settings: settings,
          auth: AuthService(failing, random: Random(1)),
        ),
      );
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField).at(0), username);
      await tester.enterText(find.byType(TextFormField).at(1), 'wrong');
      await tapText(tester, 'Sign in with Microsoft');
      expect(find.byType(DeviceCodeDialog), findsNothing);
      expect(find.text('Invalid user name or password.'), findsOneWidget);
    });
  });

  group('DeviceCodeDialog', () {
    DeviceCodeChallenge challenge(Uri page) => DeviceCodeChallenge(
      userCode: 'WXYZ9876',
      verificationUri: page,
      expiresIn: const Duration(minutes: 15),
    );

    testWidgets('never opens a page that is not a Microsoft HTTPS page', (
      tester,
    ) async {
      var launched = 0;
      setSurface(tester, const Size(900, 1200));
      await tester.pumpWidget(
        hostFor(
          DeviceCodeDialog(
            challenge: challenge(Uri.parse('https://evil.example/login')),
            onCancel: () {},
            launch: (_) async {
              launched++;
              return true;
            },
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Open sign-in page'));
      await tester.pump(const Duration(milliseconds: 100));
      expect(launched, 0);
    });

    testWidgets('copy puts exactly the code on the clipboard', (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String?;
          }
          return null;
        },
      );
      addTearDown(
        () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          null,
        ),
      );
      setSurface(tester, const Size(900, 1200));
      await tester.pumpWidget(
        hostFor(
          DeviceCodeDialog(
            challenge: challenge(
              Uri.parse('https://microsoft.com/devicelogin'),
            ),
            onCancel: () {},
          ),
        ),
      );
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Copy code'));
      await tester.pump(const Duration(milliseconds: 100));
      expect(copied, 'WXYZ9876');
    });
  });

  test('login screen keeps its preference keys', () {
    expect(tenantIdKey, 'tenantId');
    expect(clientIdKey, 'clientId');
  });
}

/// Secret store whose writes fail like a locked keychain.
class _FailingWrites extends MemorySecretStore {
  @override
  Future<void> write(String key, String value) async =>
      throw AppFailure.of(MessageCode.credentialStoreFailed);
}
