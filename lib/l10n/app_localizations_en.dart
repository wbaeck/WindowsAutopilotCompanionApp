// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get cancel => 'Cancel';

  @override
  String get tryAgain => 'Try again';

  @override
  String get languageTooltip => 'Language';

  @override
  String get languageSystem => 'System default';

  @override
  String get demoWorkspaceName => 'Demo Workspace';

  @override
  String get noticeDismiss => 'Dismiss';

  @override
  String get brandLogoLabel => 'Autopilot Companion logo';

  @override
  String get privacyButton => 'Privacy';

  @override
  String get privacyTitle => 'Privacy & app data';

  @override
  String get privacyBody =>
      'The camera is only used inside the scanner. Images are processed on the device and are never uploaded to Carecon or Microsoft. Windows camera captures are deleted from the temporary app folder after decoding.\n\nDevice identifiers, device names and user assignments are exchanged directly with Microsoft Graph in the selected tenant for the requested management task. There are no ads and no analytics telemetry.\n\nThe tenant ID and public client ID are stored locally. Access tokens and device data stay in memory only. \"End app session\" deletes them but does not sign you out of Windows or of your Microsoft account in the browser.\n\nOnly if you switch on \"Save credentials\" in Settings, your user name, password or client secret are stored encrypted in the keychain or keystore of this device. You can delete them in Settings at any time.\n\nIf you switch on the app lock in Settings, the app opens only after your operating system has verified you with fingerprint, face or the device PIN. The app never receives or stores biometric data.\n\nThe app does not create user accounts. Work accounts are managed and deleted by your organisation. Microsoft may log sign-in and management events according to your tenant policies.';

  @override
  String get privacyLicenses => 'Open source licenses';

  @override
  String get privacyClose => 'Got it';

  @override
  String get loginHeroChip => 'PRE-PROVISIONING, REIMAGINED';

  @override
  String get loginHeroTitle => 'Scan.\nConfigure.\nDeploy.';

  @override
  String get loginHeroSubtitle =>
      'From the white glove QR code to the right device configuration. One clear workflow for your IT team.';

  @override
  String get chipQrBarcode => 'QR & barcode';

  @override
  String get loginTitle => 'Your tenant.\nYour workspace.';

  @override
  String get loginIntro =>
      'Sign in with your Microsoft work account. Securely in the system browser, with MFA support.';

  @override
  String get tenantIdLabel => 'Directory (tenant) ID';

  @override
  String get clientIdLabel => 'Application (client) ID';

  @override
  String get clientSecretNote =>
      'No app registration needed: the app uses the public Microsoft Graph Command Line Tools client from Microsoft. Your password and MFA are entered on the Microsoft page only. Never enter a client secret.';

  @override
  String get signingIn => 'Signing in …';

  @override
  String get signInButton => 'Sign in with Microsoft';

  @override
  String get exploreDemo => 'Explore offline demo';

  @override
  String get clearConfig => 'Clear configuration';

  @override
  String get accountFallback => 'Microsoft account';

  @override
  String get navWorkspace => 'Workspace';

  @override
  String get navConnection => 'Connection';

  @override
  String get endSessionTooltip =>
      'End app session (does not sign out of Windows)';

  @override
  String get demoBanner =>
      'DEMO • Fictional data only. No connection to Microsoft. Changes stay in memory until you leave this demo workspace.';

  @override
  String get metricDevicesLoaded => 'Devices loaded';

  @override
  String get metricLoadedMore => 'Loaded • more available';

  @override
  String get metricOnDevice => 'Processed on device';

  @override
  String get metricOffline => 'Offline';

  @override
  String get metricDelegated => 'Delegated access';

  @override
  String get devicesTitle => 'Autopilot devices';

  @override
  String get reloadDevices => 'Reload devices';

  @override
  String get searchSerialHint => 'Search serial number';

  @override
  String get emptyDevicesTitle => 'No devices found';

  @override
  String get emptyDevicesError => 'Devices could not be loaded';

  @override
  String get emptyDevicesBody =>
      'Search by serial number or scan the pre-provisioning (White Glove) QR code.';

  @override
  String get noGroupTag => 'No group tag';

  @override
  String get loadMoreDevices => 'Load more devices';

  @override
  String get heroKicker => 'READY FOR THE NEXT CLIENT';

  @override
  String get heroHeadline => 'One scan.\nEverything in the right place.';

  @override
  String get heroBody =>
      'Identify the device, review the assignment, adjust the configuration.\nYour pre-provisioning workflow without detours.';

  @override
  String get scanDeviceCode => 'Scan device code';

  @override
  String get connectionTitle => 'Connection & transparency';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Tenant: $tenant\nAccount: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot is the source of the planned device name, group tag and Autopilot user. Entra ID and Intune are read separately. Changes made here do not rename already managed Windows devices and do not change the Intune primary user.\n\nDuring the pre-provisioning phase Entra and Intune records may still be missing. The app never starts a deployment, reseal or restart.';

  @override
  String get showPrivacyNotice => 'Show privacy notice';

  @override
  String get findDeviceTitle => 'Find device from code';

  @override
  String get findDeviceIntro =>
      'The code does not perform any changes. Search in the currently signed-in tenant:';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot ID: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Serial number: $serial';
  }

  @override
  String get notIncluded => 'Not included';

  @override
  String findTenant(Object tenant) {
    return 'Tenant: $tenant';
  }

  @override
  String get findDeviceAction => 'Find device';

  @override
  String get configureDevice => 'Configure device';

  @override
  String get reloadState => 'Reload state';

  @override
  String get demoDeviceBanner => 'DEMO • No real devices are changed.';

  @override
  String get newClient => 'New client';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'Discard draft?';

  @override
  String get reloadDiscardBody => 'Reloading discards your unsaved input.';

  @override
  String get leaveDiscardBody => 'Unsaved input is discarded when leaving.';

  @override
  String get confirmDemo => 'Apply in demo';

  @override
  String get confirmChange => 'Confirm change';

  @override
  String get reloadedDemo =>
      'Data re-read from the demo. Cloud changes may become visible with a delay. Please verify the target values.';

  @override
  String get reloadedCloud =>
      'Data re-read from Microsoft. Cloud changes may become visible with a delay. Please verify the target values.';

  @override
  String get saveConfirmTitle => 'Change Autopilot configuration?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Device: $serial\nAutopilot ID: $id\n\nPlanned name: $oldName → $newName\nGroup Tag: $oldTag → $newTag\n\nThis changes the Autopilot configuration, not the current name of an already managed Windows device. Profile and group assignments may change because of a new group tag.';
  }

  @override
  String get saveDoneDemo =>
      'Demo change applied. Reload to see the current state.';

  @override
  String get saveDoneCloud =>
      'Microsoft accepted the change request (HTTP 204). This does not yet confirm that deployment and profiles picked it up. Please reload after a short wait.';

  @override
  String get assignRemoveTitle => 'Remove Autopilot assignment?';

  @override
  String get assignTitle => 'Assign Autopilot user?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Device: $serial\n\nCurrent: $current\nNew: $next\n\nThis action only changes the Autopilot user, not the Intune primary user and not the owner of the Entra device.';
  }

  @override
  String get notAssignedShort => 'Not assigned';

  @override
  String get noAssignmentShort => 'No assignment';

  @override
  String get assignDoneDemo =>
      'Assignment request stored in the demo. Please reload and verify the state.';

  @override
  String get assignDoneCloud =>
      'Assignment request accepted by Microsoft. Please reload and verify the state.';

  @override
  String get scanNameTitle => 'Scan device name';

  @override
  String get useScannedNameTitle => 'Use scanned name?';

  @override
  String useScannedNameBody(Object name) {
    return 'New draft: $name\n\nNo cloud change yet.';
  }

  @override
  String get autopilotConfigTitle => 'Autopilot configuration';

  @override
  String get autopilotConfigIntro =>
      'Target values for the deployment. Serial number and hardware ID stay unchanged.';

  @override
  String get plannedNameLabel => 'Planned Windows device name';

  @override
  String get plannedNameHelper => 'Empty = naming by the deployment profile';

  @override
  String get scanNameTooltip => 'Read device name from QR code / barcode';

  @override
  String get groupTagLabel => 'Group Tag';

  @override
  String get reviewSave => 'Review & save changes';

  @override
  String get reloadCloudState => 'Reload cloud state';

  @override
  String get autopilotUserTitle => 'Autopilot user';

  @override
  String get noDisplayName => 'No display name assigned';

  @override
  String get noUserAssigned => 'No user assigned';

  @override
  String get selectUser => 'Select user';

  @override
  String get removeAssignment => 'Remove assignment';

  @override
  String get identityTitle => 'Identity & current management state';

  @override
  String get labelAutopilotId => 'Autopilot ID';

  @override
  String get labelSerialReadOnly => 'Serial number (read-only)';

  @override
  String get labelEnrollmentState => 'Enrollment state';

  @override
  String contextNotLoaded(Object error) {
    return 'Intune/Entra data not fully loaded: $error';
  }

  @override
  String get noIntuneRecord =>
      'No Intune record yet, or the linked record was deleted. This can be normal during pre-provisioning.';

  @override
  String get labelCurrentName => 'Current name';

  @override
  String get labelOs => 'Operating system';

  @override
  String get labelCompliance => 'Compliance';

  @override
  String get labelLastSync => 'Last sync';

  @override
  String get labelIntuneUser => 'Intune user';

  @override
  String get noEntraIdentity => 'No Entra device identity found yet.';

  @override
  String get labelDisplayName => 'Display name';

  @override
  String get labelDeviceId => 'Device ID';

  @override
  String get labelJoinType => 'Join type';

  @override
  String get labelEnabled => 'Enabled';

  @override
  String get pickerTitle => 'Search users in tenant';

  @override
  String get pickerLabel => 'Name or UPN (prefix)';

  @override
  String get pickerLimit => 'At most 25 results. Refine the search if needed.';

  @override
  String get pickerSearch => 'Search';

  @override
  String get scanCodeTitle => 'Scan code';

  @override
  String get scanNotice =>
      'The camera only starts after you allow it. QR codes and barcodes are decoded on this device. No photos are uploaded and no changes are applied automatically.';

  @override
  String get startCamera => 'Start camera';

  @override
  String get captureDecode => 'Capture & decode';

  @override
  String get stopCamera => 'Stop camera';

  @override
  String get importImage => 'Import image';

  @override
  String get manualTitle => 'Hardware scanner or manual input';

  @override
  String get manualHint =>
      'USB and Bluetooth scanners type into this field and usually finish with Enter.';

  @override
  String get codeContentLabel => 'Code content';

  @override
  String get codeContentHint => 'Serial number, device name or QR text';

  @override
  String get useText => 'Use text';

  @override
  String get cameraPreview => 'Camera preview';

  @override
  String get cameraOff => 'Camera is off';

  @override
  String get imageTypeLabel => 'Code image';

  @override
  String get statusUnauthorized => 'Session expired. Please sign in again.';

  @override
  String get statusForbidden =>
      'Permission missing. Check admin consent, Intune role and license.';

  @override
  String get statusNotFound =>
      'Device not found. Check the code and the active tenant.';

  @override
  String get statusConflict =>
      'Conflict with another change. Reload the device.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft is throttling requests. Retry after $seconds seconds.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft is throttling requests. Retry after a few seconds.';

  @override
  String get statusRejected =>
      'Microsoft Graph rejected the request. Reload before retrying changes.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' Request ID: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Please enter a valid GUID.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 characters: letters, digits, hyphen; not digits only.';

  @override
  String get msgGroupTagTooLong => 'Group tag: maximum 128 characters.';

  @override
  String get msgNoControlCharacters => 'No control characters allowed.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Control characters are not allowed.';

  @override
  String get msgScanEmpty => 'Please enter or scan a code.';

  @override
  String get msgScanTooLarge => 'The code is too large (max. 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Please enter at least two characters.';

  @override
  String get msgSearchTooShort => 'Enter at least two characters to search.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'The code is empty or too large (max. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Multi-block QR codes are not supported. Scan the serial number instead.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Invalid field in device code: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId in the QR code is not a valid GUID.';

  @override
  String get msgTenantIdInvalid =>
      'TenantId in the QR code is not a valid GUID.';

  @override
  String get msgCodeWithoutIdentifier =>
      'No ZtdId, SerialNumber or DeviceName found in the QR code.';

  @override
  String get msgTextCodeInvalid =>
      'The text code is too long or contains control characters.';

  @override
  String get msgUrlRejected =>
      'Web addresses are not device codes and are never opened.';

  @override
  String get msgJsonInvalid => 'The QR code does not contain valid JSON.';

  @override
  String get msgJsonObjectRequired =>
      'A device code must contain a JSON object.';

  @override
  String get msgTenantMismatch =>
      'This QR code belongs to a different tenant. No request was sent.';

  @override
  String get msgNameOnlyCode =>
      'The code only contains a device name. Please scan a serial number or pre-provisioning code.';

  @override
  String get msgNoNameInCode =>
      'No device name in this code. Please scan a name label.';

  @override
  String get msgGuidsRequired => 'Tenant ID and client ID must be valid GUIDs.';

  @override
  String get msgInvalidCallback => 'Invalid sign-in callback address.';

  @override
  String get msgBrowserNotOpened => 'The system browser could not be opened.';

  @override
  String get msgSignInExpired => 'The sign-in has expired.';

  @override
  String get msgSignInUnmatched => 'The sign-in response could not be matched.';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft sign-in rejected: $error. Check tenant, permissions and Conditional Access.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft returned no authorization code.';

  @override
  String get msgSignInDiscarded => 'This sign-in was discarded.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Sign-in cancelled or browser error ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'No network connection for the sign-in.';

  @override
  String get msgSignInUnreachable => 'Microsoft sign-in is not reachable.';

  @override
  String get msgSignInTimeout => 'The Microsoft sign-in timed out.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Token request failed (HTTP $status). Sign in again and check admin consent.';
  }

  @override
  String get msgTokenInvalid => 'Invalid token response from Microsoft.';

  @override
  String get msgTokenIncomplete => 'Incomplete token response from Microsoft.';

  @override
  String get msgSessionExpired =>
      'The session has expired. Please sign in again.';

  @override
  String get msgSessionEnded => 'The app session has already ended.';

  @override
  String get msgRenewNoNetwork => 'No connection to renew the sign-in.';

  @override
  String get msgRenewUnreachable => 'Sign-in service not reachable. Try again.';

  @override
  String get msgRenewTimeout => 'Renewing the session timed out.';

  @override
  String get msgSignInResponseInvalid =>
      'The sign-in response was invalid. Try again.';

  @override
  String get msgConfigLoadFailed =>
      'Saved configuration could not be loaded. Enter the IDs again.';

  @override
  String get msgConfigSaveFailed => 'The configuration could not be saved.';

  @override
  String get msgConfigDeleteFailed =>
      'Saved configuration could not be deleted.';

  @override
  String get msgUntrustedEndpoint =>
      'Untrusted Graph continuation address blocked.';

  @override
  String get msgInvalidDeviceId => 'Invalid device ID. No request was sent.';

  @override
  String get msgGraphNoNetwork =>
      'No network connection. Changes are not confirmed; reload before retrying.';

  @override
  String get msgGraphUnreachable =>
      'Graph is not reachable. Reload before saving again.';

  @override
  String get msgGraphTimeout =>
      'Timeout. The server may already have applied changes. Please reload.';

  @override
  String get msgGraphUnreadable => 'The Graph response could not be read.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Unexpected data format from Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Demo device not found.';

  @override
  String get msgConfigChanged =>
      'The configuration was changed in the meantime. Please reload and review your draft again.';

  @override
  String get msgAssignmentChanged =>
      'The user assignment was changed in the meantime. Please reload.';

  @override
  String get msgNoUsersFound => 'No users found.';

  @override
  String get msgImageFormat => 'Please use a PNG or JPEG image.';

  @override
  String get msgImageTooLarge =>
      'Invalid or too large image (max. 25 megapixels).';

  @override
  String get msgImageCorrupt => 'The image file is corrupt or not supported.';

  @override
  String get msgImageUnreadable => 'The image could not be read.';

  @override
  String get msgNoCodeFound =>
      'No readable QR code or barcode found. Move closer, avoid glare and try again.';

  @override
  String get msgCameraNotFound => 'No camera found. Use image import instead.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Camera not available ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'The image is too large. Maximum 20 MB.';

  @override
  String get msgImageFileUnopenable => 'The image file could not be opened.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Image selection not available ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Capture failed ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'The temporary capture could not be processed.';

  @override
  String get msgCaptureDeleteFailed =>
      'Temporary capture could not be deleted. Check the app cache.';

  @override
  String get msgFieldRequired => 'This field is required.';

  @override
  String get msgInvalidCredentials => 'Invalid user name or password.';

  @override
  String get msgMfaRequired =>
      'This account requires multi-factor authentication. Use \"User sign-in (browser)\" instead.';

  @override
  String get msgConditionalAccessBlocked =>
      'A Conditional Access policy blocked the sign-in. Use \"User sign-in (browser)\" or ask your administrator.';

  @override
  String get msgConsentRequired =>
      'Consent for the app permissions is missing. Ask your administrator to grant admin consent.';

  @override
  String get msgClientSecretInvalid =>
      'The client secret is invalid. Enter the secret value, not the secret ID.';

  @override
  String get msgClientSecretExpired =>
      'The client secret has expired. Create a new secret in the app registration.';

  @override
  String get msgAppNotFound =>
      'The sign-in app is not available in this tenant. Ask your administrator to allow it, or use the browser sign-in with your own app registration.';

  @override
  String get msgTenantNotFound =>
      'The tenant was not found. Check the tenant ID or the domain of the user name.';

  @override
  String get msgUsernameInvalid =>
      'Enter the user name as name@company.com so the tenant can be found.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Enable \"Allow public client flows\" in the app registration to use user name and password.';

  @override
  String get msgCredentialStoreFailed =>
      'Credentials could not be saved or read securely on this device.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get settingsTooltip => 'Settings';

  @override
  String get authSectionTitle => 'Authentication method';

  @override
  String get authInteractiveTitle => 'User sign-in (browser)';

  @override
  String get authInteractiveBody =>
      'Sign in with your Microsoft work account in the system browser. Supports MFA and Conditional Access. Recommended.';

  @override
  String get authPasswordTitle => 'User name & password';

  @override
  String get authPasswordBody =>
      'Sign in with user name and password directly in the app. No tenant ID or app ID is needed: the tenant is found from your user name.';

  @override
  String get authPasswordWarning =>
      'Microsoft discourages this flow. If the account requires MFA, the app continues automatically with a code sign-in. Conditional Access policies or your organisation may still block it, and the Microsoft Graph Command Line Tools app must be allowed. Use the browser sign-in whenever possible.';

  @override
  String get authDeviceCodeTitle => 'User sign-in with code (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Sign in with your Microsoft work account on any device, including multi-factor authentication (MFA). No tenant ID or app ID is needed: the tenant is found from your user name.';

  @override
  String get authDeviceCodeShort => 'Sign-in with code (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Enter your user name. You get a short code and sign in on the Microsoft page, including multi-factor authentication. Your password is never entered in this app.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Uses the public Microsoft Graph Command Line Tools client. MFA is supported. Some organisations block this sign-in method with Conditional Access.';

  @override
  String get signInDeviceCode => 'Sign in with code';

  @override
  String get deviceCodeDialogTitle => 'Sign in with a code';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Open $url on any device and enter this code. Then sign in and confirm multi-factor authentication if asked.';
  }

  @override
  String get deviceCodeMfaNote =>
      'This account requires multi-factor authentication, so the sign-in continues with a code.';

  @override
  String get deviceCodeOpen => 'Open sign-in page';

  @override
  String get deviceCodeCopy => 'Copy code';

  @override
  String get deviceCodeCopied => 'Code copied.';

  @override
  String get deviceCodeWaiting => 'Waiting for you to finish the sign-in …';

  @override
  String get deviceCodeCodeLabel => 'Sign-in code';

  @override
  String get msgDeviceCodeExpired =>
      'The code expired before the sign-in was completed. Try again.';

  @override
  String get msgDeviceCodeDeclined => 'The sign-in was declined.';

  @override
  String get authEnterpriseTitle => 'Enterprise app (client secret)';

  @override
  String get authEnterpriseBody =>
      'Connect as the app itself with an app registration and client secret. Uses application permissions without a signed-in user.';

  @override
  String get authEnterpriseWarning =>
      'The client secret grants app-wide access. Use a dedicated app registration with least privilege, rotate the secret regularly and grant admin consent for the application permissions.';

  @override
  String get credentialsSectionTitle => 'Credentials';

  @override
  String get saveCredentialsTitle => 'Save credentials on this device';

  @override
  String get saveCredentialsBody =>
      'Stores user name, password or client secret encrypted in the system keychain or keystore so you do not have to type them again. Off by default.';

  @override
  String get savedCredentialsPresent => 'Credentials are saved on this device.';

  @override
  String get savedCredentialsNone => 'No credentials are saved.';

  @override
  String get deleteCredentials => 'Delete saved credentials';

  @override
  String get credentialsDeleted => 'Saved credentials were deleted.';

  @override
  String get languageSectionTitle => 'Language';

  @override
  String authMethodLabel(Object method) {
    return 'Authentication: $method';
  }

  @override
  String get changeAuth => 'Change';

  @override
  String get authInteractiveShort => 'User sign-in';

  @override
  String get authPasswordShort => 'User name & password';

  @override
  String get authEnterpriseShort => 'Enterprise app';

  @override
  String get usernameLabel => 'User name (UPN)';

  @override
  String get passwordLabel => 'Password';

  @override
  String get clientSecretLabel => 'Client secret value';

  @override
  String get showSecret => 'Show';

  @override
  String get hideSecret => 'Hide';

  @override
  String get loginIntroPassword =>
      'Sign in with your Microsoft work account. The tenant is found from your user name. The password is sent directly to Microsoft and is only stored if you switch on saving in Settings.';

  @override
  String get loginIntroEnterprise =>
      'Connect with your enterprise app registration. The client secret is sent directly to Microsoft and is only stored if you switch on saving in Settings.';

  @override
  String get clientSecretNotePassword =>
      'Uses the public Microsoft Graph Command Line Tools client from Microsoft, no app registration needed. No MFA. The app only receives delegated permissions.';

  @override
  String get clientSecretNoteEnterprise =>
      'Requires an app registration with application permissions and admin consent. The app acts without a signed-in user.';

  @override
  String get signInEnterprise => 'Connect with enterprise app';

  @override
  String enterpriseUser(Object clientId) {
    return 'Enterprise app $clientId';
  }

  @override
  String get rememberNote =>
      'Credentials are saved securely after a successful sign-in (see Settings).';

  @override
  String get msgBiometricUnsupported =>
      'This device has no fingerprint, face or screen lock that the app can use.';

  @override
  String get msgBiometricNotEnrolled =>
      'No fingerprint, face or screen lock is set up on this device. Set one up in the device settings first.';

  @override
  String get msgBiometricFailed =>
      'The identity could not be verified. Please try again.';

  @override
  String get msgBiometricLockedOut =>
      'Too many failed attempts. Wait a moment or unlock the device with its PIN, then try again.';

  @override
  String get appProtectionSectionTitle => 'App protection';

  @override
  String get appLockTitle => 'Unlock with biometrics';

  @override
  String get appLockBody =>
      'Fingerprint, face or the device PIN is required to open the app. Saved credentials stay locked until you unlock the app.';

  @override
  String get appLockEnableReason =>
      'Confirm your identity to turn on the app lock';

  @override
  String get appLockDisableReason =>
      'Confirm your identity to turn off the app lock';

  @override
  String get appLockEnabledNote => 'The app lock is on.';

  @override
  String get appLockDisabledNote => 'The app lock is off.';

  @override
  String get appLockTimeoutTitle => 'Lock the app';

  @override
  String get lockTimeoutImmediately => 'Immediately when leaving the app';

  @override
  String get lockTimeoutOneMinute => 'After 1 minute';

  @override
  String get lockTimeoutFiveMinutes => 'After 5 minutes';

  @override
  String get lockTimeoutFifteenMinutes => 'After 15 minutes';

  @override
  String get saveCredentialsLockHint =>
      'Tip: turn on the app lock under \"App protection\" so saved credentials can only be used after you unlock the app.';

  @override
  String get lockTitle => 'The app is locked';

  @override
  String get lockBody =>
      'Verify your identity to open the app and your saved credentials.';

  @override
  String get lockUnlockButton => 'Unlock';

  @override
  String get lockUnlockReason => 'Unlock Autopilot Companion App';

  @override
  String get lockResetLink => 'Can’t unlock? Reset the app';

  @override
  String get lockResetTitle => 'Reset the app?';

  @override
  String get lockResetBody =>
      'This deletes saved credentials and the saved tenant and app IDs and turns off the app lock. Language and sign-in method are kept.';

  @override
  String get lockResetConfirm => 'Delete data and reset';

  @override
  String get loginAppTitle => 'Companion app for Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Find Windows Autopilot devices with a QR code or barcode and prepare them for pre-provisioning (white glove): device name, group tag and assigned user.';

  @override
  String get loginRefsTitle => 'Based on';

  @override
  String get loginRefsIntro =>
      'Successor of the Xamarin sample app from Microsoft, extended with ideas from the Power Apps version.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (Microsoft sample app, archived)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Independent app by Carecon. Not affiliated with, endorsed or sponsored by Microsoft. Microsoft, Intune, Windows and Entra are trademarks of the Microsoft group of companies.';

  @override
  String get openInBrowser => 'Open in the browser';

  @override
  String get navApps => 'Apps';

  @override
  String get appsTitle => 'Intune app lookup';

  @override
  String get appsIntro =>
      'Enter an app ID from the Intune Management Extension log or part of the app name. This shows which app is behind an ID, for example when the Enrollment Status Page (ESP) fails.';

  @override
  String get appsSearchHint => 'App ID or app name';

  @override
  String get appsSearchAction => 'Search apps';

  @override
  String get appsPaste => 'Paste from clipboard';

  @override
  String appsResultCount(Object count) {
    return 'Results: $count';
  }

  @override
  String get appsEmptyTitle => 'No app found';

  @override
  String get appsEmptyBody =>
      'Check the ID or the name. The account needs permission to read Intune apps.';

  @override
  String get appsIdLabel => 'App ID';

  @override
  String get appsCopyId => 'Copy app ID';

  @override
  String get appsIdCopied => 'App ID copied.';

  @override
  String get appsAssigned => 'Assigned';

  @override
  String get appsNotAssigned => 'Not assigned';

  @override
  String appsPublisher(Object publisher) {
    return 'Publisher: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Created: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Changed: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Enter an app ID (GUID) or at least two characters of the app name.';

  @override
  String get msgIntuneAppNotFound => 'No Intune app with this ID was found.';

  @override
  String get msgInvalidAppId => 'Invalid app ID. No request was sent.';

  @override
  String get groupTagsLoading => 'Loading group tags from Intune …';

  @override
  String get groupTagsReload => 'Reload group tags';

  @override
  String get groupTagHelper =>
      'Only group tags that are already used in Intune can be selected. A new tag needs your confirmation.';

  @override
  String get groupTagAddNew => 'Add new group tag …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (new)';
  }

  @override
  String get groupTagNewTitle => 'New group tag';

  @override
  String get groupTagNewLabel => 'Name of the new group tag';

  @override
  String get groupTagNewContinue => 'Continue';

  @override
  String get groupTagConfirmTitle => 'Create new group tag?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” is not used by any Autopilot device in this tenant yet. It is created when you save the changes. Check the spelling, because dynamic groups and Autopilot assignments depend on the tag.';
  }

  @override
  String get groupTagConfirmAction => 'Create tag';

  @override
  String get navEnroll => 'Enroll';

  @override
  String get enrollTitle => 'Enroll new devices';

  @override
  String get enrollIntro =>
      'Register a brand-new device in Windows Autopilot with its hardware hash, like Get-WindowsAutopilotInfo -Online, and wait until everything is ready.';

  @override
  String get enrollGuideTitle => 'Step by step';

  @override
  String get enrollStep1Title => 'Open a command window on the new device';

  @override
  String get enrollStep1Body =>
      'During the Windows setup (OOBE) press Shift+F10, then type powershell and press Enter. On a device that is already running, open Windows PowerShell as administrator.';

  @override
  String get enrollStep2Title => 'Install the script';

  @override
  String get enrollStep2Body =>
      'Run this command. It installs the community version of Get-WindowsAutopilotInfo, which can show the hardware hash as QR codes.';

  @override
  String get enrollStep3Title => 'Generate the hardware hash';

  @override
  String get enrollStep3Body =>
      'Run the script with -QRCode. It reads the hardware hash and shows it as a series of QR codes on the screen of the new device. Group tag, primary user, device name and groups are optional parameters; you can also choose them in the app.';

  @override
  String get enrollStep4Title => 'Scan the hardware hash';

  @override
  String get enrollStep4Body =>
      'Tap “Scan hardware hash” and point the camera at the QR codes. The order does not matter. You can also import the CSV file of Get-WindowsAutopilotInfo or paste its text.';

  @override
  String get enrollStep5Title => 'Assign group tag, primary user and groups';

  @override
  String get enrollStep5Body =>
      'Check what the QR codes brought along and choose the group tag, the primary user and the groups of the new device. Then add the device to the queue. Repeat steps 3 to 5 for every further device.';

  @override
  String get enrollStep6Title => 'Start the queue and wait until it is done';

  @override
  String get enrollStep6Body =>
      'Start the queue. The app imports all devices at the same time, waits until they are registered and applies your choices. The queue shows the status of every device. You can skip the waiting or leave the page; the enrollments go on while the app stays open. This usually takes a few minutes.';

  @override
  String get enrollStep7Title => 'Restart and continue with Autopilot';

  @override
  String get enrollStep7Body =>
      'When the queue says a device is ready, restart that device and continue with the Autopilot deployment.';

  @override
  String get enrollCopy => 'Copy';

  @override
  String get enrollCopied => 'Copied to the clipboard.';

  @override
  String get enrollScanButton => 'Scan hardware hash';

  @override
  String get enrollDemoSample => 'Use a sample hardware hash (demo)';

  @override
  String get hashScanTitle => 'Scan hardware hash';

  @override
  String get hashScanNotice =>
      'Point the camera at the QR codes on the new device. Every code is one part of the hardware hash. The order does not matter and repeated codes are ignored.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Part $received of $total';
  }

  @override
  String get hashWaitingFirst => 'Waiting for the first code …';

  @override
  String get hashImportCsv => 'Import CSV file';

  @override
  String get hashCsvTypeLabel => 'CSV or text file';

  @override
  String get hashManualHint =>
      'Or paste the CSV text of Get-WindowsAutopilotInfo, or the text of a code.';

  @override
  String get hashManualLabel => 'Hardware hash data';

  @override
  String get enrollNewDeviceTitle => 'New device';

  @override
  String get enrollSerialLabel => 'Serial number';

  @override
  String enrollHashLength(Object length) {
    return 'Hardware hash: $length characters';
  }

  @override
  String get enrollSettingsIntro =>
      'Choose what the device gets. All of this is optional. Values from the QR codes are already filled in.';

  @override
  String enrollPlannedName(Object name) {
    return 'Planned device name: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'The group tag “$tag” from the QR codes is not used in this tenant yet.';
  }

  @override
  String get enrollTagFromCodeAction => 'Review new group tag';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Not found in this tenant, please choose again: $items';
  }

  @override
  String get enrollUserTitle => 'Primary user';

  @override
  String get enrollUserNone => 'No primary user';

  @override
  String get enrollGroupsTitle => 'Groups';

  @override
  String get enrollGroupsHelp =>
      'The device is added to these security groups once it is registered. Groups with dynamic membership are not offered.';

  @override
  String get enrollNoGroups => 'No groups selected';

  @override
  String get enrollAddGroup => 'Add group';

  @override
  String get enrollRemoveGroup => 'Remove group';

  @override
  String get groupPickerTitle => 'Search groups in tenant';

  @override
  String get groupPickerLabel => 'Group name (prefix)';

  @override
  String get groupPickerLimit =>
      'At most 25 results. Refine the search if needed.';

  @override
  String get enrollStart => 'Add to queue';

  @override
  String get enrollConfirmTitle => 'Start the enrollment?';

  @override
  String get enrollConfirmAction => 'Start';

  @override
  String get enrollStepCheck => 'Check that the device is not registered yet';

  @override
  String get enrollStepImport => 'Import the hardware hash';

  @override
  String get enrollStepRegister => 'Wait for the Autopilot registration';

  @override
  String get enrollStepGroupTag => 'Set group tag and planned device name';

  @override
  String get enrollStepUser => 'Assign the primary user';

  @override
  String get enrollStepGroups => 'Add the device to groups';

  @override
  String get enrollStepProfile => 'Wait for the deployment profile';

  @override
  String get enrollStatusWaiting => 'Waiting';

  @override
  String get enrollStatusRunning => 'Running';

  @override
  String get enrollStatusDone => 'Done';

  @override
  String get enrollStatusFailed => 'Failed';

  @override
  String get enrollStatusSkipped => 'Skipped';

  @override
  String get enrollSkipWait => 'Don’t wait any longer';

  @override
  String get enrollIncompleteTitle => 'Enrollment finished with problems';

  @override
  String get enrollIncompleteBody =>
      'Open the devices that need attention and check the steps marked as failed. A device may be registered anyway; you can finish the rest on its device page.';

  @override
  String get enrollOpenDevice => 'Open device page';

  @override
  String get enrollWaitAgain => 'Wait for the profile again';

  @override
  String get msgHashFormatInvalid =>
      'This is not hardware hash data from Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'The serial number in the hardware hash data is missing or invalid.';

  @override
  String get msgHashDataInvalid =>
      'The hardware hash is incomplete or not valid Base64 data.';

  @override
  String get msgHashPartInvalid =>
      'This QR code is not a valid part of a hardware hash.';

  @override
  String get msgHashPartsMismatch =>
      'The scanned parts do not fit together. Scan the series again from the start.';

  @override
  String get msgNoGroupsFound => 'No groups found.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'A device with serial number $serial is already registered in Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft rejected the hardware hash: $error (code $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'This took too long. The import may still finish in the background; check the device list later.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'The device could not be added to the group “$group”. Dynamic groups cannot take members directly.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'The Entra device object does not exist yet, so no group could be assigned. Add the groups later.';

  @override
  String get groupAccessTitle => 'Add new devices to groups';

  @override
  String get groupAccessBody =>
      'The browser sign-in also asks for the permissions Group.Read.All and GroupMember.ReadWrite.All. They need admin consent; without it the sign-in is blocked. The other sign-in methods use the permissions of the app registration.';

  @override
  String get navRecent => 'Recent';

  @override
  String get enrollQueueTitle => 'Enrollment queue';

  @override
  String get enrollQueueIntro =>
      'Scan several devices and add them to the queue, then start them all at once. The devices are enrolled in parallel and you see the status of every device here.';

  @override
  String get enrollQueueEmpty =>
      'The queue is empty. Scan a device and add it to the queue.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial was added to the queue.';
  }

  @override
  String get enrollQueueOpen => 'Open queue';

  @override
  String get enrollQueueStartAll => 'Start all';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Devices to start: $count.\n\nThe hardware hashes are imported into Windows Autopilot of this tenant and the devices are enrolled in parallel (at most $parallel at the same time). The app has to stay open until the enrollments are done.';
  }

  @override
  String get enrollWaitProfileTitle => 'Wait for the deployment profile';

  @override
  String get enrollWaitProfileHelp =>
      'When switched off, a device is finished as soon as it is registered and your choices are applied, without waiting for the deployment profile. Applies to enrollments that start afterwards.';

  @override
  String get enrollSkipWaitAll => 'Don’t wait any longer (all devices)';

  @override
  String get enrollQueueRemove => 'Remove from queue';

  @override
  String get enrollQueueRemoveTitle => 'Remove this device from the queue?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial is removed from the queue. A running enrollment is stopped. A device that was already imported stays registered in Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'Remove';

  @override
  String get enrollQueueClear => 'Remove all';

  @override
  String get enrollQueueClearTitle => 'Remove all devices from the queue?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Devices in the queue: $count. Running enrollments are stopped. Devices that were already imported stay registered in Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'All devices are ready';

  @override
  String get enrollQueueReadyBody =>
      'Restart the new devices now (in PowerShell: Restart-Computer, in the command window: shutdown /r /t 0) and continue with the Autopilot deployment.';

  @override
  String get enrollBackgroundNote =>
      'You can leave this page. The enrollments go on while the app stays open.';

  @override
  String get enrollStateQueued => 'In the queue';

  @override
  String get enrollStateRunning => 'In progress';

  @override
  String get enrollStateReady => 'Ready';

  @override
  String get enrollStateRegistered => 'Registered';

  @override
  String get enrollStateAttention => 'Needs attention';

  @override
  String get enrollStateFailed => 'Failed';

  @override
  String get enrollStateStopped => 'Stopped';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Step $step of $total: $name';
  }

  @override
  String get enrollHintReady =>
      'Restart the device (PowerShell: Restart-Computer) and continue with Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Registered and configured. The deployment profile was not awaited.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'The device $serial is already in the queue.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'Enter a whole number of hours from 1 to 720.';

  @override
  String get recentTitle => 'Recently enrolled devices';

  @override
  String get recentIntro =>
      'Devices that enrolled in Intune in the chosen period, newest first.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours h';
  }

  @override
  String get recentCustom => 'Custom';

  @override
  String get recentCustomLabel => 'Hours (1–720)';

  @override
  String get recentCustomApply => 'Show';

  @override
  String get recentRefresh => 'Refresh';

  @override
  String recentSummary(Object period, Object count) {
    return 'Enrolled in the last $period: $count';
  }

  @override
  String get recentEmpty => 'No device enrolled in this period.';

  @override
  String recentTruncated(Object count) {
    return 'Only $count devices were read. Choose a shorter period to see all devices.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes min ago';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours h ago';
  }

  @override
  String get recentComplianceOk => 'Compliant';

  @override
  String get recentComplianceNot => 'Not compliant';

  @override
  String get recentComplianceUnknown => 'Compliance unknown';

  @override
  String get recentDetailsTitle => 'Device details';

  @override
  String get recentHardwareLabel => 'Hardware';

  @override
  String get recentSystemLabel => 'Operating system';

  @override
  String get recentEnrolledLabel => 'Enrolled';

  @override
  String get recentNoAutopilot =>
      'This device is not registered in Windows Autopilot, so it has no group tag and no assigned user from Autopilot.';

  @override
  String get recentGroupsFailed =>
      'The groups could not be read. The permission Group.Read.All is probably missing (see Settings → Add new devices to groups).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'The codes change by themselves, every second by default. One round of $total codes takes about $seconds seconds at that speed. Keep the camera on the screen until all parts are collected.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Still missing: $parts';
  }

  @override
  String get hashStartOver => 'Start over';

  @override
  String get hashAutoScan =>
      'Scanning automatically: hold the camera still in front of the screen. A picture is checked about every second.';

  @override
  String get ownAppRegistration => 'Own app registration (optional)';

  @override
  String get ownAppRegistrationHint =>
      'Only needed if your organisation blocks the Microsoft client. Leave empty to use the built-in client.';
}
