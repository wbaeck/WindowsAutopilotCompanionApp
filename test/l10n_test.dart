// -----------------------------------------------------------------------------
// File:        test/l10n_test.dart
// Module:      Tests / Localization
// Description: Guards the multilingual UI (30 languages, three of them written
//              right to left):
//              * ARB files: identical keys and placeholders, no empty values.
//              * Every [MessageCode] has a translation in every language and
//                the English text equals the domain fallback.
//              * Language selection: device language, fallback to English,
//                manual switch via the language menu and persistence.
//              * Layout: login, workspace, device and scanner screens render
//                without overflow in every language on a phone, and the text
//                direction follows the language.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Initial version.
// | 1.1.0   | 2026-11-30 | Carecon Engineering (AI-assisted) | 30 languages,
// |         |            |                                   | right-to-left
// |         |            |                                   | check.
// -----------------------------------------------------------------------------

import 'dart:convert';
import 'dart:io';

import 'package:autopilot_companion/data/demo_repository.dart';
import 'package:autopilot_companion/data/enrollment_queue.dart';
import 'package:autopilot_companion/data/settings_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/l10n/app_localizations.dart';
import 'package:autopilot_companion/l10n/locale_controller.dart';
import 'package:autopilot_companion/l10n/localized_messages.dart';
import 'package:autopilot_companion/main.dart';
import 'package:autopilot_companion/ui/device_screen.dart';
import 'package:autopilot_companion/ui/scanner_screen.dart';
import 'package:autopilot_companion/ui/settings_screen.dart';
import 'package:autopilot_companion/ui/workspace_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/test_support.dart';

/// The 30 languages of the app: the original five, then by number of speakers.
/// Must equal [supportedLanguages] and the `lib/l10n/app_*.arb` files.
const _languages = [
  'en', 'de', 'fr', 'es', 'it', //
  'zh', 'hi', 'ar', 'bn', 'pt', 'ru', 'ur', 'id', 'ja', 'mr', //
  'te', 'tr', 'ta', 'vi', 'ko', 'fa', 'th', 'sw', 'fil', 'ms', //
  'pl', 'uk', 'nl', 'ro', 'pa',
];

/// Languages that are written right to left.
const _rtlLanguages = ['ar', 'ur', 'fa'];

/// Repository whose device list always fails with [failure].
class _FailingRepository extends DemoRepository {
  _FailingRepository(this.failure);

  final AppFailure failure;

  @override
  Future<DevicePage> devices({String serial = '', Uri? nextLink}) async =>
      throw failure;
}

Map<String, dynamic> _arb(String language) =>
    jsonDecode(
          File('lib/l10n/app_$language.arb').readAsStringSync(encoding: utf8),
        )
        as Map<String, dynamic>;

List<String> _keys(Map<String, dynamic> arb) =>
    arb.keys.where((key) => !key.startsWith('@')).toList();

List<String> _placeholders(String text) =>
    (RegExp(r'\{(\w+)\}').allMatches(text).map((m) => m.group(1)!).toList()
      ..sort());

/// Arguments that satisfy every `{n}` placeholder of [code].
List<Object?> _argsFor(MessageCode code) {
  if (code == MessageCode.graphHttp) return [403, null, 'req-1'];
  final count = RegExp(r'\{\d+\}').allMatches(code.english).length;
  return List.generate(count, (i) => 'v$i');
}

void main() {
  setUpAll(loadAppFonts);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('ARB files', () {
    final template = _arb('en');

    test('all 30 languages are supported', () {
      expect(
        AppLocalizations.supportedLocales.map((l) => l.languageCode).toSet(),
        _languages.toSet(),
      );
      expect(_languages, hasLength(30));
      expect(
        supportedLanguages.map((l) => l.locale.languageCode),
        _languages,
        reason:
            'English first (fallback), then de, fr, es, it, then by speakers',
      );
      expect(
        supportedLanguages.map((l) => l.nativeName).toSet(),
        hasLength(30),
        reason: 'every language has its own native name',
      );
    });

    for (final language in _languages.where((l) => l != 'en')) {
      test('$language has exactly the keys of the English template', () {
        final translation = _arb(language);
        expect(translation['@@locale'], language);
        expect(_keys(translation), _keys(template));
      });

      test('$language keeps all placeholders of the template', () {
        final translation = _arb(language);
        for (final key in _keys(template).where((k) => k != '@@locale')) {
          expect(
            _placeholders(translation[key] as String),
            _placeholders(template[key] as String),
            reason: 'placeholders of "$key"',
          );
        }
      });
    }

    for (final language in _languages) {
      test('$language has no empty values and no straight apostrophes', () {
        final arb = _arb(language);
        for (final key in _keys(arb).where((k) => k != '@@locale')) {
          final value = arb[key] as String;
          expect(value.trim(), isNotEmpty, reason: key);
          expect(value, isNot(contains("'")), reason: key);
        }
      });
    }
  });

  group('MessageCode translations', () {
    for (final language in _languages) {
      final l10n = lookupAppLocalizations(Locale(language));
      test('$language translates every message code', () {
        for (final code in MessageCode.values) {
          final text = l10n.message(code, _argsFor(code));
          expect(text.trim(), isNotEmpty, reason: '${code.name} ($language)');
          expect(
            text,
            isNot(contains('{')),
            reason: '${code.name} ($language)',
          );
        }
      });
    }

    test('English equals the domain fallback text', () {
      final en = lookupAppLocalizations(const Locale('en'));
      for (final code in MessageCode.values) {
        final args = _argsFor(code);
        expect(
          en.message(code, args),
          AppFailure.of(code, args).message,
          reason: code.name,
        );
      }
    });

    test('Graph HTTP failures keep status, detail and request ID', () {
      final de = lookupAppLocalizations(const Locale('de'));
      final text = de.failure(
        AppFailure.of(MessageCode.graphHttp, [429, '30', 'req-9']),
      );
      expect(text, contains('HTTP 429'));
      expect(text, contains('30'));
      expect(text, contains('req-9'));
      expect(text, isNot(contains('throttling')));
    });

    test('failures without a code fall back to their message', () {
      final fr = lookupAppLocalizations(const Locale('fr'));
      expect(fr.failure(const AppFailure('Boom')), 'Boom');
    });

    test('issue() maps null to null', () {
      final it = lookupAppLocalizations(const Locale('it'));
      expect(it.issue(null), isNull);
      expect(it.issue(MessageCode.guidInvalid), it.msgGuidInvalid);
    });
  });

  group('LocaleController', () {
    test('starts with the device language', () {
      expect(LocaleController().locale, isNull);
    });

    test('select stores and load restores the language code', () async {
      final controller = LocaleController();
      await controller.select(const Locale('fr'));
      expect(controller.locale, const Locale('fr'));
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(localePreferenceKey), 'fr');

      final restored = LocaleController();
      await restored.load();
      expect(restored.locale, const Locale('fr'));
    });

    test('selecting null returns to the device language', () async {
      final controller = LocaleController();
      await controller.select(const Locale('es'));
      await controller.select(null);
      final prefs = await SharedPreferences.getInstance();
      expect(controller.locale, isNull);
      expect(prefs.containsKey(localePreferenceKey), isFalse);
    });

    test('unknown stored codes are ignored', () async {
      SharedPreferences.setMockInitialValues({localePreferenceKey: 'xx'});
      final controller = LocaleController();
      await controller.load();
      expect(controller.locale, isNull);
    });

    test('notifies listeners only when the language changes', () async {
      final controller = LocaleController();
      var calls = 0;
      controller.addListener(() => calls++);
      await controller.select(const Locale('de'));
      await controller.select(const Locale('de'));
      expect(calls, 1);
    });
  });

  group('language selection in the app', () {
    testWidgets('follows the device language', (tester) async {
      setSurface(tester, const Size(390, 844));
      tester.platformDispatcher.localesTestValue = const [Locale('fr', 'CH')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await tester.pumpWidget(const CompanionApp());
      await tester.pumpAndSettle();
      expect(
        find.text(lookupAppLocalizations(const Locale('fr')).signInButton),
        findsOneWidget,
      );
    });

    testWidgets('falls back to English for untranslated device languages', (
      tester,
    ) async {
      setSurface(tester, const Size(390, 844));
      tester.platformDispatcher.localesTestValue = const [Locale('sv', 'SE')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      await tester.pumpWidget(const CompanionApp());
      await tester.pumpAndSettle();
      expect(find.text('Sign in with Microsoft'), findsOneWidget);
    });

    testWidgets('the language menu switches and persists the language', (
      tester,
    ) async {
      setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(const CompanionApp());
      await tester.pumpAndSettle();

      for (final language in supportedLanguages) {
        await tester.tap(find.byType(PopupMenuButton<String>));
        await tester.pumpAndSettle();
        // 30 entries do not fit on a phone: the menu scrolls.
        await tester.ensureVisible(find.text(language.nativeName));
        await tester.pumpAndSettle();
        await tester.tap(find.text(language.nativeName));
        await tester.pumpAndSettle();
        final l10n = lookupAppLocalizations(language.locale);
        expect(find.text(l10n.signInButton), findsOneWidget);
        expect(find.byTooltip(l10n.languageTooltip), findsOneWidget);
        expect(tester.takeException(), isNull);
      }

      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(localePreferenceKey), 'pa');
    });

    testWidgets('right-to-left languages mirror the layout', (tester) async {
      for (final language in _languages) {
        setSurface(tester, const Size(390, 844));
        await tester.pumpWidget(
          CompanionApp(
            // A new key rebuilds the app state, which owns the controller.
            key: ValueKey(language),
            localeController: LocaleController(initial: Locale(language)),
          ),
        );
        await tester.pumpAndSettle();
        final direction = Directionality.of(
          tester.element(find.byType(Scaffold).first),
        );
        expect(
          direction,
          _rtlLanguages.contains(language)
              ? TextDirection.rtl
              : TextDirection.ltr,
          reason: language,
        );
        expect(tester.takeException(), isNull, reason: language);
      }
    });

    testWidgets('the system default entry restores the device language', (
      tester,
    ) async {
      setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(
        CompanionApp(
          localeController: LocaleController(initial: const Locale('de')),
        ),
      );
      await tester.pumpAndSettle();
      final de = lookupAppLocalizations(const Locale('de'));
      expect(find.text(de.signInButton), findsOneWidget);

      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(de.languageSystem));
      await tester.pumpAndSettle();
      await tester.tap(find.text(de.languageSystem));
      await tester.pumpAndSettle();
      expect(find.text('Sign in with Microsoft'), findsOneWidget);
    });

    testWidgets('a saved language is applied at start', (tester) async {
      SharedPreferences.setMockInitialValues({localePreferenceKey: 'es'});
      setSurface(tester, const Size(390, 844));
      await tester.pumpWidget(const CompanionApp());
      await tester.pumpAndSettle();
      expect(
        find.text(lookupAppLocalizations(const Locale('es')).signInButton),
        findsOneWidget,
      );
    });

    testWidgets('stored errors are translated when the language changes', (
      tester,
    ) async {
      // Tall surface so the error banner is built inside the lazy list.
      setSurface(tester, const Size(390, 2400));
      final failure = AppFailure.of(MessageCode.graphHttp, [
        403,
        null,
        'req-1',
      ]);
      Widget app(Locale locale) => hostFor(
        WorkspaceScreen(
          repository: _FailingRepository(failure),
          tenant: tenantA,
          user: 'Demo',
          demo: false,
        ),
        locale: locale,
      );

      await tester.pumpWidget(app(const Locale('en')));
      await tester.pumpAndSettle();
      final en = lookupAppLocalizations(const Locale('en'));
      expect(find.text(en.failure(failure)), findsOneWidget);

      await tester.pumpWidget(app(const Locale('de')));
      await tester.pumpAndSettle();
      final de = lookupAppLocalizations(const Locale('de'));
      expect(find.text(de.failure(failure)), findsOneWidget);
      expect(de.failure(failure), isNot(en.failure(failure)));
    });
  });

  group('layout in every language (phone)', () {
    for (final language in _languages) {
      final locale = Locale(language);
      final l10n = lookupAppLocalizations(locale);

      testWidgets('$language: login screen', (tester) async {
        setSurface(tester, const Size(390, 844));
        await tester.pumpWidget(
          CompanionApp(localeController: LocaleController(initial: locale)),
        );
        await tester.pumpAndSettle();
        expect(find.text(l10n.exploreDemo), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('$language: workspace and scanner', (tester) async {
        setSurface(tester, const Size(390, 844));
        await tester.pumpWidget(
          hostFor(
            WorkspaceScreen(
              repository: DemoRepository(),
              tenant: tenantA,
              user: 'Demo',
              demo: true,
            ),
            locale: locale,
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text(l10n.scanDeviceCode), findsOneWidget);
        expect(tester.takeException(), isNull);

        await tester.pumpWidget(hostFor(const ScannerScreen(), locale: locale));
        await tester.pumpAndSettle();
        expect(find.text(l10n.startCamera), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('$language: device screen', (tester) async {
        setSurface(tester, const Size(390, 844));
        final repo = DemoRepository();
        final device = await repo.device(
          '22222222-2222-4222-8222-222222222222',
        );
        await tester.pumpWidget(
          hostFor(
            DeviceScreen(repository: repo, initial: device, demo: true),
            locale: locale,
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text(l10n.configureDevice), findsOneWidget);
        expect(find.text(l10n.reviewSave), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('$language: settings screen', (tester) async {
        // Four methods make the page taller than a phone; the list is lazy.
        setSurface(tester, const Size(390, 1900));
        await tester.pumpWidget(
          hostFor(
            SettingsScreen(
              settings: SettingsRepository(secrets: MemorySecretStore()),
            ),
            locale: locale,
          ),
        );
        await tester.pumpAndSettle();
        expect(find.text(l10n.settingsTitle), findsOneWidget);
        expect(find.text(l10n.authInteractiveTitle), findsOneWidget);
        expect(find.text(l10n.saveCredentialsTitle), findsOneWidget);
        expect(tester.takeException(), isNull);
      });

      testWidgets('$language: enroll tab, scanner, queue and recent tab', (
        tester,
      ) async {
        setSurface(tester, const Size(360, 2800));
        final repo = DemoRepository();
        final queue = EnrollmentQueue(
          repo,
          pollInterval: const Duration(milliseconds: 300),
        );
        await tester.pumpWidget(
          hostFor(
            WorkspaceScreen(
              repository: repo,
              tenant: tenantA,
              user: 'Demo',
              demo: true,
              queue: queue,
            ),
            locale: locale,
          ),
        );
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.navEnroll));
        await tester.pumpAndSettle();
        expect(find.text(l10n.enrollScanButton), findsWidgets);
        expect(find.text(l10n.enrollStep1Title), findsOneWidget);
        expect(tester.takeException(), isNull);

        // The scanner in hardware hash mode.
        await tester.tap(find.text(l10n.enrollScanButton).first);
        await tester.pumpAndSettle();
        expect(find.text(l10n.hashWaitingFirst), findsOneWidget);
        expect(tester.takeException(), isNull);
        Navigator.of(tester.element(find.byType(ScannerScreen))).pop();
        await tester.pumpAndSettle();

        // The settings page of a sample device and "add to queue".
        await tester.tap(find.text(l10n.enrollDemoSample));
        await tester.pumpAndSettle();
        expect(find.text(l10n.enrollStart), findsOneWidget);
        expect(find.text('Peter Parker'), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.text(l10n.enrollStart));
        await tester.pumpAndSettle();
        expect(queue.items, hasLength(1));
        expect(find.text(l10n.enrollQueueTitle), findsOneWidget);
        expect(tester.takeException(), isNull);

        // The queue page, the start dialog and the finished queue.
        await tester.tap(find.text(l10n.enrollQueueOpen));
        await tester.pumpAndSettle();
        await tester.tap(find.text('${l10n.enrollQueueStartAll} (1)'));
        await tester.pumpAndSettle();
        expect(find.text(l10n.enrollConfirmTitle), findsOneWidget);
        expect(tester.takeException(), isNull);
        await tester.tap(find.text(l10n.confirmDemo));
        await tester.pump();
        for (var i = 0; i < 80 && !queue.allDone; i++) {
          await tester.pump(const Duration(milliseconds: 300));
        }
        await tester.pump();
        expect(find.text(l10n.enrollQueueReadyTitle), findsOneWidget);
        expect(tester.takeException(), isNull);

        // The recently enrolled devices.
        tester
            .state<NavigatorState>(find.byType(Navigator).first)
            .popUntil((route) => route.isFirst);
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.navRecent));
        await tester.pumpAndSettle();
        expect(find.text(l10n.recentTitle), findsOneWidget);
        expect(find.text(l10n.recentComplianceOk), findsWidgets);
        expect(tester.takeException(), isNull);

        // The details of a device.
        await tester.tap(find.text('CC-BRN-021'));
        await tester.pumpAndSettle();
        expect(find.text(l10n.recentDetailsTitle), findsOneWidget);
        expect(find.text('Bern_DE'), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
      for (final method in AuthMethod.values) {
        testWidgets('$language: login with ${method.name}', (tester) async {
          SharedPreferences.setMockInitialValues({
            SettingsRepository.methodKey: method.name,
          });
          setSurface(tester, const Size(390, 844));
          await tester.pumpWidget(
            CompanionApp(
              localeController: LocaleController(initial: locale),
              settings: SettingsRepository(secrets: MemorySecretStore()),
            ),
          );
          await tester.pumpAndSettle();
          final short = switch (method) {
            AuthMethod.interactive => l10n.authInteractiveShort,
            AuthMethod.deviceCode => l10n.authDeviceCodeShort,
            AuthMethod.password => l10n.authPasswordShort,
            AuthMethod.enterpriseApp => l10n.authEnterpriseShort,
          };
          expect(find.text(l10n.authMethodLabel(short)), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }
  });
}
