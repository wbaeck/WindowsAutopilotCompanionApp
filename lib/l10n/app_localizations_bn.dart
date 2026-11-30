// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Bengali Bangla (`bn`).
class AppLocalizationsBn extends AppLocalizations {
  AppLocalizationsBn([String locale = 'bn']) : super(locale);

  @override
  String get cancel => 'বাতিল করুন';

  @override
  String get tryAgain => 'আবার চেষ্টা করুন';

  @override
  String get languageTooltip => 'ভাষা';

  @override
  String get languageSystem => 'সিস্টেমের ডিফল্ট';

  @override
  String get demoWorkspaceName => 'ডেমো ওয়ার্কস্পেস';

  @override
  String get noticeDismiss => 'বন্ধ করুন';

  @override
  String get brandLogoLabel => 'Autopilot Companion লোগো';

  @override
  String get privacyButton => 'গোপনীয়তা';

  @override
  String get privacyTitle => 'গোপনীয়তা ও অ্যাপের ডেটা';

  @override
  String get privacyBody =>
      'ক্যামেরা শুধুমাত্র স্ক্যানারের ভেতরে ব্যবহার করা হয়। ছবিগুলো ডিভাইসেই প্রসেস করা হয় এবং কখনোই Carecon বা Microsoft-এ আপলোড করা হয় না। Windows ক্যামেরা ক্যাপচার ডিকোড করার পর অ্যাপের অস্থায়ী ফোল্ডার থেকে মুছে ফেলা হয়।\n\nডিভাইস শনাক্তকারী, ডিভাইসের নাম এবং ব্যবহারকারী অ্যাসাইনমেন্ট অনুরোধ করা ম্যানেজমেন্ট কাজের জন্য নির্বাচিত টেন্যান্টে সরাসরি Microsoft Graph-এর সাথে আদান-প্রদান করা হয়। কোনো বিজ্ঞাপন বা অ্যানালিটিক্স টেলিমেট্রি নেই।\n\nটেন্যান্ট আইডি এবং পাবলিক ক্লায়েন্ট আইডি স্থানীয়ভাবে সংরক্ষিত থাকে। অ্যাক্সেস টোকেন ও ডিভাইসের ডেটা শুধুমাত্র মেমরিতে থাকে। \"অ্যাপ সেশন শেষ করুন\" এগুলো মুছে দেয়, কিন্তু Windows বা ব্রাউজারে আপনার Microsoft অ্যাকাউন্ট থেকে সাইন আউট করে না।\n\nআপনি যদি সেটিংসে \"ক্রেডেনশিয়াল সংরক্ষণ করুন\" চালু করেন, তাহলেই কেবল আপনার ব্যবহারকারীর নাম, পাসওয়ার্ড বা ক্লায়েন্ট সিক্রেট এই ডিভাইসের কিচেইন বা কিস্টোরে এনক্রিপ্ট করে সংরক্ষিত হয়। আপনি যেকোনো সময় সেটিংসে সেগুলো মুছে ফেলতে পারেন।\n\nআপনি যদি সেটিংসে অ্যাপ লক চালু করেন, তাহলে আপনার অপারেটিং সিস্টেম ফিঙ্গারপ্রিন্ট, মুখ বা ডিভাইসের PIN দিয়ে আপনাকে যাচাই করার পরেই অ্যাপ খুলবে। অ্যাপ কখনোই বায়োমেট্রিক ডেটা গ্রহণ বা সংরক্ষণ করে না।\n\nঅ্যাপ কোনো ব্যবহারকারী অ্যাকাউন্ট তৈরি করে না। অফিস অ্যাকাউন্ট আপনার প্রতিষ্ঠান পরিচালনা করে ও মুছে দেয়। আপনার টেন্যান্ট নীতি অনুযায়ী Microsoft সাইন-ইন ও ম্যানেজমেন্ট ইভেন্ট লগ করতে পারে।';

  @override
  String get privacyLicenses => 'ওপেন সোর্স লাইসেন্স';

  @override
  String get privacyClose => 'বুঝেছি';

  @override
  String get loginHeroChip => 'প্রি-প্রভিশনিং, নতুন রূপে';

  @override
  String get loginHeroTitle => 'স্ক্যান করুন।\nকনফিগার করুন।\nডিপ্লয় করুন।';

  @override
  String get loginHeroSubtitle =>
      'হোয়াইট গ্লাভ QR কোড থেকে সঠিক ডিভাইস কনফিগারেশন পর্যন্ত। আপনার IT টিমের জন্য একটি স্পষ্ট ওয়ার্কফ্লো।';

  @override
  String get chipQrBarcode => 'QR ও বারকোড';

  @override
  String get loginTitle => 'আপনার টেন্যান্ট।\nআপনার ওয়ার্কস্পেস।';

  @override
  String get loginIntro =>
      'আপনার Microsoft অফিস অ্যাকাউন্ট দিয়ে সাইন ইন করুন। সিস্টেম ব্রাউজারে নিরাপদে, MFA সমর্থন সহ।';

  @override
  String get tenantIdLabel => 'ডিরেক্টরি (টেন্যান্ট) আইডি';

  @override
  String get clientIdLabel => 'অ্যাপ্লিকেশন (ক্লায়েন্ট) আইডি';

  @override
  String get clientSecretNote =>
      'একটি পাবলিক অ্যাপ রেজিস্ট্রেশন প্রয়োজন। কখনোই ক্লায়েন্ট সিক্রেট লিখবেন না। অ্যাপ শুধুমাত্র ডেলিগেটেড অনুমতি পায়।';

  @override
  String get signingIn => 'সাইন ইন হচ্ছে …';

  @override
  String get signInButton => 'Microsoft দিয়ে সাইন ইন করুন';

  @override
  String get exploreDemo => 'অফলাইন ডেমো দেখুন';

  @override
  String get clearConfig => 'কনফিগারেশন মুছুন';

  @override
  String get accountFallback => 'Microsoft অ্যাকাউন্ট';

  @override
  String get navWorkspace => 'ওয়ার্কস্পেস';

  @override
  String get navConnection => 'সংযোগ';

  @override
  String get endSessionTooltip =>
      'অ্যাপ সেশন শেষ করুন (Windows থেকে সাইন আউট হয় না)';

  @override
  String get demoBanner =>
      'ডেমো • শুধুমাত্র কাল্পনিক ডেটা। Microsoft-এর সাথে কোনো সংযোগ নেই। এই ডেমো ওয়ার্কস্পেস ছেড়ে না যাওয়া পর্যন্ত পরিবর্তনগুলো মেমরিতে থাকে।';

  @override
  String get metricDevicesLoaded => 'লোড করা ডিভাইস';

  @override
  String get metricLoadedMore => 'লোড হয়েছে • আরও উপলব্ধ';

  @override
  String get metricOnDevice => 'ডিভাইসেই প্রসেস করা';

  @override
  String get metricOffline => 'অফলাইন';

  @override
  String get metricDelegated => 'ডেলিগেটেড অ্যাক্সেস';

  @override
  String get devicesTitle => 'Autopilot ডিভাইস';

  @override
  String get reloadDevices => 'ডিভাইস পুনরায় লোড করুন';

  @override
  String get searchSerialHint => 'সিরিয়াল নম্বর খুঁজুন';

  @override
  String get emptyDevicesTitle => 'কোনো ডিভাইস পাওয়া যায়নি';

  @override
  String get emptyDevicesError => 'ডিভাইস লোড করা যায়নি';

  @override
  String get emptyDevicesBody =>
      'সিরিয়াল নম্বর দিয়ে খুঁজুন অথবা প্রি-প্রভিশনিং (White Glove) QR কোড স্ক্যান করুন।';

  @override
  String get noGroupTag => 'কোনো গ্রুপ ট্যাগ নেই';

  @override
  String get loadMoreDevices => 'আরও ডিভাইস লোড করুন';

  @override
  String get heroKicker => 'পরবর্তী ক্লায়েন্টের জন্য প্রস্তুত';

  @override
  String get heroHeadline => 'একটি স্ক্যান।\nসবকিছু যথাস্থানে।';

  @override
  String get heroBody =>
      'ডিভাইস শনাক্ত করুন, অ্যাসাইনমেন্ট পর্যালোচনা করুন, কনফিগারেশন সমন্বয় করুন।\nঘুরপথ ছাড়াই আপনার প্রি-প্রভিশনিং ওয়ার্কফ্লো।';

  @override
  String get scanDeviceCode => 'ডিভাইস কোড স্ক্যান করুন';

  @override
  String get connectionTitle => 'সংযোগ ও স্বচ্ছতা';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'টেন্যান্ট: $tenant\nঅ্যাকাউন্ট: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot হলো পরিকল্পিত ডিভাইসের নাম, গ্রুপ ট্যাগ এবং Autopilot ব্যবহারকারীর উৎস। Entra ID ও Intune আলাদাভাবে পড়া হয়। এখানে করা পরিবর্তন ইতিমধ্যে পরিচালিত Windows ডিভাইসের নাম বদলায় না এবং Intune-এর প্রাথমিক ব্যবহারকারী পরিবর্তন করে না।\n\nপ্রি-প্রভিশনিং পর্যায়ে Entra ও Intune রেকর্ড এখনো নাও থাকতে পারে। অ্যাপ কখনোই ডিপ্লয়মেন্ট, রিসিল বা রিস্টার্ট শুরু করে না।';

  @override
  String get showPrivacyNotice => 'গোপনীয়তা বিজ্ঞপ্তি দেখুন';

  @override
  String get findDeviceTitle => 'কোড থেকে ডিভাইস খুঁজুন';

  @override
  String get findDeviceIntro =>
      'কোড কোনো পরিবর্তন করে না। বর্তমানে সাইন ইন করা টেন্যান্টে খুঁজুন:';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot আইডি: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'সিরিয়াল নম্বর: $serial';
  }

  @override
  String get notIncluded => 'অন্তর্ভুক্ত নয়';

  @override
  String findTenant(Object tenant) {
    return 'টেন্যান্ট: $tenant';
  }

  @override
  String get findDeviceAction => 'ডিভাইস খুঁজুন';

  @override
  String get configureDevice => 'ডিভাইস কনফিগার করুন';

  @override
  String get reloadState => 'অবস্থা পুনরায় লোড করুন';

  @override
  String get demoDeviceBanner =>
      'ডেমো • কোনো প্রকৃত ডিভাইস পরিবর্তন করা হয় না।';

  @override
  String get newClient => 'নতুন ক্লায়েন্ট';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'ড্রাফট বাতিল করবেন?';

  @override
  String get reloadDiscardBody =>
      'পুনরায় লোড করলে আপনার অসংরক্ষিত ইনপুট বাতিল হয়ে যাবে।';

  @override
  String get leaveDiscardBody => 'চলে গেলে অসংরক্ষিত ইনপুট বাতিল হয়ে যাবে।';

  @override
  String get confirmDemo => 'ডেমোতে প্রয়োগ করুন';

  @override
  String get confirmChange => 'পরিবর্তন নিশ্চিত করুন';

  @override
  String get reloadedDemo =>
      'ডেমো থেকে ডেটা আবার পড়া হয়েছে। ক্লাউডের পরিবর্তন দেরিতে দৃশ্যমান হতে পারে। অনুগ্রহ করে লক্ষ্যমানগুলো যাচাই করুন।';

  @override
  String get reloadedCloud =>
      'Microsoft থেকে ডেটা আবার পড়া হয়েছে। ক্লাউডের পরিবর্তন দেরিতে দৃশ্যমান হতে পারে। অনুগ্রহ করে লক্ষ্যমানগুলো যাচাই করুন।';

  @override
  String get saveConfirmTitle => 'Autopilot কনফিগারেশন পরিবর্তন করবেন?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'ডিভাইস: $serial\nAutopilot আইডি: $id\n\nপরিকল্পিত নাম: $oldName → $newName\nগ্রুপ ট্যাগ: $oldTag → $newTag\n\nএটি Autopilot কনফিগারেশন পরিবর্তন করে, ইতিমধ্যে পরিচালিত কোনো Windows ডিভাইসের বর্তমান নাম নয়। নতুন গ্রুপ ট্যাগের কারণে প্রোফাইল ও গ্রুপ অ্যাসাইনমেন্ট পরিবর্তিত হতে পারে।';
  }

  @override
  String get saveDoneDemo =>
      'ডেমো পরিবর্তন প্রয়োগ করা হয়েছে। বর্তমান অবস্থা দেখতে পুনরায় লোড করুন।';

  @override
  String get saveDoneCloud =>
      'Microsoft পরিবর্তনের অনুরোধ গ্রহণ করেছে (HTTP 204)। এর অর্থ এখনো নিশ্চিত নয় যে ডিপ্লয়মেন্ট ও প্রোফাইল এটি গ্রহণ করেছে। অনুগ্রহ করে কিছুক্ষণ অপেক্ষা করে পুনরায় লোড করুন।';

  @override
  String get assignRemoveTitle => 'Autopilot অ্যাসাইনমেন্ট সরাবেন?';

  @override
  String get assignTitle => 'Autopilot ব্যবহারকারী অ্যাসাইন করবেন?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'ডিভাইস: $serial\n\nবর্তমান: $current\nনতুন: $next\n\nএই কাজটি শুধুমাত্র Autopilot ব্যবহারকারী পরিবর্তন করে, Intune-এর প্রাথমিক ব্যবহারকারী বা Entra ডিভাইসের মালিক নয়।';
  }

  @override
  String get notAssignedShort => 'অ্যাসাইন করা হয়নি';

  @override
  String get noAssignmentShort => 'কোনো অ্যাসাইনমেন্ট নেই';

  @override
  String get assignDoneDemo =>
      'অ্যাসাইনমেন্টের অনুরোধ ডেমোতে সংরক্ষিত হয়েছে। অনুগ্রহ করে পুনরায় লোড করে অবস্থা যাচাই করুন।';

  @override
  String get assignDoneCloud =>
      'অ্যাসাইনমেন্টের অনুরোধ Microsoft গ্রহণ করেছে। অনুগ্রহ করে পুনরায় লোড করে অবস্থা যাচাই করুন।';

  @override
  String get scanNameTitle => 'ডিভাইসের নাম স্ক্যান করুন';

  @override
  String get useScannedNameTitle => 'স্ক্যান করা নাম ব্যবহার করবেন?';

  @override
  String useScannedNameBody(Object name) {
    return 'নতুন ড্রাফট: $name\n\nএখনো ক্লাউডে কোনো পরিবর্তন হয়নি।';
  }

  @override
  String get autopilotConfigTitle => 'Autopilot কনফিগারেশন';

  @override
  String get autopilotConfigIntro =>
      'ডিপ্লয়মেন্টের লক্ষ্যমান। সিরিয়াল নম্বর ও হার্ডওয়্যার আইডি অপরিবর্তিত থাকে।';

  @override
  String get plannedNameLabel => 'পরিকল্পিত Windows ডিভাইসের নাম';

  @override
  String get plannedNameHelper =>
      'খালি = ডিপ্লয়মেন্ট প্রোফাইল অনুযায়ী নামকরণ';

  @override
  String get scanNameTooltip => 'QR কোড / বারকোড থেকে ডিভাইসের নাম পড়ুন';

  @override
  String get groupTagLabel => 'গ্রুপ ট্যাগ';

  @override
  String get reviewSave => 'পরিবর্তন পর্যালোচনা ও সংরক্ষণ করুন';

  @override
  String get reloadCloudState => 'ক্লাউডের অবস্থা পুনরায় লোড করুন';

  @override
  String get autopilotUserTitle => 'Autopilot ব্যবহারকারী';

  @override
  String get noDisplayName => 'কোনো প্রদর্শন নাম অ্যাসাইন করা হয়নি';

  @override
  String get noUserAssigned => 'কোনো ব্যবহারকারী অ্যাসাইন করা হয়নি';

  @override
  String get selectUser => 'ব্যবহারকারী নির্বাচন করুন';

  @override
  String get removeAssignment => 'অ্যাসাইনমেন্ট সরান';

  @override
  String get identityTitle => 'পরিচয় ও বর্তমান ম্যানেজমেন্ট অবস্থা';

  @override
  String get labelAutopilotId => 'Autopilot আইডি';

  @override
  String get labelSerialReadOnly => 'সিরিয়াল নম্বর (শুধুমাত্র পঠনযোগ্য)';

  @override
  String get labelEnrollmentState => 'এনরোলমেন্ট অবস্থা';

  @override
  String contextNotLoaded(Object error) {
    return 'Intune/Entra ডেটা সম্পূর্ণ লোড হয়নি: $error';
  }

  @override
  String get noIntuneRecord =>
      'এখনো কোনো Intune রেকর্ড নেই, অথবা সংযুক্ত রেকর্ড মুছে ফেলা হয়েছে। প্রি-প্রভিশনিংয়ের সময় এটি স্বাভাবিক হতে পারে।';

  @override
  String get labelCurrentName => 'বর্তমান নাম';

  @override
  String get labelOs => 'অপারেটিং সিস্টেম';

  @override
  String get labelCompliance => 'কমপ্লায়েন্স';

  @override
  String get labelLastSync => 'সর্বশেষ সিঙ্ক';

  @override
  String get labelIntuneUser => 'Intune ব্যবহারকারী';

  @override
  String get noEntraIdentity => 'এখনো কোনো Entra ডিভাইস পরিচয় পাওয়া যায়নি।';

  @override
  String get labelDisplayName => 'প্রদর্শন নাম';

  @override
  String get labelDeviceId => 'ডিভাইস আইডি';

  @override
  String get labelJoinType => 'জয়েন টাইপ';

  @override
  String get labelEnabled => 'সক্রিয়';

  @override
  String get pickerTitle => 'টেন্যান্টে ব্যবহারকারী খুঁজুন';

  @override
  String get pickerLabel => 'নাম বা UPN (প্রারম্ভিক অংশ)';

  @override
  String get pickerLimit =>
      'সর্বোচ্চ ২৫টি ফলাফল। প্রয়োজনে অনুসন্ধান সংকীর্ণ করুন।';

  @override
  String get pickerSearch => 'খুঁজুন';

  @override
  String get scanCodeTitle => 'কোড স্ক্যান করুন';

  @override
  String get scanNotice =>
      'আপনি অনুমতি দেওয়ার পরেই ক্যামেরা চালু হয়। QR কোড ও বারকোড এই ডিভাইসেই ডিকোড করা হয়। কোনো ছবি আপলোড করা হয় না এবং কোনো পরিবর্তন স্বয়ংক্রিয়ভাবে প্রয়োগ করা হয় না।';

  @override
  String get startCamera => 'ক্যামেরা চালু করুন';

  @override
  String get captureDecode => 'ক্যাপচার ও ডিকোড করুন';

  @override
  String get stopCamera => 'ক্যামেরা বন্ধ করুন';

  @override
  String get importImage => 'ছবি আমদানি করুন';

  @override
  String get manualTitle => 'হার্ডওয়্যার স্ক্যানার বা ম্যানুয়াল ইনপুট';

  @override
  String get manualHint =>
      'USB ও ব্লুটুথ স্ক্যানার এই ঘরে টাইপ করে এবং সাধারণত Enter দিয়ে শেষ করে।';

  @override
  String get codeContentLabel => 'কোডের বিষয়বস্তু';

  @override
  String get codeContentHint => 'সিরিয়াল নম্বর, ডিভাইসের নাম বা QR টেক্সট';

  @override
  String get useText => 'টেক্সট ব্যবহার করুন';

  @override
  String get cameraPreview => 'ক্যামেরা প্রিভিউ';

  @override
  String get cameraOff => 'ক্যামেরা বন্ধ আছে';

  @override
  String get imageTypeLabel => 'কোডের ছবি';

  @override
  String get statusUnauthorized =>
      'সেশনের মেয়াদ শেষ হয়েছে। অনুগ্রহ করে আবার সাইন ইন করুন।';

  @override
  String get statusForbidden =>
      'অনুমতি নেই। অ্যাডমিন কনসেন্ট, Intune ভূমিকা ও লাইসেন্স পরীক্ষা করুন।';

  @override
  String get statusNotFound =>
      'ডিভাইস পাওয়া যায়নি। কোড ও সক্রিয় টেন্যান্ট পরীক্ষা করুন।';

  @override
  String get statusConflict =>
      'অন্য একটি পরিবর্তনের সাথে দ্বন্দ্ব হয়েছে। ডিভাইসটি পুনরায় লোড করুন।';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft অনুরোধ সীমিত করছে। $seconds সেকেন্ড পরে আবার চেষ্টা করুন।';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft অনুরোধ সীমিত করছে। কয়েক সেকেন্ড পরে আবার চেষ্টা করুন।';

  @override
  String get statusRejected =>
      'Microsoft Graph অনুরোধটি প্রত্যাখ্যান করেছে। পরিবর্তন আবার চেষ্টা করার আগে পুনরায় লোড করুন।';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' অনুরোধ আইডি: $requestId';
  }

  @override
  String get msgGuidInvalid => 'অনুগ্রহ করে একটি বৈধ GUID লিখুন।';

  @override
  String get msgDeviceNameInvalid =>
      '১–১৫ অক্ষর: অক্ষর, অঙ্ক, হাইফেন; শুধু অঙ্ক নয়।';

  @override
  String get msgGroupTagTooLong => 'গ্রুপ ট্যাগ: সর্বোচ্চ ১২৮ অক্ষর।';

  @override
  String get msgNoControlCharacters => 'কন্ট্রোল ক্যারেক্টার অনুমোদিত নয়।';

  @override
  String get msgControlCharactersNotAllowed =>
      'কন্ট্রোল ক্যারেক্টার অনুমোদিত নয়।';

  @override
  String get msgScanEmpty => 'অনুগ্রহ করে একটি কোড লিখুন বা স্ক্যান করুন।';

  @override
  String get msgScanTooLarge => 'কোডটি অত্যন্ত বড় (সর্বোচ্চ ১৬ KB)।';

  @override
  String get msgPickerQueryTooShort => 'অনুগ্রহ করে কমপক্ষে দুটি অক্ষর লিখুন।';

  @override
  String get msgSearchTooShort => 'খুঁজতে কমপক্ষে দুটি অক্ষর লিখুন।';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'কোডটি খালি অথবা অত্যন্ত বড় (সর্বোচ্চ ১৬ KB)।';

  @override
  String get msgMultiBlockUnsupported =>
      'মাল্টি-ব্লক QR কোড সমর্থিত নয়। এর পরিবর্তে সিরিয়াল নম্বর স্ক্যান করুন।';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'ডিভাইস কোডে অবৈধ ক্ষেত্র: $field।';
  }

  @override
  String get msgZtdIdInvalid => 'QR কোডের ZtdId একটি বৈধ GUID নয়।';

  @override
  String get msgTenantIdInvalid => 'QR কোডের TenantId একটি বৈধ GUID নয়।';

  @override
  String get msgCodeWithoutIdentifier =>
      'QR কোডে ZtdId, SerialNumber বা DeviceName পাওয়া যায়নি।';

  @override
  String get msgTextCodeInvalid =>
      'টেক্সট কোডটি অত্যন্ত দীর্ঘ অথবা কন্ট্রোল ক্যারেক্টার রয়েছে।';

  @override
  String get msgUrlRejected =>
      'ওয়েব ঠিকানা ডিভাইস কোড নয় এবং কখনোই খোলা হয় না।';

  @override
  String get msgJsonInvalid => 'QR কোডে বৈধ JSON নেই।';

  @override
  String get msgJsonObjectRequired =>
      'একটি ডিভাইস কোডে অবশ্যই একটি JSON অবজেক্ট থাকতে হবে।';

  @override
  String get msgTenantMismatch =>
      'এই QR কোডটি অন্য একটি টেন্যান্টের। কোনো অনুরোধ পাঠানো হয়নি।';

  @override
  String get msgNameOnlyCode =>
      'কোডে শুধুমাত্র একটি ডিভাইসের নাম আছে। অনুগ্রহ করে একটি সিরিয়াল নম্বর বা প্রি-প্রভিশনিং কোড স্ক্যান করুন।';

  @override
  String get msgNoNameInCode =>
      'এই কোডে কোনো ডিভাইসের নাম নেই। অনুগ্রহ করে একটি নাম লেবেল স্ক্যান করুন।';

  @override
  String get msgGuidsRequired =>
      'টেন্যান্ট আইডি ও ক্লায়েন্ট আইডি অবশ্যই বৈধ GUID হতে হবে।';

  @override
  String get msgInvalidCallback => 'সাইন-ইন কলব্যাক ঠিকানা অবৈধ।';

  @override
  String get msgBrowserNotOpened => 'সিস্টেম ব্রাউজার খোলা যায়নি।';

  @override
  String get msgSignInExpired => 'সাইন-ইনের মেয়াদ শেষ হয়েছে।';

  @override
  String get msgSignInUnmatched => 'সাইন-ইন প্রতিক্রিয়াটি মেলানো যায়নি।';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft সাইন-ইন প্রত্যাখ্যাত হয়েছে: $error। টেন্যান্ট, অনুমতি ও Conditional Access পরীক্ষা করুন।';
  }

  @override
  String get msgNoAuthCode => 'Microsoft কোনো অনুমোদন কোড ফেরত দেয়নি।';

  @override
  String get msgSignInDiscarded => 'এই সাইন-ইনটি বাতিল করা হয়েছে।';

  @override
  String msgSignInCancelled(Object code) {
    return 'সাইন-ইন বাতিল হয়েছে অথবা ব্রাউজারে ত্রুটি ($code)।';
  }

  @override
  String get msgSignInNoNetwork => 'সাইন-ইনের জন্য কোনো নেটওয়ার্ক সংযোগ নেই।';

  @override
  String get msgSignInUnreachable => 'Microsoft সাইন-ইনে পৌঁছানো যাচ্ছে না।';

  @override
  String get msgSignInTimeout => 'Microsoft সাইন-ইনের সময়সীমা শেষ হয়েছে।';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'টোকেন অনুরোধ ব্যর্থ হয়েছে (HTTP $status)। আবার সাইন ইন করুন এবং অ্যাডমিন কনসেন্ট পরীক্ষা করুন।';
  }

  @override
  String get msgTokenInvalid => 'Microsoft থেকে অবৈধ টোকেন প্রতিক্রিয়া।';

  @override
  String get msgTokenIncomplete =>
      'Microsoft থেকে অসম্পূর্ণ টোকেন প্রতিক্রিয়া।';

  @override
  String get msgSessionExpired =>
      'সেশনের মেয়াদ শেষ হয়েছে। অনুগ্রহ করে আবার সাইন ইন করুন।';

  @override
  String get msgSessionEnded => 'অ্যাপ সেশন ইতিমধ্যে শেষ হয়েছে।';

  @override
  String get msgRenewNoNetwork => 'সাইন-ইন নবায়নের জন্য কোনো সংযোগ নেই।';

  @override
  String get msgRenewUnreachable =>
      'সাইন-ইন সেবায় পৌঁছানো যাচ্ছে না। আবার চেষ্টা করুন।';

  @override
  String get msgRenewTimeout => 'সেশন নবায়নের সময়সীমা শেষ হয়েছে।';

  @override
  String get msgSignInResponseInvalid =>
      'সাইন-ইন প্রতিক্রিয়া অবৈধ ছিল। আবার চেষ্টা করুন।';

  @override
  String get msgConfigLoadFailed =>
      'সংরক্ষিত কনফিগারেশন লোড করা যায়নি। আইডিগুলো আবার লিখুন।';

  @override
  String get msgConfigSaveFailed => 'কনফিগারেশন সংরক্ষণ করা যায়নি।';

  @override
  String get msgConfigDeleteFailed => 'সংরক্ষিত কনফিগারেশন মুছে ফেলা যায়নি।';

  @override
  String get msgUntrustedEndpoint =>
      'অবিশ্বস্ত Graph কন্টিনিউয়েশন ঠিকানা ব্লক করা হয়েছে।';

  @override
  String get msgInvalidDeviceId =>
      'ডিভাইস আইডি অবৈধ। কোনো অনুরোধ পাঠানো হয়নি।';

  @override
  String get msgGraphNoNetwork =>
      'কোনো নেটওয়ার্ক সংযোগ নেই। পরিবর্তনগুলো নিশ্চিত নয়; আবার চেষ্টা করার আগে পুনরায় লোড করুন।';

  @override
  String get msgGraphUnreachable =>
      'Graph-এ পৌঁছানো যাচ্ছে না। আবার সংরক্ষণ করার আগে পুনরায় লোড করুন।';

  @override
  String get msgGraphTimeout =>
      'সময়সীমা শেষ। সার্ভার হয়তো ইতিমধ্যে পরিবর্তনগুলো প্রয়োগ করেছে। অনুগ্রহ করে পুনরায় লোড করুন।';

  @override
  String get msgGraphUnreadable => 'Graph প্রতিক্রিয়াটি পড়া যায়নি।';

  @override
  String get msgGraphUnexpectedFormat =>
      'Microsoft Graph থেকে অপ্রত্যাশিত ডেটা ফরম্যাট।';

  @override
  String get msgDemoDeviceNotFound => 'ডেমো ডিভাইস পাওয়া যায়নি।';

  @override
  String get msgConfigChanged =>
      'ইতিমধ্যে কনফিগারেশন পরিবর্তিত হয়েছে। অনুগ্রহ করে পুনরায় লোড করে আপনার ড্রাফট আবার পর্যালোচনা করুন।';

  @override
  String get msgAssignmentChanged =>
      'ইতিমধ্যে ব্যবহারকারী অ্যাসাইনমেন্ট পরিবর্তিত হয়েছে। অনুগ্রহ করে পুনরায় লোড করুন।';

  @override
  String get msgNoUsersFound => 'কোনো ব্যবহারকারী পাওয়া যায়নি।';

  @override
  String get msgImageFormat => 'অনুগ্রহ করে একটি PNG বা JPEG ছবি ব্যবহার করুন।';

  @override
  String get msgImageTooLarge =>
      'ছবি অবৈধ বা অত্যন্ত বড় (সর্বোচ্চ ২৫ মেগাপিক্সেল)।';

  @override
  String get msgImageCorrupt => 'ছবির ফাইলটি নষ্ট অথবা সমর্থিত নয়।';

  @override
  String get msgImageUnreadable => 'ছবিটি পড়া যায়নি।';

  @override
  String get msgNoCodeFound =>
      'কোনো পাঠযোগ্য QR কোড বা বারকোড পাওয়া যায়নি। কাছে আনুন, ঝলক এড়ান এবং আবার চেষ্টা করুন।';

  @override
  String get msgCameraNotFound =>
      'কোনো ক্যামেরা পাওয়া যায়নি। এর পরিবর্তে ছবি আমদানি ব্যবহার করুন।';

  @override
  String msgCameraUnavailable(Object code) {
    return 'ক্যামেরা উপলব্ধ নেই ($code)।';
  }

  @override
  String get msgImageFileTooLarge => 'ছবিটি অত্যন্ত বড়। সর্বোচ্চ ২০ MB।';

  @override
  String get msgImageFileUnopenable => 'ছবির ফাইলটি খোলা যায়নি।';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'ছবি নির্বাচন উপলব্ধ নেই ($code)।';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'ক্যাপচার ব্যর্থ হয়েছে ($code)।';
  }

  @override
  String get msgCaptureProcessFailed => 'অস্থায়ী ক্যাপচার প্রসেস করা যায়নি।';

  @override
  String get msgCaptureDeleteFailed =>
      'অস্থায়ী ক্যাপচার মুছে ফেলা যায়নি। অ্যাপের ক্যাশে পরীক্ষা করুন।';

  @override
  String get msgFieldRequired => 'এই ক্ষেত্রটি আবশ্যক।';

  @override
  String get msgInvalidCredentials => 'ব্যবহারকারীর নাম বা পাসওয়ার্ড অবৈধ।';

  @override
  String get msgMfaRequired =>
      'এই অ্যাকাউন্টের জন্য মাল্টি-ফ্যাক্টর অথেন্টিকেশন প্রয়োজন। এর পরিবর্তে \"ব্যবহারকারী সাইন-ইন (ব্রাউজার)\" ব্যবহার করুন।';

  @override
  String get msgConditionalAccessBlocked =>
      'একটি Conditional Access নীতি সাইন-ইন ব্লক করেছে। \"ব্যবহারকারী সাইন-ইন (ব্রাউজার)\" ব্যবহার করুন অথবা আপনার অ্যাডমিনিস্ট্রেটরকে জিজ্ঞাসা করুন।';

  @override
  String get msgConsentRequired =>
      'অ্যাপের অনুমতিগুলোর জন্য কনসেন্ট নেই। অ্যাডমিন কনসেন্ট দিতে আপনার অ্যাডমিনিস্ট্রেটরকে অনুরোধ করুন।';

  @override
  String get msgClientSecretInvalid =>
      'ক্লায়েন্ট সিক্রেট অবৈধ। সিক্রেটের মান লিখুন, সিক্রেট আইডি নয়।';

  @override
  String get msgClientSecretExpired =>
      'ক্লায়েন্ট সিক্রেটের মেয়াদ শেষ হয়েছে। অ্যাপ রেজিস্ট্রেশনে একটি নতুন সিক্রেট তৈরি করুন।';

  @override
  String get msgAppNotFound =>
      'সাইন-ইন অ্যাপটি এই টেন্যান্টে উপলব্ধ নেই। এটি অনুমোদন করতে আপনার অ্যাডমিনিস্ট্রেটরকে অনুরোধ করুন, অথবা নিজের অ্যাপ রেজিস্ট্রেশন দিয়ে ব্রাউজার সাইন-ইন ব্যবহার করুন।';

  @override
  String get msgTenantNotFound =>
      'টেন্যান্ট পাওয়া যায়নি। টেন্যান্ট আইডি বা ব্যবহারকারীর নামের ডোমেন পরীক্ষা করুন।';

  @override
  String get msgUsernameInvalid =>
      'ব্যবহারকারীর নাম name@company.com আকারে লিখুন, যাতে টেন্যান্ট খুঁজে পাওয়া যায়।';

  @override
  String get msgPublicClientFlowDisabled =>
      'ব্যবহারকারীর নাম ও পাসওয়ার্ড ব্যবহার করতে অ্যাপ রেজিস্ট্রেশনে \"Allow public client flows\" চালু করুন।';

  @override
  String get msgCredentialStoreFailed =>
      'এই ডিভাইসে ক্রেডেনশিয়াল নিরাপদে সংরক্ষণ বা পড়া যায়নি।';

  @override
  String get settingsTitle => 'সেটিংস';

  @override
  String get settingsTooltip => 'সেটিংস';

  @override
  String get authSectionTitle => 'অথেন্টিকেশন পদ্ধতি';

  @override
  String get authInteractiveTitle => 'ব্যবহারকারী সাইন-ইন (ব্রাউজার)';

  @override
  String get authInteractiveBody =>
      'সিস্টেম ব্রাউজারে আপনার Microsoft অফিস অ্যাকাউন্ট দিয়ে সাইন ইন করুন। MFA ও Conditional Access সমর্থিত। প্রস্তাবিত।';

  @override
  String get authPasswordTitle => 'ব্যবহারকারীর নাম ও পাসওয়ার্ড';

  @override
  String get authPasswordBody =>
      'অ্যাপেই সরাসরি ব্যবহারকারীর নাম ও পাসওয়ার্ড দিয়ে সাইন ইন করুন। টেন্যান্ট আইডি বা অ্যাপ আইডি লাগে না: টেন্যান্ট আপনার ব্যবহারকারীর নাম থেকে খুঁজে নেওয়া হয়।';

  @override
  String get authPasswordWarning =>
      'Microsoft এই পদ্ধতি ব্যবহারে নিরুৎসাহিত করে। অ্যাকাউন্টে MFA প্রয়োজন হলে অ্যাপ স্বয়ংক্রিয়ভাবে কোডের মাধ্যমে সাইন-ইনে এগিয়ে যায়। Conditional Access নীতি বা আপনার প্রতিষ্ঠান তবুও এটি ব্লক করতে পারে, এবং Microsoft Intune PowerShell অ্যাপটি অনুমোদিত থাকতে হবে। সম্ভব হলে ব্রাউজার সাইন-ইন ব্যবহার করুন।';

  @override
  String get authDeviceCodeTitle => 'কোড দিয়ে ব্যবহারকারী সাইন-ইন (MFA)';

  @override
  String get authDeviceCodeBody =>
      'মাল্টি-ফ্যাক্টর অথেন্টিকেশন (MFA) সহ যেকোনো ডিভাইসে আপনার Microsoft অফিস অ্যাকাউন্ট দিয়ে সাইন ইন করুন। টেন্যান্ট আইডি বা অ্যাপ আইডি লাগে না: টেন্যান্ট আপনার ব্যবহারকারীর নাম থেকে খুঁজে নেওয়া হয়।';

  @override
  String get authDeviceCodeShort => 'কোড দিয়ে সাইন-ইন (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'আপনার ব্যবহারকারীর নাম লিখুন। আপনি একটি সংক্ষিপ্ত কোড পাবেন এবং Microsoft পৃষ্ঠায় মাল্টি-ফ্যাক্টর অথেন্টিকেশন সহ সাইন ইন করবেন। আপনার পাসওয়ার্ড এই অ্যাপে কখনোই লেখা হয় না।';

  @override
  String get clientSecretNoteDeviceCode =>
      'পাবলিক Microsoft Intune PowerShell ক্লায়েন্ট ব্যবহার করে। MFA সমর্থিত। কিছু প্রতিষ্ঠান Conditional Access দিয়ে এই সাইন-ইন পদ্ধতি ব্লক করে।';

  @override
  String get signInDeviceCode => 'কোড দিয়ে সাইন ইন করুন';

  @override
  String get deviceCodeDialogTitle => 'কোড দিয়ে সাইন ইন করুন';

  @override
  String deviceCodeInstruction(Object url) {
    return 'যেকোনো ডিভাইসে $url খুলুন এবং এই কোডটি লিখুন। এরপর সাইন ইন করুন এবং জিজ্ঞাসা করা হলে মাল্টি-ফ্যাক্টর অথেন্টিকেশন নিশ্চিত করুন।';
  }

  @override
  String get deviceCodeMfaNote =>
      'এই অ্যাকাউন্টের জন্য মাল্টি-ফ্যাক্টর অথেন্টিকেশন প্রয়োজন, তাই সাইন-ইন কোডের মাধ্যমে চলতে থাকে।';

  @override
  String get deviceCodeOpen => 'সাইন-ইন পৃষ্ঠা খুলুন';

  @override
  String get deviceCodeCopy => 'কোড কপি করুন';

  @override
  String get deviceCodeCopied => 'কোড কপি করা হয়েছে।';

  @override
  String get deviceCodeWaiting => 'আপনার সাইন-ইন শেষ হওয়ার অপেক্ষায় …';

  @override
  String get deviceCodeCodeLabel => 'সাইন-ইন কোড';

  @override
  String get msgDeviceCodeExpired =>
      'সাইন-ইন সম্পূর্ণ হওয়ার আগেই কোডের মেয়াদ শেষ হয়েছে। আবার চেষ্টা করুন।';

  @override
  String get msgDeviceCodeDeclined => 'সাইন-ইন প্রত্যাখ্যান করা হয়েছে।';

  @override
  String get authEnterpriseTitle => 'এন্টারপ্রাইজ অ্যাপ (ক্লায়েন্ট সিক্রেট)';

  @override
  String get authEnterpriseBody =>
      'অ্যাপ রেজিস্ট্রেশন ও ক্লায়েন্ট সিক্রেট দিয়ে অ্যাপ নিজে হিসেবে সংযুক্ত হন। সাইন ইন করা ব্যবহারকারী ছাড়াই অ্যাপ্লিকেশন অনুমতি ব্যবহার করে।';

  @override
  String get authEnterpriseWarning =>
      'ক্লায়েন্ট সিক্রেট অ্যাপ-জুড়ে অ্যাক্সেস দেয়। ন্যূনতম বিশেষাধিকার সহ একটি নির্দিষ্ট অ্যাপ রেজিস্ট্রেশন ব্যবহার করুন, নিয়মিত সিক্রেট পরিবর্তন করুন এবং অ্যাপ্লিকেশন অনুমতির জন্য অ্যাডমিন কনসেন্ট দিন।';

  @override
  String get credentialsSectionTitle => 'ক্রেডেনশিয়াল';

  @override
  String get saveCredentialsTitle => 'এই ডিভাইসে ক্রেডেনশিয়াল সংরক্ষণ করুন';

  @override
  String get saveCredentialsBody =>
      'ব্যবহারকারীর নাম, পাসওয়ার্ড বা ক্লায়েন্ট সিক্রেট সিস্টেম কিচেইন বা কিস্টোরে এনক্রিপ্ট করে সংরক্ষণ করে, যাতে আপনাকে আবার টাইপ করতে না হয়। ডিফল্টভাবে বন্ধ।';

  @override
  String get savedCredentialsPresent =>
      'এই ডিভাইসে ক্রেডেনশিয়াল সংরক্ষিত আছে।';

  @override
  String get savedCredentialsNone => 'কোনো ক্রেডেনশিয়াল সংরক্ষিত নেই।';

  @override
  String get deleteCredentials => 'সংরক্ষিত ক্রেডেনশিয়াল মুছুন';

  @override
  String get credentialsDeleted => 'সংরক্ষিত ক্রেডেনশিয়াল মুছে ফেলা হয়েছে।';

  @override
  String get languageSectionTitle => 'ভাষা';

  @override
  String authMethodLabel(Object method) {
    return 'অথেন্টিকেশন: $method';
  }

  @override
  String get changeAuth => 'পরিবর্তন';

  @override
  String get authInteractiveShort => 'ব্যবহারকারী সাইন-ইন';

  @override
  String get authPasswordShort => 'ব্যবহারকারীর নাম ও পাসওয়ার্ড';

  @override
  String get authEnterpriseShort => 'এন্টারপ্রাইজ অ্যাপ';

  @override
  String get usernameLabel => 'ব্যবহারকারীর নাম (UPN)';

  @override
  String get passwordLabel => 'পাসওয়ার্ড';

  @override
  String get clientSecretLabel => 'ক্লায়েন্ট সিক্রেটের মান';

  @override
  String get showSecret => 'দেখান';

  @override
  String get hideSecret => 'লুকান';

  @override
  String get loginIntroPassword =>
      'আপনার Microsoft অফিস অ্যাকাউন্ট দিয়ে সাইন ইন করুন। টেন্যান্ট আপনার ব্যবহারকারীর নাম থেকে খুঁজে নেওয়া হয়। পাসওয়ার্ড সরাসরি Microsoft-এ পাঠানো হয় এবং সেটিংসে সংরক্ষণ চালু করলেই কেবল সংরক্ষিত হয়।';

  @override
  String get loginIntroEnterprise =>
      'আপনার এন্টারপ্রাইজ অ্যাপ রেজিস্ট্রেশন দিয়ে সংযুক্ত হন। ক্লায়েন্ট সিক্রেট সরাসরি Microsoft-এ পাঠানো হয় এবং সেটিংসে সংরক্ষণ চালু করলেই কেবল সংরক্ষিত হয়।';

  @override
  String get clientSecretNotePassword =>
      'মূল Windows Autopilot Companion-এর মতো পাবলিক Microsoft Intune PowerShell ক্লায়েন্ট ব্যবহার করে। MFA নেই। অ্যাপ শুধুমাত্র ডেলিগেটেড অনুমতি পায়।';

  @override
  String get clientSecretNoteEnterprise =>
      'অ্যাপ্লিকেশন অনুমতি ও অ্যাডমিন কনসেন্ট সহ একটি অ্যাপ রেজিস্ট্রেশন প্রয়োজন। অ্যাপ সাইন ইন করা ব্যবহারকারী ছাড়াই কাজ করে।';

  @override
  String get signInEnterprise => 'এন্টারপ্রাইজ অ্যাপ দিয়ে সংযুক্ত হন';

  @override
  String enterpriseUser(Object clientId) {
    return 'এন্টারপ্রাইজ অ্যাপ $clientId';
  }

  @override
  String get rememberNote =>
      'সফল সাইন-ইনের পর ক্রেডেনশিয়াল নিরাপদে সংরক্ষিত হয় (সেটিংস দেখুন)।';

  @override
  String get msgBiometricUnsupported =>
      'এই ডিভাইসে অ্যাপ ব্যবহার করতে পারে এমন কোনো ফিঙ্গারপ্রিন্ট, মুখ বা স্ক্রিন লক নেই।';

  @override
  String get msgBiometricNotEnrolled =>
      'এই ডিভাইসে কোনো ফিঙ্গারপ্রিন্ট, মুখ বা স্ক্রিন লক সেট আপ করা নেই। প্রথমে ডিভাইসের সেটিংসে একটি সেট আপ করুন।';

  @override
  String get msgBiometricFailed =>
      'পরিচয় যাচাই করা যায়নি। অনুগ্রহ করে আবার চেষ্টা করুন।';

  @override
  String get msgBiometricLockedOut =>
      'অনেকবার ব্যর্থ চেষ্টা হয়েছে। কিছুক্ষণ অপেক্ষা করুন অথবা ডিভাইসের PIN দিয়ে আনলক করুন, তারপর আবার চেষ্টা করুন।';

  @override
  String get appProtectionSectionTitle => 'অ্যাপ সুরক্ষা';

  @override
  String get appLockTitle => 'বায়োমেট্রিক্স দিয়ে আনলক করুন';

  @override
  String get appLockBody =>
      'অ্যাপ খুলতে ফিঙ্গারপ্রিন্ট, মুখ বা ডিভাইসের PIN প্রয়োজন। আপনি অ্যাপ আনলক না করা পর্যন্ত সংরক্ষিত ক্রেডেনশিয়াল লক থাকে।';

  @override
  String get appLockEnableReason =>
      'অ্যাপ লক চালু করতে আপনার পরিচয় নিশ্চিত করুন';

  @override
  String get appLockDisableReason =>
      'অ্যাপ লক বন্ধ করতে আপনার পরিচয় নিশ্চিত করুন';

  @override
  String get appLockEnabledNote => 'অ্যাপ লক চালু আছে।';

  @override
  String get appLockDisabledNote => 'অ্যাপ লক বন্ধ আছে।';

  @override
  String get appLockTimeoutTitle => 'অ্যাপ লক করুন';

  @override
  String get lockTimeoutImmediately => 'অ্যাপ ছেড়ে যাওয়ার সাথে সাথে';

  @override
  String get lockTimeoutOneMinute => '১ মিনিট পরে';

  @override
  String get lockTimeoutFiveMinutes => '৫ মিনিট পরে';

  @override
  String get lockTimeoutFifteenMinutes => '১৫ মিনিট পরে';

  @override
  String get saveCredentialsLockHint =>
      'টিপ: \"অ্যাপ সুরক্ষা\"-র অধীনে অ্যাপ লক চালু করুন, যাতে অ্যাপ আনলক করার পরেই কেবল সংরক্ষিত ক্রেডেনশিয়াল ব্যবহার করা যায়।';

  @override
  String get lockTitle => 'অ্যাপ লক করা আছে';

  @override
  String get lockBody =>
      'অ্যাপ ও আপনার সংরক্ষিত ক্রেডেনশিয়াল খুলতে আপনার পরিচয় যাচাই করুন।';

  @override
  String get lockUnlockButton => 'আনলক করুন';

  @override
  String get lockUnlockReason => 'Autopilot Companion অ্যাপ আনলক করুন';

  @override
  String get lockResetLink => 'আনলক করতে পারছেন না? অ্যাপ রিসেট করুন';

  @override
  String get lockResetTitle => 'অ্যাপ রিসেট করবেন?';

  @override
  String get lockResetBody =>
      'এটি সংরক্ষিত ক্রেডেনশিয়াল এবং সংরক্ষিত টেন্যান্ট ও অ্যাপ আইডি মুছে দেয় এবং অ্যাপ লক বন্ধ করে। ভাষা ও সাইন-ইন পদ্ধতি অপরিবর্তিত থাকে।';

  @override
  String get lockResetConfirm => 'ডেটা মুছে রিসেট করুন';

  @override
  String get loginAppTitle =>
      'Microsoft Intune Autopilot-এর জন্য Companion অ্যাপ';

  @override
  String get loginAppSubtitle =>
      'QR কোড বা বারকোড দিয়ে Windows Autopilot ডিভাইস খুঁজুন এবং প্রি-প্রভিশনিংয়ের (white glove) জন্য প্রস্তুত করুন: ডিভাইসের নাম, গ্রুপ ট্যাগ ও অ্যাসাইন করা ব্যবহারকারী।';

  @override
  String get loginRefsTitle => 'ভিত্তি';

  @override
  String get loginRefsIntro =>
      'Microsoft-এর Xamarin নমুনা অ্যাপের উত্তরসূরি, যা Power Apps সংস্করণের ধারণা দিয়ে সম্প্রসারিত।';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (Microsoft নমুনা অ্যাপ, আর্কাইভ করা)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Carecon-এর স্বাধীন অ্যাপ। Microsoft-এর সাথে সম্পর্কিত নয়, Microsoft দ্বারা অনুমোদিত বা পৃষ্ঠপোষকতাপ্রাপ্ত নয়। Microsoft, Intune, Windows এবং Entra হলো Microsoft কোম্পানি গোষ্ঠীর ট্রেডমার্ক।';

  @override
  String get openInBrowser => 'ব্রাউজারে খুলুন';

  @override
  String get navApps => 'অ্যাপ';

  @override
  String get appsTitle => 'Intune অ্যাপ অনুসন্ধান';

  @override
  String get appsIntro =>
      'Intune Management Extension লগ থেকে একটি অ্যাপ আইডি অথবা অ্যাপের নামের একটি অংশ লিখুন। এটি দেখায় কোনো আইডির পেছনে কোন অ্যাপ আছে, যেমন Enrollment Status Page (ESP) ব্যর্থ হলে।';

  @override
  String get appsSearchHint => 'অ্যাপ আইডি বা অ্যাপের নাম';

  @override
  String get appsSearchAction => 'অ্যাপ খুঁজুন';

  @override
  String get appsPaste => 'ক্লিপবোর্ড থেকে পেস্ট করুন';

  @override
  String appsResultCount(Object count) {
    return 'ফলাফল: $count';
  }

  @override
  String get appsEmptyTitle => 'কোনো অ্যাপ পাওয়া যায়নি';

  @override
  String get appsEmptyBody =>
      'আইডি বা নাম পরীক্ষা করুন। অ্যাকাউন্টের Intune অ্যাপ পড়ার অনুমতি থাকতে হবে।';

  @override
  String get appsIdLabel => 'অ্যাপ আইডি';

  @override
  String get appsCopyId => 'অ্যাপ আইডি কপি করুন';

  @override
  String get appsIdCopied => 'অ্যাপ আইডি কপি করা হয়েছে।';

  @override
  String get appsAssigned => 'অ্যাসাইন করা হয়েছে';

  @override
  String get appsNotAssigned => 'অ্যাসাইন করা হয়নি';

  @override
  String appsPublisher(Object publisher) {
    return 'প্রকাশক: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'তৈরি: $date';
  }

  @override
  String appsModified(Object date) {
    return 'পরিবর্তিত: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'একটি অ্যাপ আইডি (GUID) অথবা অ্যাপের নামের কমপক্ষে দুটি অক্ষর লিখুন।';

  @override
  String get msgIntuneAppNotFound =>
      'এই আইডি সহ কোনো Intune অ্যাপ পাওয়া যায়নি।';

  @override
  String get msgInvalidAppId => 'অ্যাপ আইডি অবৈধ। কোনো অনুরোধ পাঠানো হয়নি।';

  @override
  String get groupTagsLoading => 'Intune থেকে গ্রুপ ট্যাগ লোড হচ্ছে …';

  @override
  String get groupTagsReload => 'গ্রুপ ট্যাগ পুনরায় লোড করুন';

  @override
  String get groupTagHelper =>
      'শুধুমাত্র Intune-এ ইতিমধ্যে ব্যবহৃত গ্রুপ ট্যাগ নির্বাচন করা যায়। নতুন ট্যাগের জন্য আপনার নিশ্চিতকরণ প্রয়োজন।';

  @override
  String get groupTagAddNew => 'নতুন গ্রুপ ট্যাগ যোগ করুন …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (নতুন)';
  }

  @override
  String get groupTagNewTitle => 'নতুন গ্রুপ ট্যাগ';

  @override
  String get groupTagNewLabel => 'নতুন গ্রুপ ট্যাগের নাম';

  @override
  String get groupTagNewContinue => 'চালিয়ে যান';

  @override
  String get groupTagConfirmTitle => 'নতুন গ্রুপ ট্যাগ তৈরি করবেন?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” এই টেন্যান্টের কোনো Autopilot ডিভাইসে এখনো ব্যবহৃত হয়নি। আপনি পরিবর্তন সংরক্ষণ করলে এটি তৈরি হবে। বানান পরীক্ষা করুন, কারণ ডায়নামিক গ্রুপ ও Autopilot অ্যাসাইনমেন্ট ট্যাগের ওপর নির্ভর করে।';
  }

  @override
  String get groupTagConfirmAction => 'ট্যাগ তৈরি করুন';
}
