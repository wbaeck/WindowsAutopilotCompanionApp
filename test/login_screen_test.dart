// -----------------------------------------------------------------------------
// File:        test/login_screen_test.dart
// Module:      Tests / UI / Login
// Description: Widget tests for lib/ui/login_screen.dart. The browser and
//              the Microsoft endpoints are faked, so the complete sign-in
//              (PKCE code flow -> /me -> workspace) runs offline. Also covers
//              GUID validation, persisted configuration, demo mode, privacy
//              dialog and responsive layout.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-22 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-12-02 | Wolfgang Bäck                     | Browser sign-in
// |         |            |                                   | with the user name
// |         |            |                                   | only; own app
// |         |            |                                   | registration is
// |         |            |                                   | optional.
// -----------------------------------------------------------------------------

import 'dart:convert';
import 'dart:math';

import 'package:autopilot_companion/data/auth_service.dart';
import 'package:autopilot_companion/data/settings_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/main.dart';
import 'package:autopilot_companion/ui/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/test_support.dart';

/// Fake Microsoft backend: token endpoint, /me and an empty device list.
MockClient microsoft({int tokenStatus = 200}) => MockClient((request) async {
  if (request.url.host == 'login.microsoftonline.com') {
    return tokenStatus == 200
        ? http.Response(
            jsonEncode({
              'access_token': 'AT',
              'refresh_token': 'RT',
              'expires_in': 3600,
            }),
            200,
          )
        : http.Response('LEAK-MARKER-7f3a', tokenStatus);
  }
  if (request.url.path == '/v1.0/me') {
    return http.Response('{"displayName":"Alex Admin"}', 200);
  }
  return http.Response('{"value":[]}', 200);
});

/// Builds the app with injected client and fake browser session.
CompanionApp app(http.Client client, {List<FakeSession>? sessions}) =>
    CompanionApp(
      client: client,
      auth: AuthService(
        client,
        sessionFactory: (_) async {
          final session = FakeSession();
          sessions?.add(session);
          return session;
        },
        random: Random(1),
      ),
    );

/// Opens the optional "own app registration" section and enters its IDs.
Future<void> enterIds(WidgetTester tester) async {
  await tapText(tester, 'Own app registration (optional)');
  await tester.enterText(find.byType(TextFormField).at(1), tenantA);
  await tester.enterText(find.byType(TextFormField).at(2), clientId);
}

Future<void> tapText(WidgetTester tester, String text) async {
  await tester.ensureVisible(find.text(text));
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadAppFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('validateGuidField', () {
    test('accepts GUIDs, also with surrounding spaces', () {
      expect(validateGuidField(tenantA), isNull);
      expect(validateGuidField('  $tenantA '), isNull);
    });
    test('rejects empty, null and domain values', () {
      expect(validateGuidField(null), 'Please enter a valid GUID.');
      expect(validateGuidField(''), isNotNull);
      expect(validateGuidField('contoso.onmicrosoft.com'), isNotNull);
    });
  });

  group('LoginScreen', () {
    testWidgets('asks only for the user name and opens no browser without', (
      tester,
    ) async {
      setSurface(tester, const Size(1440, 1000));
      final sessions = <FakeSession>[];
      await tester.pumpWidget(app(microsoft(), sessions: sessions));
      await tester.pumpAndSettle();
      expect(find.byType(TextFormField), findsOneWidget);
      expect(find.text('User name (UPN)'), findsOneWidget);
      expect(find.text('Directory (tenant) ID'), findsNothing);
      expect(find.text('Application (client) ID'), findsNothing);
      await tapText(tester, 'Sign in with Microsoft');
      expect(find.text('This field is required.'), findsOneWidget);
      expect(sessions, isEmpty);
    });

    testWidgets('browser sign-in with the user name uses the built-in client', (
      tester,
    ) async {
      setSurface(tester, const Size(1440, 1000));
      final sessions = <FakeSession>[];
      await tester.pumpWidget(app(microsoft(), sessions: sessions));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextFormField), 'alex@contoso.com');
      await tapText(tester, 'Sign in with Microsoft');
      final url = sessions.single.lastAuthorizeUrl!;
      expect(url.path, '/contoso.com/oauth2/v2.0/authorize');
      expect(url.queryParameters['client_id'], defaultPublicClientId);
      expect(url.queryParameters['login_hint'], 'alex@contoso.com');
      expect(find.text('Alex Admin'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(tenantIdKey), isNull);
      expect(prefs.getString(clientIdKey), isNull);
    });

    testWidgets('own app registration IDs are validated when entered', (
      tester,
    ) async {
      setSurface(tester, const Size(1440, 1000));
      final sessions = <FakeSession>[];
      await tester.pumpWidget(app(microsoft(), sessions: sessions));
      await tester.pumpAndSettle();
      await tapText(tester, 'Own app registration (optional)');
      await tester.enterText(find.byType(TextFormField).at(1), 'contoso');
      await tapText(tester, 'Sign in with Microsoft');
      expect(find.text('Please enter a valid GUID.'), findsNWidgets(2));
      expect(sessions, isEmpty);
    });

    testWidgets('restores saved IDs', (tester) async {
      SharedPreferences.setMockInitialValues({
        tenantIdKey: tenantA,
        clientIdKey: clientId,
      });
      await tester.pumpWidget(app(microsoft()));
      await tester.pumpAndSettle();
      // Saved IDs open the "own app registration" section.
      expect(find.text(tenantA), findsOneWidget);
      expect(find.text(clientId), findsOneWidget);
    });

    testWidgets('clear configuration removes stored and typed IDs', (
      tester,
    ) async {
      setSurface(tester, const Size(1440, 1000));
      SharedPreferences.setMockInitialValues({
        tenantIdKey: tenantA,
        clientIdKey: clientId,
      });
      await tester.pumpWidget(app(microsoft()));
      await tester.pumpAndSettle();
      await tapText(tester, 'Clear configuration');
      expect(find.text(tenantA), findsNothing);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(tenantIdKey), isNull);
      expect(prefs.getString(clientIdKey), isNull);
    });

    testWidgets('own app registration: sign-in saves IDs and opens the '
        'workspace', (tester) async {
      setSurface(tester, const Size(1440, 1000));
      final sessions = <FakeSession>[];
      await tester.pumpWidget(app(microsoft(), sessions: sessions));
      await tester.pumpAndSettle();
      await enterIds(tester);
      await tapText(tester, 'Sign in with Microsoft');
      expect(sessions, hasLength(1));
      final url = sessions.single.lastAuthorizeUrl!;
      expect(url.path, '/$tenantA/oauth2/v2.0/authorize');
      expect(url.queryParameters['client_id'], clientId);
      expect(sessions.single.closeCalls, 1);
      expect(find.text('Alex Admin'), findsOneWidget);
      expect(find.text('Autopilot devices'), findsOneWidget);
      expect(find.text('No devices found'), findsOneWidget);
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(tenantIdKey), tenantA);
      expect(prefs.getString(clientIdKey), clientId);
    });

    testWidgets('the browser sign-in asks for group permissions only if set', (
      tester,
    ) async {
      setSurface(tester, const Size(1440, 1000));
      for (final enabled in [false, true]) {
        SharedPreferences.setMockInitialValues({
          if (enabled) SettingsRepository.groupAccessKey: true,
        });
        final sessions = <FakeSession>[];
        await tester.pumpWidget(app(microsoft(), sessions: sessions));
        await tester.pumpAndSettle();
        await enterIds(tester);
        await tapText(tester, 'Sign in with Microsoft');
        final scope =
            sessions.single.lastAuthorizeUrl!.queryParameters['scope']!;
        expect(scope.contains('GroupMember.ReadWrite.All'), enabled);
        expect(
          scope.contains('DeviceManagementServiceConfig.ReadWrite.All'),
          isTrue,
        );
        await tester.pumpWidget(const SizedBox());
      }
    });

    testWidgets('failed token request shows a safe error', (tester) async {
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(microsoft(tokenStatus: 400)));
      await tester.pumpAndSettle();
      await enterIds(tester);
      await tapText(tester, 'Sign in with Microsoft');
      expect(find.textContaining('HTTP 400'), findsOneWidget);
      expect(find.textContaining('LEAK-MARKER'), findsNothing);
      expect(find.text('Sign in with Microsoft'), findsOneWidget);
    });

    testWidgets('demo mode opens and ending the session returns to login', (
      tester,
    ) async {
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(microsoft()));
      await tester.pumpAndSettle();
      await tapText(tester, 'Explore offline demo');
      expect(find.textContaining('DEMO •'), findsOneWidget);
      await tester.tap(
        find.byTooltip('End app session (does not sign out of Windows)'),
      );
      await tester.pumpAndSettle();
      expect(find.text('Sign in with Microsoft'), findsOneWidget);
    });

    testWidgets('privacy button opens the privacy dialog', (tester) async {
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(microsoft()));
      await tester.pumpAndSettle();
      await tapText(tester, 'Privacy');
      expect(find.text('Privacy & app data'), findsOneWidget);
    });

    testWidgets('wide screens show the hero panel, phones do not', (
      tester,
    ) async {
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(app(microsoft()));
      await tester.pumpAndSettle();
      expect(find.text('Scan.\nConfigure.\nDeploy.'), findsOneWidget);
      setSurface(tester, const Size(390, 844));
      await tester.pumpAndSettle();
      expect(find.text('Scan.\nConfigure.\nDeploy.'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  });
}
