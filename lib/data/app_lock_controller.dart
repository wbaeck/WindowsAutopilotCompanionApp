// -----------------------------------------------------------------------------
// File:        lib/data/app_lock_controller.dart
// Module:      Data / App lock
// Description: State machine of the optional app lock.
//              * When enabled, the app opens only after a successful
//                biometric (or device credential) check.
//              * It locks again after the app was in the background longer
//                than the configured [AppLockTimeout]. On Android and iOS an
//                opaque cover also hides the content in the app switcher.
//              * Flows that legitimately leave the app (browser sign-in,
//                camera permission, file picker) run inside [keepUnlocked] so
//                they do not trigger a lock.
//              * Turning the lock on or off needs a successful check first, so
//                nobody can weaken it on an unlocked, unattended device.
//              * [resetApp] is the recovery path when the device credentials
//                changed: it deletes all saved data instead of bypassing the
//                lock.
//              The setting itself lives in unencrypted preferences: the lock
//              protects against casual access, not against a rooted device.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-11-30 | Wolfgang Bäck                     | Initial version.
// -----------------------------------------------------------------------------

import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

import '../domain/models.dart';
import 'biometric_service.dart';
import 'settings_repository.dart';

/// Controls whether the app is locked.
class AppLockController extends ChangeNotifier {
  AppLockController({
    required SettingsRepository settings,
    AppAuthenticator? authenticator,
    DateTime Function()? clock,
    bool? coverWhenInactive,
  }) : _settings = settings,
       _authenticator = authenticator ?? LocalAuthAuthenticator(),
       _clock = clock ?? DateTime.now,
       coverWhenInactive =
           coverWhenInactive ??
           (!kIsWeb && (Platform.isAndroid || Platform.isIOS));

  /// Brief window after a system prompt closes in which late lifecycle events
  /// of that prompt are ignored (they would re-lock the app in a loop).
  static const grace = Duration(seconds: 1);

  final SettingsRepository _settings;
  final AppAuthenticator _authenticator;
  final DateTime Function() _clock;

  /// Hide the content as soon as the app is not in the foreground (mobile).
  final bool coverWhenInactive;

  bool _loaded = false;
  bool _enabled = false;
  AppLockTimeout _timeout = AppLockTimeout.oneMinute;
  bool _locked = false;
  bool _covered = false;
  bool _authenticating = false;
  bool _everUnlocked = false;
  int _suspended = 0;
  DateTime? _leftAt;
  DateTime? _graceUntil;
  AppFailure? _error;

  /// True once the stored settings were read.
  bool get loaded => _loaded;

  bool get enabled => _enabled;

  AppLockTimeout get timeout => _timeout;

  /// The app content must not be reachable.
  bool get locked => _locked;

  /// The app is not in the foreground; an opaque cover hides the content.
  bool get covered => _covered;

  /// A system prompt is open.
  bool get authenticating => _authenticating;

  /// False until the first successful unlock after a cold start with the lock
  /// enabled. The app content is not even built before that.
  bool get everUnlocked => _everUnlocked;

  /// Why the last unlock attempt failed; `null` after success or cancel.
  AppFailure? get error => _error;

  bool _disposed = false;

  // Pending prompts and the initial load may finish after the widget tree is
  // gone (app shutdown, tests).
  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// Reads the stored settings. An enabled lock starts locked.
  Future<void> load() async {
    _enabled = await _settings.loadAppLock();
    _timeout = await _settings.loadLockTimeout();
    _locked = _enabled;
    _loaded = true;
    notifyListeners();
  }

  /// Whether the device can verify the user.
  Future<BiometricStatus> status() => _authenticator.status();

  /// Switches the lock on after a successful check with [reason]. Returns
  /// `false` when the user cancelled. Throws [AppFailure] when the device
  /// cannot verify the user or the check failed.
  Future<bool> enable(String reason) async {
    switch (await _authenticator.status()) {
      case BiometricStatus.unsupported:
        throw AppFailure.of(MessageCode.biometricUnsupported);
      case BiometricStatus.notEnrolled:
        throw AppFailure.of(MessageCode.biometricNotEnrolled);
      case BiometricStatus.available:
        break;
    }
    if (!await _verify(reason)) return false;
    await _settings.saveAppLock(true);
    _enabled = true;
    _everUnlocked = true;
    notifyListeners();
    return true;
  }

  /// Switches the lock off after a successful check with [reason]. Returns
  /// `false` when the user cancelled.
  Future<bool> disable(String reason) async {
    if (!await _verify(reason)) return false;
    await _settings.saveAppLock(false);
    _enabled = false;
    _locked = false;
    _covered = false;
    _leftAt = null;
    notifyListeners();
    return true;
  }

  /// Changes the time after which the app locks again.
  Future<void> setTimeout(AppLockTimeout timeout) async {
    if (timeout == _timeout) return;
    _timeout = timeout;
    notifyListeners();
    await _settings.saveLockTimeout(timeout);
  }

  /// Asks the user to unlock. Sets [error] on failure; a cancel is silent.
  Future<void> unlock(String reason) async {
    if (!_locked || _authenticating) return;
    _error = null;
    try {
      if (await _verify(reason, rethrowFailure: false)) {
        _locked = false;
        _covered = false;
        _leftAt = null;
        _everUnlocked = true;
      }
    } finally {
      notifyListeners();
    }
  }

  /// Locks immediately (e.g. from a menu).
  void lockNow() {
    if (!_enabled || _locked) return;
    _locked = true;
    _error = null;
    notifyListeners();
  }

  /// Deletes all saved data and switches the lock off. Recovery for users who
  /// can no longer pass the check; it never opens the existing data.
  Future<void> resetApp() async {
    await _settings.resetAll();
    _enabled = false;
    _locked = false;
    _covered = false;
    _leftAt = null;
    _error = null;
    _everUnlocked = true;
    notifyListeners();
  }

  /// Runs [action] (browser sign-in, camera, file picker) without locking the
  /// app when it leaves the foreground.
  Future<T> keepUnlocked<T>(Future<T> Function() action) async {
    _suspended++;
    try {
      return await action();
    } finally {
      _suspended--;
      _graceUntil = _clock().add(grace);
      _leftAt = null;
      if (_covered && !_locked) {
        _covered = false;
        notifyListeners();
      }
    }
  }

  /// Feeds the app lifecycle ([WidgetsBindingObserver]) into the lock.
  ///
  /// `inactive` alone (permission dialogs, the system biometric prompt, the
  /// notification shade, focus loss on desktop) only shows the privacy cover.
  /// The lock timer starts when the app is hidden or paused, i.e. really left.
  void onLifecycleChanged(AppLifecycleState state) {
    switch (state) {
      case AppLifecycleState.resumed:
        _returned();
      case AppLifecycleState.inactive:
        _left(startTimer: false);
      case AppLifecycleState.hidden || AppLifecycleState.paused:
        _left(startTimer: true);
      case AppLifecycleState.detached:
        break;
    }
  }

  bool get _ignoringLifecycle =>
      _authenticating ||
      _suspended > 0 ||
      (_graceUntil != null && _clock().isBefore(_graceUntil!));

  void _left({required bool startTimer}) {
    if (!_enabled || _locked || _ignoringLifecycle) return;
    if (startTimer) _leftAt ??= _clock();
    if (coverWhenInactive && !_covered) {
      _covered = true;
      notifyListeners();
    }
  }

  void _returned() {
    final leftAt = _leftAt;
    _leftAt = null;
    if (leftAt == null) {
      if (_covered && !_locked) {
        _covered = false;
        notifyListeners();
      }
      return;
    }
    if (_enabled && _clock().difference(leftAt) >= _timeout.duration) {
      _locked = true;
      _error = null;
    } else {
      _covered = false;
    }
    notifyListeners();
  }

  /// Shows the system prompt. Returns `true` on success, `false` on cancel.
  /// Other outcomes become an [AppFailure] (thrown or stored in [error]).
  Future<bool> _verify(String reason, {bool rethrowFailure = true}) async {
    _authenticating = true;
    notifyListeners();
    BiometricOutcome outcome;
    try {
      outcome = await _authenticator.authenticate(reason);
    } finally {
      _authenticating = false;
      _graceUntil = _clock().add(grace);
      _leftAt = null;
    }
    final failure = switch (outcome) {
      BiometricOutcome.success || BiometricOutcome.cancelled => null,
      BiometricOutcome.failed => AppFailure.of(MessageCode.biometricFailed),
      BiometricOutcome.lockedOut => AppFailure.of(
        MessageCode.biometricLockedOut,
      ),
      BiometricOutcome.unavailable => AppFailure.of(
        MessageCode.biometricNotEnrolled,
      ),
    };
    if (failure != null) {
      if (rethrowFailure) {
        notifyListeners();
        throw failure;
      }
      _error = failure;
    }
    return outcome == BiometricOutcome.success;
  }
}
