// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Persian (`fa`).
class AppLocalizationsFa extends AppLocalizations {
  AppLocalizationsFa([String locale = 'fa']) : super(locale);

  @override
  String get cancel => 'انصراف';

  @override
  String get tryAgain => 'تلاش مجدد';

  @override
  String get languageTooltip => 'زبان';

  @override
  String get languageSystem => 'پیش‌فرض سیستم';

  @override
  String get demoWorkspaceName => 'فضای کاری آزمایشی';

  @override
  String get noticeDismiss => 'بستن';

  @override
  String get brandLogoLabel => 'لوگوی Autopilot Companion';

  @override
  String get privacyButton => 'حریم خصوصی';

  @override
  String get privacyTitle => 'حریم خصوصی و داده‌های برنامه';

  @override
  String get privacyBody =>
      'دوربین فقط درون اسکنر استفاده می‌شود. تصاویر روی خود دستگاه پردازش می‌شوند و هرگز به Carecon یا Microsoft ارسال نمی‌شوند. تصاویر دوربین در Windows پس از رمزگشایی از پوشه موقت برنامه حذف می‌شوند.\n\nشناسه‌های دستگاه، نام دستگاه‌ها و تخصیص کاربران برای انجام وظیفه مدیریتی درخواستی، مستقیماً با Microsoft Graph در tenant انتخاب‌شده مبادله می‌شوند. هیچ تبلیغاتی وجود ندارد و داده‌های تحلیلی (تله‌متری) جمع‌آوری نمی‌شود.\n\nشناسه tenant و شناسه کلاینت عمومی به‌صورت محلی ذخیره می‌شوند. توکن‌های دسترسی و داده‌های دستگاه فقط در حافظه باقی می‌مانند. گزینه «پایان نشست برنامه» آن‌ها را حذف می‌کند، اما شما را از Windows یا حساب Microsoft خود در مرورگر خارج نمی‌کند.\n\nفقط اگر گزینه «ذخیره اطلاعات ورود» را در تنظیمات روشن کنید، نام کاربری، گذرواژه یا مقدار Client Secret شما به‌صورت رمزگذاری‌شده در Keychain یا Keystore این دستگاه ذخیره می‌شود. می‌توانید هر زمان آن‌ها را در تنظیمات حذف کنید.\n\nاگر قفل برنامه را در تنظیمات روشن کنید، برنامه فقط پس از آن باز می‌شود که سیستم‌عامل شما را با اثر انگشت، چهره یا PIN دستگاه تأیید کرده باشد. برنامه هرگز داده‌های زیستی (بیومتریک) را دریافت یا ذخیره نمی‌کند.\n\nبرنامه حساب کاربری ایجاد نمی‌کند. حساب‌های کاری توسط سازمان شما مدیریت و حذف می‌شوند. Microsoft ممکن است رویدادهای ورود و مدیریت را طبق سیاست‌های tenant شما ثبت کند.';

  @override
  String get privacyLicenses => 'مجوزهای متن‌باز';

  @override
  String get privacyClose => 'متوجه شدم';

  @override
  String get loginHeroChip => 'پیش‌تأمین، با رویکردی نو';

  @override
  String get loginHeroTitle => 'اسکن.\nپیکربندی.\nاستقرار.';

  @override
  String get loginHeroSubtitle =>
      'از کد QR مربوط به White Glove تا پیکربندی درست دستگاه. یک روند کاری روشن برای تیم IT شما.';

  @override
  String get chipQrBarcode => 'QR و بارکد';

  @override
  String get loginTitle => 'Tenant شما.\nفضای کاری شما.';

  @override
  String get loginIntro =>
      'با حساب کاری Microsoft خود وارد شوید. به‌صورت امن در مرورگر سیستم و با پشتیبانی از MFA.';

  @override
  String get tenantIdLabel => 'شناسه دایرکتوری (Tenant)';

  @override
  String get clientIdLabel => 'شناسه برنامه (Client)';

  @override
  String get clientSecretNote =>
      'به ثبت برنامه عمومی نیاز دارد. هرگز Client Secret وارد نکنید. برنامه فقط مجوزهای واگذارشده (Delegated) دریافت می‌کند.';

  @override
  String get signingIn => 'در حال ورود …';

  @override
  String get signInButton => 'ورود با Microsoft';

  @override
  String get exploreDemo => 'مشاهده نسخه آزمایشی آفلاین';

  @override
  String get clearConfig => 'پاک کردن پیکربندی';

  @override
  String get accountFallback => 'حساب Microsoft';

  @override
  String get navWorkspace => 'فضای کاری';

  @override
  String get navConnection => 'اتصال';

  @override
  String get endSessionTooltip => 'پایان نشست برنامه (از Windows خارج نمی‌شود)';

  @override
  String get demoBanner =>
      'نسخه آزمایشی • فقط داده‌های ساختگی. بدون اتصال به Microsoft. تغییرات تا زمانی که از این فضای کاری آزمایشی خارج نشوید در حافظه می‌مانند.';

  @override
  String get metricDevicesLoaded => 'دستگاه‌های بارگذاری‌شده';

  @override
  String get metricLoadedMore => 'بارگذاری شد • موارد بیشتر موجود است';

  @override
  String get metricOnDevice => 'پردازش روی دستگاه';

  @override
  String get metricOffline => 'آفلاین';

  @override
  String get metricDelegated => 'دسترسی واگذارشده';

  @override
  String get devicesTitle => 'دستگاه‌های Autopilot';

  @override
  String get reloadDevices => 'بارگذاری مجدد دستگاه‌ها';

  @override
  String get searchSerialHint => 'جستجوی شماره سریال';

  @override
  String get emptyDevicesTitle => 'دستگاهی یافت نشد';

  @override
  String get emptyDevicesError => 'دستگاه‌ها بارگذاری نشدند';

  @override
  String get emptyDevicesBody =>
      'بر اساس شماره سریال جستجو کنید یا کد QR پیش‌تأمین (White Glove) را اسکن کنید.';

  @override
  String get noGroupTag => 'بدون Group Tag';

  @override
  String get loadMoreDevices => 'بارگذاری دستگاه‌های بیشتر';

  @override
  String get heroKicker => 'آماده برای مشتری بعدی';

  @override
  String get heroHeadline => 'یک اسکن.\nهمه‌چیز در جای درست.';

  @override
  String get heroBody =>
      'دستگاه را شناسایی کنید، تخصیص را بررسی کنید، پیکربندی را تنظیم کنید.\nروند پیش‌تأمین شما، بدون پیچ‌وخم.';

  @override
  String get scanDeviceCode => 'اسکن کد دستگاه';

  @override
  String get connectionTitle => 'اتصال و شفافیت';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Tenant: $tenant\nحساب: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot منبع نام برنامه‌ریزی‌شده دستگاه، Group Tag و کاربر Autopilot است. Entra ID و Intune جداگانه خوانده می‌شوند. تغییرات انجام‌شده در اینجا نام دستگاه‌های Windows که قبلاً مدیریت می‌شوند را تغییر نمی‌دهند و کاربر اصلی Intune را عوض نمی‌کنند.\n\nدر مرحله پیش‌تأمین ممکن است رکوردهای Entra و Intune هنوز وجود نداشته باشند. برنامه هرگز استقرار، بازنشانی (Reseal) یا راه‌اندازی مجدد را شروع نمی‌کند.';

  @override
  String get showPrivacyNotice => 'نمایش اعلان حریم خصوصی';

  @override
  String get findDeviceTitle => 'یافتن دستگاه از روی کد';

  @override
  String get findDeviceIntro =>
      'کد هیچ تغییری اعمال نمی‌کند. جستجو در tenantی که اکنون واردش شده‌اید:';

  @override
  String findAutopilotId(Object id) {
    return 'شناسه Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'شماره سریال: $serial';
  }

  @override
  String get notIncluded => 'موجود نیست';

  @override
  String findTenant(Object tenant) {
    return 'Tenant: $tenant';
  }

  @override
  String get findDeviceAction => 'یافتن دستگاه';

  @override
  String get configureDevice => 'پیکربندی دستگاه';

  @override
  String get reloadState => 'بارگذاری مجدد وضعیت';

  @override
  String get demoDeviceBanner =>
      'نسخه آزمایشی • هیچ دستگاه واقعی تغییر نمی‌کند.';

  @override
  String get newClient => 'مشتری جدید';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'پیش‌نویس کنار گذاشته شود؟';

  @override
  String get reloadDiscardBody =>
      'با بارگذاری مجدد، ورودی‌های ذخیره‌نشده شما حذف می‌شوند.';

  @override
  String get leaveDiscardBody => 'با خروج، ورودی‌های ذخیره‌نشده حذف می‌شوند.';

  @override
  String get confirmDemo => 'اعمال در نسخه آزمایشی';

  @override
  String get confirmChange => 'تأیید تغییر';

  @override
  String get reloadedDemo =>
      'داده‌ها دوباره از نسخه آزمایشی خوانده شدند. تغییرات ابری ممکن است با تأخیر نمایان شوند. لطفاً مقادیر هدف را بررسی کنید.';

  @override
  String get reloadedCloud =>
      'داده‌ها دوباره از Microsoft خوانده شدند. تغییرات ابری ممکن است با تأخیر نمایان شوند. لطفاً مقادیر هدف را بررسی کنید.';

  @override
  String get saveConfirmTitle => 'پیکربندی Autopilot تغییر کند؟';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'دستگاه: $serial\nشناسه Autopilot: $id\n\nنام برنامه‌ریزی‌شده: $oldName → $newName\nGroup Tag: $oldTag → $newTag\n\nاین کار پیکربندی Autopilot را تغییر می‌دهد، نه نام فعلی دستگاه Windows که از قبل مدیریت می‌شود. ممکن است پروفایل‌ها و تخصیص گروه‌ها به‌دلیل Group Tag جدید تغییر کنند.';
  }

  @override
  String get saveDoneDemo =>
      'تغییر آزمایشی اعمال شد. برای مشاهده وضعیت فعلی، دوباره بارگذاری کنید.';

  @override
  String get saveDoneCloud =>
      'Microsoft درخواست تغییر را پذیرفت (HTTP 204). این هنوز تأیید نمی‌کند که استقرار و پروفایل‌ها آن را اعمال کرده‌اند. لطفاً پس از کمی انتظار دوباره بارگذاری کنید.';

  @override
  String get assignRemoveTitle => 'تخصیص Autopilot حذف شود؟';

  @override
  String get assignTitle => 'کاربر Autopilot تخصیص داده شود؟';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'دستگاه: $serial\n\nفعلی: $current\nجدید: $next\n\nاین عملیات فقط کاربر Autopilot را تغییر می‌دهد، نه کاربر اصلی Intune و نه مالک دستگاه Entra را.';
  }

  @override
  String get notAssignedShort => 'تخصیص داده نشده';

  @override
  String get noAssignmentShort => 'بدون تخصیص';

  @override
  String get assignDoneDemo =>
      'درخواست تخصیص در نسخه آزمایشی ذخیره شد. لطفاً دوباره بارگذاری کنید و وضعیت را بررسی کنید.';

  @override
  String get assignDoneCloud =>
      'درخواست تخصیص توسط Microsoft پذیرفته شد. لطفاً دوباره بارگذاری کنید و وضعیت را بررسی کنید.';

  @override
  String get scanNameTitle => 'اسکن نام دستگاه';

  @override
  String get useScannedNameTitle => 'از نام اسکن‌شده استفاده شود؟';

  @override
  String useScannedNameBody(Object name) {
    return 'پیش‌نویس جدید: $name\n\nهنوز هیچ تغییری در فضای ابری اعمال نشده است.';
  }

  @override
  String get autopilotConfigTitle => 'پیکربندی Autopilot';

  @override
  String get autopilotConfigIntro =>
      'مقادیر هدف برای استقرار. شماره سریال و شناسه سخت‌افزار بدون تغییر می‌مانند.';

  @override
  String get plannedNameLabel => 'نام برنامه‌ریزی‌شده دستگاه Windows';

  @override
  String get plannedNameHelper => 'خالی = نام‌گذاری توسط پروفایل استقرار';

  @override
  String get scanNameTooltip => 'خواندن نام دستگاه از کد QR / بارکد';

  @override
  String get groupTagLabel => 'Group Tag';

  @override
  String get reviewSave => 'بررسی و ذخیره تغییرات';

  @override
  String get reloadCloudState => 'بارگذاری مجدد وضعیت ابری';

  @override
  String get autopilotUserTitle => 'کاربر Autopilot';

  @override
  String get noDisplayName => 'نام نمایشی تخصیص داده نشده';

  @override
  String get noUserAssigned => 'کاربری تخصیص داده نشده';

  @override
  String get selectUser => 'انتخاب کاربر';

  @override
  String get removeAssignment => 'حذف تخصیص';

  @override
  String get identityTitle => 'هویت و وضعیت مدیریتی فعلی';

  @override
  String get labelAutopilotId => 'شناسه Autopilot';

  @override
  String get labelSerialReadOnly => 'شماره سریال (فقط خواندنی)';

  @override
  String get labelEnrollmentState => 'وضعیت Enrollment';

  @override
  String contextNotLoaded(Object error) {
    return 'داده‌های Intune/Entra به‌طور کامل بارگذاری نشدند: $error';
  }

  @override
  String get noIntuneRecord =>
      'هنوز رکورد Intune وجود ندارد یا رکورد مرتبط حذف شده است. در مرحله پیش‌تأمین این وضعیت می‌تواند عادی باشد.';

  @override
  String get labelCurrentName => 'نام فعلی';

  @override
  String get labelOs => 'سیستم‌عامل';

  @override
  String get labelCompliance => 'انطباق';

  @override
  String get labelLastSync => 'آخرین همگام‌سازی';

  @override
  String get labelIntuneUser => 'کاربر Intune';

  @override
  String get noEntraIdentity => 'هنوز هویت دستگاه Entra یافت نشده است.';

  @override
  String get labelDisplayName => 'نام نمایشی';

  @override
  String get labelDeviceId => 'شناسه دستگاه';

  @override
  String get labelJoinType => 'نوع پیوستن';

  @override
  String get labelEnabled => 'فعال';

  @override
  String get pickerTitle => 'جستجوی کاربران در tenant';

  @override
  String get pickerLabel => 'نام یا UPN (ابتدای عبارت)';

  @override
  String get pickerLimit =>
      'حداکثر ۲۵ نتیجه. در صورت نیاز جستجو را دقیق‌تر کنید.';

  @override
  String get pickerSearch => 'جستجو';

  @override
  String get scanCodeTitle => 'اسکن کد';

  @override
  String get scanNotice =>
      'دوربین فقط پس از اجازه شما روشن می‌شود. کدهای QR و بارکدها روی همین دستگاه رمزگشایی می‌شوند. هیچ عکسی ارسال نمی‌شود و هیچ تغییری به‌صورت خودکار اعمال نمی‌شود.';

  @override
  String get startCamera => 'روشن کردن دوربین';

  @override
  String get captureDecode => 'ثبت و رمزگشایی';

  @override
  String get stopCamera => 'خاموش کردن دوربین';

  @override
  String get importImage => 'وارد کردن تصویر';

  @override
  String get manualTitle => 'اسکنر سخت‌افزاری یا ورودی دستی';

  @override
  String get manualHint =>
      'اسکنرهای USB و بلوتوث در این فیلد تایپ می‌کنند و معمولاً با Enter پایان می‌دهند.';

  @override
  String get codeContentLabel => 'محتوای کد';

  @override
  String get codeContentHint => 'شماره سریال، نام دستگاه یا متن QR';

  @override
  String get useText => 'استفاده از متن';

  @override
  String get cameraPreview => 'پیش‌نمایش دوربین';

  @override
  String get cameraOff => 'دوربین خاموش است';

  @override
  String get imageTypeLabel => 'تصویر کد';

  @override
  String get statusUnauthorized =>
      'نشست منقضی شده است. لطفاً دوباره وارد شوید.';

  @override
  String get statusForbidden =>
      'مجوز لازم وجود ندارد. رضایت مدیر (Admin Consent)، نقش Intune و مجوز استفاده را بررسی کنید.';

  @override
  String get statusNotFound =>
      'دستگاه یافت نشد. کد و tenant فعال را بررسی کنید.';

  @override
  String get statusConflict =>
      'تداخل با تغییر دیگر. دستگاه را دوباره بارگذاری کنید.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft درخواست‌ها را محدود می‌کند. پس از $seconds ثانیه دوباره تلاش کنید.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft درخواست‌ها را محدود می‌کند. پس از چند ثانیه دوباره تلاش کنید.';

  @override
  String get statusRejected =>
      'Microsoft Graph درخواست را رد کرد. پیش از تلاش مجدد برای اعمال تغییرات، دوباره بارگذاری کنید.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' شناسه درخواست: $requestId';
  }

  @override
  String get msgGuidInvalid => 'لطفاً یک GUID معتبر وارد کنید.';

  @override
  String get msgDeviceNameInvalid =>
      '۱ تا ۱۵ نویسه: حروف، ارقام، خط تیره؛ نه فقط ارقام.';

  @override
  String get msgGroupTagTooLong => 'Group Tag: حداکثر ۱۲۸ نویسه.';

  @override
  String get msgNoControlCharacters => 'نویسه‌های کنترلی مجاز نیستند.';

  @override
  String get msgControlCharactersNotAllowed => 'نویسه‌های کنترلی مجاز نیستند.';

  @override
  String get msgScanEmpty => 'لطفاً یک کد وارد یا اسکن کنید.';

  @override
  String get msgScanTooLarge => 'کد بیش از حد بزرگ است (حداکثر ۱۶ کیلوبایت).';

  @override
  String get msgPickerQueryTooShort => 'لطفاً حداقل دو نویسه وارد کنید.';

  @override
  String get msgSearchTooShort => 'برای جستجو حداقل دو نویسه وارد کنید.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'کد خالی است یا بیش از حد بزرگ است (حداکثر ۱۶ کیلوبایت).';

  @override
  String get msgMultiBlockUnsupported =>
      'کدهای QR چندبلوکی پشتیبانی نمی‌شوند. به‌جای آن شماره سریال را اسکن کنید.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'فیلد نامعتبر در کد دستگاه: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId در کد QR یک GUID معتبر نیست.';

  @override
  String get msgTenantIdInvalid => 'TenantId در کد QR یک GUID معتبر نیست.';

  @override
  String get msgCodeWithoutIdentifier =>
      'هیچ ZtdId، SerialNumber یا DeviceName در کد QR یافت نشد.';

  @override
  String get msgTextCodeInvalid =>
      'کد متنی بیش از حد طولانی است یا نویسه‌های کنترلی دارد.';

  @override
  String get msgUrlRejected =>
      'نشانی‌های وب کد دستگاه نیستند و هرگز باز نمی‌شوند.';

  @override
  String get msgJsonInvalid => 'کد QR حاوی JSON معتبر نیست.';

  @override
  String get msgJsonObjectRequired => 'کد دستگاه باید حاوی یک شیء JSON باشد.';

  @override
  String get msgTenantMismatch =>
      'این کد QR متعلق به tenant دیگری است. هیچ درخواستی ارسال نشد.';

  @override
  String get msgNameOnlyCode =>
      'کد فقط شامل نام دستگاه است. لطفاً یک شماره سریال یا کد پیش‌تأمین را اسکن کنید.';

  @override
  String get msgNoNameInCode =>
      'این کد نام دستگاه ندارد. لطفاً برچسب نام را اسکن کنید.';

  @override
  String get msgGuidsRequired =>
      'شناسه tenant و شناسه کلاینت باید GUID معتبر باشند.';

  @override
  String get msgInvalidCallback => 'نشانی بازگشت ورود نامعتبر است.';

  @override
  String get msgBrowserNotOpened => 'مرورگر سیستم باز نشد.';

  @override
  String get msgSignInExpired => 'ورود منقضی شده است.';

  @override
  String get msgSignInUnmatched => 'پاسخ ورود قابل تطبیق نبود.';

  @override
  String msgSignInRejected(Object error) {
    return 'ورود Microsoft رد شد: $error. tenant، مجوزها و Conditional Access را بررسی کنید.';
  }

  @override
  String get msgNoAuthCode =>
      'Microsoft کد مجوز (Authorization Code) برنگرداند.';

  @override
  String get msgSignInDiscarded => 'این ورود نادیده گرفته شد.';

  @override
  String msgSignInCancelled(Object code) {
    return 'ورود لغو شد یا خطای مرورگر رخ داد ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'برای ورود، اتصال شبکه وجود ندارد.';

  @override
  String get msgSignInUnreachable => 'ورود Microsoft در دسترس نیست.';

  @override
  String get msgSignInTimeout => 'مهلت ورود Microsoft به پایان رسید.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'درخواست توکن ناموفق بود (HTTP $status). دوباره وارد شوید و رضایت مدیر (Admin Consent) را بررسی کنید.';
  }

  @override
  String get msgTokenInvalid => 'پاسخ توکن نامعتبر از Microsoft.';

  @override
  String get msgTokenIncomplete => 'پاسخ توکن ناقص از Microsoft.';

  @override
  String get msgSessionExpired => 'نشست منقضی شده است. لطفاً دوباره وارد شوید.';

  @override
  String get msgSessionEnded => 'نشست برنامه قبلاً پایان یافته است.';

  @override
  String get msgRenewNoNetwork => 'برای تمدید ورود، اتصالی وجود ندارد.';

  @override
  String get msgRenewUnreachable =>
      'سرویس ورود در دسترس نیست. دوباره تلاش کنید.';

  @override
  String get msgRenewTimeout => 'مهلت تمدید نشست به پایان رسید.';

  @override
  String get msgSignInResponseInvalid =>
      'پاسخ ورود نامعتبر بود. دوباره تلاش کنید.';

  @override
  String get msgConfigLoadFailed =>
      'پیکربندی ذخیره‌شده بارگذاری نشد. شناسه‌ها را دوباره وارد کنید.';

  @override
  String get msgConfigSaveFailed => 'پیکربندی ذخیره نشد.';

  @override
  String get msgConfigDeleteFailed => 'پیکربندی ذخیره‌شده حذف نشد.';

  @override
  String get msgUntrustedEndpoint => 'نشانی ادامه Graph نامعتبر مسدود شد.';

  @override
  String get msgInvalidDeviceId =>
      'شناسه دستگاه نامعتبر است. هیچ درخواستی ارسال نشد.';

  @override
  String get msgGraphNoNetwork =>
      'اتصال شبکه وجود ندارد. تغییرات تأیید نشده‌اند؛ پیش از تلاش مجدد دوباره بارگذاری کنید.';

  @override
  String get msgGraphUnreachable =>
      'Graph در دسترس نیست. پیش از ذخیره مجدد دوباره بارگذاری کنید.';

  @override
  String get msgGraphTimeout =>
      'مهلت به پایان رسید. ممکن است سرور تغییرات را قبلاً اعمال کرده باشد. لطفاً دوباره بارگذاری کنید.';

  @override
  String get msgGraphUnreadable => 'پاسخ Graph قابل خواندن نبود.';

  @override
  String get msgGraphUnexpectedFormat =>
      'قالب داده غیرمنتظره از Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'دستگاه آزمایشی یافت نشد.';

  @override
  String get msgConfigChanged =>
      'پیکربندی در این فاصله تغییر کرده است. لطفاً دوباره بارگذاری کنید و پیش‌نویس خود را مجدداً بررسی کنید.';

  @override
  String get msgAssignmentChanged =>
      'تخصیص کاربر در این فاصله تغییر کرده است. لطفاً دوباره بارگذاری کنید.';

  @override
  String get msgNoUsersFound => 'کاربری یافت نشد.';

  @override
  String get msgImageFormat => 'لطفاً از تصویر PNG یا JPEG استفاده کنید.';

  @override
  String get msgImageTooLarge =>
      'تصویر نامعتبر یا بیش از حد بزرگ است (حداکثر ۲۵ مگاپیکسل).';

  @override
  String get msgImageCorrupt => 'فایل تصویر خراب است یا پشتیبانی نمی‌شود.';

  @override
  String get msgImageUnreadable => 'تصویر قابل خواندن نبود.';

  @override
  String get msgNoCodeFound =>
      'هیچ کد QR یا بارکد خوانایی یافت نشد. نزدیک‌تر شوید، از انعکاس نور پرهیز کنید و دوباره تلاش کنید.';

  @override
  String get msgCameraNotFound =>
      'دوربینی یافت نشد. به‌جای آن از وارد کردن تصویر استفاده کنید.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'دوربین در دسترس نیست ($code).';
  }

  @override
  String get msgImageFileTooLarge =>
      'تصویر بیش از حد بزرگ است. حداکثر ۲۰ مگابایت.';

  @override
  String get msgImageFileUnopenable => 'فایل تصویر باز نشد.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'انتخاب تصویر در دسترس نیست ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'ثبت تصویر ناموفق بود ($code).';
  }

  @override
  String get msgCaptureProcessFailed => 'تصویر موقت ثبت‌شده پردازش نشد.';

  @override
  String get msgCaptureDeleteFailed =>
      'تصویر موقت ثبت‌شده حذف نشد. حافظه پنهان برنامه را بررسی کنید.';

  @override
  String get msgFieldRequired => 'این فیلد الزامی است.';

  @override
  String get msgInvalidCredentials => 'نام کاربری یا گذرواژه نامعتبر است.';

  @override
  String get msgMfaRequired =>
      'این حساب به احراز هویت چندمرحله‌ای نیاز دارد. به‌جای آن از «ورود کاربر (مرورگر)» استفاده کنید.';

  @override
  String get msgConditionalAccessBlocked =>
      'یک سیاست Conditional Access ورود را مسدود کرد. از «ورود کاربر (مرورگر)» استفاده کنید یا از مدیر خود کمک بخواهید.';

  @override
  String get msgConsentRequired =>
      'رضایت برای مجوزهای برنامه وجود ندارد. از مدیر خود بخواهید رضایت مدیر (Admin Consent) را اعطا کند.';

  @override
  String get msgClientSecretInvalid =>
      'Client Secret نامعتبر است. مقدار Secret را وارد کنید، نه شناسه Secret را.';

  @override
  String get msgClientSecretExpired =>
      'Client Secret منقضی شده است. در ثبت برنامه یک Secret جدید ایجاد کنید.';

  @override
  String get msgAppNotFound =>
      'برنامه ورود در این tenant در دسترس نیست. از مدیر خود بخواهید آن را مجاز کند، یا از ورود با مرورگر و ثبت برنامه خودتان استفاده کنید.';

  @override
  String get msgTenantNotFound =>
      'tenant یافت نشد. شناسه tenant یا دامنه نام کاربری را بررسی کنید.';

  @override
  String get msgUsernameInvalid =>
      'نام کاربری را به شکل name@company.com وارد کنید تا tenant پیدا شود.';

  @override
  String get msgPublicClientFlowDisabled =>
      'برای استفاده از نام کاربری و گذرواژه، گزینه «Allow public client flows» را در ثبت برنامه فعال کنید.';

  @override
  String get msgCredentialStoreFailed =>
      'اطلاعات ورود روی این دستگاه به‌صورت امن ذخیره یا خوانده نشد.';

  @override
  String get settingsTitle => 'تنظیمات';

  @override
  String get settingsTooltip => 'تنظیمات';

  @override
  String get authSectionTitle => 'روش احراز هویت';

  @override
  String get authInteractiveTitle => 'ورود کاربر (مرورگر)';

  @override
  String get authInteractiveBody =>
      'با حساب کاری Microsoft خود در مرورگر سیستم وارد شوید. از MFA و Conditional Access پشتیبانی می‌کند. توصیه می‌شود.';

  @override
  String get authPasswordTitle => 'نام کاربری و گذرواژه';

  @override
  String get authPasswordBody =>
      'مستقیماً در برنامه با نام کاربری و گذرواژه وارد شوید. به شناسه tenant یا شناسه برنامه نیازی نیست: tenant از روی نام کاربری شما پیدا می‌شود.';

  @override
  String get authPasswordWarning =>
      'Microsoft این روش را توصیه نمی‌کند. اگر حساب به MFA نیاز داشته باشد، برنامه به‌طور خودکار با ورود مبتنی بر کد ادامه می‌دهد. سیاست‌های Conditional Access یا سازمان شما ممکن است همچنان آن را مسدود کنند و برنامه Microsoft Intune PowerShell باید مجاز باشد. در صورت امکان از ورود با مرورگر استفاده کنید.';

  @override
  String get authDeviceCodeTitle => 'ورود کاربر با کد (MFA)';

  @override
  String get authDeviceCodeBody =>
      'با حساب کاری Microsoft خود روی هر دستگاهی، از جمله با احراز هویت چندمرحله‌ای (MFA)، وارد شوید. به شناسه tenant یا شناسه برنامه نیازی نیست: tenant از روی نام کاربری شما پیدا می‌شود.';

  @override
  String get authDeviceCodeShort => 'ورود با کد (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'نام کاربری خود را وارد کنید. یک کد کوتاه دریافت می‌کنید و در صفحه Microsoft، از جمله با احراز هویت چندمرحله‌ای، وارد می‌شوید. گذرواژه شما هرگز در این برنامه وارد نمی‌شود.';

  @override
  String get clientSecretNoteDeviceCode =>
      'از کلاینت عمومی Microsoft Intune PowerShell استفاده می‌کند. MFA پشتیبانی می‌شود. برخی سازمان‌ها این روش ورود را با Conditional Access مسدود می‌کنند.';

  @override
  String get signInDeviceCode => 'ورود با کد';

  @override
  String get deviceCodeDialogTitle => 'ورود با کد';

  @override
  String deviceCodeInstruction(Object url) {
    return '$url را روی هر دستگاهی باز کنید و این کد را وارد کنید. سپس وارد شوید و در صورت درخواست، احراز هویت چندمرحله‌ای را تأیید کنید.';
  }

  @override
  String get deviceCodeMfaNote =>
      'این حساب به احراز هویت چندمرحله‌ای نیاز دارد، بنابراین ورود با کد ادامه می‌یابد.';

  @override
  String get deviceCodeOpen => 'باز کردن صفحه ورود';

  @override
  String get deviceCodeCopy => 'کپی کد';

  @override
  String get deviceCodeCopied => 'کد کپی شد.';

  @override
  String get deviceCodeWaiting => 'در انتظار تکمیل ورود توسط شما …';

  @override
  String get deviceCodeCodeLabel => 'کد ورود';

  @override
  String get msgDeviceCodeExpired =>
      'کد پیش از تکمیل ورود منقضی شد. دوباره تلاش کنید.';

  @override
  String get msgDeviceCodeDeclined => 'ورود رد شد.';

  @override
  String get authEnterpriseTitle => 'برنامه سازمانی (Client Secret)';

  @override
  String get authEnterpriseBody =>
      'با ثبت برنامه و Client Secret، به‌عنوان خود برنامه متصل شوید. از مجوزهای برنامه (Application) بدون کاربر واردشده استفاده می‌کند.';

  @override
  String get authEnterpriseWarning =>
      'Client Secret دسترسی در سطح کل برنامه می‌دهد. از ثبت برنامه اختصاصی با حداقل سطح دسترسی استفاده کنید، Secret را به‌طور منظم تعویض کنید و برای مجوزهای برنامه رضایت مدیر (Admin Consent) را اعطا کنید.';

  @override
  String get credentialsSectionTitle => 'اطلاعات ورود';

  @override
  String get saveCredentialsTitle => 'ذخیره اطلاعات ورود روی این دستگاه';

  @override
  String get saveCredentialsBody =>
      'نام کاربری، گذرواژه یا Client Secret را رمزگذاری‌شده در Keychain یا Keystore سیستم ذخیره می‌کند تا مجبور نباشید دوباره تایپ کنید. به‌طور پیش‌فرض خاموش است.';

  @override
  String get savedCredentialsPresent =>
      'اطلاعات ورود روی این دستگاه ذخیره شده است.';

  @override
  String get savedCredentialsNone => 'هیچ اطلاعات ورودی ذخیره نشده است.';

  @override
  String get deleteCredentials => 'حذف اطلاعات ورود ذخیره‌شده';

  @override
  String get credentialsDeleted => 'اطلاعات ورود ذخیره‌شده حذف شد.';

  @override
  String get languageSectionTitle => 'زبان';

  @override
  String authMethodLabel(Object method) {
    return 'احراز هویت: $method';
  }

  @override
  String get changeAuth => 'تغییر';

  @override
  String get authInteractiveShort => 'ورود کاربر';

  @override
  String get authPasswordShort => 'نام کاربری و گذرواژه';

  @override
  String get authEnterpriseShort => 'برنامه سازمانی';

  @override
  String get usernameLabel => 'نام کاربری (UPN)';

  @override
  String get passwordLabel => 'گذرواژه';

  @override
  String get clientSecretLabel => 'مقدار Client Secret';

  @override
  String get showSecret => 'نمایش';

  @override
  String get hideSecret => 'پنهان کردن';

  @override
  String get loginIntroPassword =>
      'با حساب کاری Microsoft خود وارد شوید. tenant از روی نام کاربری شما پیدا می‌شود. گذرواژه مستقیماً به Microsoft ارسال می‌شود و فقط در صورتی ذخیره می‌شود که ذخیره‌سازی را در تنظیمات روشن کنید.';

  @override
  String get loginIntroEnterprise =>
      'با ثبت برنامه سازمانی خود متصل شوید. Client Secret مستقیماً به Microsoft ارسال می‌شود و فقط در صورتی ذخیره می‌شود که ذخیره‌سازی را در تنظیمات روشن کنید.';

  @override
  String get clientSecretNotePassword =>
      'مانند Windows Autopilot Companion اصلی، از کلاینت عمومی Microsoft Intune PowerShell استفاده می‌کند. بدون MFA. برنامه فقط مجوزهای واگذارشده (Delegated) دریافت می‌کند.';

  @override
  String get clientSecretNoteEnterprise =>
      'به ثبت برنامه با مجوزهای برنامه (Application) و رضایت مدیر (Admin Consent) نیاز دارد. برنامه بدون کاربر واردشده عمل می‌کند.';

  @override
  String get signInEnterprise => 'اتصال با برنامه سازمانی';

  @override
  String enterpriseUser(Object clientId) {
    return 'برنامه سازمانی $clientId';
  }

  @override
  String get rememberNote =>
      'اطلاعات ورود پس از ورود موفق به‌صورت امن ذخیره می‌شوند (به تنظیمات مراجعه کنید).';

  @override
  String get msgBiometricUnsupported =>
      'این دستگاه اثر انگشت، تشخیص چهره یا قفل صفحه‌ای ندارد که برنامه بتواند از آن استفاده کند.';

  @override
  String get msgBiometricNotEnrolled =>
      'روی این دستگاه اثر انگشت، تشخیص چهره یا قفل صفحه‌ای تنظیم نشده است. ابتدا آن را در تنظیمات دستگاه راه‌اندازی کنید.';

  @override
  String get msgBiometricFailed => 'هویت تأیید نشد. لطفاً دوباره تلاش کنید.';

  @override
  String get msgBiometricLockedOut =>
      'تعداد تلاش‌های ناموفق بیش از حد است. کمی صبر کنید یا قفل دستگاه را با PIN آن باز کنید، سپس دوباره تلاش کنید.';

  @override
  String get appProtectionSectionTitle => 'محافظت از برنامه';

  @override
  String get appLockTitle => 'باز کردن قفل با بیومتریک';

  @override
  String get appLockBody =>
      'برای باز کردن برنامه، اثر انگشت، چهره یا PIN دستگاه لازم است. اطلاعات ورود ذخیره‌شده تا زمان باز کردن قفل برنامه قفل می‌مانند.';

  @override
  String get appLockEnableReason =>
      'برای روشن کردن قفل برنامه، هویت خود را تأیید کنید';

  @override
  String get appLockDisableReason =>
      'برای خاموش کردن قفل برنامه، هویت خود را تأیید کنید';

  @override
  String get appLockEnabledNote => 'قفل برنامه روشن است.';

  @override
  String get appLockDisabledNote => 'قفل برنامه خاموش است.';

  @override
  String get appLockTimeoutTitle => 'قفل کردن برنامه';

  @override
  String get lockTimeoutImmediately => 'بلافاصله هنگام خروج از برنامه';

  @override
  String get lockTimeoutOneMinute => 'پس از ۱ دقیقه';

  @override
  String get lockTimeoutFiveMinutes => 'پس از ۵ دقیقه';

  @override
  String get lockTimeoutFifteenMinutes => 'پس از ۱۵ دقیقه';

  @override
  String get saveCredentialsLockHint =>
      'نکته: قفل برنامه را در بخش «محافظت از برنامه» روشن کنید تا اطلاعات ورود ذخیره‌شده فقط پس از باز کردن قفل برنامه قابل استفاده باشند.';

  @override
  String get lockTitle => 'برنامه قفل است';

  @override
  String get lockBody =>
      'برای باز کردن برنامه و اطلاعات ورود ذخیره‌شده، هویت خود را تأیید کنید.';

  @override
  String get lockUnlockButton => 'باز کردن قفل';

  @override
  String get lockUnlockReason => 'باز کردن قفل Autopilot Companion App';

  @override
  String get lockResetLink => 'نمی‌توانید قفل را باز کنید؟ بازنشانی برنامه';

  @override
  String get lockResetTitle => 'برنامه بازنشانی شود؟';

  @override
  String get lockResetBody =>
      'این کار اطلاعات ورود ذخیره‌شده و شناسه‌های ذخیره‌شده tenant و برنامه را حذف می‌کند و قفل برنامه را خاموش می‌کند. زبان و روش ورود حفظ می‌شوند.';

  @override
  String get lockResetConfirm => 'حذف داده‌ها و بازنشانی';

  @override
  String get loginAppTitle => 'برنامه همراه برای Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'دستگاه‌های Windows Autopilot را با کد QR یا بارکد پیدا کنید و برای پیش‌تأمین (White Glove) آماده کنید: نام دستگاه، Group Tag و کاربر تخصیص‌یافته.';

  @override
  String get loginRefsTitle => 'مبتنی بر';

  @override
  String get loginRefsIntro =>
      'جانشین برنامه نمونه Xamarin از Microsoft، تکمیل‌شده با ایده‌هایی از نسخه Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (برنامه نمونه Microsoft، بایگانی‌شده)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (وبلاگ Mike’s MDM)';

  @override
  String get loginDisclaimer =>
      'برنامه مستقل از Carecon. بدون وابستگی، تأیید یا حمایت مالی Microsoft. Microsoft، Intune، Windows و Entra علائم تجاری گروه شرکت‌های Microsoft هستند.';

  @override
  String get openInBrowser => 'باز کردن در مرورگر';

  @override
  String get navApps => 'برنامه‌ها';

  @override
  String get appsTitle => 'جستجوی برنامه‌های Intune';

  @override
  String get appsIntro =>
      'شناسه برنامه را از گزارش Intune Management Extension یا بخشی از نام برنامه را وارد کنید. این کار نشان می‌دهد چه برنامه‌ای پشت یک شناسه است، مثلاً وقتی Enrollment Status Page (ESP) با خطا مواجه می‌شود.';

  @override
  String get appsSearchHint => 'شناسه یا نام برنامه';

  @override
  String get appsSearchAction => 'جستجوی برنامه‌ها';

  @override
  String get appsPaste => 'چسباندن از کلیپ‌بورد';

  @override
  String appsResultCount(Object count) {
    return 'نتایج: $count';
  }

  @override
  String get appsEmptyTitle => 'برنامه‌ای یافت نشد';

  @override
  String get appsEmptyBody =>
      'شناسه یا نام را بررسی کنید. حساب برای خواندن برنامه‌های Intune به مجوز نیاز دارد.';

  @override
  String get appsIdLabel => 'شناسه برنامه';

  @override
  String get appsCopyId => 'کپی شناسه برنامه';

  @override
  String get appsIdCopied => 'شناسه برنامه کپی شد.';

  @override
  String get appsAssigned => 'تخصیص داده شده';

  @override
  String get appsNotAssigned => 'تخصیص داده نشده';

  @override
  String appsPublisher(Object publisher) {
    return 'ناشر: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'ایجاد: $date';
  }

  @override
  String appsModified(Object date) {
    return 'تغییر: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'شناسه برنامه (GUID) یا حداقل دو نویسه از نام برنامه را وارد کنید.';

  @override
  String get msgIntuneAppNotFound => 'هیچ برنامه Intune با این شناسه یافت نشد.';

  @override
  String get msgInvalidAppId =>
      'شناسه برنامه نامعتبر است. هیچ درخواستی ارسال نشد.';

  @override
  String get groupTagsLoading => 'در حال بارگذاری Group Tagها از Intune …';

  @override
  String get groupTagsReload => 'بارگذاری مجدد Group Tagها';

  @override
  String get groupTagHelper =>
      'فقط Group Tagهایی قابل انتخاب‌اند که از قبل در Intune استفاده شده‌اند. تگ جدید به تأیید شما نیاز دارد.';

  @override
  String get groupTagAddNew => 'افزودن Group Tag جدید …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (جدید)';
  }

  @override
  String get groupTagNewTitle => 'Group Tag جدید';

  @override
  String get groupTagNewLabel => 'نام Group Tag جدید';

  @override
  String get groupTagNewContinue => 'ادامه';

  @override
  String get groupTagConfirmTitle => 'Group Tag جدید ایجاد شود؟';

  @override
  String groupTagConfirmBody(Object tag) {
    return '«$tag» هنوز توسط هیچ دستگاه Autopilot در این tenant استفاده نشده است. این تگ هنگام ذخیره تغییرات ایجاد می‌شود. املا را بررسی کنید، زیرا گروه‌های پویا و تخصیص‌های Autopilot به این تگ وابسته‌اند.';
  }

  @override
  String get groupTagConfirmAction => 'ایجاد تگ';
}
