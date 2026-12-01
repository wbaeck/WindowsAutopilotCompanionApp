// -----------------------------------------------------------------------------
// File:        lib/data/biometric_service.dart
// Module:      Data / Device authentication
// Description: Thin wrapper around the platform "local authentication" APIs
//              (Android BiometricPrompt, iOS Face ID / Touch ID, Windows
//              Hello). The rest of the app only sees [AppAuthenticator] and
//              plain result enums, so the app lock can be tested with a fake
//              and no platform plugin is touched in unit tests.
//              The device PIN, pattern or password is accepted as fallback so
//              users without a fingerprint or face can still use the lock and
//              nobody is locked out when a sensor fails.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-11-30 | Wolfgang Bäck                     | Initial version.
// -----------------------------------------------------------------------------

import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

/// Whether the device can verify the user.
enum BiometricStatus {
  /// A biometric or a screen lock is available.
  available,

  /// The hardware exists but nothing is enrolled and no screen lock is set.
  notEnrolled,

  /// The device offers no local authentication at all.
  unsupported,
}

/// Result of one verification attempt.
enum BiometricOutcome {
  /// The user was verified.
  success,

  /// The check ran but the user was not recognised.
  failed,

  /// The user dismissed the prompt or the system cancelled it (e.g. the app
  /// went to the background). Not an error.
  cancelled,

  /// Too many failed attempts; the system blocks the sensor for a while.
  lockedOut,

  /// Verification is impossible right now (nothing enrolled, no hardware).
  unavailable,
}

/// Verifies that the person holding the device is its owner.
abstract interface class AppAuthenticator {
  /// Reports whether [authenticate] can work on this device.
  Future<BiometricStatus> status();

  /// Shows the system prompt with [reason] and returns the outcome. Never
  /// throws: platform errors are mapped to a [BiometricOutcome].
  Future<BiometricOutcome> authenticate(String reason);
}

/// [AppAuthenticator] backed by the `local_auth` plugin.
class LocalAuthAuthenticator implements AppAuthenticator {
  LocalAuthAuthenticator([LocalAuthentication? auth])
    : _auth = auth ?? LocalAuthentication();

  final LocalAuthentication _auth;

  @override
  Future<BiometricStatus> status() async {
    try {
      if (await _auth.isDeviceSupported()) return BiometricStatus.available;
      return await _auth.canCheckBiometrics
          ? BiometricStatus.notEnrolled
          : BiometricStatus.unsupported;
    } on PlatformException {
      return BiometricStatus.unsupported;
    } on LocalAuthException {
      return BiometricStatus.unsupported;
    } on MissingPluginException {
      return BiometricStatus.unsupported;
    }
  }

  @override
  Future<BiometricOutcome> authenticate(String reason) async {
    try {
      final ok = await _auth.authenticate(
        localizedReason: reason,
        // Windows Hello cannot restrict the method; elsewhere the device
        // credential is the documented fallback.
        biometricOnly: false,
      );
      return ok ? BiometricOutcome.success : BiometricOutcome.failed;
    } on LocalAuthException catch (error) {
      return outcomeOf(error.code);
    } on PlatformException {
      return BiometricOutcome.unavailable;
    } on MissingPluginException {
      return BiometricOutcome.unavailable;
    }
  }

  /// Maps a plugin error [code] to an app level outcome.
  static BiometricOutcome outcomeOf(LocalAuthExceptionCode code) =>
      switch (code) {
        LocalAuthExceptionCode.userCanceled ||
        LocalAuthExceptionCode.systemCanceled ||
        LocalAuthExceptionCode.timeout ||
        LocalAuthExceptionCode.authInProgress ||
        LocalAuthExceptionCode.uiUnavailable => BiometricOutcome.cancelled,
        LocalAuthExceptionCode.temporaryLockout ||
        LocalAuthExceptionCode.biometricLockout => BiometricOutcome.lockedOut,
        LocalAuthExceptionCode.noCredentialsSet ||
        LocalAuthExceptionCode.noBiometricsEnrolled ||
        LocalAuthExceptionCode.noBiometricHardware ||
        LocalAuthExceptionCode.biometricHardwareTemporarilyUnavailable =>
          BiometricOutcome.unavailable,
        _ => BiometricOutcome.failed,
      };
}
