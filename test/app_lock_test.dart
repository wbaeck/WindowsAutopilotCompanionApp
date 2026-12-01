// -----------------------------------------------------------------------------
// File:        test/app_lock_test.dart
// Module:      Tests / App lock (biometric access protection)
// Description: Verifies the optional app lock end to end:
//              * [LocalAuthAuthenticator.outcomeOf] error mapping.
//              * Lock settings in [SettingsRepository] incl. [resetAll].
//              * [AppLockController]: enabling/disabling needs a successful
//                check, unlock results, lock timeout, privacy cover,
//                [AppLockController.keepUnlocked] and the grace window.
//              * [CompanionApp] with the lock: cold start, retry, background
//                cover, reset recovery and the settings switch.
//              * The lock screen in all five languages on a small phone.
//              All platform access is replaced by [FakeAuthenticator].
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-11-30 | Wolfgang Bäck                     | Initial version.
// -----------------------------------------------------------------------------

import 'package:autopilot_companion/data/app_lock_controller.dart';
import 'package:autopilot_companion/data/biometric_service.dart';
import 'package:autopilot_companion/data/settings_repository.dart';
import 'package:autopilot_companion/domain/models.dart';
import 'package:autopilot_companion/l10n/app_localizations.dart';
import 'package:autopilot_companion/main.dart';
import 'package:autopilot_companion/ui/app_lock_gate.dart';
import 'package:autopilot_companion/ui/login_screen.dart';
import 'package:autopilot_companion/ui/settings_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:local_auth/local_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/test_support.dart';

void main() {
  // The binding only accepts valid transitions (resumed > inactive > hidden).
  void goBackground(WidgetTester tester) {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
  }

  void comeBack(WidgetTester tester) {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
  }

  late MemorySecretStore secrets;
  late SettingsRepository settings;
  late FakeAuthenticator authenticator;
  late DateTime now;

  AppLockController newController({bool cover = false}) => AppLockController(
    settings: settings,
    authenticator: authenticator,
    clock: () => now,
    coverWhenInactive: cover,
  );

  setUpAll(loadAppFonts);
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    secrets = MemorySecretStore();
    settings = SettingsRepository(secrets: secrets);
    authenticator = FakeAuthenticator();
    now = DateTime(2026, 11, 30, 12);
  });

  group('LocalAuthAuthenticator.outcomeOf', () {
    test('maps cancellations, lockouts and missing setup', () {
      BiometricOutcome of(LocalAuthExceptionCode code) =>
          LocalAuthAuthenticator.outcomeOf(code);
      expect(
        of(LocalAuthExceptionCode.userCanceled),
        BiometricOutcome.cancelled,
      );
      expect(
        of(LocalAuthExceptionCode.systemCanceled),
        BiometricOutcome.cancelled,
      );
      expect(of(LocalAuthExceptionCode.timeout), BiometricOutcome.cancelled);
      expect(
        of(LocalAuthExceptionCode.temporaryLockout),
        BiometricOutcome.lockedOut,
      );
      expect(
        of(LocalAuthExceptionCode.biometricLockout),
        BiometricOutcome.lockedOut,
      );
      expect(
        of(LocalAuthExceptionCode.noCredentialsSet),
        BiometricOutcome.unavailable,
      );
      expect(
        of(LocalAuthExceptionCode.noBiometricHardware),
        BiometricOutcome.unavailable,
      );
    });
  });

  group('lock settings', () {
    test('are off by default with a one minute timeout', () async {
      expect(await settings.loadAppLock(), isFalse);
      expect(await settings.loadLockTimeout(), AppLockTimeout.oneMinute);
    });

    test('are stored and restored', () async {
      await settings.saveAppLock(true);
      await settings.saveLockTimeout(AppLockTimeout.fifteenMinutes);
      expect(await settings.loadAppLock(), isTrue);
      expect(await settings.loadLockTimeout(), AppLockTimeout.fifteenMinutes);
    });

    test('unknown stored timeout falls back to one minute', () {
      expect(AppLockTimeout.fromName('weekly'), AppLockTimeout.oneMinute);
      expect(AppLockTimeout.fromName(null), AppLockTimeout.oneMinute);
      expect(AppLockTimeout.immediately.duration, Duration.zero);
    });

    test('resetAll wipes secrets, IDs and lock but keeps the method', () async {
      SharedPreferences.setMockInitialValues({
        tenantIdKey: tenantA,
        clientIdKey: clientId,
        SettingsRepository.appLockKey: true,
        SettingsRepository.rememberKey: true,
        SettingsRepository.methodKey: AuthMethod.password.name,
      });
      await settings.saveCredentials(
        const SavedCredentials(username: 'a@b.com', password: 'x'),
      );
      await settings.resetAll();
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(tenantIdKey), isNull);
      expect(prefs.getString(clientIdKey), isNull);
      expect(await settings.loadAppLock(), isFalse);
      expect(await settings.loadRemember(), isFalse);
      expect(await settings.hasSavedCredentials(), isFalse);
      expect(await settings.loadMethod(), AuthMethod.password);
    });
  });

  group('AppLockController', () {
    test('starts unlocked when the lock is off', () async {
      final lock = newController();
      await lock.load();
      expect(lock.loaded, isTrue);
      expect(lock.enabled, isFalse);
      expect(lock.locked, isFalse);
    });

    test('starts locked when the lock is on', () async {
      await settings.saveAppLock(true);
      await settings.saveLockTimeout(AppLockTimeout.fiveMinutes);
      final lock = newController();
      await lock.load();
      expect(lock.enabled, isTrue);
      expect(lock.locked, isTrue);
      expect(lock.everUnlocked, isFalse);
      expect(lock.timeout, AppLockTimeout.fiveMinutes);
    });

    group('enable', () {
      test('turns the lock on after a successful check', () async {
        final lock = newController();
        await lock.load();
        expect(await lock.enable('why'), isTrue);
        expect(lock.enabled, isTrue);
        expect(lock.locked, isFalse);
        expect(await settings.loadAppLock(), isTrue);
        expect(authenticator.reasons, ['why']);
      });

      test('refuses a device without any local authentication', () async {
        authenticator.deviceStatus = BiometricStatus.unsupported;
        final lock = newController();
        await lock.load();
        await expectLater(
          lock.enable('why'),
          throwsA(
            isA<AppFailure>().having(
              (e) => e.code,
              'code',
              MessageCode.biometricUnsupported,
            ),
          ),
        );
        expect(lock.enabled, isFalse);
        expect(authenticator.reasons, isEmpty);
      });

      test('refuses a device with nothing enrolled', () async {
        authenticator.deviceStatus = BiometricStatus.notEnrolled;
        final lock = newController();
        await lock.load();
        await expectLater(
          lock.enable('why'),
          throwsA(
            isA<AppFailure>().having(
              (e) => e.code,
              'code',
              MessageCode.biometricNotEnrolled,
            ),
          ),
        );
      });

      test('a cancelled prompt leaves the lock off without an error', () async {
        authenticator.fallback = BiometricOutcome.cancelled;
        final lock = newController();
        await lock.load();
        expect(await lock.enable('why'), isFalse);
        expect(lock.enabled, isFalse);
        expect(await settings.loadAppLock(), isFalse);
      });

      test('failed and locked out checks raise a message', () async {
        authenticator.outcomes.addAll([
          BiometricOutcome.failed,
          BiometricOutcome.lockedOut,
        ]);
        final lock = newController();
        await lock.load();
        await expectLater(
          lock.enable('why'),
          throwsA(
            isA<AppFailure>().having(
              (e) => e.code,
              'code',
              MessageCode.biometricFailed,
            ),
          ),
        );
        await expectLater(
          lock.enable('why'),
          throwsA(
            isA<AppFailure>().having(
              (e) => e.code,
              'code',
              MessageCode.biometricLockedOut,
            ),
          ),
        );
        expect(lock.enabled, isFalse);
        expect(lock.authenticating, isFalse);
      });
    });

    group('disable', () {
      setUp(() => settings.saveAppLock(true));

      test('needs a successful check', () async {
        final lock = newController();
        await lock.load();
        await lock.unlock('u');
        authenticator.outcomes.add(BiometricOutcome.failed);
        await expectLater(lock.disable('why'), throwsA(isA<AppFailure>()));
        expect(lock.enabled, isTrue);
        expect(await settings.loadAppLock(), isTrue);

        expect(await lock.disable('why'), isTrue);
        expect(lock.enabled, isFalse);
        expect(await settings.loadAppLock(), isFalse);
      });

      test('a cancelled prompt keeps the lock on', () async {
        final lock = newController();
        await lock.load();
        await lock.unlock('u');
        authenticator.outcomes.add(BiometricOutcome.cancelled);
        expect(await lock.disable('why'), isFalse);
        expect(lock.enabled, isTrue);
      });
    });

    group('unlock', () {
      setUp(() => settings.saveAppLock(true));

      test('opens the app after a successful check', () async {
        final lock = newController();
        await lock.load();
        await lock.unlock('reason');
        expect(lock.locked, isFalse);
        expect(lock.everUnlocked, isTrue);
        expect(lock.error, isNull);
        expect(authenticator.reasons, ['reason']);
      });

      test('stays locked and reports a failed check', () async {
        authenticator.outcomes.add(BiometricOutcome.failed);
        final lock = newController();
        await lock.load();
        await lock.unlock('reason');
        expect(lock.locked, isTrue);
        expect(lock.error?.code, MessageCode.biometricFailed);
        // The next attempt starts clean and succeeds.
        await lock.unlock('reason');
        expect(lock.locked, isFalse);
        expect(lock.error, isNull);
      });

      test('a cancelled prompt is not an error', () async {
        authenticator.outcomes.add(BiometricOutcome.cancelled);
        final lock = newController();
        await lock.load();
        await lock.unlock('reason');
        expect(lock.locked, isTrue);
        expect(lock.error, isNull);
      });

      test('a lockout and a missing set-up are reported', () async {
        authenticator.outcomes.addAll([
          BiometricOutcome.lockedOut,
          BiometricOutcome.unavailable,
        ]);
        final lock = newController();
        await lock.load();
        await lock.unlock('reason');
        expect(lock.error?.code, MessageCode.biometricLockedOut);
        await lock.unlock('reason');
        expect(lock.error?.code, MessageCode.biometricNotEnrolled);
      });

      test('does nothing when the app is not locked', () async {
        final lock = newController();
        await lock.load();
        await lock.unlock('reason');
        await lock.unlock('again');
        expect(authenticator.reasons, ['reason']);
      });
    });

    group('lifecycle', () {
      Future<AppLockController> unlocked({
        AppLockTimeout timeout = AppLockTimeout.oneMinute,
        bool cover = false,
      }) async {
        await settings.saveAppLock(true);
        await settings.saveLockTimeout(timeout);
        final lock = newController(cover: cover);
        await lock.load();
        await lock.unlock('u');
        // Leave the grace window of the unlock prompt.
        now = now.add(const Duration(seconds: 5));
        return lock;
      }

      test('stays open when back before the timeout', () async {
        final lock = await unlocked();
        lock.onLifecycleChanged(AppLifecycleState.hidden);
        now = now.add(const Duration(seconds: 30));
        lock.onLifecycleChanged(AppLifecycleState.resumed);
        expect(lock.locked, isFalse);
      });

      test('locks when back after the timeout', () async {
        final lock = await unlocked();
        lock.onLifecycleChanged(AppLifecycleState.paused);
        now = now.add(const Duration(seconds: 61));
        lock.onLifecycleChanged(AppLifecycleState.resumed);
        expect(lock.locked, isTrue);
      });

      test('"immediately" locks on every return', () async {
        final lock = await unlocked(timeout: AppLockTimeout.immediately);
        lock.onLifecycleChanged(AppLifecycleState.hidden);
        lock.onLifecycleChanged(AppLifecycleState.resumed);
        expect(lock.locked, isTrue);
      });

      test('a short inactive phase never locks', () async {
        final lock = await unlocked(timeout: AppLockTimeout.immediately);
        lock.onLifecycleChanged(AppLifecycleState.inactive);
        lock.onLifecycleChanged(AppLifecycleState.resumed);
        expect(lock.locked, isFalse);
      });

      test('the privacy cover follows the foreground state', () async {
        final lock = await unlocked(cover: true);
        lock.onLifecycleChanged(AppLifecycleState.inactive);
        expect(lock.covered, isTrue);
        lock.onLifecycleChanged(AppLifecycleState.resumed);
        expect(lock.covered, isFalse);
        expect(lock.locked, isFalse);
      });

      test('no cover on platforms that do not use it', () async {
        final lock = await unlocked();
        lock.onLifecycleChanged(AppLifecycleState.inactive);
        expect(lock.covered, isFalse);
      });

      test('keepUnlocked suppresses the lock', () async {
        final lock = await unlocked(timeout: AppLockTimeout.immediately);
        await lock.keepUnlocked(() async {
          lock.onLifecycleChanged(AppLifecycleState.hidden);
          now = now.add(const Duration(minutes: 10));
          lock.onLifecycleChanged(AppLifecycleState.resumed);
        });
        expect(lock.locked, isFalse);
      });

      test('keepUnlocked returns the value and rethrows errors', () async {
        final lock = await unlocked();
        expect(await lock.keepUnlocked(() async => 42), 42);
        await expectLater(
          lock.keepUnlocked<void>(() async => throw StateError('x')),
          throwsStateError,
        );
        // The suspension ended even though the action failed.
        now = now.add(const Duration(seconds: 5));
        lock.onLifecycleChanged(AppLifecycleState.hidden);
        now = now.add(const Duration(minutes: 5));
        lock.onLifecycleChanged(AppLifecycleState.resumed);
        expect(lock.locked, isTrue);
      });

      test('late events of a system prompt are ignored', () async {
        await settings.saveAppLock(true);
        await settings.saveLockTimeout(AppLockTimeout.immediately);
        final lock = newController();
        await lock.load();
        await lock.unlock('u');
        // The prompt reports "hidden/resumed" right after it closed.
        lock.onLifecycleChanged(AppLifecycleState.hidden);
        lock.onLifecycleChanged(AppLifecycleState.resumed);
        expect(lock.locked, isFalse);
      });

      test('has no effect while the lock is off', () async {
        final lock = newController(cover: true);
        await lock.load();
        lock.onLifecycleChanged(AppLifecycleState.hidden);
        now = now.add(const Duration(hours: 1));
        lock.onLifecycleChanged(AppLifecycleState.resumed);
        expect(lock.locked, isFalse);
        expect(lock.covered, isFalse);
      });

      test('lockNow locks only an enabled lock', () async {
        final off = newController();
        await off.load();
        off.lockNow();
        expect(off.locked, isFalse);

        final on = await unlocked();
        on.lockNow();
        expect(on.locked, isTrue);
      });
    });

    test('setTimeout is stored', () async {
      final lock = newController();
      await lock.load();
      await lock.setTimeout(AppLockTimeout.fifteenMinutes);
      expect(lock.timeout, AppLockTimeout.fifteenMinutes);
      expect(await settings.loadLockTimeout(), AppLockTimeout.fifteenMinutes);
    });

    test('resetApp unlocks and forgets everything', () async {
      await settings.saveAppLock(true);
      await settings.setRemember(true);
      await settings.saveCredentials(const SavedCredentials(username: 'u@x.y'));
      final lock = newController();
      await lock.load();
      expect(lock.locked, isTrue);
      await lock.resetApp();
      expect(lock.locked, isFalse);
      expect(lock.enabled, isFalse);
      expect(lock.everUnlocked, isTrue);
      expect(await settings.hasSavedCredentials(), isFalse);
      expect(await settings.loadAppLock(), isFalse);
    });

    test('ignores notifications after dispose', () async {
      final lock = newController();
      lock.dispose();
      await lock.load();
      expect(lock.loaded, isTrue);
    });
  });

  group('app with lock', () {
    final unlockButton = find.widgetWithText(FilledButton, 'Unlock');

    Future<AppLockController> pumpApp(
      WidgetTester tester, {
      bool cover = false,
    }) async {
      setSurface(tester, const Size(390, 1900));
      final lock = newController(cover: cover);
      await tester.pumpWidget(CompanionApp(settings: settings, appLock: lock));
      await tester.pumpAndSettle();
      return lock;
    }

    testWidgets('without the lock the sign-in page opens directly', (
      tester,
    ) async {
      await pumpApp(tester);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(LockScreen), findsNothing);
      expect(authenticator.reasons, isEmpty);
    });

    testWidgets('cold start prompts once and opens after success', (
      tester,
    ) async {
      await settings.saveAppLock(true);
      authenticator.outcomes.add(BiometricOutcome.cancelled);
      await pumpApp(tester);
      // Locked: nothing of the app is built, only the lock screen.
      expect(find.byType(LockScreen), findsOneWidget);
      expect(find.byType(LoginScreen), findsNothing);
      expect(find.text('The app is locked'), findsOneWidget);
      expect(authenticator.reasons, ['Unlock Autopilot Companion App']);

      await tester.tap(unlockButton);
      await tester.pumpAndSettle();
      expect(find.byType(LockScreen), findsNothing);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(authenticator.reasons, hasLength(2));
    });

    testWidgets('a failed check shows the message and can be retried', (
      tester,
    ) async {
      await settings.saveAppLock(true);
      authenticator.outcomes.add(BiometricOutcome.failed);
      await pumpApp(tester);
      expect(
        find.text('The identity could not be verified. Please try again.'),
        findsOneWidget,
      );
      expect(find.byType(LoginScreen), findsNothing);

      await tester.tap(unlockButton);
      await tester.pumpAndSettle();
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('going to the background covers and then locks the app', (
      tester,
    ) async {
      await settings.saveAppLock(true);
      final lock = await pumpApp(tester, cover: true);
      expect(find.byType(LoginScreen), findsOneWidget);
      now = now.add(const Duration(seconds: 5));

      goBackground(tester);
      await tester.pump();
      expect(find.byType(PrivacyCover), findsOneWidget);
      expect(lock.covered, isTrue);

      now = now.add(const Duration(minutes: 2));
      authenticator.outcomes.add(BiometricOutcome.cancelled);
      comeBack(tester);
      await tester.pumpAndSettle();
      expect(find.byType(LockScreen), findsOneWidget);
      expect(find.byType(PrivacyCover), findsNothing);

      await tester.tap(unlockButton);
      await tester.pumpAndSettle();
      expect(find.byType(LockScreen), findsNothing);
      // The page is the same one as before: it was kept alive underneath.
      expect(find.byType(LoginScreen), findsOneWidget);
    });

    testWidgets('a quick return only removes the cover', (tester) async {
      await settings.saveAppLock(true);
      await pumpApp(tester, cover: true);
      now = now.add(const Duration(seconds: 5));
      goBackground(tester);
      await tester.pump();
      now = now.add(const Duration(seconds: 10));
      comeBack(tester);
      await tester.pumpAndSettle();
      expect(find.byType(PrivacyCover), findsNothing);
      expect(find.byType(LockScreen), findsNothing);
    });

    testWidgets('the reset link needs a confirmation and deletes the data', (
      tester,
    ) async {
      await settings.saveAppLock(true);
      await settings.setRemember(true);
      await settings.saveCredentials(
        const SavedCredentials(username: 'user@contoso.com'),
      );
      authenticator.fallback = BiometricOutcome.failed;
      await pumpApp(tester);
      expect(find.byType(LoginScreen), findsNothing);

      await tester.tap(find.text('Can’t unlock? Reset the app'));
      await tester.pumpAndSettle();
      expect(find.text('Reset the app?'), findsOneWidget);
      // Cancelling changes nothing.
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(await settings.hasSavedCredentials(), isTrue);

      await tester.tap(find.text('Can’t unlock? Reset the app'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Delete data and reset'));
      await tester.pumpAndSettle();
      expect(find.byType(LockScreen), findsNothing);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(await settings.hasSavedCredentials(), isFalse);
      expect(await settings.loadAppLock(), isFalse);
    });

    group('settings', () {
      Future<void> openSettings(WidgetTester tester) async {
        await tester.tap(find.byTooltip('Settings'));
        await tester.pumpAndSettle();
      }

      testWidgets('the switch turns the lock on and off with a check', (
        tester,
      ) async {
        await pumpApp(tester);
        await openSettings(tester);
        expect(find.text('App protection'), findsOneWidget);
        final toggle = find.widgetWithText(
          SwitchListTile,
          'Unlock with biometrics',
        );
        await tester.scrollUntilVisible(
          toggle,
          200,
          scrollable: find.byType(Scrollable).first,
        );

        await tester.tap(toggle);
        await tester.pumpAndSettle();
        expect(await settings.loadAppLock(), isTrue);
        expect(find.text('The app lock is on.'), findsOneWidget);
        expect(authenticator.reasons.last, contains('turn on'));

        await tester.tap(toggle);
        await tester.pumpAndSettle();
        expect(await settings.loadAppLock(), isFalse);
        expect(find.text('The app lock is off.'), findsOneWidget);
        expect(authenticator.reasons.last, contains('turn off'));
      });

      testWidgets('a device without screen lock cannot enable it', (
        tester,
      ) async {
        authenticator.deviceStatus = BiometricStatus.notEnrolled;
        await pumpApp(tester);
        await openSettings(tester);
        final toggle = find.widgetWithText(
          SwitchListTile,
          'Unlock with biometrics',
        );
        await tester.scrollUntilVisible(
          toggle,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        await tester.tap(toggle);
        await tester.pumpAndSettle();
        expect(await settings.loadAppLock(), isFalse);
        expect(
          find.textContaining('No fingerprint, face or screen lock'),
          findsOneWidget,
        );
      });

      testWidgets('the timeout can only be changed while the lock is on', (
        tester,
      ) async {
        await pumpApp(tester);
        await openSettings(tester);
        final dropdown = find.byType(DropdownButton<AppLockTimeout>);
        await tester.scrollUntilVisible(
          dropdown,
          200,
          scrollable: find.byType(Scrollable).first,
        );
        expect(
          tester.widget<DropdownButton<AppLockTimeout>>(dropdown).onChanged,
          isNull,
        );

        await tester.tap(
          find.widgetWithText(SwitchListTile, 'Unlock with biometrics'),
        );
        await tester.pumpAndSettle();
        await tester.tap(dropdown);
        await tester.pumpAndSettle();
        await tester.tap(find.text('After 15 minutes').last);
        await tester.pumpAndSettle();
        expect(await settings.loadLockTimeout(), AppLockTimeout.fifteenMinutes);
      });

      testWidgets('saved credentials without the lock show a hint', (
        tester,
      ) async {
        await pumpApp(tester);
        await openSettings(tester);
        const hint = 'Tip: turn on the app lock';
        expect(find.textContaining(hint), findsNothing);
        await tester.tap(
          find.widgetWithText(
            SwitchListTile,
            'Save credentials on this device',
          ),
        );
        await tester.pumpAndSettle();
        expect(find.textContaining(hint), findsOneWidget);
      });
    });
  });

  group('settings layout', () {
    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets(
        'app protection fits a small phone in ${locale.languageCode}',
        (tester) async {
          setSurface(tester, const Size(320, 3000));
          final lock = newController();
          await lock.load();
          await lock.enable('r');
          await tester.pumpWidget(
            AppLockScope(
              controller: lock,
              child: hostFor(
                SettingsScreen(settings: settings),
                locale: locale,
              ),
            ),
          );
          await tester.pumpAndSettle();
          final l10n = await AppLocalizations.delegate.load(locale);
          expect(find.text(l10n.appProtectionSectionTitle), findsOneWidget);
          // The title must not be squeezed into a narrow column.
          final title = find.text(l10n.appLockTimeoutTitle);
          expect(tester.getSize(title).width, greaterThan(80));
          // Long translations may use two lines.
          expect(tester.getSize(title).height, lessThan(64));
          expect(tester.takeException(), isNull);
        },
      );
    }
  });

  group('lock screen layout', () {
    for (final locale in AppLocalizations.supportedLocales) {
      testWidgets('fits a small phone in ${locale.languageCode}', (
        tester,
      ) async {
        setSurface(tester, const Size(320, 480));
        await settings.saveAppLock(true);
        authenticator.fallback = BiometricOutcome.failed;
        final lock = newController();
        await lock.load();
        await tester.pumpWidget(
          hostFor(LockScreen(controller: lock), locale: locale),
        );
        await tester.pumpAndSettle();
        final l10n = await AppLocalizations.delegate.load(locale);
        expect(find.text(l10n.lockTitle), findsOneWidget);
        expect(find.text(l10n.lockUnlockButton), findsOneWidget);
        expect(find.text(l10n.lockResetLink), findsOneWidget);
        expect(tester.takeException(), isNull);

        // The page scrolls: long translations may not fit 480 px of height.
        await tester.ensureVisible(find.text(l10n.lockResetLink));
        await tester.pumpAndSettle();
        await tester.tap(find.text(l10n.lockResetLink));
        await tester.pumpAndSettle();
        expect(find.text(l10n.lockResetConfirm), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  });
}
