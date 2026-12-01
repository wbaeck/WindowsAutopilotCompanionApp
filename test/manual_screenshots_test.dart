// -----------------------------------------------------------------------------
// File:        test/manual_screenshots_test.dart
// Module:      Tests / Documentation screenshots
// Description: Renders every screen of the app (English and German) into
//              docs/screenshots/manual/<language>/ for the user manuals. The
//              real widgets run with fake Microsoft endpoints and the demo
//              data, so the images always match the current UI.
//              The test is skipped in normal runs. Generate the images with
//                flutter test test/manual_screenshots_test.dart \
//                  --dart-define=MANUAL_SCREENSHOTS=true --update-goldens
//              or run tool/generate_manual_screenshots.ps1.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-11-21 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | App lock screens
// |         |            |                                   | (23-25), taller
// |         |            |                                   | settings page.
// | 1.2.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Apps tab and
// |         |            |                                   | group tag list
// |         |            |                                   | screens (26-29).
// | 1.3.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Screens 28-29 show
// |         |            |                                   | the group tag
// |         |            |                                   | dropdown and the
// |         |            |                                   | new tag dialog.
// | 1.4.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | Loads Windows
// |         |            |                                   | script fonts for
// |         |            |                                   | the 30-language
// |         |            |                                   | menu (07).
// | 1.5.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Enrollment queue
// |         |            |                                   | (33-38) and the
// |         |            |                                   | recent devices
// |         |            |                                   | (39-40).
// | 1.6.0   | 2026-12-01 | Carecon Engineering (AI-assisted) | Device details of
// |         |            |                                   | the recent list
// |         |            |                                   | (41).
// -----------------------------------------------------------------------------

import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:autopilot_companion/data/app_lock_controller.dart';
import 'package:autopilot_companion/data/auth_service.dart';
import 'package:autopilot_companion/data/biometric_service.dart';
import 'package:autopilot_companion/data/settings_repository.dart';
import 'package:autopilot_companion/domain/hardware_hash.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/l10n/app_localizations.dart';
import 'package:autopilot_companion/l10n/locale_controller.dart';
import 'package:autopilot_companion/main.dart';
import 'package:autopilot_companion/ui/enroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/test_support.dart';

/// Set with --dart-define=MANUAL_SCREENSHOTS=true to (re)generate the images.
const enabled = bool.fromEnvironment('MANUAL_SCREENSHOTS');

const _out = '../docs/screenshots/manual';

const _phone = Size(390, 844);
const _phoneTall = Size(390, 1900);
const _desktop = Size(1440, 900);

/// Sets the logical window size with a sharp 2x pixel ratio.
void _surface(WidgetTester tester, Size size, {double ratio = 2}) {
  tester.view.devicePixelRatio = ratio;
  tester.view.physicalSize = size * ratio;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

/// Fake Microsoft: device code is offered and never completed, passwords are
/// rejected with "MFA required".
http.Client _microsoft() => MockClient((request) async {
  if (request.url.path.endsWith('/devicecode')) {
    return http.Response(
      jsonEncode({
        'device_code': 'DEVICE-123',
        'user_code': 'GXQ7-4KMR',
        'verification_uri': 'https://microsoft.com/devicelogin',
        'expires_in': 900,
        'interval': 1,
      }),
      200,
    );
  }
  final grant = Uri.splitQueryString(request.body)['grant_type'];
  if (grant == 'password') {
    return http.Response(
      jsonEncode({
        'error': 'interaction_required',
        'error_description': 'AADSTS50076: MFA needed.',
      }),
      400,
    );
  }
  return http.Response(jsonEncode({'error': 'authorization_pending'}), 400);
});

/// Windows fonts for the scripts Inter lacks, so the language menu screenshot
/// shows real glyphs instead of boxes. Missing files are skipped.
const _scriptFontFiles = {
  'Consolas': r'C:\Windows\Fonts\consola.ttf',
  'Segoe UI': r'C:\Windows\Fonts\segoeui.ttf',
  'Nirmala UI': r'C:\Windows\Fonts\Nirmala.ttc',
  'Microsoft YaHei': r'C:\Windows\Fonts\msyh.ttc',
  'Yu Gothic': r'C:\Windows\Fonts\YuGothR.ttc',
  'Malgun Gothic': r'C:\Windows\Fonts\malgun.ttf',
  'Leelawadee UI': r'C:\Windows\Fonts\LeelawUI.ttf',
};

Future<void> _loadScriptFonts() async {
  for (final entry in _scriptFontFiles.entries) {
    final file = File(entry.value);
    if (!file.existsSync()) continue;
    final bytes = file.readAsBytesSync();
    final loader = FontLoader(entry.key)
      ..addFont(Future.value(ByteData.sublistView(bytes)));
    await loader.load();
  }
}

Future<void> _pumpFor(WidgetTester tester, {int steps = 6}) async {
  for (var i = 0; i < steps; i++) {
    await tester.pump(const Duration(milliseconds: 60));
  }
}

Future<void> _tap(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder.first);
  await tester.tap(finder.first);
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() async {
    await loadAppFonts();
    await _loadScriptFonts();
  });

  for (final language in const ['en', 'de']) {
    final locale = Locale(language);
    final l10n = lookupAppLocalizations(locale);

    Future<void> shot(WidgetTester tester, String name) => expectGolden(
      tester,
      find.byType(MaterialApp),
      '$_out/$language/$name.png',
    );

    /// The full app in [locale] with [method] selected in the settings.
    Future<void> pumpApp(
      WidgetTester tester, {
      AuthMethod method = AuthMethod.interactive,
      Size size = _phone,
      http.Client? client,
      bool? lockOn,
    }) async {
      SharedPreferences.setMockInitialValues({
        SettingsRepository.methodKey: method.name,
        if (lockOn == true) SettingsRepository.appLockKey: true,
      });
      _surface(tester, size, ratio: size == _desktop ? 1 : 2);
      final microsoft = client ?? http.Client();
      final settings = SettingsRepository(secrets: MemorySecretStore());
      // Pass [lockOn] to show the app lock. Switched on, the prompt is a
      // cancelled fake so that the lock screen stays visible; otherwise the
      // fake check succeeds so the settings switch can be turned on.
      final lock = lockOn == null
          ? null
          : AppLockController(
              settings: settings,
              authenticator: FakeAuthenticator(
                fallback: lockOn
                    ? BiometricOutcome.cancelled
                    : BiometricOutcome.success,
              ),
              coverWhenInactive: false,
            );
      await tester.pumpWidget(
        CompanionApp(
          client: microsoft,
          localeController: LocaleController(initial: locale),
          settings: settings,
          appLock: lock,
          auth: AuthService(
            microsoft,
            random: Random(1),
            delay: (_) =>
                Future<void>.delayed(const Duration(milliseconds: 50)),
          ),
        ),
      );
      await tester.pumpAndSettle();
    }

    /// Opens the offline demo workspace from the sign-in page.
    Future<void> openDemo(WidgetTester tester) async {
      await _tap(tester, find.text(l10n.exploreDemo));
    }

    group('manual screenshots ($language)', () {
      testWidgets('sign-in page for every method', (tester) async {
        await pumpApp(tester);
        await shot(tester, '01_login_browser');
        for (final entry in {
          AuthMethod.deviceCode: '02_login_code',
          AuthMethod.password: '03_login_password',
          AuthMethod.enterpriseApp: '04_login_enterprise',
        }.entries) {
          await pumpApp(tester, method: entry.key);
          await shot(tester, entry.value);
          await tester.pumpWidget(const SizedBox());
        }
      });

      testWidgets('sign-in page on a desktop and with validation', (
        tester,
      ) async {
        await pumpApp(tester, size: _desktop);
        await shot(tester, '05_login_desktop');
        await pumpApp(tester);
        await _tap(tester, find.text(l10n.signInButton));
        await shot(tester, '06_login_validation');
      });

      testWidgets('language menu', (tester) async {
        await pumpApp(tester);
        await tester.tap(find.byTooltip(l10n.languageTooltip).first);
        await tester.pumpAndSettle();
        await shot(tester, '07_language_menu');
      });

      testWidgets('settings', (tester) async {
        await pumpApp(tester);
        await tester.tap(find.byTooltip(l10n.settingsTooltip));
        await tester.pumpAndSettle();
        _surface(tester, const Size(390, 1900));
        await tester.pumpAndSettle();
        await shot(tester, '08_settings');
        await tester.tap(find.text(l10n.authPasswordTitle));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(Switch).first);
        await tester.pumpAndSettle();
        await shot(tester, '09_settings_password');
      });

      testWidgets('privacy notice', (tester) async {
        await pumpApp(tester);
        await _tap(tester, find.text(l10n.privacyButton));
        await shot(tester, '10_privacy');
      });

      testWidgets('code sign-in dialog', (tester) async {
        await pumpApp(
          tester,
          method: AuthMethod.deviceCode,
          client: _microsoft(),
        );
        await tester.enterText(find.byType(TextFormField), 'alex@contoso.com');
        await tester.ensureVisible(find.text(l10n.signInDeviceCode));
        await tester.tap(find.text(l10n.signInDeviceCode));
        await _pumpFor(tester);
        await shot(tester, '11_device_code_dialog');
        await tester.tap(find.text(l10n.cancel));
        await _pumpFor(tester, steps: 6);
      });

      testWidgets('automatic code sign-in for MFA accounts', (tester) async {
        await pumpApp(
          tester,
          method: AuthMethod.password,
          client: _microsoft(),
        );
        await tester.enterText(
          find.byType(TextFormField).at(0),
          'alex@contoso.com',
        );
        await tester.enterText(find.byType(TextFormField).at(1), 'secret');
        await tester.ensureVisible(find.text(l10n.signInButton));
        await tester.tap(find.text(l10n.signInButton));
        await _pumpFor(tester);
        await shot(tester, '12_mfa_fallback_dialog');
        await tester.tap(find.text(l10n.cancel));
        await _pumpFor(tester, steps: 6);
      });

      testWidgets('workspace', (tester) async {
        await pumpApp(tester);
        await openDemo(tester);
        await shot(tester, '13_workspace_home');

        _surface(tester, _phoneTall);
        await tester.pumpAndSettle();
        await shot(tester, '14_workspace_devices');

        await tester.enterText(find.byType(TextField).first, 'PF4X81');
        await tester.testTextInput.receiveAction(TextInputAction.done);
        await tester.pumpAndSettle();
        await shot(tester, '15_workspace_search');

        _surface(tester, _phone);
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.navConnection));
        await tester.pumpAndSettle();
        await shot(tester, '16_workspace_connection');
      });

      testWidgets('workspace on a desktop', (tester) async {
        await pumpApp(tester, size: _desktop);
        await openDemo(tester);
        await shot(tester, '17_workspace_desktop');
      });

      testWidgets('scan a code and configure the device', (tester) async {
        await pumpApp(tester);
        await openDemo(tester);
        // The scanner page is long; use a tall window so all of it is visible.
        _surface(tester, const Size(390, 1100));
        await tester.pumpAndSettle();
        await _tap(tester, find.text(l10n.scanDeviceCode));
        await shot(tester, '18_scanner');

        await tester.enterText(find.byType(TextField).first, 'DEMO-PF4X81');
        await tester.pumpAndSettle();
        await _tap(tester, find.text(l10n.useText));
        await shot(tester, '19_find_device_dialog');

        await tester.tap(find.text(l10n.findDeviceAction));
        await tester.pumpAndSettle();
        _surface(tester, _phoneTall);
        await tester.pumpAndSettle();
        await shot(tester, '20_device_detail');

        _surface(tester, _phone);
        await tester.pumpAndSettle();
        await tester.enterText(find.byType(TextFormField).first, 'CC-ZRH-100');
        await tester.pumpAndSettle();
        await _tap(tester, find.text(l10n.reviewSave));
        await shot(tester, '21_device_confirm');
        await tester.tap(find.text(l10n.cancel));
        await tester.pumpAndSettle();

        await _tap(tester, find.text(l10n.selectUser));
        await tester.enterText(find.byType(TextField).last, 'alex');
        await tester.tap(find.text(l10n.pickerSearch));
        await tester.pumpAndSettle();
        await shot(tester, '22_user_picker');
      });

      testWidgets('app lock', (tester) async {
        // Settings: switch the lock on (the fake check succeeds).
        await pumpApp(tester, lockOn: false);
        await tester.tap(find.byTooltip(l10n.settingsTooltip));
        await tester.pumpAndSettle();
        _surface(tester, const Size(390, 1900));
        await tester.pumpAndSettle();
        await tester.tap(
          find.widgetWithText(SwitchListTile, l10n.appLockTitle),
        );
        await tester.pumpAndSettle();
        await shot(tester, '23_settings_app_lock');
        await tester.pumpWidget(const SizedBox());

        // Cold start with the lock on: the lock screen, nothing else.
        await pumpApp(tester, lockOn: true);
        await shot(tester, '24_lock_screen');

        await tester.tap(find.text(l10n.lockResetLink));
        await tester.pumpAndSettle();
        await shot(tester, '25_lock_reset');
      });

      testWidgets('Intune app lookup', (tester) async {
        await pumpApp(tester);
        await openDemo(tester);
        _surface(tester, const Size(390, 1100));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.navApps));
        await tester.pumpAndSettle();
        await shot(tester, '26_apps_lookup');

        await tester.enterText(find.byType(TextField), 'contoso');
        await tester.testTextInput.receiveAction(TextInputAction.search);
        await tester.pumpAndSettle();
        _surface(tester, const Size(390, 1500));
        await tester.pumpAndSettle();
        await shot(tester, '27_apps_results');
      });

      testWidgets('group tag dropdown', (tester) async {
        await pumpApp(tester);
        await openDemo(tester);
        _surface(tester, _phoneTall);
        await tester.pumpAndSettle();
        await tester.tap(find.text('CC-ZRH-042'));
        await tester.pumpAndSettle();
        await tester.tap(find.byType(DropdownButtonFormField<String>));
        await tester.pumpAndSettle();
        await shot(tester, '28_group_tag_dropdown');
        await tester.tap(find.text(l10n.groupTagAddNew));
        await tester.pumpAndSettle();
        await tester.enterText(
          find.byType(TextFormField).last,
          'Pre-Provisioning',
        );
        await tester.tap(find.text(l10n.groupTagNewContinue));
        await tester.pumpAndSettle();
        await shot(tester, '29_group_tag_confirm');
      });

      testWidgets('enroll new devices', (tester) async {
        await pumpApp(tester);
        await openDemo(tester);
        _surface(tester, const Size(390, 2300));
        await tester.pumpAndSettle();
        await _tap(tester, find.text(l10n.navEnroll));
        await shot(tester, '30_enroll_guide');

        await _tap(tester, find.text(l10n.enrollScanButton));
        _surface(tester, const Size(390, 1450));
        await tester.pumpAndSettle();
        // About 25 codes, as for a long real hardware hash.
        final parts = hardwareHashParts(demoHardwareHash(), partSize: 12);
        expect(parts.length, greaterThanOrEqualTo(20));
        Future<void> paste(String text) async {
          await tester.enterText(
            find.widgetWithText(TextField, l10n.hashManualLabel),
            text,
          );
          await _tap(tester, find.text(l10n.useText));
        }

        const seen = [1, 3, 4, 7, 8, 12, 13];
        for (final i in seen) {
          await paste(parts[i]);
        }
        await shot(tester, '31_hash_scanner');
        for (var i = 0; i < parts.length; i++) {
          if (!seen.contains(i)) await paste(parts[i]);
        }
        await tester.pumpAndSettle();
        await shot(tester, '32_enroll_form');

        // Adding to the queue sends nothing yet.
        _surface(tester, const Size(390, 2300));
        await _tap(tester, find.text(l10n.enrollStart));
        await shot(tester, '33_enroll_queue_card');

        // Two more devices, then the queue page.
        for (var n = 0; n < 2; n++) {
          await _tap(tester, find.text(l10n.enrollDemoSample));
          await _tap(tester, find.text(l10n.enrollStart));
        }
        // The list was scrolled to the sample button; the queue card is at the top.
        await tester.drag(find.byType(ListView).first, const Offset(0, 3000));
        await tester.pumpAndSettle();
        await _tap(tester, find.text(l10n.enrollQueueOpen));
        _surface(tester, const Size(390, 1500));
        await tester.pumpAndSettle();
        await _tap(tester, find.textContaining('DEMO-NEW-0001 ·'));
        await shot(tester, '34_enroll_queue');

        // Starting asks first; plain taps follow because the running
        // progress indicators never settle.
        await _tap(
          tester,
          find.textContaining('${l10n.enrollQueueStartAll} ('),
        );
        await shot(tester, '35_enroll_start_confirm');
        await tester.tap(find.text(l10n.confirmDemo).first);
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 270));
        _surface(tester, const Size(390, 1900));
        await tester.pump();
        await shot(tester, '36_enroll_queue_running');
        for (var i = 0; i < 80; i++) {
          if (find.text(l10n.enrollQueueReadyTitle).evaluate().isNotEmpty) {
            break;
          }
          await tester.pump(const Duration(milliseconds: 300));
        }
        await tester.pump();
        await shot(tester, '37_enroll_queue_done');

        await tester.tap(find.byTooltip(l10n.enrollQueueRemove).first);
        await tester.pumpAndSettle();
        await shot(tester, '38_enroll_queue_remove');
        await _tap(tester, find.text(l10n.cancel));
      });

      testWidgets('recently enrolled devices', (tester) async {
        await pumpApp(tester);
        await openDemo(tester);
        _surface(tester, const Size(390, 2000));
        await tester.pumpAndSettle();
        await _tap(tester, find.text(l10n.navRecent));
        await shot(tester, '39_recent_devices');

        await _tap(tester, find.text(l10n.recentCustom));
        await tester.enterText(find.byType(TextField).last, '36');
        await _tap(tester, find.text(l10n.recentCustomApply));
        await shot(tester, '40_recent_custom');

        // Details of one device: Autopilot group tag, user and the Entra groups.
        await _tap(tester, find.text(l10n.recentPeriodHours(24)));
        await _tap(tester, find.text('CC-BRN-021'));
        _surface(tester, const Size(390, 900));
        await tester.pumpAndSettle();
        await shot(tester, '41_recent_detail');
      });
    }, skip: !enabled);
  }

  // Samples of right-to-left and non-Latin scripts for the README.
  for (final language in const ['ar', 'ja', 'hi']) {
    testWidgets('sign-in page in $language', (tester) async {
      SharedPreferences.setMockInitialValues({});
      _surface(tester, _phone);
      await tester.pumpWidget(
        CompanionApp(
          localeController: LocaleController(initial: Locale(language)),
        ),
      );
      await tester.pumpAndSettle();
      await expectGolden(
        tester,
        find.byType(MaterialApp),
        '$_out/languages/login_$language.png',
      );
    }, skip: !enabled);
  }
}
