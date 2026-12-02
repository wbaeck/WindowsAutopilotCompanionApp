// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get cancel => 'रद्द करें';

  @override
  String get tryAgain => 'पुनः प्रयास करें';

  @override
  String get languageTooltip => 'भाषा';

  @override
  String get languageSystem => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get demoWorkspaceName => 'डेमो वर्कस्पेस';

  @override
  String get noticeDismiss => 'बंद करें';

  @override
  String get brandLogoLabel => 'Autopilot Companion लोगो';

  @override
  String get privacyButton => 'गोपनीयता';

  @override
  String get privacyTitle => 'गोपनीयता और ऐप डेटा';

  @override
  String get privacyBody =>
      'कैमरे का उपयोग केवल स्कैनर के भीतर किया जाता है। चित्र डिवाइस पर ही संसाधित किए जाते हैं और Carecon या Microsoft को कभी अपलोड नहीं किए जाते। Windows कैमरा कैप्चर डिकोड करने के बाद ऐप के अस्थायी फ़ोल्डर से हटा दिए जाते हैं।\n\nडिवाइस आइडेंटिफ़ायर, डिवाइस के नाम और उपयोगकर्ता असाइनमेंट अनुरोधित प्रबंधन कार्य के लिए चयनित टेनेंट में सीधे Microsoft Graph के साथ आदान-प्रदान किए जाते हैं। कोई विज्ञापन नहीं हैं और कोई एनालिटिक्स टेलीमेट्री नहीं है।\n\nटेनेंट ID और सार्वजनिक क्लाइंट ID स्थानीय रूप से सहेजे जाते हैं। एक्सेस टोकन और डिवाइस डेटा केवल मेमोरी में रहते हैं। \"ऐप सत्र समाप्त करें\" उन्हें हटा देता है, लेकिन आपको Windows से या ब्राउज़र में आपके Microsoft खाते से साइन आउट नहीं करता।\n\nकेवल यदि आप सेटिंग में \"क्रेडेंशियल सहेजें\" चालू करते हैं, तो आपका उपयोगकर्ता नाम, पासवर्ड या क्लाइंट सीक्रेट इस डिवाइस के कीचेन या कीस्टोर में एन्क्रिप्टेड रूप में सहेजे जाते हैं। आप उन्हें सेटिंग में कभी भी हटा सकते हैं।\n\nयदि आप सेटिंग में ऐप लॉक चालू करते हैं, तो ऐप तभी खुलता है जब आपके ऑपरेटिंग सिस्टम ने फ़िंगरप्रिंट, चेहरे या डिवाइस PIN से आपकी पहचान सत्यापित कर ली हो। ऐप को बायोमेट्रिक डेटा कभी प्राप्त नहीं होता और वह उसे सहेजता भी नहीं है।\n\nऐप उपयोगकर्ता खाते नहीं बनाता। कार्य खाते आपके संगठन द्वारा प्रबंधित और हटाए जाते हैं। Microsoft आपके टेनेंट की नीतियों के अनुसार साइन-इन और प्रबंधन इवेंट लॉग कर सकता है।';

  @override
  String get privacyLicenses => 'ओपन सोर्स लाइसेंस';

  @override
  String get privacyClose => 'ठीक है';

  @override
  String get loginHeroChip => 'प्री-प्रोविज़निंग, नए अंदाज़ में';

  @override
  String get loginHeroTitle => 'स्कैन करें।\nकॉन्फ़िगर करें।\nतैनात करें।';

  @override
  String get loginHeroSubtitle =>
      'व्हाइट ग्लव QR कोड से लेकर सही डिवाइस कॉन्फ़िगरेशन तक। आपकी IT टीम के लिए एक स्पष्ट वर्कफ़्लो।';

  @override
  String get chipQrBarcode => 'QR और बारकोड';

  @override
  String get loginTitle => 'आपका टेनेंट।\nआपका वर्कस्पेस।';

  @override
  String get loginIntro =>
      'अपने Microsoft कार्य खाते से साइन इन करें। सिस्टम ब्राउज़र में सुरक्षित रूप से, MFA समर्थन के साथ।';

  @override
  String get tenantIdLabel => 'डायरेक्टरी (टेनेंट) ID';

  @override
  String get clientIdLabel => 'एप्लिकेशन (क्लाइंट) ID';

  @override
  String get clientSecretNote =>
      'किसी ऐप पंजीकरण की आवश्यकता नहीं: ऐप Microsoft के सार्वजनिक Microsoft Graph Command Line Tools क्लाइंट का उपयोग करता है। आपका पासवर्ड और MFA केवल Microsoft पेज पर दर्ज किए जाते हैं। क्लाइंट सीक्रेट कभी दर्ज न करें।';

  @override
  String get signingIn => 'साइन इन हो रहा है …';

  @override
  String get signInButton => 'Microsoft से साइन इन करें';

  @override
  String get exploreDemo => 'ऑफ़लाइन डेमो देखें';

  @override
  String get clearConfig => 'कॉन्फ़िगरेशन साफ़ करें';

  @override
  String get accountFallback => 'Microsoft खाता';

  @override
  String get navWorkspace => 'वर्कस्पेस';

  @override
  String get navConnection => 'कनेक्शन';

  @override
  String get endSessionTooltip =>
      'ऐप सत्र समाप्त करें (Windows से साइन आउट नहीं होता)';

  @override
  String get demoBanner =>
      'डेमो • केवल काल्पनिक डेटा। Microsoft से कोई कनेक्शन नहीं। इस डेमो वर्कस्पेस को छोड़ने तक बदलाव केवल मेमोरी में रहते हैं।';

  @override
  String get metricDevicesLoaded => 'लोड किए गए डिवाइस';

  @override
  String get metricLoadedMore => 'लोड किए गए • और उपलब्ध';

  @override
  String get metricOnDevice => 'डिवाइस पर संसाधित';

  @override
  String get metricOffline => 'ऑफ़लाइन';

  @override
  String get metricDelegated => 'Delegated एक्सेस';

  @override
  String get devicesTitle => 'Autopilot डिवाइस';

  @override
  String get reloadDevices => 'डिवाइस फिर से लोड करें';

  @override
  String get searchSerialHint => 'सीरियल नंबर खोजें';

  @override
  String get emptyDevicesTitle => 'कोई डिवाइस नहीं मिला';

  @override
  String get emptyDevicesError => 'डिवाइस लोड नहीं किए जा सके';

  @override
  String get emptyDevicesBody =>
      'सीरियल नंबर से खोजें या प्री-प्रोविज़निंग (व्हाइट ग्लव) QR कोड स्कैन करें।';

  @override
  String get noGroupTag => 'कोई ग्रुप टैग नहीं';

  @override
  String get loadMoreDevices => 'और डिवाइस लोड करें';

  @override
  String get heroKicker => 'अगले क्लाइंट के लिए तैयार';

  @override
  String get heroHeadline => 'एक स्कैन।\nसब कुछ सही जगह पर।';

  @override
  String get heroBody =>
      'डिवाइस की पहचान करें, असाइनमेंट की समीक्षा करें, कॉन्फ़िगरेशन समायोजित करें।\nआपका प्री-प्रोविज़निंग वर्कफ़्लो, बिना किसी घुमाव के।';

  @override
  String get scanDeviceCode => 'डिवाइस कोड स्कैन करें';

  @override
  String get connectionTitle => 'कनेक्शन और पारदर्शिता';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'टेनेंट: $tenant\nखाता: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot नियोजित डिवाइस नाम, ग्रुप टैग और Autopilot उपयोगकर्ता का स्रोत है। Entra ID और Intune अलग से पढ़े जाते हैं। यहाँ किए गए बदलाव पहले से प्रबंधित Windows डिवाइस का नाम नहीं बदलते और Intune के प्राथमिक उपयोगकर्ता को नहीं बदलते।\n\nप्री-प्रोविज़निंग चरण में Entra और Intune रिकॉर्ड अभी उपलब्ध नहीं हो सकते। ऐप कभी भी डिप्लॉयमेंट, रीसील या रीस्टार्ट शुरू नहीं करता।';

  @override
  String get showPrivacyNotice => 'गोपनीयता सूचना दिखाएँ';

  @override
  String get findDeviceTitle => 'कोड से डिवाइस खोजें';

  @override
  String get findDeviceIntro =>
      'कोड कोई बदलाव नहीं करता। वर्तमान में साइन इन किए गए टेनेंट में खोजें:';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot ID: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'सीरियल नंबर: $serial';
  }

  @override
  String get notIncluded => 'शामिल नहीं';

  @override
  String findTenant(Object tenant) {
    return 'टेनेंट: $tenant';
  }

  @override
  String get findDeviceAction => 'डिवाइस खोजें';

  @override
  String get configureDevice => 'डिवाइस कॉन्फ़िगर करें';

  @override
  String get reloadState => 'स्थिति फिर से लोड करें';

  @override
  String get demoDeviceBanner => 'डेमो • कोई वास्तविक डिवाइस नहीं बदला जाता।';

  @override
  String get newClient => 'नया क्लाइंट';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'ड्राफ़्ट छोड़ दें?';

  @override
  String get reloadDiscardBody =>
      'फिर से लोड करने पर आपका असहेजा गया इनपुट हट जाएगा।';

  @override
  String get leaveDiscardBody => 'छोड़ने पर असहेजा गया इनपुट हट जाएगा।';

  @override
  String get confirmDemo => 'डेमो में लागू करें';

  @override
  String get confirmChange => 'बदलाव की पुष्टि करें';

  @override
  String get reloadedDemo =>
      'डेटा डेमो से फिर से पढ़ा गया। क्लाउड बदलाव देर से दिख सकते हैं। कृपया लक्ष्य मान जाँचें।';

  @override
  String get reloadedCloud =>
      'डेटा Microsoft से फिर से पढ़ा गया। क्लाउड बदलाव देर से दिख सकते हैं। कृपया लक्ष्य मान जाँचें।';

  @override
  String get saveConfirmTitle => 'Autopilot कॉन्फ़िगरेशन बदलें?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'डिवाइस: $serial\nAutopilot ID: $id\n\nनियोजित नाम: $oldName → $newName\nग्रुप टैग: $oldTag → $newTag\n\nयह Autopilot कॉन्फ़िगरेशन को बदलता है, पहले से प्रबंधित Windows डिवाइस के वर्तमान नाम को नहीं। नए ग्रुप टैग के कारण प्रोफ़ाइल और ग्रुप असाइनमेंट बदल सकते हैं।';
  }

  @override
  String get saveDoneDemo =>
      'डेमो बदलाव लागू किया गया। वर्तमान स्थिति देखने के लिए फिर से लोड करें।';

  @override
  String get saveDoneCloud =>
      'Microsoft ने बदलाव का अनुरोध स्वीकार कर लिया (HTTP 204)। इसका अर्थ यह अभी पुष्ट नहीं है कि डिप्लॉयमेंट और प्रोफ़ाइल ने इसे ले लिया है। कृपया थोड़ी प्रतीक्षा के बाद फिर से लोड करें।';

  @override
  String get assignRemoveTitle => 'Autopilot असाइनमेंट हटाएँ?';

  @override
  String get assignTitle => 'Autopilot उपयोगकर्ता असाइन करें?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'डिवाइस: $serial\n\nवर्तमान: $current\nनया: $next\n\nयह कार्रवाई केवल Autopilot उपयोगकर्ता को बदलती है, Intune के प्राथमिक उपयोगकर्ता को या Entra डिवाइस के स्वामी को नहीं।';
  }

  @override
  String get notAssignedShort => 'असाइन नहीं किया गया';

  @override
  String get noAssignmentShort => 'कोई असाइनमेंट नहीं';

  @override
  String get assignDoneDemo =>
      'असाइनमेंट अनुरोध डेमो में सहेजा गया। कृपया फिर से लोड करें और स्थिति जाँचें।';

  @override
  String get assignDoneCloud =>
      'असाइनमेंट अनुरोध Microsoft ने स्वीकार कर लिया। कृपया फिर से लोड करें और स्थिति जाँचें।';

  @override
  String get scanNameTitle => 'डिवाइस का नाम स्कैन करें';

  @override
  String get useScannedNameTitle => 'स्कैन किया गया नाम उपयोग करें?';

  @override
  String useScannedNameBody(Object name) {
    return 'नया ड्राफ़्ट: $name\n\nअभी क्लाउड में कोई बदलाव नहीं।';
  }

  @override
  String get autopilotConfigTitle => 'Autopilot कॉन्फ़िगरेशन';

  @override
  String get autopilotConfigIntro =>
      'डिप्लॉयमेंट के लिए लक्ष्य मान। सीरियल नंबर और हार्डवेयर ID अपरिवर्तित रहते हैं।';

  @override
  String get plannedNameLabel => 'नियोजित Windows डिवाइस का नाम';

  @override
  String get plannedNameHelper => 'खाली = नामकरण डिप्लॉयमेंट प्रोफ़ाइल द्वारा';

  @override
  String get scanNameTooltip => 'QR कोड / बारकोड से डिवाइस का नाम पढ़ें';

  @override
  String get groupTagLabel => 'ग्रुप टैग';

  @override
  String get reviewSave => 'बदलावों की समीक्षा करें और सहेजें';

  @override
  String get reloadCloudState => 'क्लाउड स्थिति फिर से लोड करें';

  @override
  String get autopilotUserTitle => 'Autopilot उपयोगकर्ता';

  @override
  String get noDisplayName => 'कोई प्रदर्शन नाम असाइन नहीं है';

  @override
  String get noUserAssigned => 'कोई उपयोगकर्ता असाइन नहीं है';

  @override
  String get selectUser => 'उपयोगकर्ता चुनें';

  @override
  String get removeAssignment => 'असाइनमेंट हटाएँ';

  @override
  String get identityTitle => 'पहचान और वर्तमान प्रबंधन स्थिति';

  @override
  String get labelAutopilotId => 'Autopilot ID';

  @override
  String get labelSerialReadOnly => 'सीरियल नंबर (केवल पढ़ने के लिए)';

  @override
  String get labelEnrollmentState => 'Enrollment स्थिति';

  @override
  String contextNotLoaded(Object error) {
    return 'Intune/Entra डेटा पूरी तरह लोड नहीं हुआ: $error';
  }

  @override
  String get noIntuneRecord =>
      'अभी तक कोई Intune रिकॉर्ड नहीं है, या लिंक किया गया रिकॉर्ड हटा दिया गया है। प्री-प्रोविज़निंग के दौरान यह सामान्य हो सकता है।';

  @override
  String get labelCurrentName => 'वर्तमान नाम';

  @override
  String get labelOs => 'ऑपरेटिंग सिस्टम';

  @override
  String get labelCompliance => 'अनुपालन';

  @override
  String get labelLastSync => 'अंतिम सिंक';

  @override
  String get labelIntuneUser => 'Intune उपयोगकर्ता';

  @override
  String get noEntraIdentity => 'अभी तक कोई Entra डिवाइस पहचान नहीं मिली।';

  @override
  String get labelDisplayName => 'प्रदर्शन नाम';

  @override
  String get labelDeviceId => 'डिवाइस ID';

  @override
  String get labelJoinType => 'जॉइन प्रकार';

  @override
  String get labelEnabled => 'सक्षम';

  @override
  String get pickerTitle => 'टेनेंट में उपयोगकर्ता खोजें';

  @override
  String get pickerLabel => 'नाम या UPN (उपसर्ग)';

  @override
  String get pickerLimit =>
      'अधिकतम 25 परिणाम। आवश्यकता हो तो खोज को सीमित करें।';

  @override
  String get pickerSearch => 'खोजें';

  @override
  String get scanCodeTitle => 'कोड स्कैन करें';

  @override
  String get scanNotice =>
      'कैमरा आपकी अनुमति के बाद ही शुरू होता है। QR कोड और बारकोड इसी डिवाइस पर डिकोड किए जाते हैं। कोई फ़ोटो अपलोड नहीं की जाती और कोई बदलाव अपने आप लागू नहीं होता।';

  @override
  String get startCamera => 'कैमरा शुरू करें';

  @override
  String get captureDecode => 'कैप्चर और डिकोड करें';

  @override
  String get stopCamera => 'कैमरा बंद करें';

  @override
  String get importImage => 'चित्र आयात करें';

  @override
  String get manualTitle => 'हार्डवेयर स्कैनर या मैन्युअल इनपुट';

  @override
  String get manualHint =>
      'USB और Bluetooth स्कैनर इस फ़ील्ड में टाइप करते हैं और आमतौर पर Enter के साथ समाप्त होते हैं।';

  @override
  String get codeContentLabel => 'कोड की सामग्री';

  @override
  String get codeContentHint => 'सीरियल नंबर, डिवाइस का नाम या QR टेक्स्ट';

  @override
  String get useText => 'टेक्स्ट उपयोग करें';

  @override
  String get cameraPreview => 'कैमरा पूर्वावलोकन';

  @override
  String get cameraOff => 'कैमरा बंद है';

  @override
  String get imageTypeLabel => 'कोड चित्र';

  @override
  String get statusUnauthorized =>
      'सत्र समाप्त हो गया। कृपया फिर से साइन इन करें।';

  @override
  String get statusForbidden =>
      'अनुमति उपलब्ध नहीं है। एडमिन सहमति, Intune भूमिका और लाइसेंस जाँचें।';

  @override
  String get statusNotFound => 'डिवाइस नहीं मिला। कोड और सक्रिय टेनेंट जाँचें।';

  @override
  String get statusConflict =>
      'किसी अन्य बदलाव से टकराव। डिवाइस को फिर से लोड करें।';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft अनुरोधों को सीमित कर रहा है। $seconds सेकंड बाद पुनः प्रयास करें।';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft अनुरोधों को सीमित कर रहा है। कुछ सेकंड बाद पुनः प्रयास करें।';

  @override
  String get statusRejected =>
      'Microsoft Graph ने अनुरोध अस्वीकार कर दिया। बदलावों को दोबारा आज़माने से पहले फिर से लोड करें।';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' अनुरोध ID: $requestId';
  }

  @override
  String get msgGuidInvalid => 'कृपया एक मान्य GUID दर्ज करें।';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 वर्ण: अक्षर, अंक, हाइफ़न; केवल अंक नहीं।';

  @override
  String get msgGroupTagTooLong => 'ग्रुप टैग: अधिकतम 128 वर्ण।';

  @override
  String get msgNoControlCharacters => 'कंट्रोल वर्ण की अनुमति नहीं है।';

  @override
  String get msgControlCharactersNotAllowed =>
      'कंट्रोल वर्ण की अनुमति नहीं है।';

  @override
  String get msgScanEmpty => 'कृपया कोड दर्ज करें या स्कैन करें।';

  @override
  String get msgScanTooLarge => 'कोड बहुत बड़ा है (अधिकतम 16 KB)।';

  @override
  String get msgPickerQueryTooShort => 'कृपया कम से कम दो वर्ण दर्ज करें।';

  @override
  String get msgSearchTooShort => 'खोजने के लिए कम से कम दो वर्ण दर्ज करें।';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'कोड खाली है या बहुत बड़ा है (अधिकतम 16 KB)।';

  @override
  String get msgMultiBlockUnsupported =>
      'मल्टी-ब्लॉक QR कोड समर्थित नहीं हैं। इसके बजाय सीरियल नंबर स्कैन करें।';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'डिवाइस कोड में अमान्य फ़ील्ड: $field।';
  }

  @override
  String get msgZtdIdInvalid => 'QR कोड में ZtdId मान्य GUID नहीं है।';

  @override
  String get msgTenantIdInvalid => 'QR कोड में TenantId मान्य GUID नहीं है।';

  @override
  String get msgCodeWithoutIdentifier =>
      'QR कोड में ZtdId, SerialNumber या DeviceName नहीं मिला।';

  @override
  String get msgTextCodeInvalid =>
      'टेक्स्ट कोड बहुत लंबा है या उसमें कंट्रोल वर्ण हैं।';

  @override
  String get msgUrlRejected =>
      'वेब पते डिवाइस कोड नहीं हैं और कभी नहीं खोले जाते।';

  @override
  String get msgJsonInvalid => 'QR कोड में मान्य JSON नहीं है।';

  @override
  String get msgJsonObjectRequired =>
      'डिवाइस कोड में JSON ऑब्जेक्ट होना आवश्यक है।';

  @override
  String get msgTenantMismatch =>
      'यह QR कोड किसी अन्य टेनेंट का है। कोई अनुरोध नहीं भेजा गया।';

  @override
  String get msgNameOnlyCode =>
      'कोड में केवल डिवाइस का नाम है। कृपया सीरियल नंबर या प्री-प्रोविज़निंग कोड स्कैन करें।';

  @override
  String get msgNoNameInCode =>
      'इस कोड में कोई डिवाइस नाम नहीं है। कृपया नाम वाला लेबल स्कैन करें।';

  @override
  String get msgGuidsRequired =>
      'टेनेंट ID और क्लाइंट ID मान्य GUID होने चाहिए।';

  @override
  String get msgInvalidCallback => 'अमान्य साइन-इन कॉलबैक पता।';

  @override
  String get msgBrowserNotOpened => 'सिस्टम ब्राउज़र नहीं खोला जा सका।';

  @override
  String get msgSignInExpired => 'साइन-इन की अवधि समाप्त हो गई है।';

  @override
  String get msgSignInUnmatched =>
      'साइन-इन प्रतिक्रिया का मिलान नहीं किया जा सका।';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft साइन-इन अस्वीकृत: $error। टेनेंट, अनुमतियाँ और Conditional Access जाँचें।';
  }

  @override
  String get msgNoAuthCode => 'Microsoft ने कोई ऑथराइज़ेशन कोड नहीं लौटाया।';

  @override
  String get msgSignInDiscarded => 'यह साइन-इन रद्द कर दिया गया।';

  @override
  String msgSignInCancelled(Object code) {
    return 'साइन-इन रद्द किया गया या ब्राउज़र त्रुटि ($code)।';
  }

  @override
  String get msgSignInNoNetwork => 'साइन-इन के लिए नेटवर्क कनेक्शन नहीं है।';

  @override
  String get msgSignInUnreachable => 'Microsoft साइन-इन उपलब्ध नहीं है।';

  @override
  String get msgSignInTimeout => 'Microsoft साइन-इन का समय समाप्त हो गया।';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'टोकन अनुरोध विफल रहा (HTTP $status)। फिर से साइन इन करें और एडमिन सहमति जाँचें।';
  }

  @override
  String get msgTokenInvalid => 'Microsoft से अमान्य टोकन प्रतिक्रिया।';

  @override
  String get msgTokenIncomplete => 'Microsoft से अधूरी टोकन प्रतिक्रिया।';

  @override
  String get msgSessionExpired =>
      'सत्र समाप्त हो गया है। कृपया फिर से साइन इन करें।';

  @override
  String get msgSessionEnded => 'ऐप सत्र पहले ही समाप्त हो चुका है।';

  @override
  String get msgRenewNoNetwork =>
      'साइन-इन को नवीनीकृत करने के लिए कनेक्शन नहीं है।';

  @override
  String get msgRenewUnreachable =>
      'साइन-इन सेवा उपलब्ध नहीं है। पुनः प्रयास करें।';

  @override
  String get msgRenewTimeout => 'सत्र के नवीनीकरण का समय समाप्त हो गया।';

  @override
  String get msgSignInResponseInvalid =>
      'साइन-इन प्रतिक्रिया अमान्य थी। पुनः प्रयास करें।';

  @override
  String get msgConfigLoadFailed =>
      'सहेजा गया कॉन्फ़िगरेशन लोड नहीं हो सका। ID फिर से दर्ज करें।';

  @override
  String get msgConfigSaveFailed => 'कॉन्फ़िगरेशन सहेजा नहीं जा सका।';

  @override
  String get msgConfigDeleteFailed =>
      'सहेजा गया कॉन्फ़िगरेशन हटाया नहीं जा सका।';

  @override
  String get msgUntrustedEndpoint =>
      'अविश्वसनीय Graph कंटिन्युएशन पता अवरुद्ध किया गया।';

  @override
  String get msgInvalidDeviceId =>
      'अमान्य डिवाइस ID। कोई अनुरोध नहीं भेजा गया।';

  @override
  String get msgGraphNoNetwork =>
      'नेटवर्क कनेक्शन नहीं है। बदलावों की पुष्टि नहीं हुई है; दोबारा प्रयास करने से पहले फिर से लोड करें।';

  @override
  String get msgGraphUnreachable =>
      'Graph उपलब्ध नहीं है। दोबारा सहेजने से पहले फिर से लोड करें।';

  @override
  String get msgGraphTimeout =>
      'समय समाप्त। सर्वर ने बदलाव पहले ही लागू कर दिए हों, ऐसा हो सकता है। कृपया फिर से लोड करें।';

  @override
  String get msgGraphUnreadable => 'Graph प्रतिक्रिया पढ़ी नहीं जा सकी।';

  @override
  String get msgGraphUnexpectedFormat =>
      'Microsoft Graph से अप्रत्याशित डेटा प्रारूप।';

  @override
  String get msgDemoDeviceNotFound => 'डेमो डिवाइस नहीं मिला।';

  @override
  String get msgConfigChanged =>
      'इस बीच कॉन्फ़िगरेशन बदल दिया गया है। कृपया फिर से लोड करें और अपने ड्राफ़्ट की दोबारा समीक्षा करें।';

  @override
  String get msgAssignmentChanged =>
      'इस बीच उपयोगकर्ता असाइनमेंट बदल दिया गया है। कृपया फिर से लोड करें।';

  @override
  String get msgNoUsersFound => 'कोई उपयोगकर्ता नहीं मिला।';

  @override
  String get msgImageFormat => 'कृपया PNG या JPEG चित्र का उपयोग करें।';

  @override
  String get msgImageTooLarge =>
      'अमान्य या बहुत बड़ा चित्र (अधिकतम 25 मेगापिक्सेल)।';

  @override
  String get msgImageCorrupt => 'चित्र फ़ाइल दूषित है या समर्थित नहीं है।';

  @override
  String get msgImageUnreadable => 'चित्र पढ़ा नहीं जा सका।';

  @override
  String get msgNoCodeFound =>
      'कोई पढ़ने योग्य QR कोड या बारकोड नहीं मिला। पास जाएँ, चमक से बचें और पुनः प्रयास करें।';

  @override
  String get msgCameraNotFound =>
      'कोई कैमरा नहीं मिला। इसके बजाय चित्र आयात का उपयोग करें।';

  @override
  String msgCameraUnavailable(Object code) {
    return 'कैमरा उपलब्ध नहीं है ($code)।';
  }

  @override
  String get msgImageFileTooLarge => 'चित्र बहुत बड़ा है। अधिकतम 20 MB।';

  @override
  String get msgImageFileUnopenable => 'चित्र फ़ाइल खोली नहीं जा सकी।';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'चित्र चयन उपलब्ध नहीं है ($code)।';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'कैप्चर विफल रहा ($code)।';
  }

  @override
  String get msgCaptureProcessFailed =>
      'अस्थायी कैप्चर संसाधित नहीं किया जा सका।';

  @override
  String get msgCaptureDeleteFailed =>
      'अस्थायी कैप्चर हटाया नहीं जा सका। ऐप कैश जाँचें।';

  @override
  String get msgFieldRequired => 'यह फ़ील्ड आवश्यक है।';

  @override
  String get msgInvalidCredentials => 'अमान्य उपयोगकर्ता नाम या पासवर्ड।';

  @override
  String get msgMfaRequired =>
      'इस खाते के लिए मल्टी-फ़ैक्टर ऑथेंटिकेशन आवश्यक है। इसके बजाय \"उपयोगकर्ता साइन-इन (ब्राउज़र)\" का उपयोग करें।';

  @override
  String get msgConditionalAccessBlocked =>
      'Conditional Access नीति ने साइन-इन को अवरुद्ध कर दिया। \"उपयोगकर्ता साइन-इन (ब्राउज़र)\" का उपयोग करें या अपने एडमिनिस्ट्रेटर से पूछें।';

  @override
  String get msgConsentRequired =>
      'ऐप अनुमतियों के लिए सहमति उपलब्ध नहीं है। अपने एडमिनिस्ट्रेटर से एडमिन सहमति देने के लिए कहें।';

  @override
  String get msgClientSecretInvalid =>
      'क्लाइंट सीक्रेट अमान्य है। सीक्रेट का मान दर्ज करें, सीक्रेट ID नहीं।';

  @override
  String get msgClientSecretExpired =>
      'क्लाइंट सीक्रेट की अवधि समाप्त हो गई है। ऐप पंजीकरण में नया सीक्रेट बनाएँ।';

  @override
  String get msgAppNotFound =>
      'साइन-इन ऐप इस टेनेंट में उपलब्ध नहीं है। अपने एडमिनिस्ट्रेटर से इसकी अनुमति देने के लिए कहें, या अपने ऐप पंजीकरण के साथ ब्राउज़र साइन-इन का उपयोग करें।';

  @override
  String get msgTenantNotFound =>
      'टेनेंट नहीं मिला। टेनेंट ID या उपयोगकर्ता नाम का डोमेन जाँचें।';

  @override
  String get msgUsernameInvalid =>
      'उपयोगकर्ता नाम को name@company.com के रूप में दर्ज करें ताकि टेनेंट खोजा जा सके।';

  @override
  String get msgPublicClientFlowDisabled =>
      'उपयोगकर्ता नाम और पासवर्ड का उपयोग करने के लिए ऐप पंजीकरण में \"Allow public client flows\" सक्षम करें।';

  @override
  String get msgCredentialStoreFailed =>
      'इस डिवाइस पर क्रेडेंशियल सुरक्षित रूप से सहेजे या पढ़े नहीं जा सके।';

  @override
  String get settingsTitle => 'सेटिंग';

  @override
  String get settingsTooltip => 'सेटिंग';

  @override
  String get authSectionTitle => 'ऑथेंटिकेशन विधि';

  @override
  String get authInteractiveTitle => 'उपयोगकर्ता साइन-इन (ब्राउज़र)';

  @override
  String get authInteractiveBody =>
      'सिस्टम ब्राउज़र में अपने Microsoft कार्य खाते से साइन इन करें। MFA और Conditional Access का समर्थन करता है। अनुशंसित।';

  @override
  String get authPasswordTitle => 'उपयोगकर्ता नाम और पासवर्ड';

  @override
  String get authPasswordBody =>
      'ऐप में सीधे उपयोगकर्ता नाम और पासवर्ड से साइन इन करें। टेनेंट ID या ऐप ID की आवश्यकता नहीं है: टेनेंट आपके उपयोगकर्ता नाम से खोजा जाता है।';

  @override
  String get authPasswordWarning =>
      'Microsoft इस विधि को हतोत्साहित करता है। यदि खाते के लिए MFA आवश्यक है, तो ऐप अपने आप कोड साइन-इन के साथ आगे बढ़ता है। Conditional Access नीतियाँ या आपका संगठन फिर भी इसे अवरुद्ध कर सकते हैं, और Microsoft Graph Command Line Tools ऐप की अनुमति होना आवश्यक है। जब भी संभव हो, ब्राउज़र साइन-इन का उपयोग करें।';

  @override
  String get authDeviceCodeTitle => 'कोड के साथ उपयोगकर्ता साइन-इन (MFA)';

  @override
  String get authDeviceCodeBody =>
      'किसी भी डिवाइस पर अपने Microsoft कार्य खाते से साइन इन करें, मल्टी-फ़ैक्टर ऑथेंटिकेशन (MFA) सहित। टेनेंट ID या ऐप ID की आवश्यकता नहीं है: टेनेंट आपके उपयोगकर्ता नाम से खोजा जाता है।';

  @override
  String get authDeviceCodeShort => 'कोड से साइन-इन (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'अपना उपयोगकर्ता नाम दर्ज करें। आपको एक छोटा कोड मिलता है और आप Microsoft के पेज पर साइन इन करते हैं, मल्टी-फ़ैक्टर ऑथेंटिकेशन सहित। आपका पासवर्ड इस ऐप में कभी दर्ज नहीं किया जाता।';

  @override
  String get clientSecretNoteDeviceCode =>
      'सार्वजनिक Microsoft Graph Command Line Tools क्लाइंट का उपयोग करता है। MFA समर्थित है। कुछ संगठन Conditional Access से इस साइन-इन विधि को अवरुद्ध करते हैं।';

  @override
  String get signInDeviceCode => 'कोड से साइन इन करें';

  @override
  String get deviceCodeDialogTitle => 'कोड से साइन इन करें';

  @override
  String deviceCodeInstruction(Object url) {
    return 'किसी भी डिवाइस पर $url खोलें और यह कोड दर्ज करें। फिर साइन इन करें और पूछे जाने पर मल्टी-फ़ैक्टर ऑथेंटिकेशन की पुष्टि करें।';
  }

  @override
  String get deviceCodeMfaNote =>
      'इस खाते के लिए मल्टी-फ़ैक्टर ऑथेंटिकेशन आवश्यक है, इसलिए साइन-इन कोड के साथ जारी रहता है।';

  @override
  String get deviceCodeOpen => 'साइन-इन पेज खोलें';

  @override
  String get deviceCodeCopy => 'कोड कॉपी करें';

  @override
  String get deviceCodeCopied => 'कोड कॉपी किया गया।';

  @override
  String get deviceCodeWaiting => 'आपके साइन-इन पूरा करने की प्रतीक्षा है …';

  @override
  String get deviceCodeCodeLabel => 'साइन-इन कोड';

  @override
  String get msgDeviceCodeExpired =>
      'साइन-इन पूरा होने से पहले कोड की अवधि समाप्त हो गई। पुनः प्रयास करें।';

  @override
  String get msgDeviceCodeDeclined => 'साइन-इन अस्वीकार कर दिया गया।';

  @override
  String get authEnterpriseTitle => 'एंटरप्राइज़ ऐप (क्लाइंट सीक्रेट)';

  @override
  String get authEnterpriseBody =>
      'ऐप पंजीकरण और क्लाइंट सीक्रेट के साथ स्वयं ऐप के रूप में कनेक्ट करें। साइन इन किए गए उपयोगकर्ता के बिना एप्लिकेशन अनुमतियों का उपयोग करता है।';

  @override
  String get authEnterpriseWarning =>
      'क्लाइंट सीक्रेट ऐप-व्यापी एक्सेस देता है। न्यूनतम विशेषाधिकार वाले समर्पित ऐप पंजीकरण का उपयोग करें, सीक्रेट को नियमित रूप से बदलें और एप्लिकेशन अनुमतियों के लिए एडमिन सहमति दें।';

  @override
  String get credentialsSectionTitle => 'क्रेडेंशियल';

  @override
  String get saveCredentialsTitle => 'इस डिवाइस पर क्रेडेंशियल सहेजें';

  @override
  String get saveCredentialsBody =>
      'उपयोगकर्ता नाम, पासवर्ड या क्लाइंट सीक्रेट को सिस्टम कीचेन या कीस्टोर में एन्क्रिप्टेड रूप में सहेजता है ताकि आपको उन्हें दोबारा टाइप न करना पड़े। डिफ़ॉल्ट रूप से बंद।';

  @override
  String get savedCredentialsPresent =>
      'क्रेडेंशियल इस डिवाइस पर सहेजे गए हैं।';

  @override
  String get savedCredentialsNone => 'कोई क्रेडेंशियल सहेजा नहीं गया है।';

  @override
  String get deleteCredentials => 'सहेजे गए क्रेडेंशियल हटाएँ';

  @override
  String get credentialsDeleted => 'सहेजे गए क्रेडेंशियल हटा दिए गए।';

  @override
  String get languageSectionTitle => 'भाषा';

  @override
  String authMethodLabel(Object method) {
    return 'ऑथेंटिकेशन: $method';
  }

  @override
  String get changeAuth => 'बदलें';

  @override
  String get authInteractiveShort => 'उपयोगकर्ता साइन-इन';

  @override
  String get authPasswordShort => 'उपयोगकर्ता नाम और पासवर्ड';

  @override
  String get authEnterpriseShort => 'एंटरप्राइज़ ऐप';

  @override
  String get usernameLabel => 'उपयोगकर्ता नाम (UPN)';

  @override
  String get passwordLabel => 'पासवर्ड';

  @override
  String get clientSecretLabel => 'क्लाइंट सीक्रेट मान';

  @override
  String get showSecret => 'दिखाएँ';

  @override
  String get hideSecret => 'छिपाएँ';

  @override
  String get loginIntroPassword =>
      'अपने Microsoft कार्य खाते से साइन इन करें। टेनेंट आपके उपयोगकर्ता नाम से खोजा जाता है। पासवर्ड सीधे Microsoft को भेजा जाता है और केवल तभी सहेजा जाता है जब आप सेटिंग में सहेजना चालू करते हैं।';

  @override
  String get loginIntroEnterprise =>
      'अपने एंटरप्राइज़ ऐप पंजीकरण से कनेक्ट करें। क्लाइंट सीक्रेट सीधे Microsoft को भेजा जाता है और केवल तभी सहेजा जाता है जब आप सेटिंग में सहेजना चालू करते हैं।';

  @override
  String get clientSecretNotePassword =>
      'Microsoft के सार्वजनिक Microsoft Graph Command Line Tools क्लाइंट का उपयोग करता है, किसी ऐप पंजीकरण की आवश्यकता नहीं। MFA नहीं। ऐप को केवल delegated अनुमतियाँ मिलती हैं।';

  @override
  String get clientSecretNoteEnterprise =>
      'एप्लिकेशन अनुमतियों और एडमिन सहमति वाला ऐप पंजीकरण आवश्यक है। ऐप साइन इन किए गए उपयोगकर्ता के बिना कार्य करता है।';

  @override
  String get signInEnterprise => 'एंटरप्राइज़ ऐप से कनेक्ट करें';

  @override
  String enterpriseUser(Object clientId) {
    return 'एंटरप्राइज़ ऐप $clientId';
  }

  @override
  String get rememberNote =>
      'सफल साइन-इन के बाद क्रेडेंशियल सुरक्षित रूप से सहेजे जाते हैं (सेटिंग देखें)।';

  @override
  String get msgBiometricUnsupported =>
      'इस डिवाइस में कोई फ़िंगरप्रिंट, चेहरा या स्क्रीन लॉक नहीं है जिसका ऐप उपयोग कर सके।';

  @override
  String get msgBiometricNotEnrolled =>
      'इस डिवाइस पर कोई फ़िंगरप्रिंट, चेहरा या स्क्रीन लॉक सेट नहीं है। पहले डिवाइस सेटिंग में इसे सेट करें।';

  @override
  String get msgBiometricFailed =>
      'पहचान सत्यापित नहीं की जा सकी। कृपया पुनः प्रयास करें।';

  @override
  String get msgBiometricLockedOut =>
      'बहुत अधिक असफल प्रयास। थोड़ी प्रतीक्षा करें या डिवाइस को उसके PIN से अनलॉक करें, फिर पुनः प्रयास करें।';

  @override
  String get appProtectionSectionTitle => 'ऐप सुरक्षा';

  @override
  String get appLockTitle => 'बायोमेट्रिक्स से अनलॉक करें';

  @override
  String get appLockBody =>
      'ऐप खोलने के लिए फ़िंगरप्रिंट, चेहरा या डिवाइस PIN आवश्यक है। ऐप अनलॉक करने तक सहेजे गए क्रेडेंशियल लॉक रहते हैं।';

  @override
  String get appLockEnableReason =>
      'ऐप लॉक चालू करने के लिए अपनी पहचान की पुष्टि करें';

  @override
  String get appLockDisableReason =>
      'ऐप लॉक बंद करने के लिए अपनी पहचान की पुष्टि करें';

  @override
  String get appLockEnabledNote => 'ऐप लॉक चालू है।';

  @override
  String get appLockDisabledNote => 'ऐप लॉक बंद है।';

  @override
  String get appLockTimeoutTitle => 'ऐप लॉक करें';

  @override
  String get lockTimeoutImmediately => 'ऐप छोड़ते ही तुरंत';

  @override
  String get lockTimeoutOneMinute => '1 मिनट बाद';

  @override
  String get lockTimeoutFiveMinutes => '5 मिनट बाद';

  @override
  String get lockTimeoutFifteenMinutes => '15 मिनट बाद';

  @override
  String get saveCredentialsLockHint =>
      'सुझाव: \"ऐप सुरक्षा\" में ऐप लॉक चालू करें ताकि सहेजे गए क्रेडेंशियल का उपयोग केवल ऐप अनलॉक करने के बाद ही हो सके।';

  @override
  String get lockTitle => 'ऐप लॉक है';

  @override
  String get lockBody =>
      'ऐप और अपने सहेजे गए क्रेडेंशियल खोलने के लिए अपनी पहचान सत्यापित करें।';

  @override
  String get lockUnlockButton => 'अनलॉक करें';

  @override
  String get lockUnlockReason => 'Autopilot Companion ऐप अनलॉक करें';

  @override
  String get lockResetLink => 'अनलॉक नहीं हो रहा? ऐप रीसेट करें';

  @override
  String get lockResetTitle => 'ऐप रीसेट करें?';

  @override
  String get lockResetBody =>
      'इससे सहेजे गए क्रेडेंशियल और सहेजे गए टेनेंट व ऐप ID हट जाएँगे और ऐप लॉक बंद हो जाएगा। भाषा और साइन-इन विधि बनी रहती हैं।';

  @override
  String get lockResetConfirm => 'डेटा हटाएँ और रीसेट करें';

  @override
  String get loginAppTitle => 'Microsoft Intune Autopilot के लिए Companion ऐप';

  @override
  String get loginAppSubtitle =>
      'QR कोड या बारकोड से Windows Autopilot डिवाइस खोजें और उन्हें प्री-प्रोविज़निंग (व्हाइट ग्लव) के लिए तैयार करें: डिवाइस का नाम, ग्रुप टैग और असाइन किया गया उपयोगकर्ता।';

  @override
  String get loginRefsTitle => 'आधार';

  @override
  String get loginRefsIntro =>
      'Microsoft के Xamarin नमूना ऐप का उत्तराधिकारी, जिसे Power Apps संस्करण के विचारों से विस्तारित किया गया है।';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (Microsoft नमूना ऐप, संग्रहीत)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Carecon का स्वतंत्र ऐप। Microsoft से संबद्ध नहीं है, और न ही उसके द्वारा समर्थित या प्रायोजित है। Microsoft, Intune, Windows और Entra, Microsoft समूह की कंपनियों के ट्रेडमार्क हैं।';

  @override
  String get openInBrowser => 'ब्राउज़र में खोलें';

  @override
  String get navApps => 'ऐप्स';

  @override
  String get appsTitle => 'Intune ऐप खोज';

  @override
  String get appsIntro =>
      'Intune Management Extension लॉग से ऐप ID या ऐप नाम का कोई हिस्सा दर्ज करें। इससे पता चलता है कि कोई ID किस ऐप की है, उदाहरण के लिए जब Enrollment Status Page (ESP) विफल हो जाए।';

  @override
  String get appsSearchHint => 'ऐप ID या ऐप का नाम';

  @override
  String get appsSearchAction => 'ऐप्स खोजें';

  @override
  String get appsPaste => 'क्लिपबोर्ड से चिपकाएँ';

  @override
  String appsResultCount(Object count) {
    return 'परिणाम: $count';
  }

  @override
  String get appsEmptyTitle => 'कोई ऐप नहीं मिला';

  @override
  String get appsEmptyBody =>
      'ID या नाम जाँचें। खाते को Intune ऐप्स पढ़ने की अनुमति होनी चाहिए।';

  @override
  String get appsIdLabel => 'ऐप ID';

  @override
  String get appsCopyId => 'ऐप ID कॉपी करें';

  @override
  String get appsIdCopied => 'ऐप ID कॉपी की गई।';

  @override
  String get appsAssigned => 'असाइन किया गया';

  @override
  String get appsNotAssigned => 'असाइन नहीं किया गया';

  @override
  String appsPublisher(Object publisher) {
    return 'प्रकाशक: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'बनाया गया: $date';
  }

  @override
  String appsModified(Object date) {
    return 'बदला गया: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'ऐप ID (GUID) या ऐप नाम के कम से कम दो वर्ण दर्ज करें।';

  @override
  String get msgIntuneAppNotFound => 'इस ID वाला कोई Intune ऐप नहीं मिला।';

  @override
  String get msgInvalidAppId => 'अमान्य ऐप ID। कोई अनुरोध नहीं भेजा गया।';

  @override
  String get groupTagsLoading => 'Intune से ग्रुप टैग लोड हो रहे हैं …';

  @override
  String get groupTagsReload => 'ग्रुप टैग फिर से लोड करें';

  @override
  String get groupTagHelper =>
      'केवल वे ग्रुप टैग चुने जा सकते हैं जो Intune में पहले से उपयोग में हैं। नए टैग के लिए आपकी पुष्टि आवश्यक है।';

  @override
  String get groupTagAddNew => 'नया ग्रुप टैग जोड़ें …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (नया)';
  }

  @override
  String get groupTagNewTitle => 'नया ग्रुप टैग';

  @override
  String get groupTagNewLabel => 'नए ग्रुप टैग का नाम';

  @override
  String get groupTagNewContinue => 'जारी रखें';

  @override
  String get groupTagConfirmTitle => 'नया ग्रुप टैग बनाएँ?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” का उपयोग अभी इस टेनेंट के किसी Autopilot डिवाइस द्वारा नहीं किया जाता। बदलाव सहेजने पर यह बनाया जाता है। वर्तनी जाँचें, क्योंकि डायनामिक ग्रुप और Autopilot असाइनमेंट टैग पर निर्भर करते हैं।';
  }

  @override
  String get groupTagConfirmAction => 'टैग बनाएँ';

  @override
  String get navEnroll => 'एनरोल';

  @override
  String get enrollTitle => 'नए डिवाइस एनरोल करें';

  @override
  String get enrollIntro =>
      'बिल्कुल नए डिवाइस को उसके हार्डवेयर हैश के साथ Windows Autopilot में रजिस्टर करें, जैसे Get-WindowsAutopilotInfo -Online से, और सब कुछ तैयार होने तक प्रतीक्षा करें।';

  @override
  String get enrollGuideTitle => 'चरण दर चरण';

  @override
  String get enrollStep1Title => 'नए डिवाइस पर कमांड विंडो खोलें';

  @override
  String get enrollStep1Body =>
      'Windows सेटअप (OOBE) के दौरान Shift+F10 दबाएँ, फिर powershell टाइप करें और Enter दबाएँ। पहले से चल रहे डिवाइस पर Windows PowerShell को प्रशासक के रूप में खोलें।';

  @override
  String get enrollStep2Title => 'स्क्रिप्ट इंस्टॉल करें';

  @override
  String get enrollStep2Body =>
      'यह कमांड चलाएँ। यह Get-WindowsAutopilotInfo का कम्युनिटी संस्करण इंस्टॉल करता है, जो हार्डवेयर हैश को QR कोड के रूप में दिखा सकता है।';

  @override
  String get enrollStep3Title => 'हार्डवेयर हैश बनाएँ';

  @override
  String get enrollStep3Body =>
      'स्क्रिप्ट को -QRCode के साथ चलाएँ। यह हार्डवेयर हैश पढ़ती है और नए डिवाइस की स्क्रीन पर QR कोड की एक श्रृंखला के रूप में दिखाती है। ग्रुप टैग, प्राथमिक उपयोगकर्ता, डिवाइस का नाम और ग्रुप वैकल्पिक पैरामीटर हैं; आप इन्हें ऐप में भी चुन सकते हैं।';

  @override
  String get enrollStep4Title => 'हार्डवेयर हैश स्कैन करें';

  @override
  String get enrollStep4Body =>
      '“हार्डवेयर हैश स्कैन करें” पर टैप करें और कैमरे को QR कोड की ओर रखें। क्रम मायने नहीं रखता। आप Get-WindowsAutopilotInfo की CSV फ़ाइल इंपोर्ट कर सकते हैं या उसका टेक्स्ट पेस्ट कर सकते हैं।';

  @override
  String get enrollStep5Title =>
      'ग्रुप टैग, प्राथमिक उपयोगकर्ता और ग्रुप असाइन करें';

  @override
  String get enrollStep5Body =>
      'जाँचें कि QR कोड से क्या मिला है, और नए डिवाइस के लिए ग्रुप टैग, प्राथमिक उपयोगकर्ता और ग्रुप चुनें। फिर डिवाइस को कतार में जोड़ें। हर अगले डिवाइस के लिए चरण 3 से 5 दोहराएँ।';

  @override
  String get enrollStep6Title =>
      'कतार शुरू करें और पूरी होने तक प्रतीक्षा करें';

  @override
  String get enrollStep6Body =>
      'कतार शुरू करें। ऐप सभी डिवाइस एक साथ इंपोर्ट करता है, उनके रजिस्टर होने तक प्रतीक्षा करता है और आपके चुने हुए विकल्प लागू करता है। कतार हर डिवाइस की स्थिति दिखाती है। आप प्रतीक्षा छोड़ सकते हैं या पेज से बाहर जा सकते हैं; ऐप खुला रहने तक एनरोलमेंट जारी रहते हैं। इसमें आमतौर पर कुछ मिनट लगते हैं।';

  @override
  String get enrollStep7Title => 'रीस्टार्ट करें और Autopilot जारी रखें';

  @override
  String get enrollStep7Body =>
      'जब कतार बताए कि कोई डिवाइस तैयार है, तो उस डिवाइस को रीस्टार्ट करें और Autopilot डिप्लॉयमेंट जारी रखें।';

  @override
  String get enrollCopy => 'कॉपी करें';

  @override
  String get enrollCopied => 'क्लिपबोर्ड पर कॉपी किया गया।';

  @override
  String get enrollScanButton => 'हार्डवेयर हैश स्कैन करें';

  @override
  String get enrollDemoSample => 'नमूना हार्डवेयर हैश उपयोग करें (डेमो)';

  @override
  String get hashScanTitle => 'हार्डवेयर हैश स्कैन करें';

  @override
  String get hashScanNotice =>
      'कैमरे को नए डिवाइस के QR कोड की ओर रखें। हर कोड हार्डवेयर हैश का एक हिस्सा है। क्रम मायने नहीं रखता और दोहराए गए कोड अनदेखे किए जाते हैं।';

  @override
  String hashProgress(Object received, Object total) {
    return 'भाग $received / $total';
  }

  @override
  String get hashWaitingFirst => 'पहले कोड की प्रतीक्षा है …';

  @override
  String get hashImportCsv => 'CSV फ़ाइल इंपोर्ट करें';

  @override
  String get hashCsvTypeLabel => 'CSV या टेक्स्ट फ़ाइल';

  @override
  String get hashManualHint =>
      'या Get-WindowsAutopilotInfo का CSV टेक्स्ट, या किसी कोड का टेक्स्ट पेस्ट करें।';

  @override
  String get hashManualLabel => 'हार्डवेयर हैश डेटा';

  @override
  String get enrollNewDeviceTitle => 'नया डिवाइस';

  @override
  String get enrollSerialLabel => 'सीरियल नंबर';

  @override
  String enrollHashLength(Object length) {
    return 'हार्डवेयर हैश: $length वर्ण';
  }

  @override
  String get enrollSettingsIntro =>
      'चुनें कि डिवाइस को क्या मिलेगा। यह सब वैकल्पिक है। QR कोड के मान पहले से भरे हुए हैं।';

  @override
  String enrollPlannedName(Object name) {
    return 'नियोजित डिवाइस नाम: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'QR कोड का ग्रुप टैग “$tag” इस टेनेंट में अभी उपयोग में नहीं है।';
  }

  @override
  String get enrollTagFromCodeAction => 'नया ग्रुप टैग देखें';

  @override
  String enrollPrefillMissing(Object items) {
    return 'इस टेनेंट में नहीं मिला, कृपया फिर से चुनें: $items';
  }

  @override
  String get enrollUserTitle => 'प्राथमिक उपयोगकर्ता';

  @override
  String get enrollUserNone => 'कोई प्राथमिक उपयोगकर्ता नहीं';

  @override
  String get enrollGroupsTitle => 'ग्रुप';

  @override
  String get enrollGroupsHelp =>
      'डिवाइस के रजिस्टर होने के बाद उसे इन सुरक्षा ग्रुप में जोड़ा जाता है। डायनामिक सदस्यता वाले ग्रुप नहीं दिखाए जाते।';

  @override
  String get enrollNoGroups => 'कोई ग्रुप नहीं चुना गया';

  @override
  String get enrollAddGroup => 'ग्रुप जोड़ें';

  @override
  String get enrollRemoveGroup => 'ग्रुप हटाएँ';

  @override
  String get groupPickerTitle => 'टेनेंट में ग्रुप खोजें';

  @override
  String get groupPickerLabel => 'ग्रुप का नाम (शुरुआती अक्षर)';

  @override
  String get groupPickerLimit =>
      'अधिकतम 25 परिणाम। ज़रूरत हो तो खोज को सीमित करें।';

  @override
  String get enrollStart => 'कतार में जोड़ें';

  @override
  String get enrollConfirmTitle => 'एनरोलमेंट शुरू करें?';

  @override
  String get enrollConfirmAction => 'शुरू करें';

  @override
  String get enrollStepCheck => 'जाँचें कि डिवाइस पहले से रजिस्टर नहीं है';

  @override
  String get enrollStepImport => 'हार्डवेयर हैश इंपोर्ट करें';

  @override
  String get enrollStepRegister => 'Autopilot रजिस्ट्रेशन की प्रतीक्षा';

  @override
  String get enrollStepGroupTag => 'ग्रुप टैग और नियोजित नाम सेट करें';

  @override
  String get enrollStepUser => 'प्राथमिक उपयोगकर्ता असाइन करें';

  @override
  String get enrollStepGroups => 'डिवाइस को ग्रुप में जोड़ें';

  @override
  String get enrollStepProfile => 'डिप्लॉयमेंट प्रोफ़ाइल की प्रतीक्षा';

  @override
  String get enrollStatusWaiting => 'प्रतीक्षारत';

  @override
  String get enrollStatusRunning => 'जारी';

  @override
  String get enrollStatusDone => 'पूर्ण';

  @override
  String get enrollStatusFailed => 'विफल';

  @override
  String get enrollStatusSkipped => 'छोड़ा गया';

  @override
  String get enrollSkipWait => 'और प्रतीक्षा न करें';

  @override
  String get enrollIncompleteTitle => 'एनरोलमेंट समस्याओं के साथ समाप्त हुआ';

  @override
  String get enrollIncompleteBody =>
      'जिन डिवाइस पर ध्यान देना है उन्हें खोलें और विफल चिह्नित चरणों की जाँच करें। डिवाइस फिर भी रजिस्टर हो सकता है; बाकी काम आप उसके डिवाइस पेज पर पूरा कर सकते हैं।';

  @override
  String get enrollOpenDevice => 'डिवाइस पेज खोलें';

  @override
  String get enrollWaitAgain => 'प्रोफ़ाइल की फिर प्रतीक्षा करें';

  @override
  String get msgHashFormatInvalid =>
      'यह Get-WindowsAutopilotInfo का हार्डवेयर हैश डेटा नहीं है।';

  @override
  String get msgHashSerialInvalid =>
      'हार्डवेयर हैश डेटा में सीरियल नंबर गायब या अमान्य है।';

  @override
  String get msgHashDataInvalid =>
      'हार्डवेयर हैश अधूरा है या मान्य Base64 डेटा नहीं है।';

  @override
  String get msgHashPartInvalid =>
      'यह QR कोड हार्डवेयर हैश का मान्य हिस्सा नहीं है।';

  @override
  String get msgHashPartsMismatch =>
      'स्कैन किए गए हिस्से आपस में मेल नहीं खाते। श्रृंखला को शुरू से फिर स्कैन करें।';

  @override
  String get msgNoGroupsFound => 'कोई ग्रुप नहीं मिला।';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'सीरियल नंबर $serial वाला डिवाइस Autopilot में पहले से रजिस्टर है।';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft ने हार्डवेयर हैश अस्वीकार कर दिया: $error (कोड $code)।';
  }

  @override
  String get msgEnrollTimeout =>
      'इसमें बहुत समय लग गया। इंपोर्ट बैकग्राउंड में अब भी पूरा हो सकता है; डिवाइस सूची बाद में देखें।';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'डिवाइस को ग्रुप “$group” में नहीं जोड़ा जा सका। डायनामिक ग्रुप में सीधे सदस्य नहीं जोड़े जा सकते।';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Entra डिवाइस ऑब्जेक्ट अभी मौजूद नहीं है, इसलिए कोई ग्रुप असाइन नहीं किया जा सका। ग्रुप बाद में जोड़ें।';

  @override
  String get groupAccessTitle => 'नए डिवाइस को ग्रुप में जोड़ें';

  @override
  String get groupAccessBody =>
      'ब्राउज़र साइन-इन में Group.Read.All और GroupMember.ReadWrite.All अनुमतियाँ भी माँगी जाती हैं। इनके लिए एडमिन सहमति ज़रूरी है; इसके बिना साइन-इन अवरुद्ध हो जाता है। अन्य साइन-इन विधियाँ ऐप पंजीकरण की अनुमतियों का उपयोग करती हैं।';

  @override
  String get navRecent => 'हाल के';

  @override
  String get enrollQueueTitle => 'एनरोलमेंट कतार';

  @override
  String get enrollQueueIntro =>
      'कई डिवाइस स्कैन करके उन्हें कतार में जोड़ें, फिर सबको एक साथ शुरू करें। डिवाइस समानांतर रूप से एनरोल होते हैं और आप यहाँ हर डिवाइस की स्थिति देखते हैं।';

  @override
  String get enrollQueueEmpty =>
      'कतार खाली है। कोई डिवाइस स्कैन करें और उसे कतार में जोड़ें।';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial को कतार में जोड़ा गया।';
  }

  @override
  String get enrollQueueOpen => 'कतार खोलें';

  @override
  String get enrollQueueStartAll => 'सब शुरू करें';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'शुरू किए जाने वाले डिवाइस: $count।\n\nहार्डवेयर हैश इस टेनेंट के Windows Autopilot में इंपोर्ट किए जाते हैं और डिवाइस समानांतर रूप से एनरोल होते हैं (एक समय में अधिकतम $parallel)। एनरोलमेंट पूरे होने तक ऐप खुला रहना चाहिए।';
  }

  @override
  String get enrollWaitProfileTitle =>
      'डिप्लॉयमेंट प्रोफ़ाइल की प्रतीक्षा करें';

  @override
  String get enrollWaitProfileHelp =>
      'बंद होने पर, डिवाइस के रजिस्टर होते ही और आपके विकल्प लागू होते ही वह पूरा मान लिया जाता है, डिप्लॉयमेंट प्रोफ़ाइल की प्रतीक्षा किए बिना। यह बाद में शुरू होने वाले एनरोलमेंट पर लागू होता है।';

  @override
  String get enrollSkipWaitAll => 'और प्रतीक्षा न करें (सभी डिवाइस)';

  @override
  String get enrollQueueRemove => 'कतार से हटाएँ';

  @override
  String get enrollQueueRemoveTitle => 'इस डिवाइस को कतार से हटाएँ?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial को कतार से हटा दिया जाएगा। चल रहा एनरोलमेंट रोक दिया जाएगा। जो डिवाइस पहले ही इंपोर्ट हो चुका है, वह Autopilot में रजिस्टर रहता है।';
  }

  @override
  String get enrollQueueRemoveAction => 'हटाएँ';

  @override
  String get enrollQueueClear => 'सब हटाएँ';

  @override
  String get enrollQueueClearTitle => 'सभी डिवाइस कतार से हटाएँ?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'कतार में डिवाइस: $count। चल रहे एनरोलमेंट रोक दिए जाएँगे। जो डिवाइस पहले ही इंपोर्ट हो चुके हैं, वे Autopilot में रजिस्टर रहते हैं।';
  }

  @override
  String get enrollQueueReadyTitle => 'सभी डिवाइस तैयार हैं';

  @override
  String get enrollQueueReadyBody =>
      'अब नए डिवाइस रीस्टार्ट करें (PowerShell में: Restart-Computer, कमांड विंडो में: shutdown /r /t 0) और Autopilot डिप्लॉयमेंट जारी रखें।';

  @override
  String get enrollBackgroundNote =>
      'आप इस पेज से बाहर जा सकते हैं। ऐप खुला रहने तक एनरोलमेंट जारी रहते हैं।';

  @override
  String get enrollStateQueued => 'कतार में';

  @override
  String get enrollStateRunning => 'जारी है';

  @override
  String get enrollStateReady => 'तैयार';

  @override
  String get enrollStateRegistered => 'रजिस्टर हो गया';

  @override
  String get enrollStateAttention => 'ध्यान चाहिए';

  @override
  String get enrollStateFailed => 'विफल';

  @override
  String get enrollStateStopped => 'रोका गया';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'चरण $step/$total: $name';
  }

  @override
  String get enrollHintReady =>
      'डिवाइस रीस्टार्ट करें (PowerShell: Restart-Computer) और Autopilot जारी रखें।';

  @override
  String get enrollHintRegistered =>
      'रजिस्टर और कॉन्फ़िगर हो गया। डिप्लॉयमेंट प्रोफ़ाइल की प्रतीक्षा नहीं की गई।';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'डिवाइस $serial पहले से कतार में है।';
  }

  @override
  String get msgRecentHoursInvalid =>
      '1 से 720 के बीच घंटों की पूर्ण संख्या दर्ज करें।';

  @override
  String get recentTitle => 'हाल ही में एनरोल हुए डिवाइस';

  @override
  String get recentIntro =>
      'चुनी गई अवधि में Intune में एनरोल हुए डिवाइस, सबसे नए पहले।';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes मिनट';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours घंटे';
  }

  @override
  String get recentCustom => 'कस्टम';

  @override
  String get recentCustomLabel => 'घंटे (1–720)';

  @override
  String get recentCustomApply => 'दिखाएँ';

  @override
  String get recentRefresh => 'रीफ़्रेश करें';

  @override
  String recentSummary(Object period, Object count) {
    return 'पिछले $period में एनरोल हुए: $count';
  }

  @override
  String get recentEmpty => 'इस अवधि में कोई डिवाइस एनरोल नहीं हुआ।';

  @override
  String recentTruncated(Object count) {
    return 'केवल $count डिवाइस पढ़े गए। सभी डिवाइस देखने के लिए छोटी अवधि चुनें।';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes मिनट पहले';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours घंटे पहले';
  }

  @override
  String get recentComplianceOk => 'अनुपालक';

  @override
  String get recentComplianceNot => 'अनुपालक नहीं';

  @override
  String get recentComplianceUnknown => 'अनुपालन अज्ञात';

  @override
  String get recentDetailsTitle => 'डिवाइस का विवरण';

  @override
  String get recentHardwareLabel => 'हार्डवेयर';

  @override
  String get recentSystemLabel => 'ऑपरेटिंग सिस्टम';

  @override
  String get recentEnrolledLabel => 'नामांकित';

  @override
  String get recentNoAutopilot =>
      'यह डिवाइस Windows Autopilot में पंजीकृत नहीं है, इसलिए Autopilot से इसका कोई ग्रुप टैग और कोई असाइन किया गया उपयोगकर्ता नहीं है।';

  @override
  String get recentGroupsFailed =>
      'ग्रुप पढ़े नहीं जा सके। संभवतः Group.Read.All अनुमति गायब है (देखें सेटिंग → नए डिवाइस को ग्रुप में जोड़ें)।';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'कोड अपने आप बदलते हैं, डिफ़ॉल्ट रूप से हर सेकंड। $total कोड के एक चक्र में उस गति पर लगभग $seconds सेकंड लगते हैं। सभी भाग एकत्र होने तक कैमरा स्क्रीन पर बनाए रखें।';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'अभी भी बाकी: $parts';
  }

  @override
  String get hashStartOver => 'फिर से शुरू करें';

  @override
  String get hashAutoScan =>
      'अपने आप स्कैन हो रहा है: कैमरे को स्क्रीन के सामने स्थिर रखें। लगभग हर सेकंड एक चित्र जाँचा जाता है।';

  @override
  String get ownAppRegistration => 'अपना ऐप पंजीकरण (वैकल्पिक)';

  @override
  String get ownAppRegistrationHint =>
      'केवल तभी आवश्यक है जब आपका संगठन Microsoft क्लाइंट को अवरुद्ध करता है। बिल्ट-इन क्लाइंट का उपयोग करने के लिए खाली छोड़ें।';
}
