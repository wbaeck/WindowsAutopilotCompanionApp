import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pa.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sw.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('bn'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fa'),
    Locale('fil'),
    Locale('fr'),
    Locale('hi'),
    Locale('id'),
    Locale('it'),
    Locale('ja'),
    Locale('ko'),
    Locale('mr'),
    Locale('ms'),
    Locale('nl'),
    Locale('pa'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('sw'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
  ];

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @tryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tryAgain;

  /// No description provided for @languageTooltip.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTooltip;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystem;

  /// No description provided for @demoWorkspaceName.
  ///
  /// In en, this message translates to:
  /// **'Demo Workspace'**
  String get demoWorkspaceName;

  /// No description provided for @noticeDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get noticeDismiss;

  /// No description provided for @brandLogoLabel.
  ///
  /// In en, this message translates to:
  /// **'Autopilot Companion logo'**
  String get brandLogoLabel;

  /// No description provided for @privacyButton.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacyButton;

  /// No description provided for @privacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy & app data'**
  String get privacyTitle;

  /// No description provided for @privacyBody.
  ///
  /// In en, this message translates to:
  /// **'The camera is only used inside the scanner. Images are processed on the device and are never uploaded to Carecon or Microsoft. Windows camera captures are deleted from the temporary app folder after decoding.\n\nDevice identifiers, device names and user assignments are exchanged directly with Microsoft Graph in the selected tenant for the requested management task. There are no ads and no analytics telemetry.\n\nThe tenant ID and public client ID are stored locally. Access tokens and device data stay in memory only. \"End app session\" deletes them but does not sign you out of Windows or of your Microsoft account in the browser.\n\nOnly if you switch on \"Save credentials\" in Settings, your user name, password or client secret are stored encrypted in the keychain or keystore of this device. You can delete them in Settings at any time.\n\nIf you switch on the app lock in Settings, the app opens only after your operating system has verified you with fingerprint, face or the device PIN. The app never receives or stores biometric data.\n\nThe app does not create user accounts. Work accounts are managed and deleted by your organisation. Microsoft may log sign-in and management events according to your tenant policies.'**
  String get privacyBody;

  /// No description provided for @privacyLicenses.
  ///
  /// In en, this message translates to:
  /// **'Open source licenses'**
  String get privacyLicenses;

  /// No description provided for @privacyClose.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get privacyClose;

  /// No description provided for @loginHeroChip.
  ///
  /// In en, this message translates to:
  /// **'PRE-PROVISIONING, REIMAGINED'**
  String get loginHeroChip;

  /// No description provided for @loginHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan.\nConfigure.\nDeploy.'**
  String get loginHeroTitle;

  /// No description provided for @loginHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From the white glove QR code to the right device configuration. One clear workflow for your IT team.'**
  String get loginHeroSubtitle;

  /// No description provided for @chipQrBarcode.
  ///
  /// In en, this message translates to:
  /// **'QR & barcode'**
  String get chipQrBarcode;

  /// No description provided for @loginTitle.
  ///
  /// In en, this message translates to:
  /// **'Your tenant.\nYour workspace.'**
  String get loginTitle;

  /// No description provided for @loginIntro.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Microsoft work account. Securely in the system browser, with MFA support.'**
  String get loginIntro;

  /// No description provided for @tenantIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Directory (tenant) ID'**
  String get tenantIdLabel;

  /// No description provided for @clientIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Application (client) ID'**
  String get clientIdLabel;

  /// No description provided for @clientSecretNote.
  ///
  /// In en, this message translates to:
  /// **'No app registration needed: the app uses the public Microsoft Graph Command Line Tools client from Microsoft. Your password and MFA are entered on the Microsoft page only. Never enter a client secret.'**
  String get clientSecretNote;

  /// No description provided for @signingIn.
  ///
  /// In en, this message translates to:
  /// **'Signing in …'**
  String get signingIn;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Microsoft'**
  String get signInButton;

  /// No description provided for @exploreDemo.
  ///
  /// In en, this message translates to:
  /// **'Explore offline demo'**
  String get exploreDemo;

  /// No description provided for @clearConfig.
  ///
  /// In en, this message translates to:
  /// **'Clear configuration'**
  String get clearConfig;

  /// No description provided for @accountFallback.
  ///
  /// In en, this message translates to:
  /// **'Microsoft account'**
  String get accountFallback;

  /// No description provided for @navWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Workspace'**
  String get navWorkspace;

  /// No description provided for @navConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get navConnection;

  /// No description provided for @endSessionTooltip.
  ///
  /// In en, this message translates to:
  /// **'End app session (does not sign out of Windows)'**
  String get endSessionTooltip;

  /// No description provided for @demoBanner.
  ///
  /// In en, this message translates to:
  /// **'DEMO • Fictional data only. No connection to Microsoft. Changes stay in memory until you leave this demo workspace.'**
  String get demoBanner;

  /// No description provided for @metricDevicesLoaded.
  ///
  /// In en, this message translates to:
  /// **'Devices loaded'**
  String get metricDevicesLoaded;

  /// No description provided for @metricLoadedMore.
  ///
  /// In en, this message translates to:
  /// **'Loaded • more available'**
  String get metricLoadedMore;

  /// No description provided for @metricOnDevice.
  ///
  /// In en, this message translates to:
  /// **'Processed on device'**
  String get metricOnDevice;

  /// No description provided for @metricOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get metricOffline;

  /// No description provided for @metricDelegated.
  ///
  /// In en, this message translates to:
  /// **'Delegated access'**
  String get metricDelegated;

  /// No description provided for @devicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Autopilot devices'**
  String get devicesTitle;

  /// No description provided for @reloadDevices.
  ///
  /// In en, this message translates to:
  /// **'Reload devices'**
  String get reloadDevices;

  /// No description provided for @searchSerialHint.
  ///
  /// In en, this message translates to:
  /// **'Search serial number'**
  String get searchSerialHint;

  /// No description provided for @emptyDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'No devices found'**
  String get emptyDevicesTitle;

  /// No description provided for @emptyDevicesError.
  ///
  /// In en, this message translates to:
  /// **'Devices could not be loaded'**
  String get emptyDevicesError;

  /// No description provided for @emptyDevicesBody.
  ///
  /// In en, this message translates to:
  /// **'Search by serial number or scan the pre-provisioning (White Glove) QR code.'**
  String get emptyDevicesBody;

  /// No description provided for @noGroupTag.
  ///
  /// In en, this message translates to:
  /// **'No group tag'**
  String get noGroupTag;

  /// No description provided for @loadMoreDevices.
  ///
  /// In en, this message translates to:
  /// **'Load more devices'**
  String get loadMoreDevices;

  /// No description provided for @heroKicker.
  ///
  /// In en, this message translates to:
  /// **'READY FOR THE NEXT CLIENT'**
  String get heroKicker;

  /// No description provided for @heroHeadline.
  ///
  /// In en, this message translates to:
  /// **'One scan.\nEverything in the right place.'**
  String get heroHeadline;

  /// No description provided for @heroBody.
  ///
  /// In en, this message translates to:
  /// **'Identify the device, review the assignment, adjust the configuration.\nYour pre-provisioning workflow without detours.'**
  String get heroBody;

  /// No description provided for @scanDeviceCode.
  ///
  /// In en, this message translates to:
  /// **'Scan device code'**
  String get scanDeviceCode;

  /// No description provided for @connectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Connection & transparency'**
  String get connectionTitle;

  /// No description provided for @connectionDetails.
  ///
  /// In en, this message translates to:
  /// **'Tenant: {tenant}\nAccount: {account}'**
  String connectionDetails(Object tenant, Object account);

  /// No description provided for @connectionBody.
  ///
  /// In en, this message translates to:
  /// **'Autopilot is the source of the planned device name, group tag and Autopilot user. Entra ID and Intune are read separately. Changes made here do not rename already managed Windows devices and do not change the Intune primary user.\n\nDuring the pre-provisioning phase Entra and Intune records may still be missing. The app never starts a deployment, reseal or restart.'**
  String get connectionBody;

  /// No description provided for @showPrivacyNotice.
  ///
  /// In en, this message translates to:
  /// **'Show privacy notice'**
  String get showPrivacyNotice;

  /// No description provided for @findDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Find device from code'**
  String get findDeviceTitle;

  /// No description provided for @findDeviceIntro.
  ///
  /// In en, this message translates to:
  /// **'The code does not perform any changes. Search in the currently signed-in tenant:'**
  String get findDeviceIntro;

  /// No description provided for @findAutopilotId.
  ///
  /// In en, this message translates to:
  /// **'Autopilot ID: {id}'**
  String findAutopilotId(Object id);

  /// No description provided for @findSerial.
  ///
  /// In en, this message translates to:
  /// **'Serial number: {serial}'**
  String findSerial(Object serial);

  /// No description provided for @notIncluded.
  ///
  /// In en, this message translates to:
  /// **'Not included'**
  String get notIncluded;

  /// No description provided for @findTenant.
  ///
  /// In en, this message translates to:
  /// **'Tenant: {tenant}'**
  String findTenant(Object tenant);

  /// No description provided for @findDeviceAction.
  ///
  /// In en, this message translates to:
  /// **'Find device'**
  String get findDeviceAction;

  /// No description provided for @configureDevice.
  ///
  /// In en, this message translates to:
  /// **'Configure device'**
  String get configureDevice;

  /// No description provided for @reloadState.
  ///
  /// In en, this message translates to:
  /// **'Reload state'**
  String get reloadState;

  /// No description provided for @demoDeviceBanner.
  ///
  /// In en, this message translates to:
  /// **'DEMO • No real devices are changed.'**
  String get demoDeviceBanner;

  /// No description provided for @newClient.
  ///
  /// In en, this message translates to:
  /// **'New client'**
  String get newClient;

  /// No description provided for @serialShort.
  ///
  /// In en, this message translates to:
  /// **'S/N {serial}'**
  String serialShort(Object serial);

  /// No description provided for @discardDraftTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard draft?'**
  String get discardDraftTitle;

  /// No description provided for @reloadDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Reloading discards your unsaved input.'**
  String get reloadDiscardBody;

  /// No description provided for @leaveDiscardBody.
  ///
  /// In en, this message translates to:
  /// **'Unsaved input is discarded when leaving.'**
  String get leaveDiscardBody;

  /// No description provided for @confirmDemo.
  ///
  /// In en, this message translates to:
  /// **'Apply in demo'**
  String get confirmDemo;

  /// No description provided for @confirmChange.
  ///
  /// In en, this message translates to:
  /// **'Confirm change'**
  String get confirmChange;

  /// No description provided for @reloadedDemo.
  ///
  /// In en, this message translates to:
  /// **'Data re-read from the demo. Cloud changes may become visible with a delay. Please verify the target values.'**
  String get reloadedDemo;

  /// No description provided for @reloadedCloud.
  ///
  /// In en, this message translates to:
  /// **'Data re-read from Microsoft. Cloud changes may become visible with a delay. Please verify the target values.'**
  String get reloadedCloud;

  /// No description provided for @saveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Autopilot configuration?'**
  String get saveConfirmTitle;

  /// No description provided for @saveConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Device: {serial}\nAutopilot ID: {id}\n\nPlanned name: {oldName} → {newName}\nGroup Tag: {oldTag} → {newTag}\n\nThis changes the Autopilot configuration, not the current name of an already managed Windows device. Profile and group assignments may change because of a new group tag.'**
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  );

  /// No description provided for @saveDoneDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo change applied. Reload to see the current state.'**
  String get saveDoneDemo;

  /// No description provided for @saveDoneCloud.
  ///
  /// In en, this message translates to:
  /// **'Microsoft accepted the change request (HTTP 204). This does not yet confirm that deployment and profiles picked it up. Please reload after a short wait.'**
  String get saveDoneCloud;

  /// No description provided for @assignRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Autopilot assignment?'**
  String get assignRemoveTitle;

  /// No description provided for @assignTitle.
  ///
  /// In en, this message translates to:
  /// **'Assign Autopilot user?'**
  String get assignTitle;

  /// No description provided for @assignConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Device: {serial}\n\nCurrent: {current}\nNew: {next}\n\nThis action only changes the Autopilot user, not the Intune primary user and not the owner of the Entra device.'**
  String assignConfirmBody(Object serial, Object current, Object next);

  /// No description provided for @notAssignedShort.
  ///
  /// In en, this message translates to:
  /// **'Not assigned'**
  String get notAssignedShort;

  /// No description provided for @noAssignmentShort.
  ///
  /// In en, this message translates to:
  /// **'No assignment'**
  String get noAssignmentShort;

  /// No description provided for @assignDoneDemo.
  ///
  /// In en, this message translates to:
  /// **'Assignment request stored in the demo. Please reload and verify the state.'**
  String get assignDoneDemo;

  /// No description provided for @assignDoneCloud.
  ///
  /// In en, this message translates to:
  /// **'Assignment request accepted by Microsoft. Please reload and verify the state.'**
  String get assignDoneCloud;

  /// No description provided for @scanNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan device name'**
  String get scanNameTitle;

  /// No description provided for @useScannedNameTitle.
  ///
  /// In en, this message translates to:
  /// **'Use scanned name?'**
  String get useScannedNameTitle;

  /// No description provided for @useScannedNameBody.
  ///
  /// In en, this message translates to:
  /// **'New draft: {name}\n\nNo cloud change yet.'**
  String useScannedNameBody(Object name);

  /// No description provided for @autopilotConfigTitle.
  ///
  /// In en, this message translates to:
  /// **'Autopilot configuration'**
  String get autopilotConfigTitle;

  /// No description provided for @autopilotConfigIntro.
  ///
  /// In en, this message translates to:
  /// **'Target values for the deployment. Serial number and hardware ID stay unchanged.'**
  String get autopilotConfigIntro;

  /// No description provided for @plannedNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Planned Windows device name'**
  String get plannedNameLabel;

  /// No description provided for @plannedNameHelper.
  ///
  /// In en, this message translates to:
  /// **'Empty = naming by the deployment profile'**
  String get plannedNameHelper;

  /// No description provided for @scanNameTooltip.
  ///
  /// In en, this message translates to:
  /// **'Read device name from QR code / barcode'**
  String get scanNameTooltip;

  /// No description provided for @groupTagLabel.
  ///
  /// In en, this message translates to:
  /// **'Group Tag'**
  String get groupTagLabel;

  /// No description provided for @reviewSave.
  ///
  /// In en, this message translates to:
  /// **'Review & save changes'**
  String get reviewSave;

  /// No description provided for @reloadCloudState.
  ///
  /// In en, this message translates to:
  /// **'Reload cloud state'**
  String get reloadCloudState;

  /// No description provided for @autopilotUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Autopilot user'**
  String get autopilotUserTitle;

  /// No description provided for @noDisplayName.
  ///
  /// In en, this message translates to:
  /// **'No display name assigned'**
  String get noDisplayName;

  /// No description provided for @noUserAssigned.
  ///
  /// In en, this message translates to:
  /// **'No user assigned'**
  String get noUserAssigned;

  /// No description provided for @selectUser.
  ///
  /// In en, this message translates to:
  /// **'Select user'**
  String get selectUser;

  /// No description provided for @removeAssignment.
  ///
  /// In en, this message translates to:
  /// **'Remove assignment'**
  String get removeAssignment;

  /// No description provided for @identityTitle.
  ///
  /// In en, this message translates to:
  /// **'Identity & current management state'**
  String get identityTitle;

  /// No description provided for @labelAutopilotId.
  ///
  /// In en, this message translates to:
  /// **'Autopilot ID'**
  String get labelAutopilotId;

  /// No description provided for @labelSerialReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Serial number (read-only)'**
  String get labelSerialReadOnly;

  /// No description provided for @labelEnrollmentState.
  ///
  /// In en, this message translates to:
  /// **'Enrollment state'**
  String get labelEnrollmentState;

  /// No description provided for @contextNotLoaded.
  ///
  /// In en, this message translates to:
  /// **'Intune/Entra data not fully loaded: {error}'**
  String contextNotLoaded(Object error);

  /// No description provided for @noIntuneRecord.
  ///
  /// In en, this message translates to:
  /// **'No Intune record yet, or the linked record was deleted. This can be normal during pre-provisioning.'**
  String get noIntuneRecord;

  /// No description provided for @labelCurrentName.
  ///
  /// In en, this message translates to:
  /// **'Current name'**
  String get labelCurrentName;

  /// No description provided for @labelOs.
  ///
  /// In en, this message translates to:
  /// **'Operating system'**
  String get labelOs;

  /// No description provided for @labelCompliance.
  ///
  /// In en, this message translates to:
  /// **'Compliance'**
  String get labelCompliance;

  /// No description provided for @labelLastSync.
  ///
  /// In en, this message translates to:
  /// **'Last sync'**
  String get labelLastSync;

  /// No description provided for @labelIntuneUser.
  ///
  /// In en, this message translates to:
  /// **'Intune user'**
  String get labelIntuneUser;

  /// No description provided for @noEntraIdentity.
  ///
  /// In en, this message translates to:
  /// **'No Entra device identity found yet.'**
  String get noEntraIdentity;

  /// No description provided for @labelDisplayName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get labelDisplayName;

  /// No description provided for @labelDeviceId.
  ///
  /// In en, this message translates to:
  /// **'Device ID'**
  String get labelDeviceId;

  /// No description provided for @labelJoinType.
  ///
  /// In en, this message translates to:
  /// **'Join type'**
  String get labelJoinType;

  /// No description provided for @labelEnabled.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get labelEnabled;

  /// No description provided for @pickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Search users in tenant'**
  String get pickerTitle;

  /// No description provided for @pickerLabel.
  ///
  /// In en, this message translates to:
  /// **'Name or UPN (prefix)'**
  String get pickerLabel;

  /// No description provided for @pickerLimit.
  ///
  /// In en, this message translates to:
  /// **'At most 25 results. Refine the search if needed.'**
  String get pickerLimit;

  /// No description provided for @pickerSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get pickerSearch;

  /// No description provided for @scanCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan code'**
  String get scanCodeTitle;

  /// No description provided for @scanNotice.
  ///
  /// In en, this message translates to:
  /// **'The camera only starts after you allow it. QR codes and barcodes are decoded on this device. No photos are uploaded and no changes are applied automatically.'**
  String get scanNotice;

  /// No description provided for @startCamera.
  ///
  /// In en, this message translates to:
  /// **'Start camera'**
  String get startCamera;

  /// No description provided for @captureDecode.
  ///
  /// In en, this message translates to:
  /// **'Capture & decode'**
  String get captureDecode;

  /// No description provided for @stopCamera.
  ///
  /// In en, this message translates to:
  /// **'Stop camera'**
  String get stopCamera;

  /// No description provided for @importImage.
  ///
  /// In en, this message translates to:
  /// **'Import image'**
  String get importImage;

  /// No description provided for @manualTitle.
  ///
  /// In en, this message translates to:
  /// **'Hardware scanner or manual input'**
  String get manualTitle;

  /// No description provided for @manualHint.
  ///
  /// In en, this message translates to:
  /// **'USB and Bluetooth scanners type into this field and usually finish with Enter.'**
  String get manualHint;

  /// No description provided for @codeContentLabel.
  ///
  /// In en, this message translates to:
  /// **'Code content'**
  String get codeContentLabel;

  /// No description provided for @codeContentHint.
  ///
  /// In en, this message translates to:
  /// **'Serial number, device name or QR text'**
  String get codeContentHint;

  /// No description provided for @useText.
  ///
  /// In en, this message translates to:
  /// **'Use text'**
  String get useText;

  /// No description provided for @cameraPreview.
  ///
  /// In en, this message translates to:
  /// **'Camera preview'**
  String get cameraPreview;

  /// No description provided for @cameraOff.
  ///
  /// In en, this message translates to:
  /// **'Camera is off'**
  String get cameraOff;

  /// No description provided for @imageTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Code image'**
  String get imageTypeLabel;

  /// No description provided for @statusUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please sign in again.'**
  String get statusUnauthorized;

  /// No description provided for @statusForbidden.
  ///
  /// In en, this message translates to:
  /// **'Permission missing. Check admin consent, Intune role and license.'**
  String get statusForbidden;

  /// No description provided for @statusNotFound.
  ///
  /// In en, this message translates to:
  /// **'Device not found. Check the code and the active tenant.'**
  String get statusNotFound;

  /// No description provided for @statusConflict.
  ///
  /// In en, this message translates to:
  /// **'Conflict with another change. Reload the device.'**
  String get statusConflict;

  /// No description provided for @statusThrottledAfter.
  ///
  /// In en, this message translates to:
  /// **'Microsoft is throttling requests. Retry after {seconds} seconds.'**
  String statusThrottledAfter(Object seconds);

  /// No description provided for @statusThrottledSoon.
  ///
  /// In en, this message translates to:
  /// **'Microsoft is throttling requests. Retry after a few seconds.'**
  String get statusThrottledSoon;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Microsoft Graph rejected the request. Reload before retrying changes.'**
  String get statusRejected;

  /// No description provided for @msgGraphHttp.
  ///
  /// In en, this message translates to:
  /// **'HTTP {status}: {detail}'**
  String msgGraphHttp(Object status, Object detail);

  /// No description provided for @msgGraphRequestId.
  ///
  /// In en, this message translates to:
  /// **' Request ID: {requestId}'**
  String msgGraphRequestId(Object requestId);

  /// No description provided for @msgGuidInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid GUID.'**
  String get msgGuidInvalid;

  /// No description provided for @msgDeviceNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'1–15 characters: letters, digits, hyphen; not digits only.'**
  String get msgDeviceNameInvalid;

  /// No description provided for @msgGroupTagTooLong.
  ///
  /// In en, this message translates to:
  /// **'Group tag: maximum 128 characters.'**
  String get msgGroupTagTooLong;

  /// No description provided for @msgNoControlCharacters.
  ///
  /// In en, this message translates to:
  /// **'No control characters allowed.'**
  String get msgNoControlCharacters;

  /// No description provided for @msgControlCharactersNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Control characters are not allowed.'**
  String get msgControlCharactersNotAllowed;

  /// No description provided for @msgScanEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter or scan a code.'**
  String get msgScanEmpty;

  /// No description provided for @msgScanTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The code is too large (max. 16 KB).'**
  String get msgScanTooLarge;

  /// No description provided for @msgPickerQueryTooShort.
  ///
  /// In en, this message translates to:
  /// **'Please enter at least two characters.'**
  String get msgPickerQueryTooShort;

  /// No description provided for @msgSearchTooShort.
  ///
  /// In en, this message translates to:
  /// **'Enter at least two characters to search.'**
  String get msgSearchTooShort;

  /// No description provided for @msgCodeEmptyOrTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The code is empty or too large (max. 16 KB).'**
  String get msgCodeEmptyOrTooLarge;

  /// No description provided for @msgMultiBlockUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Multi-block QR codes are not supported. Scan the serial number instead.'**
  String get msgMultiBlockUnsupported;

  /// No description provided for @msgCodeFieldInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid field in device code: {field}.'**
  String msgCodeFieldInvalid(Object field);

  /// No description provided for @msgZtdIdInvalid.
  ///
  /// In en, this message translates to:
  /// **'ZtdId in the QR code is not a valid GUID.'**
  String get msgZtdIdInvalid;

  /// No description provided for @msgTenantIdInvalid.
  ///
  /// In en, this message translates to:
  /// **'TenantId in the QR code is not a valid GUID.'**
  String get msgTenantIdInvalid;

  /// No description provided for @msgCodeWithoutIdentifier.
  ///
  /// In en, this message translates to:
  /// **'No ZtdId, SerialNumber or DeviceName found in the QR code.'**
  String get msgCodeWithoutIdentifier;

  /// No description provided for @msgTextCodeInvalid.
  ///
  /// In en, this message translates to:
  /// **'The text code is too long or contains control characters.'**
  String get msgTextCodeInvalid;

  /// No description provided for @msgUrlRejected.
  ///
  /// In en, this message translates to:
  /// **'Web addresses are not device codes and are never opened.'**
  String get msgUrlRejected;

  /// No description provided for @msgJsonInvalid.
  ///
  /// In en, this message translates to:
  /// **'The QR code does not contain valid JSON.'**
  String get msgJsonInvalid;

  /// No description provided for @msgJsonObjectRequired.
  ///
  /// In en, this message translates to:
  /// **'A device code must contain a JSON object.'**
  String get msgJsonObjectRequired;

  /// No description provided for @msgTenantMismatch.
  ///
  /// In en, this message translates to:
  /// **'This QR code belongs to a different tenant. No request was sent.'**
  String get msgTenantMismatch;

  /// No description provided for @msgNameOnlyCode.
  ///
  /// In en, this message translates to:
  /// **'The code only contains a device name. Please scan a serial number or pre-provisioning code.'**
  String get msgNameOnlyCode;

  /// No description provided for @msgNoNameInCode.
  ///
  /// In en, this message translates to:
  /// **'No device name in this code. Please scan a name label.'**
  String get msgNoNameInCode;

  /// No description provided for @msgGuidsRequired.
  ///
  /// In en, this message translates to:
  /// **'Tenant ID and client ID must be valid GUIDs.'**
  String get msgGuidsRequired;

  /// No description provided for @msgInvalidCallback.
  ///
  /// In en, this message translates to:
  /// **'Invalid sign-in callback address.'**
  String get msgInvalidCallback;

  /// No description provided for @msgBrowserNotOpened.
  ///
  /// In en, this message translates to:
  /// **'The system browser could not be opened.'**
  String get msgBrowserNotOpened;

  /// No description provided for @msgSignInExpired.
  ///
  /// In en, this message translates to:
  /// **'The sign-in has expired.'**
  String get msgSignInExpired;

  /// No description provided for @msgSignInUnmatched.
  ///
  /// In en, this message translates to:
  /// **'The sign-in response could not be matched.'**
  String get msgSignInUnmatched;

  /// No description provided for @msgSignInRejected.
  ///
  /// In en, this message translates to:
  /// **'Microsoft sign-in rejected: {error}. Check tenant, permissions and Conditional Access.'**
  String msgSignInRejected(Object error);

  /// No description provided for @msgNoAuthCode.
  ///
  /// In en, this message translates to:
  /// **'Microsoft returned no authorization code.'**
  String get msgNoAuthCode;

  /// No description provided for @msgSignInDiscarded.
  ///
  /// In en, this message translates to:
  /// **'This sign-in was discarded.'**
  String get msgSignInDiscarded;

  /// No description provided for @msgSignInCancelled.
  ///
  /// In en, this message translates to:
  /// **'Sign-in cancelled or browser error ({code}).'**
  String msgSignInCancelled(Object code);

  /// No description provided for @msgSignInNoNetwork.
  ///
  /// In en, this message translates to:
  /// **'No network connection for the sign-in.'**
  String get msgSignInNoNetwork;

  /// No description provided for @msgSignInUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Microsoft sign-in is not reachable.'**
  String get msgSignInUnreachable;

  /// No description provided for @msgSignInTimeout.
  ///
  /// In en, this message translates to:
  /// **'The Microsoft sign-in timed out.'**
  String get msgSignInTimeout;

  /// No description provided for @msgTokenRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'Token request failed (HTTP {status}). Sign in again and check admin consent.'**
  String msgTokenRequestFailed(Object status);

  /// No description provided for @msgTokenInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid token response from Microsoft.'**
  String get msgTokenInvalid;

  /// No description provided for @msgTokenIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Incomplete token response from Microsoft.'**
  String get msgTokenIncomplete;

  /// No description provided for @msgSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'The session has expired. Please sign in again.'**
  String get msgSessionExpired;

  /// No description provided for @msgSessionEnded.
  ///
  /// In en, this message translates to:
  /// **'The app session has already ended.'**
  String get msgSessionEnded;

  /// No description provided for @msgRenewNoNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection to renew the sign-in.'**
  String get msgRenewNoNetwork;

  /// No description provided for @msgRenewUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Sign-in service not reachable. Try again.'**
  String get msgRenewUnreachable;

  /// No description provided for @msgRenewTimeout.
  ///
  /// In en, this message translates to:
  /// **'Renewing the session timed out.'**
  String get msgRenewTimeout;

  /// No description provided for @msgSignInResponseInvalid.
  ///
  /// In en, this message translates to:
  /// **'The sign-in response was invalid. Try again.'**
  String get msgSignInResponseInvalid;

  /// No description provided for @msgConfigLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Saved configuration could not be loaded. Enter the IDs again.'**
  String get msgConfigLoadFailed;

  /// No description provided for @msgConfigSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'The configuration could not be saved.'**
  String get msgConfigSaveFailed;

  /// No description provided for @msgConfigDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Saved configuration could not be deleted.'**
  String get msgConfigDeleteFailed;

  /// No description provided for @msgUntrustedEndpoint.
  ///
  /// In en, this message translates to:
  /// **'Untrusted Graph continuation address blocked.'**
  String get msgUntrustedEndpoint;

  /// No description provided for @msgInvalidDeviceId.
  ///
  /// In en, this message translates to:
  /// **'Invalid device ID. No request was sent.'**
  String get msgInvalidDeviceId;

  /// No description provided for @msgGraphNoNetwork.
  ///
  /// In en, this message translates to:
  /// **'No network connection. Changes are not confirmed; reload before retrying.'**
  String get msgGraphNoNetwork;

  /// No description provided for @msgGraphUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Graph is not reachable. Reload before saving again.'**
  String get msgGraphUnreachable;

  /// No description provided for @msgGraphTimeout.
  ///
  /// In en, this message translates to:
  /// **'Timeout. The server may already have applied changes. Please reload.'**
  String get msgGraphTimeout;

  /// No description provided for @msgGraphUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The Graph response could not be read.'**
  String get msgGraphUnreadable;

  /// No description provided for @msgGraphUnexpectedFormat.
  ///
  /// In en, this message translates to:
  /// **'Unexpected data format from Microsoft Graph.'**
  String get msgGraphUnexpectedFormat;

  /// No description provided for @msgDemoDeviceNotFound.
  ///
  /// In en, this message translates to:
  /// **'Demo device not found.'**
  String get msgDemoDeviceNotFound;

  /// No description provided for @msgConfigChanged.
  ///
  /// In en, this message translates to:
  /// **'The configuration was changed in the meantime. Please reload and review your draft again.'**
  String get msgConfigChanged;

  /// No description provided for @msgAssignmentChanged.
  ///
  /// In en, this message translates to:
  /// **'The user assignment was changed in the meantime. Please reload.'**
  String get msgAssignmentChanged;

  /// No description provided for @msgNoUsersFound.
  ///
  /// In en, this message translates to:
  /// **'No users found.'**
  String get msgNoUsersFound;

  /// No description provided for @msgImageFormat.
  ///
  /// In en, this message translates to:
  /// **'Please use a PNG or JPEG image.'**
  String get msgImageFormat;

  /// No description provided for @msgImageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Invalid or too large image (max. 25 megapixels).'**
  String get msgImageTooLarge;

  /// No description provided for @msgImageCorrupt.
  ///
  /// In en, this message translates to:
  /// **'The image file is corrupt or not supported.'**
  String get msgImageCorrupt;

  /// No description provided for @msgImageUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The image could not be read.'**
  String get msgImageUnreadable;

  /// No description provided for @msgNoCodeFound.
  ///
  /// In en, this message translates to:
  /// **'No readable QR code or barcode found. Move closer, avoid glare and try again.'**
  String get msgNoCodeFound;

  /// No description provided for @msgCameraNotFound.
  ///
  /// In en, this message translates to:
  /// **'No camera found. Use image import instead.'**
  String get msgCameraNotFound;

  /// No description provided for @msgCameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Camera not available ({code}).'**
  String msgCameraUnavailable(Object code);

  /// No description provided for @msgImageFileTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The image is too large. Maximum 20 MB.'**
  String get msgImageFileTooLarge;

  /// No description provided for @msgImageFileUnopenable.
  ///
  /// In en, this message translates to:
  /// **'The image file could not be opened.'**
  String get msgImageFileUnopenable;

  /// No description provided for @msgImageSelectionUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Image selection not available ({code}).'**
  String msgImageSelectionUnavailable(Object code);

  /// No description provided for @msgCaptureFailed.
  ///
  /// In en, this message translates to:
  /// **'Capture failed ({code}).'**
  String msgCaptureFailed(Object code);

  /// No description provided for @msgCaptureProcessFailed.
  ///
  /// In en, this message translates to:
  /// **'The temporary capture could not be processed.'**
  String get msgCaptureProcessFailed;

  /// No description provided for @msgCaptureDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Temporary capture could not be deleted. Check the app cache.'**
  String get msgCaptureDeleteFailed;

  /// No description provided for @msgFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required.'**
  String get msgFieldRequired;

  /// No description provided for @msgInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Invalid user name or password.'**
  String get msgInvalidCredentials;

  /// No description provided for @msgMfaRequired.
  ///
  /// In en, this message translates to:
  /// **'This account requires multi-factor authentication. Use \"User sign-in (browser)\" instead.'**
  String get msgMfaRequired;

  /// No description provided for @msgConditionalAccessBlocked.
  ///
  /// In en, this message translates to:
  /// **'A Conditional Access policy blocked the sign-in. Use \"User sign-in (browser)\" or ask your administrator.'**
  String get msgConditionalAccessBlocked;

  /// No description provided for @msgConsentRequired.
  ///
  /// In en, this message translates to:
  /// **'Consent for the app permissions is missing. Ask your administrator to grant admin consent.'**
  String get msgConsentRequired;

  /// No description provided for @msgClientSecretInvalid.
  ///
  /// In en, this message translates to:
  /// **'The client secret is invalid. Enter the secret value, not the secret ID.'**
  String get msgClientSecretInvalid;

  /// No description provided for @msgClientSecretExpired.
  ///
  /// In en, this message translates to:
  /// **'The client secret has expired. Create a new secret in the app registration.'**
  String get msgClientSecretExpired;

  /// No description provided for @msgAppNotFound.
  ///
  /// In en, this message translates to:
  /// **'The sign-in app is not available in this tenant. Ask your administrator to allow it, or use the browser sign-in with your own app registration.'**
  String get msgAppNotFound;

  /// No description provided for @msgTenantNotFound.
  ///
  /// In en, this message translates to:
  /// **'The tenant was not found. Check the tenant ID or the domain of the user name.'**
  String get msgTenantNotFound;

  /// No description provided for @msgUsernameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter the user name as name@company.com so the tenant can be found.'**
  String get msgUsernameInvalid;

  /// No description provided for @msgPublicClientFlowDisabled.
  ///
  /// In en, this message translates to:
  /// **'Enable \"Allow public client flows\" in the app registration to use user name and password.'**
  String get msgPublicClientFlowDisabled;

  /// No description provided for @msgCredentialStoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Credentials could not be saved or read securely on this device.'**
  String get msgCredentialStoreFailed;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTooltip;

  /// No description provided for @authSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Authentication method'**
  String get authSectionTitle;

  /// No description provided for @authInteractiveTitle.
  ///
  /// In en, this message translates to:
  /// **'User sign-in (browser)'**
  String get authInteractiveTitle;

  /// No description provided for @authInteractiveBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Microsoft work account in the system browser. Supports MFA and Conditional Access. Recommended.'**
  String get authInteractiveBody;

  /// No description provided for @authPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'User name & password'**
  String get authPasswordTitle;

  /// No description provided for @authPasswordBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in with user name and password directly in the app. No tenant ID or app ID is needed: the tenant is found from your user name.'**
  String get authPasswordBody;

  /// No description provided for @authPasswordWarning.
  ///
  /// In en, this message translates to:
  /// **'Microsoft discourages this flow. If the account requires MFA, the app continues automatically with a code sign-in. Conditional Access policies or your organisation may still block it, and the Microsoft Graph Command Line Tools app must be allowed. Use the browser sign-in whenever possible.'**
  String get authPasswordWarning;

  /// No description provided for @authDeviceCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'User sign-in with code (MFA)'**
  String get authDeviceCodeTitle;

  /// No description provided for @authDeviceCodeBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Microsoft work account on any device, including multi-factor authentication (MFA). No tenant ID or app ID is needed: the tenant is found from your user name.'**
  String get authDeviceCodeBody;

  /// No description provided for @authDeviceCodeShort.
  ///
  /// In en, this message translates to:
  /// **'Sign-in with code (MFA)'**
  String get authDeviceCodeShort;

  /// No description provided for @loginIntroDeviceCode.
  ///
  /// In en, this message translates to:
  /// **'Enter your user name. You get a short code and sign in on the Microsoft page, including multi-factor authentication. Your password is never entered in this app.'**
  String get loginIntroDeviceCode;

  /// No description provided for @clientSecretNoteDeviceCode.
  ///
  /// In en, this message translates to:
  /// **'Uses the public Microsoft Graph Command Line Tools client. MFA is supported. Some organisations block this sign-in method with Conditional Access.'**
  String get clientSecretNoteDeviceCode;

  /// No description provided for @signInDeviceCode.
  ///
  /// In en, this message translates to:
  /// **'Sign in with code'**
  String get signInDeviceCode;

  /// No description provided for @deviceCodeDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with a code'**
  String get deviceCodeDialogTitle;

  /// No description provided for @deviceCodeInstruction.
  ///
  /// In en, this message translates to:
  /// **'Open {url} on any device and enter this code. Then sign in and confirm multi-factor authentication if asked.'**
  String deviceCodeInstruction(Object url);

  /// No description provided for @deviceCodeMfaNote.
  ///
  /// In en, this message translates to:
  /// **'This account requires multi-factor authentication, so the sign-in continues with a code.'**
  String get deviceCodeMfaNote;

  /// No description provided for @deviceCodeOpen.
  ///
  /// In en, this message translates to:
  /// **'Open sign-in page'**
  String get deviceCodeOpen;

  /// No description provided for @deviceCodeCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get deviceCodeCopy;

  /// No description provided for @deviceCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Code copied.'**
  String get deviceCodeCopied;

  /// No description provided for @deviceCodeWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you to finish the sign-in …'**
  String get deviceCodeWaiting;

  /// No description provided for @deviceCodeCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'Sign-in code'**
  String get deviceCodeCodeLabel;

  /// No description provided for @msgDeviceCodeExpired.
  ///
  /// In en, this message translates to:
  /// **'The code expired before the sign-in was completed. Try again.'**
  String get msgDeviceCodeExpired;

  /// No description provided for @msgDeviceCodeDeclined.
  ///
  /// In en, this message translates to:
  /// **'The sign-in was declined.'**
  String get msgDeviceCodeDeclined;

  /// No description provided for @authEnterpriseTitle.
  ///
  /// In en, this message translates to:
  /// **'Enterprise app (client secret)'**
  String get authEnterpriseTitle;

  /// No description provided for @authEnterpriseBody.
  ///
  /// In en, this message translates to:
  /// **'Connect as the app itself with an app registration and client secret. Uses application permissions without a signed-in user.'**
  String get authEnterpriseBody;

  /// No description provided for @authEnterpriseWarning.
  ///
  /// In en, this message translates to:
  /// **'The client secret grants app-wide access. Use a dedicated app registration with least privilege, rotate the secret regularly and grant admin consent for the application permissions.'**
  String get authEnterpriseWarning;

  /// No description provided for @credentialsSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Credentials'**
  String get credentialsSectionTitle;

  /// No description provided for @saveCredentialsTitle.
  ///
  /// In en, this message translates to:
  /// **'Save credentials on this device'**
  String get saveCredentialsTitle;

  /// No description provided for @saveCredentialsBody.
  ///
  /// In en, this message translates to:
  /// **'Stores user name, password or client secret encrypted in the system keychain or keystore so you do not have to type them again. Off by default.'**
  String get saveCredentialsBody;

  /// No description provided for @savedCredentialsPresent.
  ///
  /// In en, this message translates to:
  /// **'Credentials are saved on this device.'**
  String get savedCredentialsPresent;

  /// No description provided for @savedCredentialsNone.
  ///
  /// In en, this message translates to:
  /// **'No credentials are saved.'**
  String get savedCredentialsNone;

  /// No description provided for @deleteCredentials.
  ///
  /// In en, this message translates to:
  /// **'Delete saved credentials'**
  String get deleteCredentials;

  /// No description provided for @credentialsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Saved credentials were deleted.'**
  String get credentialsDeleted;

  /// No description provided for @languageSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageSectionTitle;

  /// No description provided for @authMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Authentication: {method}'**
  String authMethodLabel(Object method);

  /// No description provided for @changeAuth.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get changeAuth;

  /// No description provided for @authInteractiveShort.
  ///
  /// In en, this message translates to:
  /// **'User sign-in'**
  String get authInteractiveShort;

  /// No description provided for @authPasswordShort.
  ///
  /// In en, this message translates to:
  /// **'User name & password'**
  String get authPasswordShort;

  /// No description provided for @authEnterpriseShort.
  ///
  /// In en, this message translates to:
  /// **'Enterprise app'**
  String get authEnterpriseShort;

  /// No description provided for @usernameLabel.
  ///
  /// In en, this message translates to:
  /// **'User name (UPN)'**
  String get usernameLabel;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @clientSecretLabel.
  ///
  /// In en, this message translates to:
  /// **'Client secret value'**
  String get clientSecretLabel;

  /// No description provided for @showSecret.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get showSecret;

  /// No description provided for @hideSecret.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hideSecret;

  /// No description provided for @loginIntroPassword.
  ///
  /// In en, this message translates to:
  /// **'Sign in with your Microsoft work account. The tenant is found from your user name. The password is sent directly to Microsoft and is only stored if you switch on saving in Settings.'**
  String get loginIntroPassword;

  /// No description provided for @loginIntroEnterprise.
  ///
  /// In en, this message translates to:
  /// **'Connect with your enterprise app registration. The client secret is sent directly to Microsoft and is only stored if you switch on saving in Settings.'**
  String get loginIntroEnterprise;

  /// No description provided for @clientSecretNotePassword.
  ///
  /// In en, this message translates to:
  /// **'Uses the public Microsoft Graph Command Line Tools client from Microsoft, no app registration needed. No MFA. The app only receives delegated permissions.'**
  String get clientSecretNotePassword;

  /// No description provided for @clientSecretNoteEnterprise.
  ///
  /// In en, this message translates to:
  /// **'Requires an app registration with application permissions and admin consent. The app acts without a signed-in user.'**
  String get clientSecretNoteEnterprise;

  /// No description provided for @signInEnterprise.
  ///
  /// In en, this message translates to:
  /// **'Connect with enterprise app'**
  String get signInEnterprise;

  /// No description provided for @enterpriseUser.
  ///
  /// In en, this message translates to:
  /// **'Enterprise app {clientId}'**
  String enterpriseUser(Object clientId);

  /// No description provided for @rememberNote.
  ///
  /// In en, this message translates to:
  /// **'Credentials are saved securely after a successful sign-in (see Settings).'**
  String get rememberNote;

  /// No description provided for @msgBiometricUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This device has no fingerprint, face or screen lock that the app can use.'**
  String get msgBiometricUnsupported;

  /// No description provided for @msgBiometricNotEnrolled.
  ///
  /// In en, this message translates to:
  /// **'No fingerprint, face or screen lock is set up on this device. Set one up in the device settings first.'**
  String get msgBiometricNotEnrolled;

  /// No description provided for @msgBiometricFailed.
  ///
  /// In en, this message translates to:
  /// **'The identity could not be verified. Please try again.'**
  String get msgBiometricFailed;

  /// No description provided for @msgBiometricLockedOut.
  ///
  /// In en, this message translates to:
  /// **'Too many failed attempts. Wait a moment or unlock the device with its PIN, then try again.'**
  String get msgBiometricLockedOut;

  /// No description provided for @appProtectionSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'App protection'**
  String get appProtectionSectionTitle;

  /// No description provided for @appLockTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlock with biometrics'**
  String get appLockTitle;

  /// No description provided for @appLockBody.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint, face or the device PIN is required to open the app. Saved credentials stay locked until you unlock the app.'**
  String get appLockBody;

  /// No description provided for @appLockEnableReason.
  ///
  /// In en, this message translates to:
  /// **'Confirm your identity to turn on the app lock'**
  String get appLockEnableReason;

  /// No description provided for @appLockDisableReason.
  ///
  /// In en, this message translates to:
  /// **'Confirm your identity to turn off the app lock'**
  String get appLockDisableReason;

  /// No description provided for @appLockEnabledNote.
  ///
  /// In en, this message translates to:
  /// **'The app lock is on.'**
  String get appLockEnabledNote;

  /// No description provided for @appLockDisabledNote.
  ///
  /// In en, this message translates to:
  /// **'The app lock is off.'**
  String get appLockDisabledNote;

  /// No description provided for @appLockTimeoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Lock the app'**
  String get appLockTimeoutTitle;

  /// No description provided for @lockTimeoutImmediately.
  ///
  /// In en, this message translates to:
  /// **'Immediately when leaving the app'**
  String get lockTimeoutImmediately;

  /// No description provided for @lockTimeoutOneMinute.
  ///
  /// In en, this message translates to:
  /// **'After 1 minute'**
  String get lockTimeoutOneMinute;

  /// No description provided for @lockTimeoutFiveMinutes.
  ///
  /// In en, this message translates to:
  /// **'After 5 minutes'**
  String get lockTimeoutFiveMinutes;

  /// No description provided for @lockTimeoutFifteenMinutes.
  ///
  /// In en, this message translates to:
  /// **'After 15 minutes'**
  String get lockTimeoutFifteenMinutes;

  /// No description provided for @saveCredentialsLockHint.
  ///
  /// In en, this message translates to:
  /// **'Tip: turn on the app lock under \"App protection\" so saved credentials can only be used after you unlock the app.'**
  String get saveCredentialsLockHint;

  /// No description provided for @lockTitle.
  ///
  /// In en, this message translates to:
  /// **'The app is locked'**
  String get lockTitle;

  /// No description provided for @lockBody.
  ///
  /// In en, this message translates to:
  /// **'Verify your identity to open the app and your saved credentials.'**
  String get lockBody;

  /// No description provided for @lockUnlockButton.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get lockUnlockButton;

  /// No description provided for @lockUnlockReason.
  ///
  /// In en, this message translates to:
  /// **'Unlock Autopilot Companion App'**
  String get lockUnlockReason;

  /// No description provided for @lockResetLink.
  ///
  /// In en, this message translates to:
  /// **'Can’t unlock? Reset the app'**
  String get lockResetLink;

  /// No description provided for @lockResetTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset the app?'**
  String get lockResetTitle;

  /// No description provided for @lockResetBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes saved credentials and the saved tenant and app IDs and turns off the app lock. Language and sign-in method are kept.'**
  String get lockResetBody;

  /// No description provided for @lockResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete data and reset'**
  String get lockResetConfirm;

  /// No description provided for @loginAppTitle.
  ///
  /// In en, this message translates to:
  /// **'Companion app for Microsoft Intune Autopilot'**
  String get loginAppTitle;

  /// No description provided for @loginAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find Windows Autopilot devices with a QR code or barcode and prepare them for pre-provisioning (white glove): device name, group tag and assigned user.'**
  String get loginAppSubtitle;

  /// No description provided for @loginRefsTitle.
  ///
  /// In en, this message translates to:
  /// **'Based on'**
  String get loginRefsTitle;

  /// No description provided for @loginRefsIntro.
  ///
  /// In en, this message translates to:
  /// **'Successor of the Xamarin sample app from Microsoft, extended with ideas from the Power Apps version.'**
  String get loginRefsIntro;

  /// No description provided for @loginRefMicrosoft.
  ///
  /// In en, this message translates to:
  /// **'Windows Autopilot Companion (Microsoft sample app, archived)'**
  String get loginRefMicrosoft;

  /// No description provided for @loginRefMike.
  ///
  /// In en, this message translates to:
  /// **'Autopilot Companion Power App (Mike’s MDM Blog)'**
  String get loginRefMike;

  /// No description provided for @loginDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Independent app by Carecon. Not affiliated with, endorsed or sponsored by Microsoft. Microsoft, Intune, Windows and Entra are trademarks of the Microsoft group of companies.'**
  String get loginDisclaimer;

  /// No description provided for @openInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in the browser'**
  String get openInBrowser;

  /// No description provided for @navApps.
  ///
  /// In en, this message translates to:
  /// **'Apps'**
  String get navApps;

  /// No description provided for @appsTitle.
  ///
  /// In en, this message translates to:
  /// **'Intune app lookup'**
  String get appsTitle;

  /// No description provided for @appsIntro.
  ///
  /// In en, this message translates to:
  /// **'Enter an app ID from the Intune Management Extension log or part of the app name. This shows which app is behind an ID, for example when the Enrollment Status Page (ESP) fails.'**
  String get appsIntro;

  /// No description provided for @appsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'App ID or app name'**
  String get appsSearchHint;

  /// No description provided for @appsSearchAction.
  ///
  /// In en, this message translates to:
  /// **'Search apps'**
  String get appsSearchAction;

  /// No description provided for @appsPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste from clipboard'**
  String get appsPaste;

  /// No description provided for @appsResultCount.
  ///
  /// In en, this message translates to:
  /// **'Results: {count}'**
  String appsResultCount(Object count);

  /// No description provided for @appsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No app found'**
  String get appsEmptyTitle;

  /// No description provided for @appsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Check the ID or the name. The account needs permission to read Intune apps.'**
  String get appsEmptyBody;

  /// No description provided for @appsIdLabel.
  ///
  /// In en, this message translates to:
  /// **'App ID'**
  String get appsIdLabel;

  /// No description provided for @appsCopyId.
  ///
  /// In en, this message translates to:
  /// **'Copy app ID'**
  String get appsCopyId;

  /// No description provided for @appsIdCopied.
  ///
  /// In en, this message translates to:
  /// **'App ID copied.'**
  String get appsIdCopied;

  /// No description provided for @appsAssigned.
  ///
  /// In en, this message translates to:
  /// **'Assigned'**
  String get appsAssigned;

  /// No description provided for @appsNotAssigned.
  ///
  /// In en, this message translates to:
  /// **'Not assigned'**
  String get appsNotAssigned;

  /// No description provided for @appsPublisher.
  ///
  /// In en, this message translates to:
  /// **'Publisher: {publisher}'**
  String appsPublisher(Object publisher);

  /// No description provided for @appsCreated.
  ///
  /// In en, this message translates to:
  /// **'Created: {date}'**
  String appsCreated(Object date);

  /// No description provided for @appsModified.
  ///
  /// In en, this message translates to:
  /// **'Changed: {date}'**
  String appsModified(Object date);

  /// No description provided for @msgAppQueryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter an app ID (GUID) or at least two characters of the app name.'**
  String get msgAppQueryInvalid;

  /// No description provided for @msgIntuneAppNotFound.
  ///
  /// In en, this message translates to:
  /// **'No Intune app with this ID was found.'**
  String get msgIntuneAppNotFound;

  /// No description provided for @msgInvalidAppId.
  ///
  /// In en, this message translates to:
  /// **'Invalid app ID. No request was sent.'**
  String get msgInvalidAppId;

  /// No description provided for @groupTagsLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading group tags from Intune …'**
  String get groupTagsLoading;

  /// No description provided for @groupTagsReload.
  ///
  /// In en, this message translates to:
  /// **'Reload group tags'**
  String get groupTagsReload;

  /// No description provided for @groupTagHelper.
  ///
  /// In en, this message translates to:
  /// **'Only group tags that are already used in Intune can be selected. A new tag needs your confirmation.'**
  String get groupTagHelper;

  /// No description provided for @groupTagAddNew.
  ///
  /// In en, this message translates to:
  /// **'Add new group tag …'**
  String get groupTagAddNew;

  /// No description provided for @groupTagNewItem.
  ///
  /// In en, this message translates to:
  /// **'{tag} (new)'**
  String groupTagNewItem(Object tag);

  /// No description provided for @groupTagNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New group tag'**
  String get groupTagNewTitle;

  /// No description provided for @groupTagNewLabel.
  ///
  /// In en, this message translates to:
  /// **'Name of the new group tag'**
  String get groupTagNewLabel;

  /// No description provided for @groupTagNewContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get groupTagNewContinue;

  /// No description provided for @groupTagConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Create new group tag?'**
  String get groupTagConfirmTitle;

  /// No description provided for @groupTagConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'“{tag}” is not used by any Autopilot device in this tenant yet. It is created when you save the changes. Check the spelling, because dynamic groups and Autopilot assignments depend on the tag.'**
  String groupTagConfirmBody(Object tag);

  /// No description provided for @groupTagConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Create tag'**
  String get groupTagConfirmAction;

  /// No description provided for @navEnroll.
  ///
  /// In en, this message translates to:
  /// **'Enroll'**
  String get navEnroll;

  /// No description provided for @enrollTitle.
  ///
  /// In en, this message translates to:
  /// **'Enroll new devices'**
  String get enrollTitle;

  /// No description provided for @enrollIntro.
  ///
  /// In en, this message translates to:
  /// **'Register a brand-new device in Windows Autopilot with its hardware hash, like Get-WindowsAutopilotInfo -Online, and wait until everything is ready.'**
  String get enrollIntro;

  /// No description provided for @enrollGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Step by step'**
  String get enrollGuideTitle;

  /// No description provided for @enrollStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Open a command window on the new device'**
  String get enrollStep1Title;

  /// No description provided for @enrollStep1Body.
  ///
  /// In en, this message translates to:
  /// **'During the Windows setup (OOBE) press Shift+F10, then type powershell and press Enter. On a device that is already running, open Windows PowerShell as administrator.'**
  String get enrollStep1Body;

  /// No description provided for @enrollStep2Title.
  ///
  /// In en, this message translates to:
  /// **'Install the script'**
  String get enrollStep2Title;

  /// No description provided for @enrollStep2Body.
  ///
  /// In en, this message translates to:
  /// **'Run this command. It installs the community version of Get-WindowsAutopilotInfo, which can show the hardware hash as QR codes.'**
  String get enrollStep2Body;

  /// No description provided for @enrollStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Generate the hardware hash'**
  String get enrollStep3Title;

  /// No description provided for @enrollStep3Body.
  ///
  /// In en, this message translates to:
  /// **'Run the script with -QRCode. It reads the hardware hash and shows it as a series of QR codes on the screen of the new device. Group tag, primary user, device name and groups are optional parameters; you can also choose them in the app.'**
  String get enrollStep3Body;

  /// No description provided for @enrollStep4Title.
  ///
  /// In en, this message translates to:
  /// **'Scan the hardware hash'**
  String get enrollStep4Title;

  /// No description provided for @enrollStep4Body.
  ///
  /// In en, this message translates to:
  /// **'Tap “Scan hardware hash” and point the camera at the QR codes. The order does not matter. You can also import the CSV file of Get-WindowsAutopilotInfo or paste its text.'**
  String get enrollStep4Body;

  /// No description provided for @enrollStep5Title.
  ///
  /// In en, this message translates to:
  /// **'Assign group tag, primary user and groups'**
  String get enrollStep5Title;

  /// No description provided for @enrollStep5Body.
  ///
  /// In en, this message translates to:
  /// **'Check what the QR codes brought along and choose the group tag, the primary user and the groups of the new device. Then add the device to the queue. Repeat steps 3 to 5 for every further device.'**
  String get enrollStep5Body;

  /// No description provided for @enrollStep6Title.
  ///
  /// In en, this message translates to:
  /// **'Start the queue and wait until it is done'**
  String get enrollStep6Title;

  /// No description provided for @enrollStep6Body.
  ///
  /// In en, this message translates to:
  /// **'Start the queue. The app imports all devices at the same time, waits until they are registered and applies your choices. The queue shows the status of every device. You can skip the waiting or leave the page; the enrollments go on while the app stays open. This usually takes a few minutes.'**
  String get enrollStep6Body;

  /// No description provided for @enrollStep7Title.
  ///
  /// In en, this message translates to:
  /// **'Restart and continue with Autopilot'**
  String get enrollStep7Title;

  /// No description provided for @enrollStep7Body.
  ///
  /// In en, this message translates to:
  /// **'When the queue says a device is ready, restart that device and continue with the Autopilot deployment.'**
  String get enrollStep7Body;

  /// No description provided for @enrollCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get enrollCopy;

  /// No description provided for @enrollCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to the clipboard.'**
  String get enrollCopied;

  /// No description provided for @enrollScanButton.
  ///
  /// In en, this message translates to:
  /// **'Scan hardware hash'**
  String get enrollScanButton;

  /// No description provided for @enrollDemoSample.
  ///
  /// In en, this message translates to:
  /// **'Use a sample hardware hash (demo)'**
  String get enrollDemoSample;

  /// No description provided for @hashScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan hardware hash'**
  String get hashScanTitle;

  /// No description provided for @hashScanNotice.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the QR codes on the new device. Every code is one part of the hardware hash. The order does not matter and repeated codes are ignored.'**
  String get hashScanNotice;

  /// No description provided for @hashProgress.
  ///
  /// In en, this message translates to:
  /// **'Part {received} of {total}'**
  String hashProgress(Object received, Object total);

  /// No description provided for @hashWaitingFirst.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the first code …'**
  String get hashWaitingFirst;

  /// No description provided for @hashImportCsv.
  ///
  /// In en, this message translates to:
  /// **'Import CSV file'**
  String get hashImportCsv;

  /// No description provided for @hashCsvTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'CSV or text file'**
  String get hashCsvTypeLabel;

  /// No description provided for @hashManualHint.
  ///
  /// In en, this message translates to:
  /// **'Or paste the CSV text of Get-WindowsAutopilotInfo, or the text of a code.'**
  String get hashManualHint;

  /// No description provided for @hashManualLabel.
  ///
  /// In en, this message translates to:
  /// **'Hardware hash data'**
  String get hashManualLabel;

  /// No description provided for @enrollNewDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'New device'**
  String get enrollNewDeviceTitle;

  /// No description provided for @enrollSerialLabel.
  ///
  /// In en, this message translates to:
  /// **'Serial number'**
  String get enrollSerialLabel;

  /// No description provided for @enrollHashLength.
  ///
  /// In en, this message translates to:
  /// **'Hardware hash: {length} characters'**
  String enrollHashLength(Object length);

  /// No description provided for @enrollSettingsIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose what the device gets. All of this is optional. Values from the QR codes are already filled in.'**
  String get enrollSettingsIntro;

  /// No description provided for @enrollPlannedName.
  ///
  /// In en, this message translates to:
  /// **'Planned device name: {name}'**
  String enrollPlannedName(Object name);

  /// No description provided for @enrollTagFromCode.
  ///
  /// In en, this message translates to:
  /// **'The group tag “{tag}” from the QR codes is not used in this tenant yet.'**
  String enrollTagFromCode(Object tag);

  /// No description provided for @enrollTagFromCodeAction.
  ///
  /// In en, this message translates to:
  /// **'Review new group tag'**
  String get enrollTagFromCodeAction;

  /// No description provided for @enrollPrefillMissing.
  ///
  /// In en, this message translates to:
  /// **'Not found in this tenant, please choose again: {items}'**
  String enrollPrefillMissing(Object items);

  /// No description provided for @enrollUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Primary user'**
  String get enrollUserTitle;

  /// No description provided for @enrollUserNone.
  ///
  /// In en, this message translates to:
  /// **'No primary user'**
  String get enrollUserNone;

  /// No description provided for @enrollGroupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get enrollGroupsTitle;

  /// No description provided for @enrollGroupsHelp.
  ///
  /// In en, this message translates to:
  /// **'The device is added to these security groups once it is registered. Groups with dynamic membership are not offered.'**
  String get enrollGroupsHelp;

  /// No description provided for @enrollNoGroups.
  ///
  /// In en, this message translates to:
  /// **'No groups selected'**
  String get enrollNoGroups;

  /// No description provided for @enrollAddGroup.
  ///
  /// In en, this message translates to:
  /// **'Add group'**
  String get enrollAddGroup;

  /// No description provided for @enrollRemoveGroup.
  ///
  /// In en, this message translates to:
  /// **'Remove group'**
  String get enrollRemoveGroup;

  /// No description provided for @groupPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Search groups in tenant'**
  String get groupPickerTitle;

  /// No description provided for @groupPickerLabel.
  ///
  /// In en, this message translates to:
  /// **'Group name (prefix)'**
  String get groupPickerLabel;

  /// No description provided for @groupPickerLimit.
  ///
  /// In en, this message translates to:
  /// **'At most 25 results. Refine the search if needed.'**
  String get groupPickerLimit;

  /// No description provided for @enrollStart.
  ///
  /// In en, this message translates to:
  /// **'Add to queue'**
  String get enrollStart;

  /// No description provided for @enrollConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Start the enrollment?'**
  String get enrollConfirmTitle;

  /// No description provided for @enrollConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get enrollConfirmAction;

  /// No description provided for @enrollStepCheck.
  ///
  /// In en, this message translates to:
  /// **'Check that the device is not registered yet'**
  String get enrollStepCheck;

  /// No description provided for @enrollStepImport.
  ///
  /// In en, this message translates to:
  /// **'Import the hardware hash'**
  String get enrollStepImport;

  /// No description provided for @enrollStepRegister.
  ///
  /// In en, this message translates to:
  /// **'Wait for the Autopilot registration'**
  String get enrollStepRegister;

  /// No description provided for @enrollStepGroupTag.
  ///
  /// In en, this message translates to:
  /// **'Set group tag and planned device name'**
  String get enrollStepGroupTag;

  /// No description provided for @enrollStepUser.
  ///
  /// In en, this message translates to:
  /// **'Assign the primary user'**
  String get enrollStepUser;

  /// No description provided for @enrollStepGroups.
  ///
  /// In en, this message translates to:
  /// **'Add the device to groups'**
  String get enrollStepGroups;

  /// No description provided for @enrollStepProfile.
  ///
  /// In en, this message translates to:
  /// **'Wait for the deployment profile'**
  String get enrollStepProfile;

  /// No description provided for @enrollStatusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get enrollStatusWaiting;

  /// No description provided for @enrollStatusRunning.
  ///
  /// In en, this message translates to:
  /// **'Running'**
  String get enrollStatusRunning;

  /// No description provided for @enrollStatusDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get enrollStatusDone;

  /// No description provided for @enrollStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get enrollStatusFailed;

  /// No description provided for @enrollStatusSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get enrollStatusSkipped;

  /// No description provided for @enrollSkipWait.
  ///
  /// In en, this message translates to:
  /// **'Don’t wait any longer'**
  String get enrollSkipWait;

  /// No description provided for @enrollIncompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Enrollment finished with problems'**
  String get enrollIncompleteTitle;

  /// No description provided for @enrollIncompleteBody.
  ///
  /// In en, this message translates to:
  /// **'Open the devices that need attention and check the steps marked as failed. A device may be registered anyway; you can finish the rest on its device page.'**
  String get enrollIncompleteBody;

  /// No description provided for @enrollOpenDevice.
  ///
  /// In en, this message translates to:
  /// **'Open device page'**
  String get enrollOpenDevice;

  /// No description provided for @enrollWaitAgain.
  ///
  /// In en, this message translates to:
  /// **'Wait for the profile again'**
  String get enrollWaitAgain;

  /// No description provided for @msgHashFormatInvalid.
  ///
  /// In en, this message translates to:
  /// **'This is not hardware hash data from Get-WindowsAutopilotInfo.'**
  String get msgHashFormatInvalid;

  /// No description provided for @msgHashSerialInvalid.
  ///
  /// In en, this message translates to:
  /// **'The serial number in the hardware hash data is missing or invalid.'**
  String get msgHashSerialInvalid;

  /// No description provided for @msgHashDataInvalid.
  ///
  /// In en, this message translates to:
  /// **'The hardware hash is incomplete or not valid Base64 data.'**
  String get msgHashDataInvalid;

  /// No description provided for @msgHashPartInvalid.
  ///
  /// In en, this message translates to:
  /// **'This QR code is not a valid part of a hardware hash.'**
  String get msgHashPartInvalid;

  /// No description provided for @msgHashPartsMismatch.
  ///
  /// In en, this message translates to:
  /// **'The scanned parts do not fit together. Scan the series again from the start.'**
  String get msgHashPartsMismatch;

  /// No description provided for @msgNoGroupsFound.
  ///
  /// In en, this message translates to:
  /// **'No groups found.'**
  String get msgNoGroupsFound;

  /// No description provided for @msgEnrollAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'A device with serial number {serial} is already registered in Autopilot.'**
  String msgEnrollAlreadyRegistered(Object serial);

  /// No description provided for @msgEnrollImportFailed.
  ///
  /// In en, this message translates to:
  /// **'Microsoft rejected the hardware hash: {error} (code {code}).'**
  String msgEnrollImportFailed(Object error, Object code);

  /// No description provided for @msgEnrollTimeout.
  ///
  /// In en, this message translates to:
  /// **'This took too long. The import may still finish in the background; check the device list later.'**
  String get msgEnrollTimeout;

  /// No description provided for @msgEnrollGroupAddFailed.
  ///
  /// In en, this message translates to:
  /// **'The device could not be added to the group “{group}”. Dynamic groups cannot take members directly.'**
  String msgEnrollGroupAddFailed(Object group);

  /// No description provided for @msgEnrollEntraObjectMissing.
  ///
  /// In en, this message translates to:
  /// **'The Entra device object does not exist yet, so no group could be assigned. Add the groups later.'**
  String get msgEnrollEntraObjectMissing;

  /// No description provided for @groupAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Add new devices to groups'**
  String get groupAccessTitle;

  /// No description provided for @groupAccessBody.
  ///
  /// In en, this message translates to:
  /// **'The browser sign-in also asks for the permissions Group.Read.All and GroupMember.ReadWrite.All. They need admin consent; without it the sign-in is blocked. The other sign-in methods use the permissions of the app registration.'**
  String get groupAccessBody;

  /// No description provided for @navRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get navRecent;

  /// No description provided for @enrollQueueTitle.
  ///
  /// In en, this message translates to:
  /// **'Enrollment queue'**
  String get enrollQueueTitle;

  /// No description provided for @enrollQueueIntro.
  ///
  /// In en, this message translates to:
  /// **'Scan several devices and add them to the queue, then start them all at once. The devices are enrolled in parallel and you see the status of every device here.'**
  String get enrollQueueIntro;

  /// No description provided for @enrollQueueEmpty.
  ///
  /// In en, this message translates to:
  /// **'The queue is empty. Scan a device and add it to the queue.'**
  String get enrollQueueEmpty;

  /// No description provided for @enrollQueueAdded.
  ///
  /// In en, this message translates to:
  /// **'{serial} was added to the queue.'**
  String enrollQueueAdded(Object serial);

  /// No description provided for @enrollQueueOpen.
  ///
  /// In en, this message translates to:
  /// **'Open queue'**
  String get enrollQueueOpen;

  /// No description provided for @enrollQueueStartAll.
  ///
  /// In en, this message translates to:
  /// **'Start all'**
  String get enrollQueueStartAll;

  /// No description provided for @enrollQueueStartBody.
  ///
  /// In en, this message translates to:
  /// **'Devices to start: {count}.\n\nThe hardware hashes are imported into Windows Autopilot of this tenant and the devices are enrolled in parallel (at most {parallel} at the same time). The app has to stay open until the enrollments are done.'**
  String enrollQueueStartBody(Object count, Object parallel);

  /// No description provided for @enrollWaitProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Wait for the deployment profile'**
  String get enrollWaitProfileTitle;

  /// No description provided for @enrollWaitProfileHelp.
  ///
  /// In en, this message translates to:
  /// **'When switched off, a device is finished as soon as it is registered and your choices are applied, without waiting for the deployment profile. Applies to enrollments that start afterwards.'**
  String get enrollWaitProfileHelp;

  /// No description provided for @enrollSkipWaitAll.
  ///
  /// In en, this message translates to:
  /// **'Don’t wait any longer (all devices)'**
  String get enrollSkipWaitAll;

  /// No description provided for @enrollQueueRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from queue'**
  String get enrollQueueRemove;

  /// No description provided for @enrollQueueRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove this device from the queue?'**
  String get enrollQueueRemoveTitle;

  /// No description provided for @enrollQueueRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'{serial} is removed from the queue. A running enrollment is stopped. A device that was already imported stays registered in Autopilot.'**
  String enrollQueueRemoveBody(Object serial);

  /// No description provided for @enrollQueueRemoveAction.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get enrollQueueRemoveAction;

  /// No description provided for @enrollQueueClear.
  ///
  /// In en, this message translates to:
  /// **'Remove all'**
  String get enrollQueueClear;

  /// No description provided for @enrollQueueClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove all devices from the queue?'**
  String get enrollQueueClearTitle;

  /// No description provided for @enrollQueueClearBody.
  ///
  /// In en, this message translates to:
  /// **'Devices in the queue: {count}. Running enrollments are stopped. Devices that were already imported stay registered in Autopilot.'**
  String enrollQueueClearBody(Object count);

  /// No description provided for @enrollQueueReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'All devices are ready'**
  String get enrollQueueReadyTitle;

  /// No description provided for @enrollQueueReadyBody.
  ///
  /// In en, this message translates to:
  /// **'Restart the new devices now (in PowerShell: Restart-Computer, in the command window: shutdown /r /t 0) and continue with the Autopilot deployment.'**
  String get enrollQueueReadyBody;

  /// No description provided for @enrollBackgroundNote.
  ///
  /// In en, this message translates to:
  /// **'You can leave this page. The enrollments go on while the app stays open.'**
  String get enrollBackgroundNote;

  /// No description provided for @enrollStateQueued.
  ///
  /// In en, this message translates to:
  /// **'In the queue'**
  String get enrollStateQueued;

  /// No description provided for @enrollStateRunning.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get enrollStateRunning;

  /// No description provided for @enrollStateReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get enrollStateReady;

  /// No description provided for @enrollStateRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered'**
  String get enrollStateRegistered;

  /// No description provided for @enrollStateAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get enrollStateAttention;

  /// No description provided for @enrollStateFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get enrollStateFailed;

  /// No description provided for @enrollStateStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped'**
  String get enrollStateStopped;

  /// No description provided for @enrollStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {step} of {total}: {name}'**
  String enrollStepOf(Object step, Object total, Object name);

  /// No description provided for @enrollHintReady.
  ///
  /// In en, this message translates to:
  /// **'Restart the device (PowerShell: Restart-Computer) and continue with Autopilot.'**
  String get enrollHintReady;

  /// No description provided for @enrollHintRegistered.
  ///
  /// In en, this message translates to:
  /// **'Registered and configured. The deployment profile was not awaited.'**
  String get enrollHintRegistered;

  /// No description provided for @msgEnrollQueueDuplicate.
  ///
  /// In en, this message translates to:
  /// **'The device {serial} is already in the queue.'**
  String msgEnrollQueueDuplicate(Object serial);

  /// No description provided for @msgRecentHoursInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a whole number of hours from 1 to 720.'**
  String get msgRecentHoursInvalid;

  /// No description provided for @recentTitle.
  ///
  /// In en, this message translates to:
  /// **'Recently enrolled devices'**
  String get recentTitle;

  /// No description provided for @recentIntro.
  ///
  /// In en, this message translates to:
  /// **'Devices that enrolled in Intune in the chosen period, newest first.'**
  String get recentIntro;

  /// No description provided for @recentPeriodMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String recentPeriodMinutes(Object minutes);

  /// No description provided for @recentPeriodHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h'**
  String recentPeriodHours(Object hours);

  /// No description provided for @recentCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get recentCustom;

  /// No description provided for @recentCustomLabel.
  ///
  /// In en, this message translates to:
  /// **'Hours (1–720)'**
  String get recentCustomLabel;

  /// No description provided for @recentCustomApply.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get recentCustomApply;

  /// No description provided for @recentRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get recentRefresh;

  /// No description provided for @recentSummary.
  ///
  /// In en, this message translates to:
  /// **'Enrolled in the last {period}: {count}'**
  String recentSummary(Object period, Object count);

  /// No description provided for @recentEmpty.
  ///
  /// In en, this message translates to:
  /// **'No device enrolled in this period.'**
  String get recentEmpty;

  /// No description provided for @recentTruncated.
  ///
  /// In en, this message translates to:
  /// **'Only {count} devices were read. Choose a shorter period to see all devices.'**
  String recentTruncated(Object count);

  /// No description provided for @recentAgoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min ago'**
  String recentAgoMinutes(Object minutes);

  /// No description provided for @recentAgoHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} h ago'**
  String recentAgoHours(Object hours);

  /// No description provided for @recentComplianceOk.
  ///
  /// In en, this message translates to:
  /// **'Compliant'**
  String get recentComplianceOk;

  /// No description provided for @recentComplianceNot.
  ///
  /// In en, this message translates to:
  /// **'Not compliant'**
  String get recentComplianceNot;

  /// No description provided for @recentComplianceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Compliance unknown'**
  String get recentComplianceUnknown;

  /// No description provided for @recentDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Device details'**
  String get recentDetailsTitle;

  /// No description provided for @recentHardwareLabel.
  ///
  /// In en, this message translates to:
  /// **'Hardware'**
  String get recentHardwareLabel;

  /// No description provided for @recentSystemLabel.
  ///
  /// In en, this message translates to:
  /// **'Operating system'**
  String get recentSystemLabel;

  /// No description provided for @recentEnrolledLabel.
  ///
  /// In en, this message translates to:
  /// **'Enrolled'**
  String get recentEnrolledLabel;

  /// No description provided for @recentNoAutopilot.
  ///
  /// In en, this message translates to:
  /// **'This device is not registered in Windows Autopilot, so it has no group tag and no assigned user from Autopilot.'**
  String get recentNoAutopilot;

  /// No description provided for @recentGroupsFailed.
  ///
  /// In en, this message translates to:
  /// **'The groups could not be read. The permission Group.Read.All is probably missing (see Settings → Add new devices to groups).'**
  String get recentGroupsFailed;

  /// No description provided for @hashCycleHint.
  ///
  /// In en, this message translates to:
  /// **'The codes change by themselves, every second by default. One round of {total} codes takes about {seconds} seconds at that speed. Keep the camera on the screen until all parts are collected.'**
  String hashCycleHint(Object total, Object seconds);

  /// No description provided for @hashMissingParts.
  ///
  /// In en, this message translates to:
  /// **'Still missing: {parts}'**
  String hashMissingParts(Object parts);

  /// No description provided for @hashStartOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get hashStartOver;

  /// No description provided for @hashAutoScan.
  ///
  /// In en, this message translates to:
  /// **'Scanning automatically: hold the camera still in front of the screen. A picture is checked about every second.'**
  String get hashAutoScan;

  /// No description provided for @ownAppRegistration.
  ///
  /// In en, this message translates to:
  /// **'Own app registration (optional)'**
  String get ownAppRegistration;

  /// No description provided for @ownAppRegistrationHint.
  ///
  /// In en, this message translates to:
  /// **'Only needed if your organisation blocks the Microsoft client. Leave empty to use the built-in client.'**
  String get ownAppRegistrationHint;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'bn',
    'de',
    'en',
    'es',
    'fa',
    'fil',
    'fr',
    'hi',
    'id',
    'it',
    'ja',
    'ko',
    'mr',
    'ms',
    'nl',
    'pa',
    'pl',
    'pt',
    'ro',
    'ru',
    'sw',
    'ta',
    'te',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'bn':
      return AppLocalizationsBn();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fa':
      return AppLocalizationsFa();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'hi':
      return AppLocalizationsHi();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'ko':
      return AppLocalizationsKo();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'nl':
      return AppLocalizationsNl();
    case 'pa':
      return AppLocalizationsPa();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sw':
      return AppLocalizationsSw();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
