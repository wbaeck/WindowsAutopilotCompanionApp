// -----------------------------------------------------------------------------
// File:        test/autopilot_features_test.dart
// Module:      Tests / Functions taken over from the Autopilot companion apps
// Description: Verifies the product title and reference links on the sign-in
//              page, the Intune app lookup (models, Graph and demo
//              repositories, the "Apps" tab) and the group tag helpers and the
//              tenant's group tag list (Graph and demo repositories).
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-11-30 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-11-30 | Wolfgang Bäck                     | Group tags come
// |         |            |                                   | from Intune; the
// |         |            |                                   | settings list is
// |         |            |                                   | gone.
// -----------------------------------------------------------------------------

import 'dart:convert';

import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/data/graph_repository.dart';
import 'package:autopilot_companion/data/settings_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/l10n/app_localizations.dart';
import 'package:autopilot_companion/l10n/locale_controller.dart';
import 'package:autopilot_companion/main.dart';
import 'package:autopilot_companion/ui/login_screen.dart';
import 'package:autopilot_companion/ui/workspace_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/test_support.dart';

const appId = 'aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa';

Map<String, dynamic> appJson(
  String id,
  String name, {
  String publisher = 'Contoso',
}) => {
  'id': id,
  '@odata.type': '#microsoft.graph.win32LobApp',
  'displayName': name,
  'publisher': publisher,
  'description': 'About $name',
  'createdDateTime': '2026-03-02T09:30:00Z',
  'lastModifiedDateTime': '2026-10-14T15:05:00Z',
  'isAssigned': true,
  'publishingState': 'published',
};

GraphRepository repoWith(
  Future<http.Response> Function(http.Request) handler,
) => GraphRepository(MockClient(handler), FakeTokens());

http.Response json(Object body, [int status = 200]) => http.Response(
  jsonEncode(body),
  status,
  headers: {'content-type': 'application/json'},
);

void main() {
  setUpAll(loadAppFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('extractGuid', () {
    test('finds a GUID in plain, braced and logged text', () {
      expect(extractGuid(appId), appId);
      expect(extractGuid('{$appId}'), appId);
      expect(
        extractGuid(
          '[Win32App] app AAAAAAAA-1111-4111-8111-AAAAAAAAAAAA failed',
        ),
        appId,
      );
    });
    test('returns null without a GUID and takes the first one', () {
      expect(extractGuid('Contoso VPN'), isNull);
      expect(extractGuid('1234-5678'), isNull);
      expect(extractGuid('$appId $tenantA'), appId);
    });
  });

  group('IntuneApp.fromJson', () {
    test('maps the Graph properties and strips the type namespace', () {
      final app = IntuneApp.fromJson(appJson(appId, 'Contoso VPN Client'));
      expect(app.id, appId);
      expect(app.name, 'Contoso VPN Client');
      expect(app.kind, 'win32LobApp');
      expect(app.assigned, isTrue);
      expect(app.created, DateTime.utc(2026, 3, 2, 9, 30));
      expect(app.publishingState, 'published');
    });
    test('tolerates missing optional properties', () {
      final app = IntuneApp.fromJson({'id': appId});
      expect(app.name, '');
      expect(app.kind, '');
      expect(app.created, isNull);
      expect(app.assigned, isFalse);
    });
  });

  group('group tag helpers', () {
    const known = ['Bern', 'Zurich • Engineering'];

    test('findGroupTag prefers the exact spelling', () {
      expect(findGroupTag(const ['bern', 'Bern'], 'Bern'), 'Bern');
      expect(findGroupTag(known, ' Bern '), 'Bern');
    });
    test('findGroupTag matches ignoring case and returns the known tag', () {
      expect(findGroupTag(known, 'bern'), 'Bern');
      expect(
        findGroupTag(known, 'ZURICH • ENGINEERING'),
        'Zurich • Engineering',
      );
    });
    test('findGroupTag returns null for a tag that does not exist yet', () {
      expect(findGroupTag(known, 'Basel'), isNull);
      expect(findGroupTag(const [], 'Basel'), isNull);
    });
    test('newGroupTagIssue accepts a normal tag', () {
      expect(newGroupTagIssue('Lab'), isNull);
      expect(newGroupTagIssue(List.filled(128, 'x').join()), isNull);
    });
    test('newGroupTagIssue rejects blank, long and control characters', () {
      expect(newGroupTagIssue(null), MessageCode.fieldRequired);
      expect(newGroupTagIssue('   '), MessageCode.fieldRequired);
      expect(
        newGroupTagIssue(List.filled(129, 'x').join()),
        MessageCode.groupTagTooLong,
      );
      expect(newGroupTagIssue('a\u0001b'), MessageCode.noControlCharacters);
    });
  });

  group('GraphRepository.app', () {
    test('reads one app by ID with a field selection', () async {
      late http.Request seen;
      final repo = repoWith((request) async {
        seen = request;
        return json(appJson(appId, 'Contoso VPN Client'));
      });
      final app = await repo.app(appId);
      expect(app?.name, 'Contoso VPN Client');
      expect(seen.method, 'GET');
      expect(seen.url.path, '/v1.0/deviceAppManagement/mobileApps/$appId');
      expect(seen.url.queryParameters[r'$select'], contains('displayName'));
      expect(seen.headers['Authorization'], 'Bearer test-token');
    });
    test('returns null for an unknown app', () async {
      final repo = repoWith((_) async => http.Response('{}', 404));
      expect(await repo.app(appId), isNull);
    });
    test('a malformed ID never reaches Graph', () async {
      final repo = GraphRepository(
        MockClient((_) async => fail('Request must not reach Graph')),
        FakeTokens(),
      );
      await expectLater(
        repo.app('../me'),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.invalidAppId,
          ),
        ),
      );
    });
    test('other HTTP errors surface as failures', () async {
      final repo = repoWith((_) async => http.Response('{}', 403));
      await expectLater(repo.app(appId), throwsA(isA<AppFailure>()));
    });
  });

  group('GraphRepository.apps', () {
    test('filters by name and publisher, any case, sorted by name', () async {
      final repo = repoWith(
        (_) async => json({
          'value': [
            appJson(tenantA, 'Zeta Tool', publisher: 'Fabrikam'),
            appJson(tenantB, 'Contoso VPN'),
            appJson(clientId, 'Alpha', publisher: 'CONTOSO Ltd'),
          ],
        }),
      );
      final apps = await repo.apps('contoso');
      expect(apps.map((a) => a.name), ['Alpha', 'Contoso VPN']);
    });
    test('follows continuation links', () async {
      var calls = 0;
      final repo = repoWith((request) async {
        calls++;
        if (calls == 1) {
          return json({
            'value': [appJson(tenantA, 'One VPN')],
            '@odata.nextLink':
                'https://graph.microsoft.com/v1.0/deviceAppManagement/mobileApps?page=2',
          });
        }
        expect(request.url.queryParameters['page'], '2');
        return json({
          'value': [appJson(tenantB, 'Two VPN')],
        });
      });
      expect((await repo.apps('vpn')).length, 2);
      expect(calls, 2);
    });
    test('never sends the token to a foreign continuation link', () async {
      final repo = repoWith(
        (_) async => json({
          'value': const [],
          '@odata.nextLink': 'https://evil.example/v1.0/steal',
        }),
      );
      await expectLater(
        repo.apps('vpn'),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.untrustedEndpoint,
          ),
        ),
      );
    });
    test('returns at most the first 50 matches', () async {
      final repo = repoWith(
        (_) async => json({
          'value': [
            for (var i = 0; i < 80; i++)
              appJson(
                '00000000-0000-4000-8000-${i.toString().padLeft(12, '0')}',
                'App ${i.toString().padLeft(2, '0')}',
              ),
          ],
        }),
      );
      expect((await repo.apps('app')).length, GraphRepository.maxAppResults);
    });
    test('rejects a too short query without a request', () async {
      final repo = GraphRepository(
        MockClient((_) async => fail('Request must not reach Graph')),
        FakeTokens(),
      );
      await expectLater(
        repo.apps(' a '),
        throwsA(
          isA<AppFailure>().having(
            (e) => e.code,
            'code',
            MessageCode.appQueryInvalid,
          ),
        ),
      );
    });
  });

  group('DemoRepository apps', () {
    test('finds a demo app by ID, in any letter case', () async {
      final repo = DemoRepository();
      expect((await repo.app(appId))?.name, 'Contoso VPN Client');
      expect((await repo.app(appId.toUpperCase()))?.name, 'Contoso VPN Client');
      expect(await repo.app(tenantA), isNull);
    });
    test('searches by name and validates input like Graph does', () async {
      final repo = DemoRepository();
      expect((await repo.apps('contoso')).length, 2);
      expect(await repo.apps('zzz'), isEmpty);
      await expectLater(repo.apps('x'), throwsA(isA<AppFailure>()));
      await expectLater(repo.app('nope'), throwsA(isA<AppFailure>()));
    });
  });

  group('GraphRepository.groupTags', () {
    Map<String, dynamic> tagged(String id, String? tag) => {
      'id': id,
      'groupTag': tag,
    };

    test('returns the distinct used tags, sorted, without blanks', () async {
      late http.Request seen;
      final repo = repoWith((request) async {
        seen = request;
        return json({
          'value': [
            tagged(tenantA, 'Zurich'),
            tagged(tenantB, 'bern'),
            tagged(clientId, 'Zurich'),
            tagged('55555555-5555-4555-8555-555555555555', ''),
            tagged('66666666-6666-4666-8666-666666666666', null),
            tagged('77777777-7777-4777-8777-777777777777', '  Basel '),
            tagged('88888888-8888-4888-8888-888888888888', 'Bern'),
          ],
        });
      });
      expect(await repo.groupTags(), ['Basel', 'Bern', 'bern', 'Zurich']);
      expect(seen.method, 'GET');
      expect(
        seen.url.path,
        '/v1.0/deviceManagement/windowsAutopilotDeviceIdentities',
      );
      expect(seen.url.queryParameters[r'$select'], 'groupTag');
    });
    test('reads every page', () async {
      var calls = 0;
      final repo = repoWith((request) async {
        calls++;
        if (calls == 1) {
          return json({
            'value': [tagged(tenantA, 'One')],
            '@odata.nextLink':
                'https://graph.microsoft.com/v1.0/deviceManagement/windowsAutopilotDeviceIdentities?page=2',
          });
        }
        return json({
          'value': [tagged(tenantB, 'Two')],
        });
      });
      expect(await repo.groupTags(), ['One', 'Two']);
      expect(calls, 2);
    });
    test('an empty tenant has no tags', () async {
      final repo = repoWith((_) async => json({'value': const []}));
      expect(await repo.groupTags(), isEmpty);
    });
    test('HTTP errors surface as failures', () async {
      final repo = repoWith((_) async => http.Response('{}', 403));
      await expectLater(repo.groupTags(), throwsA(isA<AppFailure>()));
    });
    test('never follows a foreign continuation link', () async {
      final repo = repoWith(
        (_) async => json({
          'value': const [],
          '@odata.nextLink': 'https://evil.example/v1.0/steal',
        }),
      );
      await expectLater(repo.groupTags(), throwsA(isA<AppFailure>()));
    });
  });

  group('DemoRepository group tags', () {
    test('are the tags of the demo devices', () async {
      expect(await DemoRepository().groupTags(), [
        'Bern_DE',
        'Zurich • Engineering',
      ]);
    });
    test('follow a changed tag', () async {
      final repo = DemoRepository();
      final device = await repo.device(tenantA);
      await repo.update(device, device.name, 'Lab');
      expect(await repo.groupTags(), ['Bern_DE', 'Lab']);
    });
  });

  group('sign-in page title and references', () {
    Future<List<Uri>> pumpLogin(
      WidgetTester tester, {
      Locale locale = const Locale('en'),
      Size size = const Size(390, 1900),
      bool launchWorks = true,
    }) async {
      final opened = <Uri>[];
      setSurface(tester, size);
      await tester.pumpWidget(
        CompanionApp(
          settings: SettingsRepository(secrets: MemorySecretStore()),
          pageLauncher: (url) async {
            opened.add(url);
            return launchWorks;
          },
          localeController: LocaleController(initial: locale),
        ),
      );
      await tester.pumpAndSettle();
      return opened;
    }

    testWidgets('names the app as the Microsoft Intune Autopilot companion', (
      tester,
    ) async {
      await pumpLogin(tester);
      expect(
        find.text('Companion app for Microsoft Intune Autopilot'),
        findsOneWidget,
      );
      expect(find.textContaining('white glove'), findsOneWidget);
    });

    testWidgets('links to both source projects', (tester) async {
      final opened = await pumpLogin(tester);
      await tester.tap(find.textContaining('Windows Autopilot Companion'));
      await tester.pump();
      await tester.tap(find.textContaining('Mike'));
      await tester.pump();
      expect(opened, [microsoftCompanionUrl, powerAppsCompanionUrl]);
      expect(
        microsoftCompanionUrl.toString(),
        'https://github.com/microsoft/WindowsAutopilotCompanion',
      );
      expect(powerAppsCompanionUrl.host, 'mikemdm.de');
      expect(find.textContaining('Not affiliated with'), findsOneWidget);
    });

    testWidgets('a browser that cannot start shows an error', (tester) async {
      await pumpLogin(tester, launchWorks: false);
      await tester.tap(find.textContaining('Windows Autopilot Companion'));
      await tester.pumpAndSettle();
      expect(
        find.text('The system browser could not be opened.'),
        findsOneWidget,
      );
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('fits a small phone in ${locale.languageCode}', (
        tester,
      ) async {
        await pumpLogin(tester, locale: locale, size: const Size(320, 1900));
        final l10n = await AppLocalizations.delegate.load(locale);
        expect(find.text(l10n.loginAppTitle), findsOneWidget);
        expect(find.text(l10n.loginRefMicrosoft), findsOneWidget);
        expect(find.text(l10n.loginDisclaimer), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('Apps tab', () {
    Future<void> openApps(
      WidgetTester tester, {
      DemoRepository? repository,
    }) async {
      setSurface(tester, const Size(390, 1500));
      await tester.pumpWidget(
        hostFor(
          WorkspaceScreen(
            repository: repository ?? DemoRepository(),
            tenant: demoTenantId,
            user: 'Demo',
            demo: true,
          ),
        ),
      );
      await tester.pumpAndSettle();
      await tester.tap(find.text('Apps'));
      await tester.pumpAndSettle();
    }

    Future<void> search(WidgetTester tester, String text) async {
      await tester.enterText(find.byType(TextField), text);
      await tester.testTextInput.receiveAction(TextInputAction.search);
      await tester.pumpAndSettle();
    }

    testWidgets('shows the explanation first', (tester) async {
      await openApps(tester);
      expect(find.text('Intune app lookup'), findsOneWidget);
      expect(find.textContaining('Enrollment Status Page'), findsOneWidget);
      expect(find.text('No app found'), findsNothing);
    });

    testWidgets('finds apps by name', (tester) async {
      await openApps(tester);
      await search(tester, 'contoso');
      expect(find.text('Results: 2'), findsOneWidget);
      expect(find.text('Contoso VPN Client'), findsOneWidget);
      expect(find.text('Contoso Security Agent'), findsOneWidget);
      expect(find.text('Fabrikam PDF Reader'), findsNothing);
      expect(find.text('Not assigned'), findsOneWidget);
    });

    testWidgets('finds an app by an ID inside pasted log text', (tester) async {
      await openApps(tester);
      await search(tester, 'Win32App [$appId] install failed');
      expect(find.text('Results: 1'), findsOneWidget);
      expect(find.text('Contoso VPN Client'), findsOneWidget);
      expect(find.text(appId), findsOneWidget);
      expect(find.text('win32LobApp'), findsOneWidget);
      expect(find.byTooltip('Copy app ID'), findsOneWidget);
    });

    testWidgets('an unknown ID shows the empty state', (tester) async {
      await openApps(tester);
      await search(tester, tenantA);
      expect(find.text('No app found'), findsOneWidget);
    });

    testWidgets('a too short text shows a message', (tester) async {
      await openApps(tester);
      await search(tester, 'a');
      expect(
        find.text(
          'Enter an app ID (GUID) or at least two characters of the app name.',
        ),
        findsOneWidget,
      );
    });

    testWidgets('a bad search clears the old results', (tester) async {
      await openApps(tester);
      await search(tester, 'contoso');
      expect(find.text('Results: 2'), findsOneWidget);
      await search(tester, '?');
      expect(find.text('Results: 2'), findsNothing);
      expect(find.textContaining('at least two characters'), findsOneWidget);
    });

    testWidgets('copying the ID puts it on the clipboard and confirms', (
      tester,
    ) async {
      final copied = <String>[];
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied.add((call.arguments as Map)['text'] as String);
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
      await openApps(tester);
      await search(tester, appId);
      await tester.tap(find.byTooltip('Copy app ID'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(copied, [appId]);
      expect(find.text('App ID copied.'), findsOneWidget);
    });

    testWidgets('the connection tab is still reachable', (tester) async {
      await openApps(tester);
      await tester.tap(find.text('Connection'));
      await tester.pumpAndSettle();
      expect(find.textContaining(demoTenantId), findsWidgets);
    });

    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('fits a small phone in ${locale.languageCode}', (
        tester,
      ) async {
        setSurface(tester, const Size(320, 1400));
        final l10n = await AppLocalizations.delegate.load(locale);
        await tester.pumpWidget(
          hostFor(
            WorkspaceScreen(
              repository: DemoRepository(),
              tenant: demoTenantId,
              user: 'Demo',
              demo: true,
            ),
            locale: locale,
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.navApps));
        await tester.pumpAndSettle();
        expect(find.text(l10n.appsTitle), findsOneWidget);
        await tester.enterText(find.byType(TextField), 'contoso');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
        expect(find.text(l10n.appsResultCount(2)), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
