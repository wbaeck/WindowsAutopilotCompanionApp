// -----------------------------------------------------------------------------
// File:        lib/l10n/localized_messages.dart
// Module:      Localization / Message codes
// Description: Translates [MessageCode]s and [AppFailure]s into the language of
//              the active [AppLocalizations]. The exhaustive `switch` makes the
//              build fail when a new [MessageCode] has no translation key.
//              Failures without a code (e.g. from tests or third-party
//              exceptions) fall back to their English message.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-24 | Carecon Engineering (AI-assisted) | Initial version.
// -----------------------------------------------------------------------------

import '../domain/models.dart';
import 'app_localizations.dart';

/// Translation helpers for domain messages.
extension LocalizedMessages on AppLocalizations {
  /// Text of [failure] in the active language.
  String failure(AppFailure failure) {
    final code = failure.code;
    return code == null ? failure.message : message(code, failure.args);
  }

  /// Text of an optional validation [code]; `null` means "valid".
  String? issue(MessageCode? code) => code == null ? null : message(code);

  /// Text of [code] with positional [args] in the active language.
  String message(
    MessageCode code, [
    List<Object?> args = const [],
  ]) => switch (code) {
    MessageCode.guidInvalid => msgGuidInvalid,
    MessageCode.deviceNameInvalid => msgDeviceNameInvalid,
    MessageCode.groupTagTooLong => msgGroupTagTooLong,
    MessageCode.noControlCharacters => msgNoControlCharacters,
    MessageCode.controlCharactersNotAllowed => msgControlCharactersNotAllowed,
    MessageCode.scanEmpty => msgScanEmpty,
    MessageCode.scanTooLarge => msgScanTooLarge,
    MessageCode.pickerQueryTooShort => msgPickerQueryTooShort,
    MessageCode.searchTooShort => msgSearchTooShort,
    MessageCode.codeEmptyOrTooLarge => msgCodeEmptyOrTooLarge,
    MessageCode.multiBlockUnsupported => msgMultiBlockUnsupported,
    MessageCode.codeFieldInvalid => msgCodeFieldInvalid('${args[0]}'),
    MessageCode.ztdIdInvalid => msgZtdIdInvalid,
    MessageCode.tenantIdInvalid => msgTenantIdInvalid,
    MessageCode.codeWithoutIdentifier => msgCodeWithoutIdentifier,
    MessageCode.textCodeInvalid => msgTextCodeInvalid,
    MessageCode.urlRejected => msgUrlRejected,
    MessageCode.jsonInvalid => msgJsonInvalid,
    MessageCode.jsonObjectRequired => msgJsonObjectRequired,
    MessageCode.tenantMismatch => msgTenantMismatch,
    MessageCode.nameOnlyCode => msgNameOnlyCode,
    MessageCode.noNameInCode => msgNoNameInCode,
    MessageCode.guidsRequired => msgGuidsRequired,
    MessageCode.invalidCallback => msgInvalidCallback,
    MessageCode.browserNotOpened => msgBrowserNotOpened,
    MessageCode.signInExpired => msgSignInExpired,
    MessageCode.signInUnmatched => msgSignInUnmatched,
    MessageCode.signInRejected => msgSignInRejected('${args[0]}'),
    MessageCode.noAuthCode => msgNoAuthCode,
    MessageCode.signInDiscarded => msgSignInDiscarded,
    MessageCode.signInCancelled => msgSignInCancelled('${args[0]}'),
    MessageCode.signInNoNetwork => msgSignInNoNetwork,
    MessageCode.signInUnreachable => msgSignInUnreachable,
    MessageCode.signInTimeout => msgSignInTimeout,
    MessageCode.tokenRequestFailed => msgTokenRequestFailed('${args[0]}'),
    MessageCode.tokenInvalid => msgTokenInvalid,
    MessageCode.tokenIncomplete => msgTokenIncomplete,
    MessageCode.sessionExpired => msgSessionExpired,
    MessageCode.sessionEnded => msgSessionEnded,
    MessageCode.renewNoNetwork => msgRenewNoNetwork,
    MessageCode.renewUnreachable => msgRenewUnreachable,
    MessageCode.renewTimeout => msgRenewTimeout,
    MessageCode.signInResponseInvalid => msgSignInResponseInvalid,
    MessageCode.fieldRequired => msgFieldRequired,
    MessageCode.invalidCredentials => msgInvalidCredentials,
    MessageCode.mfaRequired => msgMfaRequired,
    MessageCode.conditionalAccessBlocked => msgConditionalAccessBlocked,
    MessageCode.consentRequired => msgConsentRequired,
    MessageCode.clientSecretInvalid => msgClientSecretInvalid,
    MessageCode.clientSecretExpired => msgClientSecretExpired,
    MessageCode.appNotFound => msgAppNotFound,
    MessageCode.deviceCodeExpired => msgDeviceCodeExpired,
    MessageCode.deviceCodeDeclined => msgDeviceCodeDeclined,
    MessageCode.tenantNotFound => msgTenantNotFound,
    MessageCode.usernameInvalid => msgUsernameInvalid,
    MessageCode.publicClientFlowDisabled => msgPublicClientFlowDisabled,
    MessageCode.credentialStoreFailed => msgCredentialStoreFailed,
    MessageCode.biometricUnsupported => msgBiometricUnsupported,
    MessageCode.biometricNotEnrolled => msgBiometricNotEnrolled,
    MessageCode.biometricFailed => msgBiometricFailed,
    MessageCode.biometricLockedOut => msgBiometricLockedOut,
    MessageCode.appQueryInvalid => msgAppQueryInvalid,
    MessageCode.intuneAppNotFound => msgIntuneAppNotFound,
    MessageCode.invalidAppId => msgInvalidAppId,
    MessageCode.configLoadFailed => msgConfigLoadFailed,
    MessageCode.configSaveFailed => msgConfigSaveFailed,
    MessageCode.configDeleteFailed => msgConfigDeleteFailed,
    MessageCode.graphHttp => _graphHttp(args),
    MessageCode.untrustedEndpoint => msgUntrustedEndpoint,
    MessageCode.invalidDeviceId => msgInvalidDeviceId,
    MessageCode.graphNoNetwork => msgGraphNoNetwork,
    MessageCode.graphUnreachable => msgGraphUnreachable,
    MessageCode.graphTimeout => msgGraphTimeout,
    MessageCode.graphUnreadable => msgGraphUnreadable,
    MessageCode.graphUnexpectedFormat => msgGraphUnexpectedFormat,
    MessageCode.demoDeviceNotFound => msgDemoDeviceNotFound,
    MessageCode.configChanged => msgConfigChanged,
    MessageCode.assignmentChanged => msgAssignmentChanged,
    MessageCode.noUsersFound => msgNoUsersFound,
    MessageCode.imageFormat => msgImageFormat,
    MessageCode.imageTooLarge => msgImageTooLarge,
    MessageCode.imageCorrupt => msgImageCorrupt,
    MessageCode.imageUnreadable => msgImageUnreadable,
    MessageCode.noCodeFound => msgNoCodeFound,
    MessageCode.cameraNotFound => msgCameraNotFound,
    MessageCode.cameraUnavailable => msgCameraUnavailable('${args[0]}'),
    MessageCode.imageFileTooLarge => msgImageFileTooLarge,
    MessageCode.imageFileUnopenable => msgImageFileUnopenable,
    MessageCode.imageSelectionUnavailable => msgImageSelectionUnavailable(
      '${args[0]}',
    ),
    MessageCode.captureFailed => msgCaptureFailed('${args[0]}'),
    MessageCode.captureProcessFailed => msgCaptureProcessFailed,
    MessageCode.captureDeleteFailed => msgCaptureDeleteFailed,
    MessageCode.hashFormatInvalid => msgHashFormatInvalid,
    MessageCode.hashSerialInvalid => msgHashSerialInvalid,
    MessageCode.hashDataInvalid => msgHashDataInvalid,
    MessageCode.hashPartInvalid => msgHashPartInvalid,
    MessageCode.hashPartsMismatch => msgHashPartsMismatch,
    MessageCode.noGroupsFound => msgNoGroupsFound,
    MessageCode.enrollAlreadyRegistered => msgEnrollAlreadyRegistered(
      '${args[0]}',
    ),
    MessageCode.enrollImportFailed => msgEnrollImportFailed(
      '${args[0]}',
      '${args[1]}',
    ),
    MessageCode.enrollTimeout => msgEnrollTimeout,
    MessageCode.enrollGroupAddFailed => msgEnrollGroupAddFailed('${args[0]}'),
    MessageCode.enrollEntraObjectMissing => msgEnrollEntraObjectMissing,
    MessageCode.enrollQueueDuplicate => msgEnrollQueueDuplicate('${args[0]}'),
    MessageCode.recentHoursInvalid => msgRecentHoursInvalid,
  };

  /// Arguments: HTTP status, `Retry-After` header (or null), request ID (or null).
  String _graphHttp(List<Object?> args) {
    final status = args[0] as int;
    final retryAfter = args[1] as String?;
    final requestId = args[2];
    final detail = switch (status) {
      401 => statusUnauthorized,
      403 => statusForbidden,
      404 => statusNotFound,
      409 => statusConflict,
      429 =>
        retryAfter == null
            ? statusThrottledSoon
            : statusThrottledAfter(retryAfter),
      _ => statusRejected,
    };
    return '${msgGraphHttp('$status', detail)}'
        '${requestId == null ? '' : msgGraphRequestId('$requestId')}';
  }
}
