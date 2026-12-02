// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get cancel => 'إلغاء';

  @override
  String get tryAgain => 'إعادة المحاولة';

  @override
  String get languageTooltip => 'اللغة';

  @override
  String get languageSystem => 'افتراضي النظام';

  @override
  String get demoWorkspaceName => 'مساحة العمل التجريبية';

  @override
  String get noticeDismiss => 'إغلاق';

  @override
  String get brandLogoLabel => 'شعار Autopilot Companion';

  @override
  String get privacyButton => 'الخصوصية';

  @override
  String get privacyTitle => 'الخصوصية وبيانات التطبيق';

  @override
  String get privacyBody =>
      'تُستخدم الكاميرا فقط داخل الماسح الضوئي. تتم معالجة الصور على الجهاز ولا يتم تحميلها مطلقًا إلى Carecon أو Microsoft. يتم حذف لقطات كاميرا Windows من مجلد التطبيق المؤقت بعد فك الترميز.\n\nيتم تبادل معرّفات الأجهزة وأسماء الأجهزة وتعيينات المستخدمين مباشرةً مع Microsoft Graph في المستأجر المحدد لتنفيذ مهمة الإدارة المطلوبة. لا توجد إعلانات ولا قياس عن بُعد لأغراض التحليلات.\n\nيتم تخزين معرّف المستأجر ومعرّف العميل العام محليًا. تبقى رموز الوصول وبيانات الأجهزة في الذاكرة فقط. يؤدي الخيار \"إنهاء جلسة التطبيق\" إلى حذفها، لكنه لا يسجّل خروجك من Windows أو من حساب Microsoft في المتصفح.\n\nفقط إذا فعّلت الخيار \"حفظ بيانات الاعتماد\" في الإعدادات، يتم تخزين اسم المستخدم وكلمة المرور أو سر العميل بشكل مشفّر في سلسلة المفاتيح أو مخزن المفاتيح على هذا الجهاز. يمكنك حذفها في أي وقت من الإعدادات.\n\nإذا فعّلت قفل التطبيق في الإعدادات، فلن يُفتح التطبيق إلا بعد أن يتحقق نظام التشغيل من هويتك باستخدام بصمة الإصبع أو الوجه أو رقم PIN الخاص بالجهاز. لا يتلقى التطبيق أي بيانات بيومترية ولا يخزّنها.\n\nلا ينشئ التطبيق حسابات مستخدمين. تتم إدارة حسابات العمل وحذفها من قبل مؤسستك. قد تسجّل Microsoft أحداث تسجيل الدخول والإدارة وفقًا لسياسات المستأجر الخاص بك.';

  @override
  String get privacyLicenses => 'تراخيص المصدر المفتوح';

  @override
  String get privacyClose => 'حسنًا';

  @override
  String get loginHeroChip => 'التهيئة المسبقة بمفهوم جديد';

  @override
  String get loginHeroTitle => 'امسح.\nاضبط.\nانشر.';

  @override
  String get loginHeroSubtitle =>
      'من رمز QR الخاص بـ white glove إلى التكوين الصحيح للجهاز. سير عمل واضح وموحّد لفريق تقنية المعلومات لديكم.';

  @override
  String get chipQrBarcode => 'QR والباركود';

  @override
  String get loginTitle => 'مستأجرك.\nمساحة عملك.';

  @override
  String get loginIntro =>
      'سجّل الدخول بحساب العمل في Microsoft. بشكل آمن في متصفح النظام مع دعم MFA.';

  @override
  String get tenantIdLabel => 'معرّف الدليل (المستأجر)';

  @override
  String get clientIdLabel => 'معرّف التطبيق (العميل)';

  @override
  String get clientSecretNote =>
      'لا حاجة إلى تسجيل تطبيق: يستخدم التطبيق عميل Microsoft Graph Command Line Tools العام من Microsoft. تُدخل كلمة المرور وMFA في صفحة Microsoft فقط. لا تُدخل سر العميل أبدًا.';

  @override
  String get signingIn => 'جارٍ تسجيل الدخول …';

  @override
  String get signInButton => 'تسجيل الدخول باستخدام Microsoft';

  @override
  String get exploreDemo => 'استكشاف العرض التجريبي دون اتصال';

  @override
  String get clearConfig => 'مسح التكوين';

  @override
  String get accountFallback => 'حساب Microsoft';

  @override
  String get navWorkspace => 'مساحة العمل';

  @override
  String get navConnection => 'الاتصال';

  @override
  String get endSessionTooltip =>
      'إنهاء جلسة التطبيق (لا يسجّل الخروج من Windows)';

  @override
  String get demoBanner =>
      'عرض تجريبي • بيانات وهمية فقط. لا يوجد اتصال بـ Microsoft. تبقى التغييرات في الذاكرة إلى أن تغادر مساحة العمل التجريبية.';

  @override
  String get metricDevicesLoaded => 'الأجهزة المحمّلة';

  @override
  String get metricLoadedMore => 'تم التحميل • المزيد متاح';

  @override
  String get metricOnDevice => 'تتم المعالجة على الجهاز';

  @override
  String get metricOffline => 'دون اتصال';

  @override
  String get metricDelegated => 'وصول مفوّض';

  @override
  String get devicesTitle => 'أجهزة Autopilot';

  @override
  String get reloadDevices => 'إعادة تحميل الأجهزة';

  @override
  String get searchSerialHint => 'البحث عن الرقم التسلسلي';

  @override
  String get emptyDevicesTitle => 'لم يتم العثور على أجهزة';

  @override
  String get emptyDevicesError => 'تعذّر تحميل الأجهزة';

  @override
  String get emptyDevicesBody =>
      'ابحث بالرقم التسلسلي أو امسح رمز QR الخاص بالتهيئة المسبقة (White Glove).';

  @override
  String get noGroupTag => 'لا توجد علامة مجموعة';

  @override
  String get loadMoreDevices => 'تحميل المزيد من الأجهزة';

  @override
  String get heroKicker => 'جاهز للعميل التالي';

  @override
  String get heroHeadline => 'مسح واحد.\nكل شيء في مكانه الصحيح.';

  @override
  String get heroBody =>
      'حدّد الجهاز، وراجع التعيين، وعدّل التكوين.\nسير عمل التهيئة المسبقة دون أي تعقيد.';

  @override
  String get scanDeviceCode => 'مسح رمز الجهاز';

  @override
  String get connectionTitle => 'الاتصال والشفافية';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'المستأجر: $tenant\nالحساب: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot هو مصدر اسم الجهاز المخطط له وعلامة المجموعة ومستخدم Autopilot. تتم قراءة Entra ID وIntune بشكل منفصل. التغييرات التي تُجرى هنا لا تعيد تسمية أجهزة Windows المُدارة بالفعل ولا تغيّر المستخدم الأساسي في Intune.\n\nخلال مرحلة التهيئة المسبقة قد تكون سجلات Entra وIntune غير موجودة بعد. لا يبدأ التطبيق أبدًا أي نشر أو إعادة إغلاق أو إعادة تشغيل.';

  @override
  String get showPrivacyNotice => 'عرض إشعار الخصوصية';

  @override
  String get findDeviceTitle => 'البحث عن جهاز من الرمز';

  @override
  String get findDeviceIntro =>
      'لا يُجري الرمز أي تغييرات. ابحث في المستأجر المسجَّل الدخول إليه حاليًا:';

  @override
  String findAutopilotId(Object id) {
    return 'معرّف Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'الرقم التسلسلي: $serial';
  }

  @override
  String get notIncluded => 'غير مضمَّن';

  @override
  String findTenant(Object tenant) {
    return 'المستأجر: $tenant';
  }

  @override
  String get findDeviceAction => 'بحث عن الجهاز';

  @override
  String get configureDevice => 'تكوين الجهاز';

  @override
  String get reloadState => 'إعادة تحميل الحالة';

  @override
  String get demoDeviceBanner => 'عرض تجريبي • لا يتم تغيير أي أجهزة حقيقية.';

  @override
  String get newClient => 'عميل جديد';

  @override
  String serialShort(Object serial) {
    return 'رقم تسلسلي $serial';
  }

  @override
  String get discardDraftTitle => 'تجاهل المسودة؟';

  @override
  String get reloadDiscardBody =>
      'تؤدي إعادة التحميل إلى تجاهل المدخلات غير المحفوظة.';

  @override
  String get leaveDiscardBody =>
      'يتم تجاهل المدخلات غير المحفوظة عند المغادرة.';

  @override
  String get confirmDemo => 'تطبيق في العرض التجريبي';

  @override
  String get confirmChange => 'تأكيد التغيير';

  @override
  String get reloadedDemo =>
      'تمت إعادة قراءة البيانات من العرض التجريبي. قد تظهر تغييرات السحابة بعد تأخير. يُرجى التحقق من القيم المستهدفة.';

  @override
  String get reloadedCloud =>
      'تمت إعادة قراءة البيانات من Microsoft. قد تظهر تغييرات السحابة بعد تأخير. يُرجى التحقق من القيم المستهدفة.';

  @override
  String get saveConfirmTitle => 'تغيير تكوين Autopilot؟';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'الجهاز: $serial\nمعرّف Autopilot: $id\n\nالاسم المخطط له: $oldName ← $newName\nعلامة المجموعة: $oldTag ← $newTag\n\nيغيّر هذا تكوين Autopilot وليس الاسم الحالي لجهاز Windows المُدار بالفعل. قد تتغير ملفات التعريف وتعيينات المجموعات بسبب علامة المجموعة الجديدة.';
  }

  @override
  String get saveDoneDemo =>
      'تم تطبيق التغيير التجريبي. أعد التحميل لعرض الحالة الحالية.';

  @override
  String get saveDoneCloud =>
      'قبلت Microsoft طلب التغيير (HTTP 204). لا يؤكد هذا بعد أن النشر وملفات التعريف قد التقطته. يُرجى إعادة التحميل بعد انتظار قصير.';

  @override
  String get assignRemoveTitle => 'إزالة تعيين Autopilot؟';

  @override
  String get assignTitle => 'تعيين مستخدم Autopilot؟';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'الجهاز: $serial\n\nالحالي: $current\nالجديد: $next\n\nيغيّر هذا الإجراء مستخدم Autopilot فقط، وليس المستخدم الأساسي في Intune ولا مالك جهاز Entra.';
  }

  @override
  String get notAssignedShort => 'غير معيَّن';

  @override
  String get noAssignmentShort => 'لا يوجد تعيين';

  @override
  String get assignDoneDemo =>
      'تم حفظ طلب التعيين في العرض التجريبي. يُرجى إعادة التحميل والتحقق من الحالة.';

  @override
  String get assignDoneCloud =>
      'تم قبول طلب التعيين من Microsoft. يُرجى إعادة التحميل والتحقق من الحالة.';

  @override
  String get scanNameTitle => 'مسح اسم الجهاز';

  @override
  String get useScannedNameTitle => 'استخدام الاسم الممسوح؟';

  @override
  String useScannedNameBody(Object name) {
    return 'مسودة جديدة: $name\n\nلا يوجد تغيير في السحابة بعد.';
  }

  @override
  String get autopilotConfigTitle => 'تكوين Autopilot';

  @override
  String get autopilotConfigIntro =>
      'القيم المستهدفة للنشر. يبقى الرقم التسلسلي ومعرّف الأجهزة دون تغيير.';

  @override
  String get plannedNameLabel => 'اسم جهاز Windows المخطط له';

  @override
  String get plannedNameHelper => 'فارغ = التسمية بواسطة ملف تعريف النشر';

  @override
  String get scanNameTooltip => 'قراءة اسم الجهاز من رمز QR / الباركود';

  @override
  String get groupTagLabel => 'علامة المجموعة';

  @override
  String get reviewSave => 'مراجعة التغييرات وحفظها';

  @override
  String get reloadCloudState => 'إعادة تحميل حالة السحابة';

  @override
  String get autopilotUserTitle => 'مستخدم Autopilot';

  @override
  String get noDisplayName => 'لم يتم تعيين اسم عرض';

  @override
  String get noUserAssigned => 'لم يتم تعيين مستخدم';

  @override
  String get selectUser => 'تحديد مستخدم';

  @override
  String get removeAssignment => 'إزالة التعيين';

  @override
  String get identityTitle => 'الهوية وحالة الإدارة الحالية';

  @override
  String get labelAutopilotId => 'معرّف Autopilot';

  @override
  String get labelSerialReadOnly => 'الرقم التسلسلي (للقراءة فقط)';

  @override
  String get labelEnrollmentState => 'حالة التسجيل';

  @override
  String contextNotLoaded(Object error) {
    return 'لم يتم تحميل بيانات Intune/Entra بالكامل: $error';
  }

  @override
  String get noIntuneRecord =>
      'لا يوجد سجل Intune بعد، أو تم حذف السجل المرتبط. قد يكون هذا طبيعيًا أثناء التهيئة المسبقة.';

  @override
  String get labelCurrentName => 'الاسم الحالي';

  @override
  String get labelOs => 'نظام التشغيل';

  @override
  String get labelCompliance => 'التوافق';

  @override
  String get labelLastSync => 'آخر مزامنة';

  @override
  String get labelIntuneUser => 'مستخدم Intune';

  @override
  String get noEntraIdentity => 'لم يتم العثور على هوية جهاز Entra بعد.';

  @override
  String get labelDisplayName => 'اسم العرض';

  @override
  String get labelDeviceId => 'معرّف الجهاز';

  @override
  String get labelJoinType => 'نوع الانضمام';

  @override
  String get labelEnabled => 'ممكَّن';

  @override
  String get pickerTitle => 'البحث عن المستخدمين في المستأجر';

  @override
  String get pickerLabel => 'الاسم أو UPN (بداية الاسم)';

  @override
  String get pickerLimit => '25 نتيجة كحد أقصى. حسّن البحث عند الحاجة.';

  @override
  String get pickerSearch => 'بحث';

  @override
  String get scanCodeTitle => 'مسح الرمز';

  @override
  String get scanNotice =>
      'لا تبدأ الكاميرا إلا بعد السماح بذلك. يتم فك ترميز رموز QR والباركود على هذا الجهاز. لا يتم تحميل أي صور ولا يتم تطبيق أي تغييرات تلقائيًا.';

  @override
  String get startCamera => 'تشغيل الكاميرا';

  @override
  String get captureDecode => 'التقاط وفك الترميز';

  @override
  String get stopCamera => 'إيقاف الكاميرا';

  @override
  String get importImage => 'استيراد صورة';

  @override
  String get manualTitle => 'ماسح ضوئي للأجهزة أو إدخال يدوي';

  @override
  String get manualHint =>
      'تكتب الماسحات الضوئية عبر USB وBluetooth في هذا الحقل وتنتهي عادةً بالضغط على Enter.';

  @override
  String get codeContentLabel => 'محتوى الرمز';

  @override
  String get codeContentHint => 'الرقم التسلسلي أو اسم الجهاز أو نص QR';

  @override
  String get useText => 'استخدام النص';

  @override
  String get cameraPreview => 'معاينة الكاميرا';

  @override
  String get cameraOff => 'الكاميرا متوقفة';

  @override
  String get imageTypeLabel => 'صورة الرمز';

  @override
  String get statusUnauthorized =>
      'انتهت صلاحية الجلسة. يُرجى تسجيل الدخول مرة أخرى.';

  @override
  String get statusForbidden =>
      'الإذن مفقود. تحقق من موافقة المسؤول ودور Intune والترخيص.';

  @override
  String get statusNotFound =>
      'لم يتم العثور على الجهاز. تحقق من الرمز ومن المستأجر النشط.';

  @override
  String get statusConflict => 'تعارض مع تغيير آخر. أعد تحميل الجهاز.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'تقوم Microsoft بتقييد الطلبات. أعد المحاولة بعد $seconds ثانية.';
  }

  @override
  String get statusThrottledSoon =>
      'تقوم Microsoft بتقييد الطلبات. أعد المحاولة بعد بضع ثوانٍ.';

  @override
  String get statusRejected =>
      'رفض Microsoft Graph الطلب. أعد التحميل قبل إعادة محاولة التغييرات.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' معرّف الطلب: $requestId';
  }

  @override
  String get msgGuidInvalid => 'يُرجى إدخال GUID صالح.';

  @override
  String get msgDeviceNameInvalid =>
      'من 1 إلى 15 حرفًا: أحرف وأرقام وواصلة، وليس أرقامًا فقط.';

  @override
  String get msgGroupTagTooLong => 'علامة المجموعة: 128 حرفًا كحد أقصى.';

  @override
  String get msgNoControlCharacters => 'أحرف التحكم غير مسموح بها.';

  @override
  String get msgControlCharactersNotAllowed => 'أحرف التحكم غير مسموح بها.';

  @override
  String get msgScanEmpty => 'يُرجى إدخال رمز أو مسحه.';

  @override
  String get msgScanTooLarge => 'الرمز كبير جدًا (16 كيلوبايت كحد أقصى).';

  @override
  String get msgPickerQueryTooShort => 'يُرجى إدخال حرفين على الأقل.';

  @override
  String get msgSearchTooShort => 'أدخل حرفين على الأقل للبحث.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'الرمز فارغ أو كبير جدًا (16 كيلوبايت كحد أقصى).';

  @override
  String get msgMultiBlockUnsupported =>
      'رموز QR متعددة الكتل غير مدعومة. امسح الرقم التسلسلي بدلًا من ذلك.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'حقل غير صالح في رمز الجهاز: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId في رمز QR ليس GUID صالحًا.';

  @override
  String get msgTenantIdInvalid => 'TenantId في رمز QR ليس GUID صالحًا.';

  @override
  String get msgCodeWithoutIdentifier =>
      'لم يتم العثور على ZtdId أو SerialNumber أو DeviceName في رمز QR.';

  @override
  String get msgTextCodeInvalid =>
      'الرمز النصي طويل جدًا أو يحتوي على أحرف تحكم.';

  @override
  String get msgUrlRejected =>
      'عناوين الويب ليست رموز أجهزة ولا يتم فتحها أبدًا.';

  @override
  String get msgJsonInvalid => 'لا يحتوي رمز QR على JSON صالح.';

  @override
  String get msgJsonObjectRequired => 'يجب أن يحتوي رمز الجهاز على كائن JSON.';

  @override
  String get msgTenantMismatch =>
      'رمز QR هذا ينتمي إلى مستأجر مختلف. لم يتم إرسال أي طلب.';

  @override
  String get msgNameOnlyCode =>
      'يحتوي الرمز على اسم الجهاز فقط. يُرجى مسح الرقم التسلسلي أو رمز التهيئة المسبقة.';

  @override
  String get msgNoNameInCode =>
      'لا يوجد اسم جهاز في هذا الرمز. يُرجى مسح ملصق الاسم.';

  @override
  String get msgGuidsRequired =>
      'يجب أن يكون معرّف المستأجر ومعرّف العميل من نوع GUID صالح.';

  @override
  String get msgInvalidCallback =>
      'عنوان معاودة الاتصال لتسجيل الدخول غير صالح.';

  @override
  String get msgBrowserNotOpened => 'تعذّر فتح متصفح النظام.';

  @override
  String get msgSignInExpired => 'انتهت صلاحية تسجيل الدخول.';

  @override
  String get msgSignInUnmatched => 'تعذّرت مطابقة استجابة تسجيل الدخول.';

  @override
  String msgSignInRejected(Object error) {
    return 'تم رفض تسجيل الدخول إلى Microsoft: $error. تحقق من المستأجر والأذونات والوصول المشروط.';
  }

  @override
  String get msgNoAuthCode => 'لم تُرجع Microsoft رمز تفويض.';

  @override
  String get msgSignInDiscarded => 'تم تجاهل عملية تسجيل الدخول هذه.';

  @override
  String msgSignInCancelled(Object code) {
    return 'تم إلغاء تسجيل الدخول أو حدث خطأ في المتصفح ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'لا يوجد اتصال بالشبكة لتسجيل الدخول.';

  @override
  String get msgSignInUnreachable =>
      'تعذّر الوصول إلى تسجيل الدخول إلى Microsoft.';

  @override
  String get msgSignInTimeout => 'انتهت مهلة تسجيل الدخول إلى Microsoft.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'فشل طلب الرمز المميز (HTTP $status). سجّل الدخول مرة أخرى وتحقق من موافقة المسؤول.';
  }

  @override
  String get msgTokenInvalid => 'استجابة رمز مميز غير صالحة من Microsoft.';

  @override
  String get msgTokenIncomplete => 'استجابة رمز مميز غير مكتملة من Microsoft.';

  @override
  String get msgSessionExpired =>
      'انتهت صلاحية الجلسة. يُرجى تسجيل الدخول مرة أخرى.';

  @override
  String get msgSessionEnded => 'انتهت جلسة التطبيق بالفعل.';

  @override
  String get msgRenewNoNetwork => 'لا يوجد اتصال لتجديد تسجيل الدخول.';

  @override
  String get msgRenewUnreachable =>
      'تعذّر الوصول إلى خدمة تسجيل الدخول. أعد المحاولة.';

  @override
  String get msgRenewTimeout => 'انتهت مهلة تجديد الجلسة.';

  @override
  String get msgSignInResponseInvalid =>
      'استجابة تسجيل الدخول غير صالحة. أعد المحاولة.';

  @override
  String get msgConfigLoadFailed =>
      'تعذّر تحميل التكوين المحفوظ. أدخل المعرّفات مرة أخرى.';

  @override
  String get msgConfigSaveFailed => 'تعذّر حفظ التكوين.';

  @override
  String get msgConfigDeleteFailed => 'تعذّر حذف التكوين المحفوظ.';

  @override
  String get msgUntrustedEndpoint => 'تم حظر عنوان متابعة Graph غير موثوق به.';

  @override
  String get msgInvalidDeviceId =>
      'معرّف الجهاز غير صالح. لم يتم إرسال أي طلب.';

  @override
  String get msgGraphNoNetwork =>
      'لا يوجد اتصال بالشبكة. لم يتم تأكيد التغييرات، أعد التحميل قبل إعادة المحاولة.';

  @override
  String get msgGraphUnreachable =>
      'تعذّر الوصول إلى Graph. أعد التحميل قبل الحفظ مرة أخرى.';

  @override
  String get msgGraphTimeout =>
      'انتهت المهلة. ربما طبّق الخادم التغييرات بالفعل. يُرجى إعادة التحميل.';

  @override
  String get msgGraphUnreadable => 'تعذّرت قراءة استجابة Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'تنسيق بيانات غير متوقع من Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'لم يتم العثور على الجهاز التجريبي.';

  @override
  String get msgConfigChanged =>
      'تم تغيير التكوين في هذه الأثناء. يُرجى إعادة التحميل ومراجعة المسودة مرة أخرى.';

  @override
  String get msgAssignmentChanged =>
      'تم تغيير تعيين المستخدم في هذه الأثناء. يُرجى إعادة التحميل.';

  @override
  String get msgNoUsersFound => 'لم يتم العثور على مستخدمين.';

  @override
  String get msgImageFormat => 'يُرجى استخدام صورة بتنسيق PNG أو JPEG.';

  @override
  String get msgImageTooLarge =>
      'الصورة غير صالحة أو كبيرة جدًا (25 ميغابكسل كحد أقصى).';

  @override
  String get msgImageCorrupt => 'ملف الصورة تالف أو غير مدعوم.';

  @override
  String get msgImageUnreadable => 'تعذّرت قراءة الصورة.';

  @override
  String get msgNoCodeFound =>
      'لم يتم العثور على رمز QR أو باركود قابل للقراءة. اقترب أكثر وتجنب الانعكاس وأعد المحاولة.';

  @override
  String get msgCameraNotFound =>
      'لم يتم العثور على كاميرا. استخدم استيراد الصورة بدلًا من ذلك.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'الكاميرا غير متاحة ($code).';
  }

  @override
  String get msgImageFileTooLarge =>
      'الصورة كبيرة جدًا. الحد الأقصى 20 ميغابايت.';

  @override
  String get msgImageFileUnopenable => 'تعذّر فتح ملف الصورة.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'تحديد الصورة غير متاح ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'فشل الالتقاط ($code).';
  }

  @override
  String get msgCaptureProcessFailed => 'تعذّرت معالجة اللقطة المؤقتة.';

  @override
  String get msgCaptureDeleteFailed =>
      'تعذّر حذف اللقطة المؤقتة. تحقق من ذاكرة التخزين المؤقت للتطبيق.';

  @override
  String get msgFieldRequired => 'هذا الحقل مطلوب.';

  @override
  String get msgInvalidCredentials => 'اسم المستخدم أو كلمة المرور غير صالحة.';

  @override
  String get msgMfaRequired =>
      'يتطلب هذا الحساب المصادقة متعددة العوامل. استخدم \"تسجيل دخول المستخدم (المتصفح)\" بدلًا من ذلك.';

  @override
  String get msgConditionalAccessBlocked =>
      'حظرت سياسة الوصول المشروط تسجيل الدخول. استخدم \"تسجيل دخول المستخدم (المتصفح)\" أو اتصل بالمسؤول.';

  @override
  String get msgConsentRequired =>
      'الموافقة على أذونات التطبيق مفقودة. اطلب من المسؤول منح موافقة المسؤول.';

  @override
  String get msgClientSecretInvalid =>
      'سر العميل غير صالح. أدخل قيمة السر وليس معرّف السر.';

  @override
  String get msgClientSecretExpired =>
      'انتهت صلاحية سر العميل. أنشئ سرًا جديدًا في تسجيل التطبيق.';

  @override
  String get msgAppNotFound =>
      'تطبيق تسجيل الدخول غير متاح في هذا المستأجر. اطلب من المسؤول السماح به، أو استخدم تسجيل الدخول عبر المتصفح مع تسجيل التطبيق الخاص بك.';

  @override
  String get msgTenantNotFound =>
      'لم يتم العثور على المستأجر. تحقق من معرّف المستأجر أو من نطاق اسم المستخدم.';

  @override
  String get msgUsernameInvalid =>
      'أدخل اسم المستخدم بالصيغة name@company.com حتى يمكن العثور على المستأجر.';

  @override
  String get msgPublicClientFlowDisabled =>
      'فعّل \"السماح بتدفقات العميل العام\" في تسجيل التطبيق لاستخدام اسم المستخدم وكلمة المرور.';

  @override
  String get msgCredentialStoreFailed =>
      'تعذّر حفظ بيانات الاعتماد أو قراءتها بشكل آمن على هذا الجهاز.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get settingsTooltip => 'الإعدادات';

  @override
  String get authSectionTitle => 'طريقة المصادقة';

  @override
  String get authInteractiveTitle => 'تسجيل دخول المستخدم (المتصفح)';

  @override
  String get authInteractiveBody =>
      'سجّل الدخول بحساب العمل في Microsoft في متصفح النظام. يدعم MFA والوصول المشروط. موصى به.';

  @override
  String get authPasswordTitle => 'اسم المستخدم وكلمة المرور';

  @override
  String get authPasswordBody =>
      'سجّل الدخول باسم المستخدم وكلمة المرور مباشرةً في التطبيق. لا حاجة إلى معرّف المستأجر أو معرّف التطبيق: يتم العثور على المستأجر من اسم المستخدم.';

  @override
  String get authPasswordWarning =>
      'لا توصي Microsoft بهذا التدفق. إذا كان الحساب يتطلب MFA، يتابع التطبيق تلقائيًا بتسجيل الدخول بالرمز. قد تحظره سياسات الوصول المشروط أو مؤسستك، ويجب السماح بتطبيق Microsoft Graph Command Line Tools. استخدم تسجيل الدخول عبر المتصفح كلما أمكن.';

  @override
  String get authDeviceCodeTitle => 'تسجيل دخول المستخدم بالرمز (MFA)';

  @override
  String get authDeviceCodeBody =>
      'سجّل الدخول بحساب العمل في Microsoft على أي جهاز، بما في ذلك المصادقة متعددة العوامل (MFA). لا حاجة إلى معرّف المستأجر أو معرّف التطبيق: يتم العثور على المستأجر من اسم المستخدم.';

  @override
  String get authDeviceCodeShort => 'تسجيل الدخول بالرمز (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'أدخل اسم المستخدم. ستحصل على رمز قصير وتسجّل الدخول في صفحة Microsoft، بما في ذلك المصادقة متعددة العوامل. لا يتم إدخال كلمة المرور في هذا التطبيق أبدًا.';

  @override
  String get clientSecretNoteDeviceCode =>
      'يستخدم عميل Microsoft Graph Command Line Tools العام. MFA مدعوم. تحظر بعض المؤسسات طريقة تسجيل الدخول هذه عبر الوصول المشروط.';

  @override
  String get signInDeviceCode => 'تسجيل الدخول بالرمز';

  @override
  String get deviceCodeDialogTitle => 'تسجيل الدخول برمز';

  @override
  String deviceCodeInstruction(Object url) {
    return 'افتح $url على أي جهاز وأدخل هذا الرمز. ثم سجّل الدخول وأكّد المصادقة متعددة العوامل إذا طُلب منك ذلك.';
  }

  @override
  String get deviceCodeMfaNote =>
      'يتطلب هذا الحساب المصادقة متعددة العوامل، لذلك يتابع تسجيل الدخول برمز.';

  @override
  String get deviceCodeOpen => 'فتح صفحة تسجيل الدخول';

  @override
  String get deviceCodeCopy => 'نسخ الرمز';

  @override
  String get deviceCodeCopied => 'تم نسخ الرمز.';

  @override
  String get deviceCodeWaiting => 'في انتظار إكمال تسجيل الدخول …';

  @override
  String get deviceCodeCodeLabel => 'رمز تسجيل الدخول';

  @override
  String get msgDeviceCodeExpired =>
      'انتهت صلاحية الرمز قبل إكمال تسجيل الدخول. أعد المحاولة.';

  @override
  String get msgDeviceCodeDeclined => 'تم رفض تسجيل الدخول.';

  @override
  String get authEnterpriseTitle => 'تطبيق المؤسسة (سر العميل)';

  @override
  String get authEnterpriseBody =>
      'اتصل بصفة التطبيق نفسه باستخدام تسجيل تطبيق وسر عميل. يستخدم أذونات التطبيق دون مستخدم مسجَّل الدخول.';

  @override
  String get authEnterpriseWarning =>
      'يمنح سر العميل وصولًا على مستوى التطبيق. استخدم تسجيل تطبيق مخصصًا بأقل الامتيازات، وقم بتدوير السر بانتظام، وامنح موافقة المسؤول على أذونات التطبيق.';

  @override
  String get credentialsSectionTitle => 'بيانات الاعتماد';

  @override
  String get saveCredentialsTitle => 'حفظ بيانات الاعتماد على هذا الجهاز';

  @override
  String get saveCredentialsBody =>
      'يخزّن اسم المستخدم وكلمة المرور أو سر العميل بشكل مشفّر في سلسلة مفاتيح النظام أو مخزن المفاتيح حتى لا تضطر إلى كتابتها مرة أخرى. متوقف افتراضيًا.';

  @override
  String get savedCredentialsPresent =>
      'بيانات الاعتماد محفوظة على هذا الجهاز.';

  @override
  String get savedCredentialsNone => 'لا توجد بيانات اعتماد محفوظة.';

  @override
  String get deleteCredentials => 'حذف بيانات الاعتماد المحفوظة';

  @override
  String get credentialsDeleted => 'تم حذف بيانات الاعتماد المحفوظة.';

  @override
  String get languageSectionTitle => 'اللغة';

  @override
  String authMethodLabel(Object method) {
    return 'المصادقة: $method';
  }

  @override
  String get changeAuth => 'تغيير';

  @override
  String get authInteractiveShort => 'تسجيل دخول المستخدم';

  @override
  String get authPasswordShort => 'اسم المستخدم وكلمة المرور';

  @override
  String get authEnterpriseShort => 'تطبيق المؤسسة';

  @override
  String get usernameLabel => 'اسم المستخدم (UPN)';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get clientSecretLabel => 'قيمة سر العميل';

  @override
  String get showSecret => 'إظهار';

  @override
  String get hideSecret => 'إخفاء';

  @override
  String get loginIntroPassword =>
      'سجّل الدخول بحساب العمل في Microsoft. يتم العثور على المستأجر من اسم المستخدم. تُرسل كلمة المرور مباشرةً إلى Microsoft ولا يتم تخزينها إلا إذا فعّلت الحفظ في الإعدادات.';

  @override
  String get loginIntroEnterprise =>
      'اتصل باستخدام تسجيل تطبيق المؤسسة. يُرسل سر العميل مباشرةً إلى Microsoft ولا يتم تخزينه إلا إذا فعّلت الحفظ في الإعدادات.';

  @override
  String get clientSecretNotePassword =>
      'يستخدم عميل Microsoft Graph Command Line Tools العام من Microsoft، ولا حاجة إلى تسجيل تطبيق. بدون MFA. يحصل التطبيق على الأذونات المفوّضة فقط.';

  @override
  String get clientSecretNoteEnterprise =>
      'يتطلب تسجيل تطبيق بأذونات التطبيق وموافقة المسؤول. يعمل التطبيق دون مستخدم مسجَّل الدخول.';

  @override
  String get signInEnterprise => 'الاتصال بتطبيق المؤسسة';

  @override
  String enterpriseUser(Object clientId) {
    return 'تطبيق المؤسسة $clientId';
  }

  @override
  String get rememberNote =>
      'يتم حفظ بيانات الاعتماد بشكل آمن بعد تسجيل دخول ناجح (راجع الإعدادات).';

  @override
  String get msgBiometricUnsupported =>
      'لا يحتوي هذا الجهاز على بصمة أو وجه أو قفل شاشة يمكن للتطبيق استخدامه.';

  @override
  String get msgBiometricNotEnrolled =>
      'لم يتم إعداد بصمة أو وجه أو قفل شاشة على هذا الجهاز. أعدّ واحدًا في إعدادات الجهاز أولًا.';

  @override
  String get msgBiometricFailed =>
      'تعذّر التحقق من الهوية. يُرجى المحاولة مرة أخرى.';

  @override
  String get msgBiometricLockedOut =>
      'محاولات فاشلة كثيرة جدًا. انتظر لحظة أو افتح قفل الجهاز برقم PIN الخاص به، ثم أعد المحاولة.';

  @override
  String get appProtectionSectionTitle => 'حماية التطبيق';

  @override
  String get appLockTitle => 'فتح القفل بالقياسات الحيوية';

  @override
  String get appLockBody =>
      'يلزم استخدام بصمة الإصبع أو الوجه أو رقم PIN الخاص بالجهاز لفتح التطبيق. تبقى بيانات الاعتماد المحفوظة مقفلة إلى أن تفتح قفل التطبيق.';

  @override
  String get appLockEnableReason => 'أكّد هويتك لتشغيل قفل التطبيق';

  @override
  String get appLockDisableReason => 'أكّد هويتك لإيقاف قفل التطبيق';

  @override
  String get appLockEnabledNote => 'قفل التطبيق قيد التشغيل.';

  @override
  String get appLockDisabledNote => 'قفل التطبيق متوقف.';

  @override
  String get appLockTimeoutTitle => 'قفل التطبيق';

  @override
  String get lockTimeoutImmediately => 'فورًا عند مغادرة التطبيق';

  @override
  String get lockTimeoutOneMinute => 'بعد دقيقة واحدة';

  @override
  String get lockTimeoutFiveMinutes => 'بعد 5 دقائق';

  @override
  String get lockTimeoutFifteenMinutes => 'بعد 15 دقيقة';

  @override
  String get saveCredentialsLockHint =>
      'نصيحة: فعّل قفل التطبيق ضمن \"حماية التطبيق\" حتى لا يمكن استخدام بيانات الاعتماد المحفوظة إلا بعد فتح قفل التطبيق.';

  @override
  String get lockTitle => 'التطبيق مقفل';

  @override
  String get lockBody =>
      'تحقق من هويتك لفتح التطبيق وبيانات الاعتماد المحفوظة.';

  @override
  String get lockUnlockButton => 'فتح القفل';

  @override
  String get lockUnlockReason => 'فتح قفل تطبيق Autopilot Companion';

  @override
  String get lockResetLink => 'تعذّر فتح القفل؟ إعادة تعيين التطبيق';

  @override
  String get lockResetTitle => 'إعادة تعيين التطبيق؟';

  @override
  String get lockResetBody =>
      'يؤدي هذا إلى حذف بيانات الاعتماد المحفوظة ومعرّفات المستأجر والتطبيق المحفوظة وإيقاف قفل التطبيق. يتم الاحتفاظ باللغة وطريقة تسجيل الدخول.';

  @override
  String get lockResetConfirm => 'حذف البيانات وإعادة التعيين';

  @override
  String get loginAppTitle => 'تطبيق مصاحب لـ Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'ابحث عن أجهزة Windows Autopilot باستخدام رمز QR أو الباركود وأعدّها للتهيئة المسبقة (white glove): اسم الجهاز وعلامة المجموعة والمستخدم المعيَّن.';

  @override
  String get loginRefsTitle => 'مبني على';

  @override
  String get loginRefsIntro =>
      'خليفة تطبيق Xamarin النموذجي من Microsoft، مع إضافات مستوحاة من إصدار Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (تطبيق نموذجي من Microsoft، مؤرشف)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (مدونة Mike’s MDM)';

  @override
  String get loginDisclaimer =>
      'تطبيق مستقل من Carecon. غير مرتبط بـ Microsoft ولا معتمد منها ولا مدعوم من قبلها. Microsoft وIntune وWindows وEntra علامات تجارية لمجموعة شركات Microsoft.';

  @override
  String get openInBrowser => 'فتح في المتصفح';

  @override
  String get navApps => 'التطبيقات';

  @override
  String get appsTitle => 'البحث عن تطبيقات Intune';

  @override
  String get appsIntro =>
      'أدخل معرّف تطبيق من سجل Intune Management Extension أو جزءًا من اسم التطبيق. يعرض هذا التطبيق الذي يقف وراء المعرّف، على سبيل المثال عند فشل Enrollment Status Page (ESP).';

  @override
  String get appsSearchHint => 'معرّف التطبيق أو اسمه';

  @override
  String get appsSearchAction => 'بحث عن التطبيقات';

  @override
  String get appsPaste => 'لصق من الحافظة';

  @override
  String appsResultCount(Object count) {
    return 'النتائج: $count';
  }

  @override
  String get appsEmptyTitle => 'لم يتم العثور على تطبيق';

  @override
  String get appsEmptyBody =>
      'تحقق من المعرّف أو الاسم. يحتاج الحساب إلى إذن لقراءة تطبيقات Intune.';

  @override
  String get appsIdLabel => 'معرّف التطبيق';

  @override
  String get appsCopyId => 'نسخ معرّف التطبيق';

  @override
  String get appsIdCopied => 'تم نسخ معرّف التطبيق.';

  @override
  String get appsAssigned => 'معيَّن';

  @override
  String get appsNotAssigned => 'غير معيَّن';

  @override
  String appsPublisher(Object publisher) {
    return 'الناشر: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'تاريخ الإنشاء: $date';
  }

  @override
  String appsModified(Object date) {
    return 'تاريخ التعديل: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'أدخل معرّف تطبيق (GUID) أو حرفين على الأقل من اسم التطبيق.';

  @override
  String get msgIntuneAppNotFound =>
      'لم يتم العثور على تطبيق Intune بهذا المعرّف.';

  @override
  String get msgInvalidAppId => 'معرّف التطبيق غير صالح. لم يتم إرسال أي طلب.';

  @override
  String get groupTagsLoading => 'جارٍ تحميل علامات المجموعة من Intune …';

  @override
  String get groupTagsReload => 'إعادة تحميل علامات المجموعة';

  @override
  String get groupTagHelper =>
      'يمكن تحديد علامات المجموعة المستخدمة بالفعل في Intune فقط. تتطلب العلامة الجديدة تأكيدك.';

  @override
  String get groupTagAddNew => 'إضافة علامة مجموعة جديدة …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (جديدة)';
  }

  @override
  String get groupTagNewTitle => 'علامة مجموعة جديدة';

  @override
  String get groupTagNewLabel => 'اسم علامة المجموعة الجديدة';

  @override
  String get groupTagNewContinue => 'متابعة';

  @override
  String get groupTagConfirmTitle => 'إنشاء علامة مجموعة جديدة؟';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” غير مستخدمة بعد من قبل أي جهاز Autopilot في هذا المستأجر. سيتم إنشاؤها عند حفظ التغييرات. تحقق من الإملاء، لأن المجموعات الديناميكية وتعيينات Autopilot تعتمد على العلامة.';
  }

  @override
  String get groupTagConfirmAction => 'إنشاء العلامة';

  @override
  String get navEnroll => 'تسجيل';

  @override
  String get enrollTitle => 'تسجيل أجهزة جديدة';

  @override
  String get enrollIntro =>
      'سجّل جهازًا جديدًا في Windows Autopilot باستخدام تجزئة الأجهزة الخاصة به، كما يفعل Get-WindowsAutopilotInfo -Online، وانتظر حتى يصبح كل شيء جاهزًا.';

  @override
  String get enrollGuideTitle => 'خطوة بخطوة';

  @override
  String get enrollStep1Title => 'افتح نافذة الأوامر على الجهاز الجديد';

  @override
  String get enrollStep1Body =>
      'أثناء إعداد Windows (OOBE) اضغط على Shift+F10، ثم اكتب powershell واضغط على Enter. على جهاز يعمل بالفعل، افتح Windows PowerShell كمسؤول.';

  @override
  String get enrollStep2Title => 'ثبّت البرنامج النصي';

  @override
  String get enrollStep2Body =>
      'نفّذ هذا الأمر. يثبّت النسخة المجتمعية من Get-WindowsAutopilotInfo التي يمكنها عرض تجزئة الأجهزة على شكل رموز QR.';

  @override
  String get enrollStep3Title => 'أنشئ تجزئة الأجهزة';

  @override
  String get enrollStep3Body =>
      'نفّذ البرنامج النصي مع -QRCode. يقرأ تجزئة الأجهزة ويعرضها على شكل سلسلة من رموز QR على شاشة الجهاز الجديد. علامة المجموعة والمستخدم الأساسي واسم الجهاز والمجموعات معاملات اختيارية؛ ويمكنك أيضًا اختيارها في التطبيق.';

  @override
  String get enrollStep4Title => 'امسح تجزئة الأجهزة ضوئيًا';

  @override
  String get enrollStep4Body =>
      'اضغط على “مسح تجزئة الأجهزة” ووجّه الكاميرا إلى رموز QR. الترتيب غير مهم. يمكنك أيضًا استيراد ملف CSV الخاص بـ Get-WindowsAutopilotInfo أو لصق نصه.';

  @override
  String get enrollStep5Title =>
      'عيّن علامة المجموعة والمستخدم الأساسي والمجموعات';

  @override
  String get enrollStep5Body =>
      'تحقق مما حملته رموز QR واختر علامة المجموعة والمستخدم الأساسي ومجموعات الجهاز الجديد. ثم أضف الجهاز إلى قائمة الانتظار. كرّر الخطوات من 3 إلى 5 لكل جهاز آخر.';

  @override
  String get enrollStep6Title => 'ابدأ قائمة الانتظار وانتظر حتى تكتمل';

  @override
  String get enrollStep6Body =>
      'ابدأ قائمة الانتظار. يستورد التطبيق جميع الأجهزة في وقت واحد وينتظر حتى تُسجَّل ثم يطبّق اختياراتك. تعرض قائمة الانتظار حالة كل جهاز. يمكنك تخطي الانتظار أو مغادرة الصفحة؛ تستمر عمليات التسجيل ما دام التطبيق مفتوحًا. يستغرق ذلك عادةً بضع دقائق.';

  @override
  String get enrollStep7Title => 'أعد التشغيل وتابع مع Autopilot';

  @override
  String get enrollStep7Body =>
      'عندما تعلن قائمة الانتظار أن جهازًا جاهز، أعد تشغيل ذلك الجهاز وتابع نشر Autopilot.';

  @override
  String get enrollCopy => 'نسخ';

  @override
  String get enrollCopied => 'تم النسخ إلى الحافظة.';

  @override
  String get enrollScanButton => 'مسح تجزئة الأجهزة';

  @override
  String get enrollDemoSample => 'استخدام تجزئة أجهزة نموذجية (تجريبي)';

  @override
  String get hashScanTitle => 'مسح تجزئة الأجهزة';

  @override
  String get hashScanNotice =>
      'وجّه الكاميرا إلى رموز QR على الجهاز الجديد. كل رمز هو جزء واحد من تجزئة الأجهزة. الترتيب غير مهم، ويتم تجاهل الرموز المكررة.';

  @override
  String hashProgress(Object received, Object total) {
    return 'الجزء $received من $total';
  }

  @override
  String get hashWaitingFirst => 'في انتظار الرمز الأول …';

  @override
  String get hashImportCsv => 'استيراد ملف CSV';

  @override
  String get hashCsvTypeLabel => 'ملف CSV أو ملف نصي';

  @override
  String get hashManualHint =>
      'أو الصق نص CSV الخاص بـ Get-WindowsAutopilotInfo، أو نص أحد الرموز.';

  @override
  String get hashManualLabel => 'بيانات تجزئة الأجهزة';

  @override
  String get enrollNewDeviceTitle => 'جهاز جديد';

  @override
  String get enrollSerialLabel => 'الرقم التسلسلي';

  @override
  String enrollHashLength(Object length) {
    return 'تجزئة الأجهزة: $length حرفًا';
  }

  @override
  String get enrollSettingsIntro =>
      'اختر ما سيحصل عليه الجهاز. كل ذلك اختياري. القيم القادمة من رموز QR مملوءة مسبقًا.';

  @override
  String enrollPlannedName(Object name) {
    return 'اسم الجهاز المخطط له: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'علامة المجموعة “$tag” الواردة من رموز QR غير مستخدمة بعد في هذا المستأجر.';
  }

  @override
  String get enrollTagFromCodeAction => 'مراجعة علامة المجموعة الجديدة';

  @override
  String enrollPrefillMissing(Object items) {
    return 'لم يتم العثور عليها في هذا المستأجر، يُرجى الاختيار مرة أخرى: $items';
  }

  @override
  String get enrollUserTitle => 'المستخدم الأساسي';

  @override
  String get enrollUserNone => 'بدون مستخدم أساسي';

  @override
  String get enrollGroupsTitle => 'المجموعات';

  @override
  String get enrollGroupsHelp =>
      'تتم إضافة الجهاز إلى مجموعات الأمان هذه بمجرد تسجيله. لا تُعرض المجموعات ذات العضوية الديناميكية.';

  @override
  String get enrollNoGroups => 'لم يتم تحديد أي مجموعات';

  @override
  String get enrollAddGroup => 'إضافة مجموعة';

  @override
  String get enrollRemoveGroup => 'إزالة المجموعة';

  @override
  String get groupPickerTitle => 'البحث عن مجموعات في المستأجر';

  @override
  String get groupPickerLabel => 'اسم المجموعة (بداية الاسم)';

  @override
  String get groupPickerLimit => '25 نتيجة كحد أقصى. دقّق البحث عند الحاجة.';

  @override
  String get enrollStart => 'إضافة إلى قائمة الانتظار';

  @override
  String get enrollConfirmTitle => 'بدء التسجيل؟';

  @override
  String get enrollConfirmAction => 'بدء';

  @override
  String get enrollStepCheck => 'التحقق من أن الجهاز غير مسجّل بعد';

  @override
  String get enrollStepImport => 'استيراد تجزئة الأجهزة';

  @override
  String get enrollStepRegister => 'انتظار تسجيل Autopilot';

  @override
  String get enrollStepGroupTag => 'تعيين علامة المجموعة واسم الجهاز المخطط له';

  @override
  String get enrollStepUser => 'تعيين المستخدم الأساسي';

  @override
  String get enrollStepGroups => 'إضافة الجهاز إلى المجموعات';

  @override
  String get enrollStepProfile => 'انتظار ملف تعريف النشر';

  @override
  String get enrollStatusWaiting => 'في الانتظار';

  @override
  String get enrollStatusRunning => 'قيد التنفيذ';

  @override
  String get enrollStatusDone => 'تم';

  @override
  String get enrollStatusFailed => 'فشل';

  @override
  String get enrollStatusSkipped => 'تم تخطيه';

  @override
  String get enrollSkipWait => 'لا تنتظر أكثر';

  @override
  String get enrollIncompleteTitle => 'انتهى التسجيل مع وجود مشكلات';

  @override
  String get enrollIncompleteBody =>
      'افتح الأجهزة التي تحتاج إلى انتباه وتحقق من الخطوات المعلّمة بأنها فشلت. قد يكون الجهاز مسجلًا مع ذلك؛ يمكنك إنهاء الباقي في صفحة الجهاز.';

  @override
  String get enrollOpenDevice => 'فتح صفحة الجهاز';

  @override
  String get enrollWaitAgain => 'انتظار ملف التعريف مجددًا';

  @override
  String get msgHashFormatInvalid =>
      'هذه ليست بيانات تجزئة أجهزة من Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'الرقم التسلسلي في بيانات تجزئة الأجهزة مفقود أو غير صالح.';

  @override
  String get msgHashDataInvalid =>
      'تجزئة الأجهزة غير مكتملة أو ليست بيانات Base64 صالحة.';

  @override
  String get msgHashPartInvalid =>
      'رمز QR هذا ليس جزءًا صالحًا من تجزئة الأجهزة.';

  @override
  String get msgHashPartsMismatch =>
      'الأجزاء الممسوحة ضوئيًا غير متوافقة. امسح السلسلة من البداية مرة أخرى.';

  @override
  String get msgNoGroupsFound => 'لم يتم العثور على مجموعات.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'يوجد جهاز بالرقم التسلسلي $serial مسجّل بالفعل في Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'رفضت Microsoft تجزئة الأجهزة: $error (الرمز $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'استغرق هذا وقتًا طويلًا. قد يكتمل الاستيراد في الخلفية؛ تحقق من قائمة الأجهزة لاحقًا.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'تعذّرت إضافة الجهاز إلى المجموعة “$group”. لا يمكن للمجموعات الديناميكية قبول الأعضاء مباشرةً.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'كائن جهاز Entra غير موجود بعد، لذا تعذّر تعيين أي مجموعة.   أضف المجموعات لاحقًا.';

  @override
  String get groupAccessTitle => 'إضافة الأجهزة الجديدة إلى المجموعات';

  @override
  String get groupAccessBody =>
      'يطلب تسجيل الدخول عبر المتصفح أيضًا الأذونات Group.Read.All وGroupMember.ReadWrite.All. وهي تحتاج إلى موافقة المسؤول؛ وبدونها يُحظر تسجيل الدخول. تستخدم طرق تسجيل الدخول الأخرى أذونات تسجيل التطبيق.';

  @override
  String get navRecent => 'الأحدث';

  @override
  String get enrollQueueTitle => 'قائمة انتظار التسجيل';

  @override
  String get enrollQueueIntro =>
      'امسح عدة أجهزة ضوئيًا وأضفها إلى قائمة الانتظار، ثم ابدأها كلها دفعة واحدة. يتم تسجيل الأجهزة بالتوازي وترى هنا حالة كل جهاز.';

  @override
  String get enrollQueueEmpty =>
      'قائمة الانتظار فارغة. امسح جهازًا ضوئيًا وأضفه إلى قائمة الانتظار.';

  @override
  String enrollQueueAdded(Object serial) {
    return 'تمت إضافة $serial إلى قائمة الانتظار.';
  }

  @override
  String get enrollQueueOpen => 'فتح قائمة الانتظار';

  @override
  String get enrollQueueStartAll => 'بدء الكل';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'الأجهزة المراد بدؤها: $count.\n\nيتم استيراد تجزئات الأجهزة إلى Windows Autopilot الخاص بهذا المستأجر ويتم تسجيل الأجهزة بالتوازي (بحد أقصى $parallel في الوقت نفسه). يجب أن يبقى التطبيق مفتوحًا حتى تكتمل عمليات التسجيل.';
  }

  @override
  String get enrollWaitProfileTitle => 'انتظار ملف تعريف النشر';

  @override
  String get enrollWaitProfileHelp =>
      'عند إيقاف التشغيل، يُعتبر الجهاز منتهيًا بمجرد تسجيله وتطبيق اختياراتك، دون انتظار ملف تعريف النشر. ينطبق على عمليات التسجيل التي تبدأ بعد ذلك.';

  @override
  String get enrollSkipWaitAll => 'عدم الانتظار أكثر (كل الأجهزة)';

  @override
  String get enrollQueueRemove => 'إزالة من قائمة الانتظار';

  @override
  String get enrollQueueRemoveTitle => 'إزالة هذا الجهاز من قائمة الانتظار؟';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return 'ستتم إزالة $serial من قائمة الانتظار. سيتم إيقاف عملية التسجيل الجارية. يبقى الجهاز الذي تم استيراده بالفعل مسجلًا في Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'إزالة';

  @override
  String get enrollQueueClear => 'إزالة الكل';

  @override
  String get enrollQueueClearTitle => 'إزالة كل الأجهزة من قائمة الانتظار؟';

  @override
  String enrollQueueClearBody(Object count) {
    return 'الأجهزة في قائمة الانتظار: $count. سيتم إيقاف عمليات التسجيل الجارية. تبقى الأجهزة التي تم استيرادها بالفعل مسجلة في Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'جميع الأجهزة جاهزة';

  @override
  String get enrollQueueReadyBody =>
      'أعد تشغيل الأجهزة الجديدة الآن (في PowerShell: Restart-Computer، في نافذة الأوامر: shutdown /r /t 0) وتابع نشر Autopilot.';

  @override
  String get enrollBackgroundNote =>
      'يمكنك مغادرة هذه الصفحة. تستمر عمليات التسجيل ما دام التطبيق مفتوحًا.';

  @override
  String get enrollStateQueued => 'في قائمة الانتظار';

  @override
  String get enrollStateRunning => 'قيد التنفيذ';

  @override
  String get enrollStateReady => 'جاهز';

  @override
  String get enrollStateRegistered => 'مسجَّل';

  @override
  String get enrollStateAttention => 'يحتاج إلى انتباه';

  @override
  String get enrollStateFailed => 'فشل';

  @override
  String get enrollStateStopped => 'متوقف';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'الخطوة $step من $total: $name';
  }

  @override
  String get enrollHintReady =>
      'أعد تشغيل الجهاز (PowerShell: Restart-Computer) وتابع مع Autopilot.';

  @override
  String get enrollHintRegistered =>
      'تم التسجيل والتهيئة. لم يتم انتظار ملف تعريف النشر.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'الجهاز $serial موجود بالفعل في قائمة الانتظار.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'أدخل عددًا صحيحًا من الساعات بين 1 و720.';

  @override
  String get recentTitle => 'الأجهزة المسجلة حديثًا';

  @override
  String get recentIntro =>
      'الأجهزة التي سُجّلت في Intune خلال الفترة المحددة، الأحدث أولًا.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes د';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours س';
  }

  @override
  String get recentCustom => 'مخصص';

  @override
  String get recentCustomLabel => 'الساعات (1–720)';

  @override
  String get recentCustomApply => 'عرض';

  @override
  String get recentRefresh => 'تحديث';

  @override
  String recentSummary(Object period, Object count) {
    return 'المسجَّلة خلال آخر $period: $count';
  }

  @override
  String get recentEmpty => 'لم يتم تسجيل أي جهاز في هذه الفترة.';

  @override
  String recentTruncated(Object count) {
    return 'تمت قراءة $count جهازًا فقط. اختر فترة أقصر لرؤية كل الأجهزة.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return 'منذ $minutes د';
  }

  @override
  String recentAgoHours(Object hours) {
    return 'منذ $hours س';
  }

  @override
  String get recentComplianceOk => 'متوافق';

  @override
  String get recentComplianceNot => 'غير متوافق';

  @override
  String get recentComplianceUnknown => 'حالة التوافق غير معروفة';

  @override
  String get recentDetailsTitle => 'تفاصيل الجهاز';

  @override
  String get recentHardwareLabel => 'الأجهزة';

  @override
  String get recentSystemLabel => 'نظام التشغيل';

  @override
  String get recentEnrolledLabel => 'تاريخ التسجيل';

  @override
  String get recentNoAutopilot =>
      'هذا الجهاز غير مسجّل في Windows Autopilot، لذلك لا توجد له علامة مجموعة ولا مستخدم معيّن من Autopilot.';

  @override
  String get recentGroupsFailed =>
      'تعذّرت قراءة المجموعات. من المحتمل أن الإذن Group.Read.All مفقود (راجع الإعدادات ← إضافة الأجهزة الجديدة إلى المجموعات).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'تتغير الرموز من تلقاء نفسها، كل ثانية افتراضيًا. تستغرق دورة واحدة من $total رموز حوالي $seconds ثانية بهذه السرعة. أبقِ الكاميرا موجهة إلى الشاشة حتى يتم جمع جميع الأجزاء.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'لا يزال ينقص: $parts';
  }

  @override
  String get hashStartOver => 'البدء من جديد';

  @override
  String get hashAutoScan =>
      'المسح تلقائي: أبقِ الكاميرا ثابتة أمام الشاشة. يتم فحص صورة واحدة تقريبًا كل ثانية.';

  @override
  String get ownAppRegistration => 'تسجيل تطبيق خاص (اختياري)';

  @override
  String get ownAppRegistrationHint =>
      'مطلوب فقط إذا كانت مؤسستك تحظر عميل Microsoft. اتركه فارغًا لاستخدام العميل المدمج.';
}
