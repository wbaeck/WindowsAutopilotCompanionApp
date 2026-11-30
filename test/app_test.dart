// -----------------------------------------------------------------------------
// File:        test/app_test.dart
// Module:      Tests / App shell, responsiveness and visual baselines
// Description: App-level tests: version consistency with pubspec.yaml,
//              license registration, responsive layouts (phone, tablet,
//              desktop), accessibility with 200 % text in dark mode and
//              golden images. The goldens double as reviewable screenshots
//              in test/goldens/ (regenerate with --update-goldens).
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-22 | Carecon Engineering (AI-assisted) | Initial version; replaces ui_test.dart.
// | 1.1.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | German and French
// |         |            |                                   | baselines.
// | 1.2.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Settings baseline.
// | 1.3.0   | 2026-11-21 | Carecon Engineering (AI-assisted) | Device code dialog
// |         |            |                                   | baseline.
// -----------------------------------------------------------------------------

import 'dart:io';

import 'package:autopilot_companion/data/auth_service.dart';
import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/data/settings_repository.dart';
import 'package:autopilot_companion/l10n/locale_controller.dart';
import 'package:autopilot_companion/main.dart';
import 'package:autopilot_companion/ui/device_code_dialog.dart';
import 'package:autopilot_companion/ui/device_screen.dart';
import 'package:autopilot_companion/ui/settings_screen.dart';
import 'package:autopilot_companion/ui/workspace_screen.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/test_support.dart';

Widget workspace({
  Brightness brightness = Brightness.light,
  Locale locale = const Locale('en'),
}) => hostFor(
  WorkspaceScreen(
    repository: DemoRepository(),
    tenant: tenantA,
    user: 'Demo Workspace',
    demo: true,
  ),
  brightness: brightness,
  locale: locale,
);

void main() {
  setUpAll(loadAppFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('app metadata', () {
    test('appVersion matches the pubspec version', () {
      final pubspec = File('pubspec.yaml').readAsStringSync();
      final version = RegExp(
        r'^version:\s*([\d.]+)\+(\d+)',
        multiLine: true,
      ).firstMatch(pubspec);
      expect(version, isNotNull);
      expect(appVersion, version!.group(1));
    });

    test('app name is set', () {
      expect(appName, 'Autopilot Companion App');
    });

    testWidgets('registerLicenses adds the Inter OFL license', (tester) async {
      registerLicenses();
      final entries = await tester.runAsync(
        () => LicenseRegistry.licenses.toList(),
      );
      final inter = entries!.where((e) => e.packages.contains('Inter'));
      expect(inter, isNotEmpty);
      expect(
        inter.first.paragraphs.map((p) => p.text).join(' '),
        contains('SIL Open Font License'),
      );
    });
  });

  group('responsive layout', () {
    for (final size in const [
      Size(390, 844),
      Size(768, 1024),
      Size(1440, 1000),
    ]) {
      testWidgets('login and workspace fit ${size.width.toInt()} px', (
        tester,
      ) async {
        setSurface(tester, size);
        await tester.pumpWidget(const CompanionApp());
        await tester.pumpAndSettle();
        expect(find.text('Sign in with Microsoft'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.pumpWidget(workspace());
        await tester.pumpAndSettle();
        expect(find.text('Scan device code'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('dark workspace supports 200 % text on a phone', (
      tester,
    ) async {
      setSurface(tester, const Size(390, 844));
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await tester.pumpWidget(workspace(brightness: Brightness.dark));
      await tester.pumpAndSettle();
      expect(
        MediaQuery.textScalerOf(
          tester.element(find.text('Scan device code')),
        ).scale(10),
        20,
      );
      expect(tester.takeException(), isNull);
      await scrollTo(tester, find.text('CC-BRN-018'));
      expect(tester.takeException(), isNull);
    });
  });

  group('visual baseline (screenshots)', () {
    testWidgets('login desktop', (tester) async {
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(const CompanionApp());
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(CompanionApp),
        matchesGoldenFile('goldens/login_desktop.png'),
      );
    });

    testWidgets('login phone', (tester) async {
      setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(const CompanionApp());
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(CompanionApp),
        matchesGoldenFile('goldens/login_phone.png'),
      );
    });

    testWidgets('login phone German', (tester) async {
      setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(
        CompanionApp(
          localeController: LocaleController(initial: const Locale('de')),
        ),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(CompanionApp),
        matchesGoldenFile('goldens/login_phone_de.png'),
      );
    });

    testWidgets('settings phone', (tester) async {
      setSurface(tester, const Size(390, 1200));
      await tester.pumpWidget(
        hostFor(
          SettingsScreen(
            settings: SettingsRepository(secrets: MemorySecretStore()),
          ),
        ),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/settings_phone.png'),
      );
    });

    testWidgets('device code dialog phone', (tester) async {
      setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(
        hostFor(
          Builder(
            builder: (context) => Scaffold(
              body: Center(
                child: FilledButton(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => DeviceCodeDialog(
                      mfaNote: true,
                      onCancel: () {},
                      challenge: DeviceCodeChallenge(
                        userCode: 'ABCD1234',
                        verificationUri: Uri.parse(
                          'https://microsoft.com/devicelogin',
                        ),
                        expiresIn: const Duration(minutes: 15),
                      ),
                    ),
                  ),
                  child: const Text('open'),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('open'));
      // One frame to build the route, then let the transition finish.
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/device_code_dialog_phone.png'),
      );
    });

    testWidgets('workspace phone French', (tester) async {
      setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(workspace(locale: const Locale('fr')));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/workspace_phone_fr.png'),
      );
    });

    testWidgets('workspace desktop', (tester) async {
      setSurface(tester, const Size(1440, 1000));
      await tester.pumpWidget(workspace());
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/workspace_desktop.png'),
      );
    });

    testWidgets('workspace phone dark', (tester) async {
      setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(workspace(brightness: Brightness.dark));
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/workspace_phone_dark.png'),
      );
    });

    testWidgets('device desktop', (tester) async {
      setSurface(tester, const Size(1440, 1000));
      final repo = DemoRepository();
      final device = await repo.device('22222222-2222-4222-8222-222222222222');
      await tester.pumpWidget(
        hostFor(DeviceScreen(repository: repo, initial: device, demo: true)),
      );
      await tester.pumpAndSettle();
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/device_desktop.png'),
      );
    });
  });
}
