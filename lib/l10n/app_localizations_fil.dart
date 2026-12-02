// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get cancel => 'Kanselahin';

  @override
  String get tryAgain => 'Subukang muli';

  @override
  String get languageTooltip => 'Wika';

  @override
  String get languageSystem => 'Default ng system';

  @override
  String get demoWorkspaceName => 'Demo Workspace';

  @override
  String get noticeDismiss => 'Isara';

  @override
  String get brandLogoLabel => 'Logo ng Autopilot Companion';

  @override
  String get privacyButton => 'Privacy';

  @override
  String get privacyTitle => 'Privacy at data ng app';

  @override
  String get privacyBody =>
      'Ang camera ay ginagamit lamang sa loob ng scanner. Pinoproseso ang mga larawan sa device at hindi kailanman ina-upload sa Carecon o Microsoft. Ang mga kuha ng Windows camera ay binubura mula sa pansamantalang folder ng app pagkatapos ma-decode.\n\nAng mga identifier ng device, pangalan ng device at pagtatalaga ng user ay direktang ipinagpapalit sa Microsoft Graph sa napiling tenant para sa hiniling na gawain sa pamamahala. Walang mga ad at walang analytics telemetry.\n\nAng tenant ID at public client ID ay lokal na iniimbak. Ang mga access token at data ng device ay nananatili lamang sa memorya. Binubura ng \"Tapusin ang session ng app\" ang mga ito ngunit hindi ka nito isa-sign out sa Windows o sa iyong Microsoft account sa browser.\n\nKung i-on mo lamang ang \"I-save ang mga kredensyal\" sa Mga Setting, ang iyong user name, password o client secret ay iniimbak nang naka-encrypt sa keychain o keystore ng device na ito. Maaari mo silang burahin anumang oras sa Mga Setting.\n\nKung i-on mo ang app lock sa Mga Setting, bubukas lamang ang app kapag na-verify ka na ng iyong operating system gamit ang fingerprint, mukha o PIN ng device. Hindi kailanman tumatanggap o nag-iimbak ang app ng biometric data.\n\nHindi gumagawa ng mga user account ang app. Ang mga work account ay pinamamahalaan at binubura ng inyong organisasyon. Maaaring i-log ng Microsoft ang mga kaganapan sa pag-sign in at pamamahala ayon sa mga patakaran ng inyong tenant.';

  @override
  String get privacyLicenses => 'Mga lisensya ng open source';

  @override
  String get privacyClose => 'Naiintindihan ko';

  @override
  String get loginHeroChip => 'PRE-PROVISIONING, BAGONG PAGLALARAWAN';

  @override
  String get loginHeroTitle => 'I-scan.\nI-configure.\nI-deploy.';

  @override
  String get loginHeroSubtitle =>
      'Mula sa white glove QR code hanggang sa tamang configuration ng device. Isang malinaw na workflow para sa inyong IT team.';

  @override
  String get chipQrBarcode => 'QR at barcode';

  @override
  String get loginTitle => 'Ang inyong tenant.\nAng inyong workspace.';

  @override
  String get loginIntro =>
      'Mag-sign in gamit ang inyong Microsoft work account. Ligtas sa system browser, may suporta sa MFA.';

  @override
  String get tenantIdLabel => 'Directory (tenant) ID';

  @override
  String get clientIdLabel => 'Application (client) ID';

  @override
  String get clientSecretNote =>
      'Hindi kailangan ng app registration: ginagamit ng app ang public na Microsoft Graph Command Line Tools client mula sa Microsoft. Sa pahina lamang ng Microsoft inilalagay ang iyong password at MFA. Huwag kailanman maglagay ng client secret.';

  @override
  String get signingIn => 'Nagsa-sign in …';

  @override
  String get signInButton => 'Mag-sign in gamit ang Microsoft';

  @override
  String get exploreDemo => 'Subukan ang offline na demo';

  @override
  String get clearConfig => 'I-clear ang configuration';

  @override
  String get accountFallback => 'Microsoft account';

  @override
  String get navWorkspace => 'Workspace';

  @override
  String get navConnection => 'Koneksyon';

  @override
  String get endSessionTooltip =>
      'Tapusin ang session ng app (hindi nagsa-sign out sa Windows)';

  @override
  String get demoBanner =>
      'DEMO • Kathang-isip na data lamang. Walang koneksyon sa Microsoft. Mananatili sa memorya ang mga pagbabago hanggang umalis kayo sa demo workspace na ito.';

  @override
  String get metricDevicesLoaded => 'Mga device na na-load';

  @override
  String get metricLoadedMore => 'Na-load • may iba pang available';

  @override
  String get metricOnDevice => 'Pinoproseso sa device';

  @override
  String get metricOffline => 'Offline';

  @override
  String get metricDelegated => 'Delegated na access';

  @override
  String get devicesTitle => 'Mga Autopilot device';

  @override
  String get reloadDevices => 'I-reload ang mga device';

  @override
  String get searchSerialHint => 'Maghanap ng serial number';

  @override
  String get emptyDevicesTitle => 'Walang nakitang device';

  @override
  String get emptyDevicesError => 'Hindi ma-load ang mga device';

  @override
  String get emptyDevicesBody =>
      'Maghanap gamit ang serial number o i-scan ang pre-provisioning (White Glove) QR code.';

  @override
  String get noGroupTag => 'Walang group tag';

  @override
  String get loadMoreDevices => 'Mag-load ng higit pang device';

  @override
  String get heroKicker => 'HANDA NA PARA SA SUSUNOD NA CLIENT';

  @override
  String get heroHeadline => 'Isang scan.\nLahat sa tamang lugar.';

  @override
  String get heroBody =>
      'Kilalanin ang device, suriin ang pagtatalaga, ayusin ang configuration.\nAng inyong pre-provisioning workflow nang walang paligoy.';

  @override
  String get scanDeviceCode => 'I-scan ang code ng device';

  @override
  String get connectionTitle => 'Koneksyon at transparency';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Tenant: $tenant\nAccount: $account';
  }

  @override
  String get connectionBody =>
      'Ang Autopilot ang pinagmulan ng planadong pangalan ng device, group tag at Autopilot user. Hiwalay na binabasa ang Entra ID at Intune. Ang mga pagbabagong ginawa rito ay hindi nagpapalit ng pangalan ng mga Windows device na pinamamahalaan na at hindi nagbabago sa pangunahing user sa Intune.\n\nSa yugto ng pre-provisioning, maaaring wala pa ang mga record ng Entra at Intune. Hindi kailanman nagsisimula ang app ng deployment, reseal o restart.';

  @override
  String get showPrivacyNotice => 'Ipakita ang paunawa sa privacy';

  @override
  String get findDeviceTitle => 'Hanapin ang device mula sa code';

  @override
  String get findDeviceIntro =>
      'Hindi gumagawa ng anumang pagbabago ang code. Maghanap sa tenant na kasalukuyang naka-sign in:';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot ID: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Serial number: $serial';
  }

  @override
  String get notIncluded => 'Hindi kasama';

  @override
  String findTenant(Object tenant) {
    return 'Tenant: $tenant';
  }

  @override
  String get findDeviceAction => 'Hanapin ang device';

  @override
  String get configureDevice => 'I-configure ang device';

  @override
  String get reloadState => 'I-reload ang estado';

  @override
  String get demoDeviceBanner => 'DEMO • Walang binabagong totoong device.';

  @override
  String get newClient => 'Bagong client';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'Itapon ang draft?';

  @override
  String get reloadDiscardBody =>
      'Itatapon ng pag-reload ang inyong hindi pa nase-save na input.';

  @override
  String get leaveDiscardBody =>
      'Itatapon ang hindi pa nase-save na input kapag umalis.';

  @override
  String get confirmDemo => 'Ilapat sa demo';

  @override
  String get confirmChange => 'Kumpirmahin ang pagbabago';

  @override
  String get reloadedDemo =>
      'Muling nabasa ang data mula sa demo. Maaaring maantala ang paglitaw ng mga pagbabago sa cloud. Pakisuri ang mga target na value.';

  @override
  String get reloadedCloud =>
      'Muling nabasa ang data mula sa Microsoft. Maaaring maantala ang paglitaw ng mga pagbabago sa cloud. Pakisuri ang mga target na value.';

  @override
  String get saveConfirmTitle => 'Baguhin ang configuration ng Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Device: $serial\nAutopilot ID: $id\n\nPlanadong pangalan: $oldName → $newName\nGroup Tag: $oldTag → $newTag\n\nBinabago nito ang configuration ng Autopilot, hindi ang kasalukuyang pangalan ng Windows device na pinamamahalaan na. Maaaring magbago ang mga profile at pagtatalaga ng group dahil sa bagong group tag.';
  }

  @override
  String get saveDoneDemo =>
      'Nailapat ang pagbabago sa demo. I-reload upang makita ang kasalukuyang estado.';

  @override
  String get saveDoneCloud =>
      'Tinanggap ng Microsoft ang kahilingan sa pagbabago (HTTP 204). Hindi pa nito kinukumpirma na nakuha na ito ng deployment at mga profile. Mangyaring mag-reload pagkatapos maghintay sandali.';

  @override
  String get assignRemoveTitle => 'Alisin ang pagtatalaga ng Autopilot?';

  @override
  String get assignTitle => 'Magtalaga ng Autopilot user?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Device: $serial\n\nKasalukuyan: $current\nBago: $next\n\nAng aksyong ito ay nagbabago lamang ng Autopilot user, hindi ng pangunahing user sa Intune at hindi ng may-ari ng Entra device.';
  }

  @override
  String get notAssignedShort => 'Hindi nakatalaga';

  @override
  String get noAssignmentShort => 'Walang pagtatalaga';

  @override
  String get assignDoneDemo =>
      'Nai-store sa demo ang kahilingan sa pagtatalaga. Mangyaring mag-reload at suriin ang estado.';

  @override
  String get assignDoneCloud =>
      'Tinanggap ng Microsoft ang kahilingan sa pagtatalaga. Mangyaring mag-reload at suriin ang estado.';

  @override
  String get scanNameTitle => 'I-scan ang pangalan ng device';

  @override
  String get useScannedNameTitle => 'Gamitin ang na-scan na pangalan?';

  @override
  String useScannedNameBody(Object name) {
    return 'Bagong draft: $name\n\nWala pang pagbabago sa cloud.';
  }

  @override
  String get autopilotConfigTitle => 'Configuration ng Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Mga target na value para sa deployment. Mananatiling hindi nagbabago ang serial number at hardware ID.';

  @override
  String get plannedNameLabel => 'Planadong pangalan ng Windows device';

  @override
  String get plannedNameHelper =>
      'Walang laman = pangalan ayon sa deployment profile';

  @override
  String get scanNameTooltip =>
      'Basahin ang pangalan ng device mula sa QR code / barcode';

  @override
  String get groupTagLabel => 'Group Tag';

  @override
  String get reviewSave => 'Suriin at i-save ang mga pagbabago';

  @override
  String get reloadCloudState => 'I-reload ang estado sa cloud';

  @override
  String get autopilotUserTitle => 'Autopilot user';

  @override
  String get noDisplayName => 'Walang nakatalagang display name';

  @override
  String get noUserAssigned => 'Walang nakatalagang user';

  @override
  String get selectUser => 'Pumili ng user';

  @override
  String get removeAssignment => 'Alisin ang pagtatalaga';

  @override
  String get identityTitle => 'Identity at kasalukuyang estado ng pamamahala';

  @override
  String get labelAutopilotId => 'Autopilot ID';

  @override
  String get labelSerialReadOnly => 'Serial number (read-only)';

  @override
  String get labelEnrollmentState => 'Estado ng enrollment';

  @override
  String contextNotLoaded(Object error) {
    return 'Hindi ganap na na-load ang data ng Intune/Entra: $error';
  }

  @override
  String get noIntuneRecord =>
      'Wala pang record sa Intune, o nabura ang naka-link na record. Maaari itong normal sa panahon ng pre-provisioning.';

  @override
  String get labelCurrentName => 'Kasalukuyang pangalan';

  @override
  String get labelOs => 'Operating system';

  @override
  String get labelCompliance => 'Compliance';

  @override
  String get labelLastSync => 'Huling sync';

  @override
  String get labelIntuneUser => 'Intune user';

  @override
  String get noEntraIdentity => 'Wala pang nakitang identity ng Entra device.';

  @override
  String get labelDisplayName => 'Display name';

  @override
  String get labelDeviceId => 'Device ID';

  @override
  String get labelJoinType => 'Uri ng pag-join';

  @override
  String get labelEnabled => 'Naka-enable';

  @override
  String get pickerTitle => 'Maghanap ng mga user sa tenant';

  @override
  String get pickerLabel => 'Pangalan o UPN (simula)';

  @override
  String get pickerLimit =>
      'Hanggang 25 resulta lamang. Pagtiyakin ang paghahanap kung kinakailangan.';

  @override
  String get pickerSearch => 'Hanapin';

  @override
  String get scanCodeTitle => 'I-scan ang code';

  @override
  String get scanNotice =>
      'Magsisimula lamang ang camera pagkatapos ninyo itong payagan. Dine-decode sa device na ito ang mga QR code at barcode. Walang ina-upload na larawan at walang awtomatikong inilalapat na pagbabago.';

  @override
  String get startCamera => 'Simulan ang camera';

  @override
  String get captureDecode => 'Kumuha at i-decode';

  @override
  String get stopCamera => 'Ihinto ang camera';

  @override
  String get importImage => 'Mag-import ng larawan';

  @override
  String get manualTitle => 'Hardware scanner o manu-manong input';

  @override
  String get manualHint =>
      'Nagta-type ang mga USB at Bluetooth scanner sa field na ito at karaniwang nagtatapos sa Enter.';

  @override
  String get codeContentLabel => 'Nilalaman ng code';

  @override
  String get codeContentHint =>
      'Serial number, pangalan ng device o text ng QR';

  @override
  String get useText => 'Gamitin ang text';

  @override
  String get cameraPreview => 'Preview ng camera';

  @override
  String get cameraOff => 'Naka-off ang camera';

  @override
  String get imageTypeLabel => 'Larawan ng code';

  @override
  String get statusUnauthorized =>
      'Nag-expire na ang session. Mangyaring mag-sign in muli.';

  @override
  String get statusForbidden =>
      'Kulang ang pahintulot. Suriin ang admin consent, Intune role at lisensya.';

  @override
  String get statusNotFound =>
      'Hindi nakita ang device. Suriin ang code at ang aktibong tenant.';

  @override
  String get statusConflict =>
      'May salungatan sa isa pang pagbabago. I-reload ang device.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Nililimitahan ng Microsoft ang mga kahilingan. Subukang muli pagkatapos ng $seconds segundo.';
  }

  @override
  String get statusThrottledSoon =>
      'Nililimitahan ng Microsoft ang mga kahilingan. Subukang muli pagkatapos ng ilang segundo.';

  @override
  String get statusRejected =>
      'Tinanggihan ng Microsoft Graph ang kahilingan. Mag-reload bago subukang muli ang mga pagbabago.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' Request ID: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Mangyaring maglagay ng wastong GUID.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 character: mga letra, digit, gitling; hindi puro digit.';

  @override
  String get msgGroupTagTooLong => 'Group tag: hanggang 128 character lamang.';

  @override
  String get msgNoControlCharacters =>
      'Hindi pinapayagan ang mga control character.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Hindi pinapayagan ang mga control character.';

  @override
  String get msgScanEmpty => 'Mangyaring maglagay o mag-scan ng code.';

  @override
  String get msgScanTooLarge => 'Masyadong malaki ang code (hanggang 16 KB).';

  @override
  String get msgPickerQueryTooShort =>
      'Mangyaring maglagay ng hindi bababa sa dalawang character.';

  @override
  String get msgSearchTooShort =>
      'Maglagay ng hindi bababa sa dalawang character upang maghanap.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Walang laman o masyadong malaki ang code (hanggang 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Hindi sinusuportahan ang mga multi-block QR code. I-scan na lamang ang serial number.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Di-wastong field sa code ng device: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'Hindi wastong GUID ang ZtdId sa QR code.';

  @override
  String get msgTenantIdInvalid =>
      'Hindi wastong GUID ang TenantId sa QR code.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Walang nakitang ZtdId, SerialNumber o DeviceName sa QR code.';

  @override
  String get msgTextCodeInvalid =>
      'Masyadong mahaba ang text code o may mga control character.';

  @override
  String get msgUrlRejected =>
      'Ang mga web address ay hindi mga code ng device at hindi kailanman binubuksan.';

  @override
  String get msgJsonInvalid => 'Walang wastong JSON ang QR code.';

  @override
  String get msgJsonObjectRequired =>
      'Dapat may JSON object ang code ng device.';

  @override
  String get msgTenantMismatch =>
      'Ang QR code na ito ay kabilang sa ibang tenant. Walang ipinadalang kahilingan.';

  @override
  String get msgNameOnlyCode =>
      'Pangalan lamang ng device ang laman ng code. Mangyaring mag-scan ng serial number o pre-provisioning code.';

  @override
  String get msgNoNameInCode =>
      'Walang pangalan ng device sa code na ito. Mangyaring mag-scan ng label ng pangalan.';

  @override
  String get msgGuidsRequired =>
      'Dapat wastong GUID ang tenant ID at client ID.';

  @override
  String get msgInvalidCallback =>
      'Di-wastong callback address ng pag-sign in.';

  @override
  String get msgBrowserNotOpened => 'Hindi mabuksan ang system browser.';

  @override
  String get msgSignInExpired => 'Nag-expire na ang pag-sign in.';

  @override
  String get msgSignInUnmatched => 'Hindi maitugma ang tugon sa pag-sign in.';

  @override
  String msgSignInRejected(Object error) {
    return 'Tinanggihan ang pag-sign in sa Microsoft: $error. Suriin ang tenant, mga pahintulot at Conditional Access.';
  }

  @override
  String get msgNoAuthCode =>
      'Walang ibinalik na authorization code ang Microsoft.';

  @override
  String get msgSignInDiscarded => 'Itinapon ang pag-sign in na ito.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Nakansela ang pag-sign in o nagkaroon ng error sa browser ($code).';
  }

  @override
  String get msgSignInNoNetwork =>
      'Walang koneksyon sa network para sa pag-sign in.';

  @override
  String get msgSignInUnreachable =>
      'Hindi maabot ang pag-sign in sa Microsoft.';

  @override
  String get msgSignInTimeout => 'Nag-time out ang pag-sign in sa Microsoft.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Nabigo ang kahilingan ng token (HTTP $status). Mag-sign in muli at suriin ang admin consent.';
  }

  @override
  String get msgTokenInvalid => 'Di-wastong tugon ng token mula sa Microsoft.';

  @override
  String get msgTokenIncomplete =>
      'Hindi kumpletong tugon ng token mula sa Microsoft.';

  @override
  String get msgSessionExpired =>
      'Nag-expire na ang session. Mangyaring mag-sign in muli.';

  @override
  String get msgSessionEnded => 'Natapos na ang session ng app.';

  @override
  String get msgRenewNoNetwork =>
      'Walang koneksyon upang i-renew ang pag-sign in.';

  @override
  String get msgRenewUnreachable =>
      'Hindi maabot ang serbisyo ng pag-sign in. Subukang muli.';

  @override
  String get msgRenewTimeout => 'Nag-time out ang pag-renew ng session.';

  @override
  String get msgSignInResponseInvalid =>
      'Di-wasto ang tugon sa pag-sign in. Subukang muli.';

  @override
  String get msgConfigLoadFailed =>
      'Hindi ma-load ang naka-save na configuration. Ilagay muli ang mga ID.';

  @override
  String get msgConfigSaveFailed => 'Hindi ma-save ang configuration.';

  @override
  String get msgConfigDeleteFailed =>
      'Hindi mabura ang naka-save na configuration.';

  @override
  String get msgUntrustedEndpoint =>
      'Na-block ang hindi pinagkakatiwalaang continuation address ng Graph.';

  @override
  String get msgInvalidDeviceId =>
      'Di-wastong device ID. Walang ipinadalang kahilingan.';

  @override
  String get msgGraphNoNetwork =>
      'Walang koneksyon sa network. Hindi nakumpirma ang mga pagbabago; mag-reload bago subukang muli.';

  @override
  String get msgGraphUnreachable =>
      'Hindi maabot ang Graph. Mag-reload bago mag-save muli.';

  @override
  String get msgGraphTimeout =>
      'Time out. Maaaring nailapat na ng server ang mga pagbabago. Mangyaring mag-reload.';

  @override
  String get msgGraphUnreadable => 'Hindi mabasa ang tugon ng Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Hindi inaasahang format ng data mula sa Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Hindi nakita ang demo device.';

  @override
  String get msgConfigChanged =>
      'Nabago ang configuration samantala. Mangyaring mag-reload at suriin muli ang inyong draft.';

  @override
  String get msgAssignmentChanged =>
      'Nabago ang pagtatalaga ng user samantala. Mangyaring mag-reload.';

  @override
  String get msgNoUsersFound => 'Walang nakitang user.';

  @override
  String get msgImageFormat => 'Mangyaring gumamit ng larawang PNG o JPEG.';

  @override
  String get msgImageTooLarge =>
      'Di-wasto o masyadong malaking larawan (hanggang 25 megapixel).';

  @override
  String get msgImageCorrupt => 'Sira o hindi suportado ang file ng larawan.';

  @override
  String get msgImageUnreadable => 'Hindi mabasa ang larawan.';

  @override
  String get msgNoCodeFound =>
      'Walang nakitang nababasang QR code o barcode. Lumapit, iwasan ang silaw at subukang muli.';

  @override
  String get msgCameraNotFound =>
      'Walang nakitang camera. Gamitin na lamang ang pag-import ng larawan.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Hindi available ang camera ($code).';
  }

  @override
  String get msgImageFileTooLarge =>
      'Masyadong malaki ang larawan. Hanggang 20 MB lamang.';

  @override
  String get msgImageFileUnopenable => 'Hindi mabuksan ang file ng larawan.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Hindi available ang pagpili ng larawan ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Nabigo ang pagkuha ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Hindi maproseso ang pansamantalang kuha.';

  @override
  String get msgCaptureDeleteFailed =>
      'Hindi mabura ang pansamantalang kuha. Suriin ang cache ng app.';

  @override
  String get msgFieldRequired => 'Kinakailangan ang field na ito.';

  @override
  String get msgInvalidCredentials => 'Di-wastong user name o password.';

  @override
  String get msgMfaRequired =>
      'Nangangailangan ng multi-factor authentication ang account na ito. Gamitin na lamang ang \"Pag-sign in ng user (browser)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Hinarang ng patakaran ng Conditional Access ang pag-sign in. Gamitin ang \"Pag-sign in ng user (browser)\" o makipag-ugnayan sa inyong administrator.';

  @override
  String get msgConsentRequired =>
      'Kulang ang consent para sa mga pahintulot ng app. Hilingin sa inyong administrator na magbigay ng admin consent.';

  @override
  String get msgClientSecretInvalid =>
      'Di-wasto ang client secret. Ilagay ang value ng secret, hindi ang secret ID.';

  @override
  String get msgClientSecretExpired =>
      'Nag-expire na ang client secret. Gumawa ng bagong secret sa app registration.';

  @override
  String get msgAppNotFound =>
      'Hindi available ang app sa pag-sign in sa tenant na ito. Hilingin sa inyong administrator na payagan ito, o gamitin ang pag-sign in sa browser gamit ang sarili ninyong app registration.';

  @override
  String get msgTenantNotFound =>
      'Hindi nakita ang tenant. Suriin ang tenant ID o ang domain ng user name.';

  @override
  String get msgUsernameInvalid =>
      'Ilagay ang user name bilang name@company.com upang makita ang tenant.';

  @override
  String get msgPublicClientFlowDisabled =>
      'I-enable ang \"Allow public client flows\" sa app registration upang magamit ang user name at password.';

  @override
  String get msgCredentialStoreFailed =>
      'Hindi ligtas na ma-save o mabasa ang mga kredensyal sa device na ito.';

  @override
  String get settingsTitle => 'Mga Setting';

  @override
  String get settingsTooltip => 'Mga Setting';

  @override
  String get authSectionTitle => 'Paraan ng authentication';

  @override
  String get authInteractiveTitle => 'Pag-sign in ng user (browser)';

  @override
  String get authInteractiveBody =>
      'Mag-sign in gamit ang inyong Microsoft work account sa system browser. Sinusuportahan ang MFA at Conditional Access. Inirerekomenda.';

  @override
  String get authPasswordTitle => 'User name at password';

  @override
  String get authPasswordBody =>
      'Mag-sign in gamit ang user name at password nang direkta sa app. Hindi kailangan ang tenant ID o app ID: makikita ang tenant mula sa inyong user name.';

  @override
  String get authPasswordWarning =>
      'Hindi inirerekomenda ng Microsoft ang flow na ito. Kung nangangailangan ng MFA ang account, awtomatikong magpapatuloy ang app sa pag-sign in gamit ang code. Maaari pa rin itong harangin ng mga patakaran ng Conditional Access o ng inyong organisasyon, at dapat pahintulutan ang Microsoft Graph Command Line Tools app. Gamitin ang pag-sign in sa browser hangga’t maaari.';

  @override
  String get authDeviceCodeTitle => 'Pag-sign in ng user gamit ang code (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Mag-sign in gamit ang inyong Microsoft work account sa anumang device, kasama ang multi-factor authentication (MFA). Hindi kailangan ang tenant ID o app ID: makikita ang tenant mula sa inyong user name.';

  @override
  String get authDeviceCodeShort => 'Pag-sign in gamit ang code (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Ilagay ang inyong user name. Makakakuha kayo ng maikling code at mag-sign in sa pahina ng Microsoft, kasama ang multi-factor authentication. Hindi kailanman inilalagay ang inyong password sa app na ito.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Gumagamit ng public na Microsoft Graph Command Line Tools client. Sinusuportahan ang MFA. Hinaharang ng ilang organisasyon ang paraang ito ng pag-sign in gamit ang Conditional Access.';

  @override
  String get signInDeviceCode => 'Mag-sign in gamit ang code';

  @override
  String get deviceCodeDialogTitle => 'Mag-sign in gamit ang code';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Buksan ang $url sa anumang device at ilagay ang code na ito. Pagkatapos ay mag-sign in at kumpirmahin ang multi-factor authentication kung hihingin.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Nangangailangan ng multi-factor authentication ang account na ito, kaya magpapatuloy ang pag-sign in gamit ang code.';

  @override
  String get deviceCodeOpen => 'Buksan ang pahina ng pag-sign in';

  @override
  String get deviceCodeCopy => 'Kopyahin ang code';

  @override
  String get deviceCodeCopied => 'Nakopya ang code.';

  @override
  String get deviceCodeWaiting =>
      'Hinihintay na tapusin ninyo ang pag-sign in …';

  @override
  String get deviceCodeCodeLabel => 'Code sa pag-sign in';

  @override
  String get msgDeviceCodeExpired =>
      'Nag-expire ang code bago natapos ang pag-sign in. Subukang muli.';

  @override
  String get msgDeviceCodeDeclined => 'Tinanggihan ang pag-sign in.';

  @override
  String get authEnterpriseTitle => 'Enterprise app (client secret)';

  @override
  String get authEnterpriseBody =>
      'Kumonekta bilang mismong app gamit ang app registration at client secret. Gumagamit ng application permissions nang walang naka-sign in na user.';

  @override
  String get authEnterpriseWarning =>
      'Nagbibigay ng access sa buong app ang client secret. Gumamit ng nakalaang app registration na may pinakamababang kinakailangang pahintulot, regular na palitan ang secret at magbigay ng admin consent para sa application permissions.';

  @override
  String get credentialsSectionTitle => 'Mga kredensyal';

  @override
  String get saveCredentialsTitle =>
      'I-save ang mga kredensyal sa device na ito';

  @override
  String get saveCredentialsBody =>
      'Iniimbak nang naka-encrypt ang user name, password o client secret sa keychain o keystore ng system upang hindi na ninyo kailangang i-type muli. Naka-off bilang default.';

  @override
  String get savedCredentialsPresent =>
      'May naka-save na mga kredensyal sa device na ito.';

  @override
  String get savedCredentialsNone => 'Walang naka-save na kredensyal.';

  @override
  String get deleteCredentials => 'Burahin ang mga naka-save na kredensyal';

  @override
  String get credentialsDeleted => 'Nabura ang mga naka-save na kredensyal.';

  @override
  String get languageSectionTitle => 'Wika';

  @override
  String authMethodLabel(Object method) {
    return 'Authentication: $method';
  }

  @override
  String get changeAuth => 'Baguhin';

  @override
  String get authInteractiveShort => 'Pag-sign in ng user';

  @override
  String get authPasswordShort => 'User name at password';

  @override
  String get authEnterpriseShort => 'Enterprise app';

  @override
  String get usernameLabel => 'User name (UPN)';

  @override
  String get passwordLabel => 'Password';

  @override
  String get clientSecretLabel => 'Value ng client secret';

  @override
  String get showSecret => 'Ipakita';

  @override
  String get hideSecret => 'Itago';

  @override
  String get loginIntroPassword =>
      'Mag-sign in gamit ang inyong Microsoft work account. Makikita ang tenant mula sa inyong user name. Direktang ipinapadala sa Microsoft ang password at iniimbak lamang kung i-on ninyo ang pag-save sa Mga Setting.';

  @override
  String get loginIntroEnterprise =>
      'Kumonekta gamit ang app registration ng inyong enterprise app. Direktang ipinapadala sa Microsoft ang client secret at iniimbak lamang kung i-on ninyo ang pag-save sa Mga Setting.';

  @override
  String get clientSecretNotePassword =>
      'Gumagamit ng public na Microsoft Graph Command Line Tools client mula sa Microsoft, hindi kailangan ng app registration. Walang MFA. Delegated permissions lamang ang natatanggap ng app.';

  @override
  String get clientSecretNoteEnterprise =>
      'Nangangailangan ng app registration na may application permissions at admin consent. Kumikilos ang app nang walang naka-sign in na user.';

  @override
  String get signInEnterprise => 'Kumonekta gamit ang enterprise app';

  @override
  String enterpriseUser(Object clientId) {
    return 'Enterprise app $clientId';
  }

  @override
  String get rememberNote =>
      'Ligtas na sine-save ang mga kredensyal pagkatapos ng matagumpay na pag-sign in (tingnan ang Mga Setting).';

  @override
  String get msgBiometricUnsupported =>
      'Walang fingerprint, mukha o screen lock ang device na ito na magagamit ng app.';

  @override
  String get msgBiometricNotEnrolled =>
      'Walang naka-set up na fingerprint, mukha o screen lock sa device na ito. Mag-set up muna ng isa sa mga setting ng device.';

  @override
  String get msgBiometricFailed =>
      'Hindi ma-verify ang identity. Mangyaring subukang muli.';

  @override
  String get msgBiometricLockedOut =>
      'Masyadong maraming nabigong pagsubok. Maghintay sandali o i-unlock ang device gamit ang PIN nito, pagkatapos ay subukang muli.';

  @override
  String get appProtectionSectionTitle => 'Proteksyon ng app';

  @override
  String get appLockTitle => 'I-unlock gamit ang biometrics';

  @override
  String get appLockBody =>
      'Kinakailangan ang fingerprint, mukha o PIN ng device upang mabuksan ang app. Mananatiling naka-lock ang mga naka-save na kredensyal hanggang i-unlock ninyo ang app.';

  @override
  String get appLockEnableReason =>
      'Kumpirmahin ang inyong identity upang i-on ang app lock';

  @override
  String get appLockDisableReason =>
      'Kumpirmahin ang inyong identity upang i-off ang app lock';

  @override
  String get appLockEnabledNote => 'Naka-on ang app lock.';

  @override
  String get appLockDisabledNote => 'Naka-off ang app lock.';

  @override
  String get appLockTimeoutTitle => 'I-lock ang app';

  @override
  String get lockTimeoutImmediately => 'Agad pag-alis sa app';

  @override
  String get lockTimeoutOneMinute => 'Pagkalipas ng 1 minuto';

  @override
  String get lockTimeoutFiveMinutes => 'Pagkalipas ng 5 minuto';

  @override
  String get lockTimeoutFifteenMinutes => 'Pagkalipas ng 15 minuto';

  @override
  String get saveCredentialsLockHint =>
      'Tip: i-on ang app lock sa \"Proteksyon ng app\" upang magamit lamang ang mga naka-save na kredensyal pagkatapos ninyong i-unlock ang app.';

  @override
  String get lockTitle => 'Naka-lock ang app';

  @override
  String get lockBody =>
      'I-verify ang inyong identity upang mabuksan ang app at ang inyong mga naka-save na kredensyal.';

  @override
  String get lockUnlockButton => 'I-unlock';

  @override
  String get lockUnlockReason => 'I-unlock ang Autopilot Companion App';

  @override
  String get lockResetLink => 'Hindi ma-unlock? I-reset ang app';

  @override
  String get lockResetTitle => 'I-reset ang app?';

  @override
  String get lockResetBody =>
      'Binubura nito ang mga naka-save na kredensyal at ang naka-save na tenant at app ID, at ino-off ang app lock. Mananatili ang wika at paraan ng pag-sign in.';

  @override
  String get lockResetConfirm => 'Burahin ang data at i-reset';

  @override
  String get loginAppTitle =>
      'Companion app para sa Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Hanapin ang mga Windows Autopilot device gamit ang QR code o barcode at ihanda ang mga ito para sa pre-provisioning (white glove): pangalan ng device, group tag at nakatalagang user.';

  @override
  String get loginRefsTitle => 'Batay sa';

  @override
  String get loginRefsIntro =>
      'Kahalili ng Xamarin sample app mula sa Microsoft, pinalawak gamit ang mga ideya mula sa bersyon ng Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (sample app ng Microsoft, naka-archive)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Independiyenteng app ng Carecon. Hindi kaanib, inendorso o sinuportahan ng Microsoft. Ang Microsoft, Intune, Windows at Entra ay mga trademark ng grupo ng mga kumpanya ng Microsoft.';

  @override
  String get openInBrowser => 'Buksan sa browser';

  @override
  String get navApps => 'Mga App';

  @override
  String get appsTitle => 'Paghahanap ng Intune app';

  @override
  String get appsIntro =>
      'Maglagay ng app ID mula sa log ng Intune Management Extension o bahagi ng pangalan ng app. Ipinapakita nito kung aling app ang nasa likod ng isang ID, halimbawa kapag pumalya ang Enrollment Status Page (ESP).';

  @override
  String get appsSearchHint => 'App ID o pangalan ng app';

  @override
  String get appsSearchAction => 'Maghanap ng mga app';

  @override
  String get appsPaste => 'I-paste mula sa clipboard';

  @override
  String appsResultCount(Object count) {
    return 'Mga resulta: $count';
  }

  @override
  String get appsEmptyTitle => 'Walang nakitang app';

  @override
  String get appsEmptyBody =>
      'Suriin ang ID o ang pangalan. Kailangan ng account ng pahintulot na magbasa ng mga Intune app.';

  @override
  String get appsIdLabel => 'App ID';

  @override
  String get appsCopyId => 'Kopyahin ang app ID';

  @override
  String get appsIdCopied => 'Nakopya ang app ID.';

  @override
  String get appsAssigned => 'Nakatalaga';

  @override
  String get appsNotAssigned => 'Hindi nakatalaga';

  @override
  String appsPublisher(Object publisher) {
    return 'Publisher: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Ginawa: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Binago: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Maglagay ng app ID (GUID) o hindi bababa sa dalawang character ng pangalan ng app.';

  @override
  String get msgIntuneAppNotFound =>
      'Walang nakitang Intune app na may ganitong ID.';

  @override
  String get msgInvalidAppId =>
      'Di-wastong app ID. Walang ipinadalang kahilingan.';

  @override
  String get groupTagsLoading => 'Nilo-load ang mga group tag mula sa Intune …';

  @override
  String get groupTagsReload => 'I-reload ang mga group tag';

  @override
  String get groupTagHelper =>
      'Mga group tag lamang na ginagamit na sa Intune ang maaaring piliin. Kailangan ng inyong kumpirmasyon para sa bagong tag.';

  @override
  String get groupTagAddNew => 'Magdagdag ng bagong group tag …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (bago)';
  }

  @override
  String get groupTagNewTitle => 'Bagong group tag';

  @override
  String get groupTagNewLabel => 'Pangalan ng bagong group tag';

  @override
  String get groupTagNewContinue => 'Magpatuloy';

  @override
  String get groupTagConfirmTitle => 'Gumawa ng bagong group tag?';

  @override
  String groupTagConfirmBody(Object tag) {
    return 'Ang “$tag” ay wala pang ginagamit na Autopilot device sa tenant na ito. Gagawin ito kapag na-save ninyo ang mga pagbabago. Suriin ang baybay, dahil nakadepende sa tag ang mga dynamic group at pagtatalaga ng Autopilot.';
  }

  @override
  String get groupTagConfirmAction => 'Gumawa ng tag';

  @override
  String get navEnroll => 'I-enroll';

  @override
  String get enrollTitle => 'Mag-enroll ng mga bagong device';

  @override
  String get enrollIntro =>
      'Irehistro ang isang bagong-bagong device sa Windows Autopilot gamit ang hardware hash nito, tulad ng Get-WindowsAutopilotInfo -Online, at hintaying handa na ang lahat.';

  @override
  String get enrollGuideTitle => 'Hakbang-hakbang';

  @override
  String get enrollStep1Title => 'Magbukas ng command window sa bagong device';

  @override
  String get enrollStep1Body =>
      'Habang nagse-setup ang Windows (OOBE), pindutin ang Shift+F10, pagkatapos ay i-type ang powershell at pindutin ang Enter. Sa device na gumagana na, buksan ang Windows PowerShell bilang administrator.';

  @override
  String get enrollStep2Title => 'I-install ang script';

  @override
  String get enrollStep2Body =>
      'Patakbuhin ang command na ito. Ini-install nito ang community version ng Get-WindowsAutopilotInfo, na kayang ipakita ang hardware hash bilang mga QR code.';

  @override
  String get enrollStep3Title => 'Buuin ang hardware hash';

  @override
  String get enrollStep3Body =>
      'Patakbuhin ang script gamit ang -QRCode. Binabasa nito ang hardware hash at ipinapakita ito bilang serye ng mga QR code sa screen ng bagong device. Opsyonal na parameter ang group tag, pangunahing user, pangalan ng device at mga grupo; maaari rin ninyong piliin ang mga ito sa app.';

  @override
  String get enrollStep4Title => 'I-scan ang hardware hash';

  @override
  String get enrollStep4Body =>
      'I-tap ang “I-scan ang hardware hash” at itutok ang camera sa mga QR code. Hindi mahalaga ang pagkakasunod-sunod. Maaari rin ninyong i-import ang CSV file ng Get-WindowsAutopilotInfo o i-paste ang text nito.';

  @override
  String get enrollStep5Title =>
      'Magtalaga ng group tag, pangunahing user at mga grupo';

  @override
  String get enrollStep5Body =>
      'Suriin kung ano ang dala ng mga QR code at piliin ang group tag, ang pangunahing user at ang mga grupo ng bagong device. Pagkatapos ay idagdag ang device sa queue. Ulitin ang mga hakbang 3 hanggang 5 para sa bawat karagdagang device.';

  @override
  String get enrollStep6Title => 'Simulan ang queue at hintaying matapos ito';

  @override
  String get enrollStep6Body =>
      'Simulan ang queue. Sabay-sabay na ini-import ng app ang lahat ng device, hinihintay na mairehistro ang mga ito at inilalapat ang inyong mga pinili. Ipinapakita ng queue ang status ng bawat device. Maaari ninyong laktawan ang paghihintay o umalis sa page; magpapatuloy ang mga enrollment hangga’t bukas ang app. Karaniwang tumatagal ito ng ilang minuto.';

  @override
  String get enrollStep7Title => 'I-restart at magpatuloy sa Autopilot';

  @override
  String get enrollStep7Body =>
      'Kapag sinabi ng queue na handa na ang isang device, i-restart ang device na iyon at magpatuloy sa Autopilot deployment.';

  @override
  String get enrollCopy => 'Kopyahin';

  @override
  String get enrollCopied => 'Nakopya sa clipboard.';

  @override
  String get enrollScanButton => 'I-scan ang hardware hash';

  @override
  String get enrollDemoSample => 'Gumamit ng sample na hardware hash (demo)';

  @override
  String get hashScanTitle => 'I-scan ang hardware hash';

  @override
  String get hashScanNotice =>
      'Itutok ang camera sa mga QR code sa bagong device. Bawat code ay isang bahagi ng hardware hash. Hindi mahalaga ang pagkakasunod-sunod at binabalewala ang mga paulit-ulit na code.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Bahagi $received ng $total';
  }

  @override
  String get hashWaitingFirst => 'Hinihintay ang unang code …';

  @override
  String get hashImportCsv => 'Mag-import ng CSV file';

  @override
  String get hashCsvTypeLabel => 'CSV o text file';

  @override
  String get hashManualHint =>
      'O i-paste ang CSV text ng Get-WindowsAutopilotInfo, o ang text ng isang code.';

  @override
  String get hashManualLabel => 'Data ng hardware hash';

  @override
  String get enrollNewDeviceTitle => 'Bagong device';

  @override
  String get enrollSerialLabel => 'Serial number';

  @override
  String enrollHashLength(Object length) {
    return 'Hardware hash: $length na character';
  }

  @override
  String get enrollSettingsIntro =>
      'Piliin kung ano ang matatanggap ng device. Opsyonal ang lahat ng ito. Napunan na ang mga value mula sa mga QR code.';

  @override
  String enrollPlannedName(Object name) {
    return 'Planadong pangalan ng device: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'Ang group tag na “$tag” mula sa mga QR code ay hindi pa ginagamit sa tenant na ito.';
  }

  @override
  String get enrollTagFromCodeAction => 'Suriin ang bagong group tag';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Hindi nahanap sa tenant na ito, pumili muli: $items';
  }

  @override
  String get enrollUserTitle => 'Pangunahing user';

  @override
  String get enrollUserNone => 'Walang pangunahing user';

  @override
  String get enrollGroupsTitle => 'Mga grupo';

  @override
  String get enrollGroupsHelp =>
      'Idinadagdag ang device sa mga security group na ito kapag nairehistro na ito. Hindi iniaalok ang mga grupong may dynamic na membership.';

  @override
  String get enrollNoGroups => 'Walang napiling grupo';

  @override
  String get enrollAddGroup => 'Magdagdag ng grupo';

  @override
  String get enrollRemoveGroup => 'Alisin ang grupo';

  @override
  String get groupPickerTitle => 'Maghanap ng mga grupo sa tenant';

  @override
  String get groupPickerLabel => 'Pangalan ng grupo (simula)';

  @override
  String get groupPickerLimit =>
      'Hanggang 25 resulta lamang. Pinuhin ang paghahanap kung kinakailangan.';

  @override
  String get enrollStart => 'Idagdag sa queue';

  @override
  String get enrollConfirmTitle => 'Simulan ang enrollment?';

  @override
  String get enrollConfirmAction => 'Simulan';

  @override
  String get enrollStepCheck => 'Tiyaking hindi pa nakarehistro ang device';

  @override
  String get enrollStepImport => 'I-import ang hardware hash';

  @override
  String get enrollStepRegister => 'Hintayin ang Autopilot registration';

  @override
  String get enrollStepGroupTag =>
      'Itakda ang group tag at planadong pangalan ng device';

  @override
  String get enrollStepUser => 'Italaga ang pangunahing user';

  @override
  String get enrollStepGroups => 'Idagdag ang device sa mga grupo';

  @override
  String get enrollStepProfile => 'Hintayin ang deployment profile';

  @override
  String get enrollStatusWaiting => 'Naghihintay';

  @override
  String get enrollStatusRunning => 'Tumatakbo';

  @override
  String get enrollStatusDone => 'Tapos na';

  @override
  String get enrollStatusFailed => 'Nabigo';

  @override
  String get enrollStatusSkipped => 'Nilaktawan';

  @override
  String get enrollSkipWait => 'Huwag nang maghintay';

  @override
  String get enrollIncompleteTitle =>
      'Natapos ang enrollment na may mga problema';

  @override
  String get enrollIncompleteBody =>
      'Buksan ang mga device na nangangailangan ng atensyon at suriin ang mga hakbang na minarkahang nabigo. Maaaring nairehistro pa rin ang isang device; maaari ninyong tapusin ang natitira sa page ng device nito.';

  @override
  String get enrollOpenDevice => 'Buksan ang pahina ng device';

  @override
  String get enrollWaitAgain => 'Hintayin muli ang profile';

  @override
  String get msgHashFormatInvalid =>
      'Hindi ito hardware hash data mula sa Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'Nawawala o hindi valid ang serial number sa hardware hash data.';

  @override
  String get msgHashDataInvalid =>
      'Hindi kumpleto ang hardware hash o hindi ito valid na Base64 data.';

  @override
  String get msgHashPartInvalid =>
      'Hindi valid na bahagi ng hardware hash ang QR code na ito.';

  @override
  String get msgHashPartsMismatch =>
      'Hindi magkatugma ang mga na-scan na bahagi. I-scan muli ang serye mula sa simula.';

  @override
  String get msgNoGroupsFound => 'Walang nahanap na grupo.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'May device na may serial number na $serial na nakarehistro na sa Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Tinanggihan ng Microsoft ang hardware hash: $error (code $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'Masyadong natagalan ito. Maaaring matapos pa rin ang import sa background; tingnan ang listahan ng device mamaya.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'Hindi maidagdag ang device sa grupong “$group”. Hindi direktang makatanggap ng mga miyembro ang mga dynamic na grupo.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Wala pang Entra device object, kaya walang naitalagang grupo. Idagdag ang mga grupo mamaya.';

  @override
  String get groupAccessTitle => 'Magdagdag ng mga bagong device sa mga grupo';

  @override
  String get groupAccessBody =>
      'Humihingi rin ang pag-sign in sa browser ng mga pahintulot na Group.Read.All at GroupMember.ReadWrite.All. Kailangan nila ng admin consent; kung wala nito, haharangin ang pag-sign in. Ginagamit ng iba pang paraan ng pag-sign in ang mga pahintulot ng app registration.';

  @override
  String get navRecent => 'Kamakailan';

  @override
  String get enrollQueueTitle => 'Enrollment queue';

  @override
  String get enrollQueueIntro =>
      'Mag-scan ng ilang device at idagdag ang mga ito sa queue, pagkatapos ay simulan silang lahat nang sabay. Sabay-sabay na ie-enroll ang mga device at makikita ninyo rito ang status ng bawat isa.';

  @override
  String get enrollQueueEmpty =>
      'Walang laman ang queue. Mag-scan ng device at idagdag ito sa queue.';

  @override
  String enrollQueueAdded(Object serial) {
    return 'Naidagdag ang $serial sa queue.';
  }

  @override
  String get enrollQueueOpen => 'Buksan ang queue';

  @override
  String get enrollQueueStartAll => 'Simulan lahat';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Mga device na sisimulan: $count.\n\nIi-import ang mga hardware hash sa Windows Autopilot ng tenant na ito at sabay-sabay na ie-enroll ang mga device (hanggang $parallel nang sabay). Dapat manatiling bukas ang app hanggang matapos ang mga enrollment.';
  }

  @override
  String get enrollWaitProfileTitle => 'Hintayin ang deployment profile';

  @override
  String get enrollWaitProfileHelp =>
      'Kapag naka-off, tapos na ang isang device sa sandaling nairehistro ito at nailapat ang inyong mga pinili, nang hindi hinihintay ang deployment profile. Nalalapat sa mga enrollment na magsisimula pagkatapos nito.';

  @override
  String get enrollSkipWaitAll => 'Huwag nang maghintay (lahat ng device)';

  @override
  String get enrollQueueRemove => 'Alisin sa queue';

  @override
  String get enrollQueueRemoveTitle => 'Alisin ang device na ito sa queue?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return 'Aalisin ang $serial sa queue. Hihinto ang enrollment na tumatakbo. Mananatiling nakarehistro sa Autopilot ang device na na-import na.';
  }

  @override
  String get enrollQueueRemoveAction => 'Alisin';

  @override
  String get enrollQueueClear => 'Alisin lahat';

  @override
  String get enrollQueueClearTitle => 'Alisin ang lahat ng device sa queue?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Mga device sa queue: $count. Hihinto ang mga enrollment na tumatakbo. Mananatiling nakarehistro sa Autopilot ang mga device na na-import na.';
  }

  @override
  String get enrollQueueReadyTitle => 'Handa na ang lahat ng device';

  @override
  String get enrollQueueReadyBody =>
      'I-restart na ngayon ang mga bagong device (sa PowerShell: Restart-Computer, sa command window: shutdown /r /t 0) at magpatuloy sa Autopilot deployment.';

  @override
  String get enrollBackgroundNote =>
      'Maaari kayong umalis sa page na ito. Magpapatuloy ang mga enrollment hangga’t bukas ang app.';

  @override
  String get enrollStateQueued => 'Nasa queue';

  @override
  String get enrollStateRunning => 'Isinasagawa';

  @override
  String get enrollStateReady => 'Handa na';

  @override
  String get enrollStateRegistered => 'Nakarehistro';

  @override
  String get enrollStateAttention => 'Kailangan ng atensyon';

  @override
  String get enrollStateFailed => 'Nabigo';

  @override
  String get enrollStateStopped => 'Huminto';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Hakbang $step ng $total: $name';
  }

  @override
  String get enrollHintReady =>
      'I-restart ang device (PowerShell: Restart-Computer) at magpatuloy sa Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Nairehistro at na-configure. Hindi hinintay ang deployment profile.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'Nasa queue na ang device na $serial.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'Maglagay ng buong bilang ng oras mula 1 hanggang 720.';

  @override
  String get recentTitle => 'Mga device na kamakailang na-enroll';

  @override
  String get recentIntro =>
      'Mga device na na-enroll sa Intune sa napiling panahon, pinakabago muna.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours oras';
  }

  @override
  String get recentCustom => 'Custom';

  @override
  String get recentCustomLabel => 'Oras (1–720)';

  @override
  String get recentCustomApply => 'Ipakita';

  @override
  String get recentRefresh => 'I-refresh';

  @override
  String recentSummary(Object period, Object count) {
    return 'Na-enroll sa nakalipas na $period: $count';
  }

  @override
  String get recentEmpty => 'Walang device na na-enroll sa panahong ito.';

  @override
  String recentTruncated(Object count) {
    return '$count device lamang ang nabasa. Pumili ng mas maikling panahon para makita ang lahat ng device.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes min ang nakalipas';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours oras ang nakalipas';
  }

  @override
  String get recentComplianceOk => 'Compliant';

  @override
  String get recentComplianceNot => 'Hindi compliant';

  @override
  String get recentComplianceUnknown => 'Hindi alam ang compliance';

  @override
  String get recentDetailsTitle => 'Mga detalye ng device';

  @override
  String get recentHardwareLabel => 'Hardware';

  @override
  String get recentSystemLabel => 'Operating system';

  @override
  String get recentEnrolledLabel => 'Naka-enroll';

  @override
  String get recentNoAutopilot =>
      'Hindi nakarehistro ang device na ito sa Windows Autopilot, kaya wala itong group tag at walang itinalagang user mula sa Autopilot.';

  @override
  String get recentGroupsFailed =>
      'Hindi nabasa ang mga grupo. Malamang na kulang ang pahintulot na Group.Read.All (tingnan ang Mga Setting → Magdagdag ng mga bagong device sa mga grupo).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'Kusang nagbabago ang mga code, kada segundo bilang default. Ang isang round ng $total code ay tumatagal nang humigit-kumulang $seconds segundo sa bilis na iyon. Panatilihing nakatutok ang camera sa screen hanggang makolekta ang lahat ng bahagi.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Kulang pa: $parts';
  }

  @override
  String get hashStartOver => 'Magsimulang muli';

  @override
  String get hashAutoScan =>
      'Awtomatikong nag-i-scan: panatilihing nakatigil ang camera sa harap ng screen. Isang larawan ang sinusuri kada segundo.';

  @override
  String get ownAppRegistration => 'Sariling app registration (opsyonal)';

  @override
  String get ownAppRegistrationHint =>
      'Kailangan lamang kung hinaharang ng iyong organisasyon ang Microsoft client. Iwanang blangko para gamitin ang built-in na client.';
}
