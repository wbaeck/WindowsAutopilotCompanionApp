// -----------------------------------------------------------------------------
// File:        lib/domain/models.dart
// Module:      Domain
// Description: Immutable domain models, the QR/barcode payload parser for
//              Windows Autopilot pre-provisioning codes and the Windows device
//              name validator. Pure Dart: no I/O, no Flutter dependencies.
//
// History:
// | Version | Date       | Author                            | Change
// | 1.0.0   | 2026-10-20 | Wolfgang Bäck                     | Initial version.
// | 1.1.0   | 2026-10-22 | Wolfgang Bäck                     | English messages,
// |         |            |                                   | documentation,
// |         |            |                                   | copyWith helper.
// | 1.2.0   | 2026-10-24 | Wolfgang Bäck                     | Localizable
// |         |            |                                   | [MessageCode],
// |         |            |                                   | [AppFailure.of].
// | 1.3.0   | 2026-10-24 | Wolfgang Bäck                     | [AuthMethod] and
// |         |            |                                   | sign-in message
// |         |            |                                   | codes.
// | 1.4.0   | 2026-11-30 | Wolfgang Bäck                     | [AppLockTimeout]
// |         |            |                                   | and biometric
// |         |            |                                   | message codes.
// | 1.5.0   | 2026-11-30 | Wolfgang Bäck                     | [IntuneApp],
// |         |            |                                   | [extractGuid].
// | 1.6.0   | 2026-11-30 | Wolfgang Bäck                     | [findGroupTag] and
// |         |            |                                   | [newGroupTagIssue]
// |         |            |                                   | for the group tag
// |         |            |                                   | dropdown.
// | 1.7.0   | 2026-12-01 | Wolfgang Bäck                     | Enrollment:
// |         |            |                                   | [DirectoryGroup],
// |         |            |                                   | [ImportState],
// |         |            |                                   | hardware hash
// |         |            |                                   | message codes.
// | 1.8.0   | 2026-12-01 | Wolfgang Bäck                     | [EnrolledDevice],
// |         |            |                                   | [EnrolledList],
// |         |            |                                   | queue message
// |         |            |                                   | codes.
// | 1.9.0   | 2026-12-01 | Wolfgang Bäck                     | [EnrolledDetails]
// |         |            |                                   | and the Entra
// |         |            |                                   | device ID of an
// |         |            |                                   | [EnrolledDevice].
// | 1.10.0  | 2026-12-02 | Wolfgang Bäck                     | Built-in public
// |         |            |                                   | client is Graph
// |         |            |                                   | Command Line Tools.
// | 1.11.0  | 2026-12-02 | Wolfgang Bäck                     | Browser sign-in
// |         |            |                                   | accepts a tenant
// |         |            |                                   | domain (built-in
// |         |            |                                   | client, no IDs).
// -----------------------------------------------------------------------------

import 'dart:convert';

/// Matches a canonical GUID such as `11111111-1111-4111-8111-111111111111`.
final guidPattern = RegExp(
  r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
);

final _controlCharacters = RegExp(r'[\x00-\x1f]');

/// How the app authenticates against the Microsoft tenant.
enum AuthMethod {
  /// Delegated user sign-in in the system browser (authorization code with
  /// PKCE). Supports MFA and Conditional Access. Needs only the user name:
  /// the tenant is taken from its domain and the built-in public client is
  /// used. An own app registration (tenant and app ID) is optional.
  interactive,

  /// Delegated user sign-in with a device code: the user opens
  /// microsoft.com/devicelogin on any device, enters the code and signs in
  /// there, including MFA. Needs no IDs; the tenant is taken from the user
  /// name and the built-in public client is used.
  deviceCode,

  /// Delegated user sign-in with user name and password (resource owner
  /// password credentials). No MFA: the sign-in continues as [deviceCode] when
  /// Microsoft asks for it. Needs no IDs either.
  password,

  /// App-only access of an enterprise app registration with a client secret
  /// (client credentials). Uses application permissions, no signed-in user.
  enterpriseApp;

  /// Parses a stored [name]; unknown values fall back to [interactive].
  static AuthMethod fromName(String? name) => AuthMethod.values.firstWhere(
    (method) => method.name == name,
    orElse: () => AuthMethod.interactive,
  );
}

/// How long the app may stay in the background before the app lock asks for
/// the biometric (or device credential) check again.
enum AppLockTimeout {
  immediately(Duration.zero),
  oneMinute(Duration(minutes: 1)),
  fiveMinutes(Duration(minutes: 5)),
  fifteenMinutes(Duration(minutes: 15));

  const AppLockTimeout(this.duration);

  final Duration duration;

  /// Parses a stored [name]; unknown values fall back to [oneMinute].
  static AppLockTimeout fromName(String? name) =>
      AppLockTimeout.values.firstWhere(
        (timeout) => timeout.name == name,
        orElse: () => AppLockTimeout.oneMinute,
      );
}

/// Stable identifier of a user-facing message.
///
/// Every code carries its English text (used for logs, tests and as fallback)
/// with positional `{0}`, `{1}` placeholders. The UI translates a code with
/// `AppLocalizations.message` (see `lib/l10n/localized_messages.dart`), so
/// each new code needs one ARB entry per language.
enum MessageCode {
  // Input validation.
  guidInvalid('Please enter a valid GUID.'),
  deviceNameInvalid(
    '1–15 characters: letters, digits, hyphen; not digits only.',
  ),
  groupTagTooLong('Group tag: maximum 128 characters.'),
  noControlCharacters('No control characters allowed.'),
  controlCharactersNotAllowed('Control characters are not allowed.'),
  scanEmpty('Please enter or scan a code.'),
  scanTooLarge('The code is too large (max. 16 KB).'),
  pickerQueryTooShort('Please enter at least two characters.'),
  searchTooShort('Enter at least two characters to search.'),

  // Scanned device codes.
  codeEmptyOrTooLarge('The code is empty or too large (max. 16 KB).'),
  multiBlockUnsupported(
    'Multi-block QR codes are not supported. Scan the serial number instead.',
  ),
  codeFieldInvalid('Invalid field in device code: {0}.'),
  ztdIdInvalid('ZtdId in the QR code is not a valid GUID.'),
  tenantIdInvalid('TenantId in the QR code is not a valid GUID.'),
  codeWithoutIdentifier(
    'No ZtdId, SerialNumber or DeviceName found in the QR code.',
  ),
  textCodeInvalid('The text code is too long or contains control characters.'),
  urlRejected('Web addresses are not device codes and are never opened.'),
  jsonInvalid('The QR code does not contain valid JSON.'),
  jsonObjectRequired('A device code must contain a JSON object.'),
  tenantMismatch(
    'This QR code belongs to a different tenant. No request was sent.',
  ),
  nameOnlyCode(
    'The code only contains a device name. Please scan a serial number or pre-provisioning code.',
  ),
  noNameInCode('No device name in this code. Please scan a name label.'),

  // Sign-in.
  guidsRequired('Tenant ID and client ID must be valid GUIDs.'),
  invalidCallback('Invalid sign-in callback address.'),
  browserNotOpened('The system browser could not be opened.'),
  signInExpired('The sign-in has expired.'),
  signInUnmatched('The sign-in response could not be matched.'),
  signInRejected(
    'Microsoft sign-in rejected: {0}. Check tenant, permissions and Conditional Access.',
  ),
  noAuthCode('Microsoft returned no authorization code.'),
  signInDiscarded('This sign-in was discarded.'),
  signInCancelled('Sign-in cancelled or browser error ({0}).'),
  signInNoNetwork('No network connection for the sign-in.'),
  signInUnreachable('Microsoft sign-in is not reachable.'),
  signInTimeout('The Microsoft sign-in timed out.'),
  tokenRequestFailed(
    'Token request failed (HTTP {0}). Sign in again and check admin consent.',
  ),
  tokenInvalid('Invalid token response from Microsoft.'),
  tokenIncomplete('Incomplete token response from Microsoft.'),
  sessionExpired('The session has expired. Please sign in again.'),
  sessionEnded('The app session has already ended.'),
  renewNoNetwork('No connection to renew the sign-in.'),
  renewUnreachable('Sign-in service not reachable. Try again.'),
  renewTimeout('Renewing the session timed out.'),
  signInResponseInvalid('The sign-in response was invalid. Try again.'),
  fieldRequired('This field is required.'),
  invalidCredentials('Invalid user name or password.'),
  mfaRequired(
    'This account requires multi-factor authentication. Use "User sign-in (browser)" instead.',
  ),
  conditionalAccessBlocked(
    'A Conditional Access policy blocked the sign-in. Use "User sign-in (browser)" or ask your administrator.',
  ),
  consentRequired(
    'Consent for the app permissions is missing. Ask your administrator to grant admin consent.',
  ),
  clientSecretInvalid(
    'The client secret is invalid. Enter the secret value, not the secret ID.',
  ),
  clientSecretExpired(
    'The client secret has expired. Create a new secret in the app registration.',
  ),
  appNotFound(
    'The sign-in app is not available in this tenant. Ask your administrator to allow it, or use the browser sign-in with your own app registration.',
  ),
  deviceCodeExpired(
    'The code expired before the sign-in was completed. Try again.',
  ),
  deviceCodeDeclined('The sign-in was declined.'),
  tenantNotFound(
    'The tenant was not found. Check the tenant ID or the domain of the user name.',
  ),
  usernameInvalid(
    'Enter the user name as name@company.com so the tenant can be found.',
  ),
  publicClientFlowDisabled(
    'Enable "Allow public client flows" in the app registration to use user name and password.',
  ),
  credentialStoreFailed(
    'Credentials could not be saved or read securely on this device.',
  ),

  // App lock (biometric / device credential).
  biometricUnsupported(
    'This device has no fingerprint, face or screen lock that the app can use.',
  ),
  biometricNotEnrolled(
    'No fingerprint, face or screen lock is set up on this device. Set one up in the device settings first.',
  ),
  biometricFailed('The identity could not be verified. Please try again.'),
  biometricLockedOut(
    'Too many failed attempts. Wait a moment or unlock the device with its PIN, then try again.',
  ),

  // Intune app lookup and group tag list.
  appQueryInvalid(
    'Enter an app ID (GUID) or at least two characters of the app name.',
  ),
  intuneAppNotFound('No Intune app with this ID was found.'),
  invalidAppId('Invalid app ID. No request was sent.'),

  // Saved configuration.
  configLoadFailed(
    'Saved configuration could not be loaded. Enter the IDs again.',
  ),
  configSaveFailed('The configuration could not be saved.'),
  configDeleteFailed('Saved configuration could not be deleted.'),

  // Microsoft Graph. Arguments: status, retry-after, request ID.
  graphHttp('HTTP {0}'),
  untrustedEndpoint('Untrusted Graph continuation address blocked.'),
  invalidDeviceId('Invalid device ID. No request was sent.'),
  graphNoNetwork(
    'No network connection. Changes are not confirmed; reload before retrying.',
  ),
  graphUnreachable('Graph is not reachable. Reload before saving again.'),
  graphTimeout(
    'Timeout. The server may already have applied changes. Please reload.',
  ),
  graphUnreadable('The Graph response could not be read.'),
  graphUnexpectedFormat('Unexpected data format from Microsoft Graph.'),
  demoDeviceNotFound('Demo device not found.'),

  // Device editing.
  configChanged(
    'The configuration was changed in the meantime. Please reload and review your draft again.',
  ),
  assignmentChanged(
    'The user assignment was changed in the meantime. Please reload.',
  ),
  noUsersFound('No users found.'),

  // Images and camera.
  imageFormat('Please use a PNG or JPEG image.'),
  imageTooLarge('Invalid or too large image (max. 25 megapixels).'),
  imageCorrupt('The image file is corrupt or not supported.'),
  imageUnreadable('The image could not be read.'),
  noCodeFound(
    'No readable QR code or barcode found. Move closer, avoid glare and try again.',
  ),
  cameraNotFound('No camera found. Use image import instead.'),
  cameraUnavailable('Camera not available ({0}).'),
  imageFileTooLarge('The image is too large. Maximum 20 MB.'),
  imageFileUnopenable('The image file could not be opened.'),
  imageSelectionUnavailable('Image selection not available ({0}).'),
  captureFailed('Capture failed ({0}).'),
  captureProcessFailed('The temporary capture could not be processed.'),
  captureDeleteFailed(
    'Temporary capture could not be deleted. Check the app cache.',
  ),

  // Enrolling new devices (hardware hash import).
  hashFormatInvalid(
    'This is not hardware hash data from Get-WindowsAutopilotInfo.',
  ),
  hashSerialInvalid(
    'The serial number in the hardware hash data is missing or invalid.',
  ),
  hashDataInvalid('The hardware hash is incomplete or not valid Base64 data.'),
  hashPartInvalid('This QR code is not a valid part of a hardware hash.'),
  hashPartsMismatch(
    'The scanned parts do not fit together. Scan the series again from the start.',
  ),
  noGroupsFound('No groups found.'),
  enrollAlreadyRegistered(
    'A device with serial number {0} is already registered in Autopilot.',
  ),
  enrollImportFailed('Microsoft rejected the hardware hash: {0} (code {1}).'),
  enrollTimeout(
    'This took too long. The import may still finish in the background; check the device list later.',
  ),
  enrollGroupAddFailed(
    'The device could not be added to the group “{0}”. Dynamic groups cannot take members directly.',
  ),
  enrollEntraObjectMissing(
    'The Entra device object does not exist yet, so no group could be assigned. Add the groups later.',
  ),
  enrollQueueDuplicate('The device {0} is already in the queue.'),
  recentHoursInvalid('Enter a whole number of hours from 1 to 720.');

  const MessageCode(this.english);

  /// English text with `{0}`, `{1}` placeholders.
  final String english;
}

/// English description of an HTTP [status] returned by Microsoft Graph.
String describeHttpStatus(int status, {String? retryAfter}) => switch (status) {
  401 => 'Session expired. Please sign in again.',
  403 => 'Permission missing. Check admin consent, Intune role and license.',
  404 => 'Device not found. Check the code and the active tenant.',
  409 => 'Conflict with another change. Reload the device.',
  429 =>
    'Microsoft is throttling requests. Retry after ${retryAfter ?? 'a few'} seconds.',
  _ => 'Microsoft Graph rejected the request. Reload before retrying changes.',
};

/// User-facing failure. [message] is the English text; it is safe to display
/// and never contains tokens or raw server responses. When [code] is set the
/// UI shows the translation of [code] with [args] instead.
class AppFailure implements Exception {
  const AppFailure(this.message, {this.code, this.args = const []});

  /// Creates a failure from a [MessageCode] and its positional [args].
  factory AppFailure.of(MessageCode code, [List<Object?> args = const []]) =>
      AppFailure(_english(code, args), code: code, args: args);

  final String message;
  final MessageCode? code;
  final List<Object?> args;

  static String _english(MessageCode code, List<Object?> args) {
    if (code == MessageCode.graphHttp) {
      final requestId = args[2];
      return 'HTTP ${args[0]}: '
          '${describeHttpStatus(args[0] as int, retryAfter: args[1] as String?)}'
          '${requestId == null ? '' : ' Request ID: $requestId'}';
    }
    var text = code.english;
    for (var i = 0; i < args.length; i++) {
      text = text.replaceAll('{$i}', '${args[i]}');
    }
    return text;
  }

  @override
  String toString() => message;
}

/// Public client configuration of the customer's own Entra app registration.
class TenantConfig {
  const TenantConfig({required this.tenantId, required this.clientId});

  final String tenantId;
  final String clientId;

  /// Both identifiers must be GUIDs; domain names are intentionally rejected.
  bool get isValid =>
      guidPattern.hasMatch(tenantId) && guidPattern.hasMatch(clientId);

  /// Whether this configuration is acceptable for [method]. The user sign-ins
  /// may address the tenant by its domain name, which is taken from the user
  /// name; the enterprise app needs GUIDs.
  bool isValidFor(AuthMethod method) => method != AuthMethod.enterpriseApp
      ? guidPattern.hasMatch(clientId) &&
            (guidPattern.hasMatch(tenantId) || isTenantDomain(tenantId))
      : isValid;
}

/// Application ID of the Microsoft first-party public client "Microsoft Graph
/// Command Line Tools" (the client of `Connect-MgGraph`). It exists in every
/// tenant, so the code and the user name sign-in need no app registration.
/// The former "Microsoft Intune PowerShell" client (d1ddf0e4-…) was retired by
/// Microsoft and fails with AADSTS700016. Override at build time with
/// `--dart-define=PUBLIC_CLIENT_ID=`.
const defaultPublicClientId = String.fromEnvironment(
  'PUBLIC_CLIENT_ID',
  defaultValue: '14d82eec-204b-4c2f-b7e8-296a70dab67e',
);

final _domainPattern = RegExp(
  r'^(?=.{1,253}$)[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?'
  r'(\.[a-zA-Z0-9]([a-zA-Z0-9-]{0,61}[a-zA-Z0-9])?)+$',
);

/// True for a plain DNS name such as `contoso.com` (no scheme, path or port).
bool isTenantDomain(String value) => _domainPattern.hasMatch(value);

/// Tenant domain of a user name like `alex@contoso.com`, or `null` when the
/// text has no usable domain part.
String? tenantDomainOf(String username) {
  final text = username.trim();
  final at = text.lastIndexOf('@');
  if (at <= 0) return null;
  final domain = text.substring(at + 1).toLowerCase();
  return isTenantDomain(domain) ? domain : null;
}

/// A Windows Autopilot device identity as returned by Microsoft Graph.
class AutopilotDevice {
  const AutopilotDevice({
    required this.id,
    required this.serial,
    this.name = '',
    this.groupTag = '',
    this.manufacturer = '',
    this.model = '',
    this.userPrincipalName = '',
    this.userDisplayName = '',
    this.enrollmentState = '',
    this.managedDeviceId = '',
    this.entraDeviceId = '',
    this.profileStatus = '',
  });

  /// Maps a `windowsAutopilotDeviceIdentity` JSON object. Missing optional
  /// properties become empty strings so the UI never has to handle nulls.
  factory AutopilotDevice.fromJson(Map<String, dynamic> json) =>
      AutopilotDevice(
        id: json['id'] as String,
        serial: json['serialNumber'] as String? ?? '',
        name: json['displayName'] as String? ?? '',
        groupTag: json['groupTag'] as String? ?? '',
        manufacturer: json['manufacturer'] as String? ?? '',
        model: json['model'] as String? ?? '',
        userPrincipalName: json['userPrincipalName'] as String? ?? '',
        userDisplayName: json['addressableUserName'] as String? ?? '',
        enrollmentState: json['enrollmentState'] as String? ?? '',
        managedDeviceId: json['managedDeviceId'] as String? ?? '',
        entraDeviceId: json['azureActiveDirectoryDeviceId'] as String? ?? '',
        profileStatus:
            json['deploymentProfileAssignmentStatus'] as String? ?? '',
      );

  /// Autopilot identity ID (also called ZtdId in pre-provisioning QR codes).
  final String id;

  /// Hardware serial number. Read-only in Autopilot.
  final String serial;

  /// Planned Windows device name applied during deployment.
  final String name;
  final String groupTag;
  final String manufacturer;
  final String model;
  final String userPrincipalName;
  final String userDisplayName;
  final String enrollmentState;

  /// Intune managed device ID; empty or all zeros before enrollment.
  final String managedDeviceId;

  /// Entra `deviceId` (not the directory object ID).
  final String entraDeviceId;

  /// Graph `deploymentProfileAssignmentStatus`, e.g. `assignedInSync`.
  final String profileStatus;

  /// True once an Autopilot deployment profile is assigned to the device.
  bool get profileAssigned => profileStatus.startsWith('assigned');

  /// True when [entraDeviceId] is a real ID (not empty, not all zeros).
  bool get hasEntraDevice =>
      entraDeviceId.isNotEmpty &&
      entraDeviceId != '00000000-0000-0000-0000-000000000000';

  /// Returns a copy with the given configurable values replaced.
  AutopilotDevice copyWith({
    String? name,
    String? groupTag,
    String? userPrincipalName,
    String? userDisplayName,
    String? profileStatus,
  }) => AutopilotDevice(
    id: id,
    serial: serial,
    name: name ?? this.name,
    groupTag: groupTag ?? this.groupTag,
    manufacturer: manufacturer,
    model: model,
    userPrincipalName: userPrincipalName ?? this.userPrincipalName,
    userDisplayName: userDisplayName ?? this.userDisplayName,
    enrollmentState: enrollmentState,
    managedDeviceId: managedDeviceId,
    entraDeviceId: entraDeviceId,
    profileStatus: profileStatus ?? this.profileStatus,
  );
}

/// Minimal directory user used for Autopilot user assignment.
class DirectoryUser {
  const DirectoryUser({
    required this.id,
    required this.name,
    required this.upn,
  });

  factory DirectoryUser.fromJson(Map<String, dynamic> json) => DirectoryUser(
    id: json['id'] as String,
    name: json['displayName'] as String? ?? '',
    upn: json['userPrincipalName'] as String? ?? '',
  );

  final String id;
  final String name;
  final String upn;
}

/// A security group of the tenant that a device can be added to.
class DirectoryGroup {
  const DirectoryGroup({
    required this.id,
    required this.name,
    this.description = '',
    this.assignable = true,
  });

  /// Maps a Graph `group` JSON object. [assignable] is false for dynamic
  /// groups and Microsoft 365 groups, which cannot take devices directly.
  factory DirectoryGroup.fromJson(Map<String, dynamic> json) {
    final types = (json['groupTypes'] as List? ?? const []).cast<String>();
    return DirectoryGroup(
      id: json['id'] as String,
      name: json['displayName'] as String? ?? '',
      description: json['description'] as String? ?? '',
      assignable:
          (json['securityEnabled'] as bool? ?? true) &&
          !types.contains('DynamicMembership') &&
          !types.contains('Unified'),
    );
  }

  final String id;
  final String name;
  final String description;
  final bool assignable;
}

/// Status of an imported hardware hash reported by the Device Directory
/// Service (`importedWindowsAutopilotDeviceIdentityImportStatus`).
enum ImportStatus {
  unknown,
  pending,
  partial,
  complete,
  error;

  static ImportStatus fromName(String? name) => ImportStatus.values.firstWhere(
    (status) => status.name == name,
    orElse: () => ImportStatus.unknown,
  );

  /// True while Microsoft still processes the hash.
  bool get inProgress => this == pending || this == partial || this == unknown;
}

/// State of one hardware hash import.
class ImportState {
  const ImportState({
    required this.status,
    this.registrationId = '',
    this.errorCode = 0,
    this.errorName = '',
  });

  /// Maps an `importedWindowsAutopilotDeviceIdentity` JSON object.
  factory ImportState.fromJson(Map<String, dynamic> json) {
    final state = json['state'] as Map<String, dynamic>? ?? const {};
    return ImportState(
      status: ImportStatus.fromName(state['deviceImportStatus'] as String?),
      registrationId: state['deviceRegistrationId'] as String? ?? '',
      errorCode: (state['deviceErrorCode'] as num?)?.toInt() ?? 0,
      errorName: state['deviceErrorName'] as String? ?? '',
    );
  }

  final ImportStatus status;

  /// Autopilot identity ID of the registered device once [status] is complete.
  final String registrationId;
  final int errorCode;
  final String errorName;
}

/// A device that enrolled in Intune (a `managedDevice`), shown in the list of
/// recently enrolled devices.
class EnrolledDevice {
  const EnrolledDevice({
    required this.id,
    required this.name,
    required this.enrolledAt,
    this.serial = '',
    this.userPrincipalName = '',
    this.userDisplayName = '',
    this.operatingSystem = '',
    this.osVersion = '',
    this.manufacturer = '',
    this.model = '',
    this.complianceState = '',
    this.entraDeviceId = '',
  });

  /// Maps a Graph `managedDevice` JSON object; `null` without a valid
  /// `enrolledDateTime`. Missing optional properties become empty strings.
  static EnrolledDevice? tryFromJson(Map<String, dynamic> json) {
    final enrolled = DateTime.tryParse(
      json['enrolledDateTime'] as String? ?? '',
    );
    final id = json['id'];
    if (enrolled == null || id is! String) return null;
    return EnrolledDevice(
      id: id,
      name: json['deviceName'] as String? ?? '',
      enrolledAt: enrolled.toUtc(),
      serial: json['serialNumber'] as String? ?? '',
      userPrincipalName: json['userPrincipalName'] as String? ?? '',
      userDisplayName: json['userDisplayName'] as String? ?? '',
      operatingSystem: json['operatingSystem'] as String? ?? '',
      osVersion: json['osVersion'] as String? ?? '',
      manufacturer: json['manufacturer'] as String? ?? '',
      model: json['model'] as String? ?? '',
      complianceState: json['complianceState'] as String? ?? '',
      entraDeviceId: json['azureADDeviceId'] as String? ?? '',
    );
  }

  final String id;
  final String name;

  /// Enrollment time in UTC.
  final DateTime enrolledAt;
  final String serial;
  final String userPrincipalName;
  final String userDisplayName;
  final String operatingSystem;
  final String osVersion;
  final String manufacturer;
  final String model;

  /// Graph `complianceState`, e.g. `compliant`.
  final String complianceState;

  /// Entra `deviceId` (`azureADDeviceId`); empty when unknown.
  final String entraDeviceId;
}

/// What the list of recently enrolled devices shows when a device is opened:
/// the Autopilot group tag and assigned user and the Entra groups of the device.
class EnrolledDetails {
  const EnrolledDetails({
    this.hasAutopilot = false,
    this.groupTag = '',
    this.userName = '',
    this.userUpn = '',
    this.groups = const [],
    this.groupsFailure,
  });

  /// True when the device is registered in Windows Autopilot (the group tag
  /// and the assigned user come from there).
  final bool hasAutopilot;
  final String groupTag;

  /// Autopilot assigned user, or the Intune primary user when there is none.
  final String userName;
  final String userUpn;

  /// Display names of the Entra groups the device is a member of, sorted.
  final List<String> groups;

  /// Why [groups] could not be read (usually a missing permission), or `null`.
  final AppFailure? groupsFailure;
}

/// Devices enrolled in a period, newest first. [truncated] is true when the
/// tenant has more devices than were read.
class EnrolledList {
  const EnrolledList(this.devices, {this.truncated = false});

  final List<EnrolledDevice> devices;
  final bool truncated;
}

/// Related Intune and Entra records. Either may be null during
/// pre-provisioning because those objects do not exist yet.
class DeviceContext {
  const DeviceContext({this.intune, this.entra});

  final Map<String, dynamic>? intune;
  final Map<String, dynamic>? entra;
}

/// An Intune app (`mobileApp`) as shown by the app lookup. The lookup helps to
/// identify the app behind an ID from the Intune Management Extension log, for
/// example the app that fails during the Enrollment Status Page.
class IntuneApp {
  const IntuneApp({
    required this.id,
    required this.name,
    this.publisher = '',
    this.description = '',
    this.kind = '',
    this.created,
    this.modified,
    this.assigned = false,
    this.publishingState = '',
  });

  /// Maps a Graph `mobileApp` JSON object (or a derived type such as
  /// `win32LobApp`). Missing optional properties become empty values.
  factory IntuneApp.fromJson(Map<String, dynamic> json) => IntuneApp(
    id: json['id'] as String,
    name: json['displayName'] as String? ?? '',
    publisher: json['publisher'] as String? ?? '',
    description: json['description'] as String? ?? '',
    kind: (json['@odata.type'] as String? ?? '').replaceFirst(
      '#microsoft.graph.',
      '',
    ),
    created: DateTime.tryParse(json['createdDateTime'] as String? ?? ''),
    modified: DateTime.tryParse(json['lastModifiedDateTime'] as String? ?? ''),
    assigned: json['isAssigned'] as bool? ?? false,
    publishingState: json['publishingState'] as String? ?? '',
  );

  final String id;
  final String name;
  final String publisher;
  final String description;

  /// Graph type without namespace, e.g. `win32LobApp` or `winGetApp`.
  final String kind;
  final DateTime? created;
  final DateTime? modified;

  /// True when the app has at least one assignment.
  final bool assigned;

  /// Graph `publishingState`, e.g. `published`.
  final String publishingState;
}

/// Returns the first GUID found in [text] (case-insensitive, braces and
/// surrounding log text allowed), or `null`. Lets users paste a whole log line.
String? extractGuid(String text) {
  final match = RegExp(
    r'[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}',
  ).firstMatch(text);
  return match?.group(0)?.toLowerCase();
}

/// Looks up [input] among the [known] group tags: an exact match wins, else a
/// match ignoring case (so "zurich" selects the existing "Zurich" and no
/// near-duplicate tag is created). Returns `null` when the tag is new.
String? findGroupTag(Iterable<String> known, String input) {
  final wanted = input.trim();
  for (final tag in known) {
    if (tag == wanted) return tag;
  }
  final lower = wanted.toLowerCase();
  for (final tag in known) {
    if (tag.toLowerCase() == lower) return tag;
  }
  return null;
}

/// Validates a group tag that is typed in as a new tag: required, at most 128
/// characters, no control characters. Returns `null` when valid.
MessageCode? newGroupTagIssue(String? value) =>
    requiredIssue(value) ?? groupTagIssue(value);

/// Longest period (in hours) of the list of recently enrolled devices.
const maxRecentHours = 720;

/// Whole hours from [text] (1 to [maxRecentHours]), or `null` when invalid.
int? parseRecentHours(String? text) {
  final hours = int.tryParse((text ?? '').trim());
  return hours == null || hours < 1 || hours > maxRecentHours ? null : hours;
}

/// Returns [MessageCode.recentHoursInvalid] for a bad custom period.
MessageCode? recentHoursIssue(String? value) =>
    parseRecentHours(value) == null ? MessageCode.recentHoursInvalid : null;

/// One page of Autopilot devices plus the Graph continuation link.
class DevicePage {
  const DevicePage(this.devices, this.nextLink);

  final List<AutopilotDevice> devices;
  final Uri? nextLink;
}

/// Parsed content of a scanned QR code, barcode or typed text.
///
/// Supported inputs:
/// * Original companion format `{"ZtdId": "<guid>"}`.
/// * Single block format `{"TenantId": ..., "BlockSequence": {...}}`.
/// * The same JSON wrapped once in a JSON string.
/// * Plain text (serial number or device name label), max. 256 characters.
class ScanPayload {
  const ScanPayload({
    required this.raw,
    this.autopilotId,
    this.serial,
    this.deviceName,
    this.tenantId,
  });

  /// Maximum accepted payload size; larger inputs are rejected unparsed.
  static const maxLength = 16384;

  final String raw;
  final String? autopilotId;
  final String? serial;
  final String? deviceName;
  final String? tenantId;

  /// Parses and validates [input]. Throws [AppFailure] with a displayable
  /// reason for every rejected input; nothing is executed or opened.
  factory ScanPayload.parse(String input) {
    final raw = input.trim();
    if (raw.isEmpty || raw.length > maxLength) {
      throw AppFailure.of(MessageCode.codeEmptyOrTooLarge);
    }
    if (!raw.startsWith('{') && !raw.startsWith('"')) {
      return _parsePlainText(raw);
    }
    final data = _decodeJsonObject(raw);
    Map<String, dynamic> lowerKeys(Map<String, dynamic> value) =>
        value.map((key, value) => MapEntry(key.toLowerCase(), value));
    final root = lowerKeys(data);
    final block = root['blocksequence'];
    final fields = block is Map<String, dynamic> ? lowerKeys(block) : root;
    if (fields['totalblocks'] != null && fields['totalblocks'] != 1) {
      throw AppFailure.of(MessageCode.multiBlockUnsupported);
    }
    String? text(String key) {
      final value = fields[key] ?? root[key];
      if (value == null || value == '') return null;
      if (value is! String ||
          value.length > 256 ||
          value.contains(_controlCharacters)) {
        throw AppFailure.of(MessageCode.codeFieldInvalid, [key]);
      }
      return value.trim();
    }

    final id = text('ztdid');
    final tenant = text('tenantid');
    if (id != null && !guidPattern.hasMatch(id)) {
      throw AppFailure.of(MessageCode.ztdIdInvalid);
    }
    if (tenant != null && !guidPattern.hasMatch(tenant)) {
      throw AppFailure.of(MessageCode.tenantIdInvalid);
    }
    final serial = text('serialnumber');
    final name = text('devicename') ?? text('displayname');
    if (id == null && serial == null && name == null) {
      throw AppFailure.of(MessageCode.codeWithoutIdentifier);
    }
    return ScanPayload(
      raw: raw,
      autopilotId: id,
      serial: serial,
      deviceName: name,
      tenantId: tenant,
    );
  }

  static ScanPayload _parsePlainText(String raw) {
    if (raw.length > 256 || raw.contains(_controlCharacters)) {
      throw AppFailure.of(MessageCode.textCodeInvalid);
    }
    if (raw.contains('://')) {
      throw AppFailure.of(MessageCode.urlRejected);
    }
    return ScanPayload(raw: raw, serial: raw);
  }

  static Map<String, dynamic> _decodeJsonObject(String raw) {
    dynamic decoded;
    try {
      decoded = jsonDecode(raw);
      // Some generators wrap the JSON object in an additional JSON string.
      if (decoded is String) decoded = jsonDecode(decoded);
    } on FormatException {
      throw AppFailure.of(MessageCode.jsonInvalid);
    }
    if (decoded is! Map<String, dynamic>) {
      throw AppFailure.of(MessageCode.jsonObjectRequired);
    }
    return decoded;
  }

  /// Rejects codes that explicitly belong to another tenant than the one
  /// the user is signed in to. Codes without a tenant are accepted, and so is
  /// every code while the active tenant is only known by its domain name.
  void verifyTenant(String activeTenant) {
    if (!guidPattern.hasMatch(activeTenant)) return;
    if (tenantId != null &&
        tenantId!.toLowerCase() != activeTenant.toLowerCase()) {
      throw AppFailure.of(MessageCode.tenantMismatch);
    }
  }
}

/// Validates a planned Windows (NetBIOS compatible) device name.
///
/// Returns `null` when valid. An empty value is valid and means "let the
/// deployment profile name the device". Otherwise 1–15 ASCII letters, digits
/// or hyphens, not starting/ending with a hyphen and not digits only.
String? validateDeviceName(String? value) => deviceNameIssue(value)?.english;

/// Code-based variant of [validateDeviceName] for localized UI.
MessageCode? deviceNameIssue(String? value) {
  final name = value?.trim() ?? '';
  if (name.isEmpty) return null;
  if (name.length > 15 ||
      !RegExp(r'^[a-zA-Z0-9](?:[a-zA-Z0-9-]*[a-zA-Z0-9])?$').hasMatch(name) ||
      RegExp(r'^\d+$').hasMatch(name)) {
    return MessageCode.deviceNameInvalid;
  }
  return null;
}

/// Validates an Autopilot group tag. Returns `null` when valid.
String? validateGroupTag(String? value) => groupTagIssue(value)?.english;

/// Code-based variant of [validateGroupTag] for localized UI.
MessageCode? groupTagIssue(String? value) {
  final tag = value ?? '';
  if (tag.trim().length > 128) return MessageCode.groupTagTooLong;
  if (tag.contains(_controlCharacters)) return MessageCode.noControlCharacters;
  return null;
}

/// Returns the problem of a tenant/client ID input, or `null` for a GUID.
MessageCode? guidIssue(String? value) =>
    guidPattern.hasMatch(value?.trim() ?? '') ? null : MessageCode.guidInvalid;

/// Returns [MessageCode.fieldRequired] for a blank [value], else `null`.
MessageCode? requiredIssue(String? value) =>
    (value ?? '').trim().isEmpty ? MessageCode.fieldRequired : null;

/// Validates a user name for user name and password sign-in: required and in
/// the form `name@company.com` so the tenant can be derived from it.
MessageCode? usernameIssue(String? value) {
  final blank = requiredIssue(value);
  if (blank != null) return blank;
  return tenantDomainOf(value!) == null ? MessageCode.usernameInvalid : null;
}
