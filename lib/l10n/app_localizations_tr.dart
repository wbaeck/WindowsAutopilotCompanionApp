// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get cancel => 'İptal';

  @override
  String get tryAgain => 'Yeniden dene';

  @override
  String get languageTooltip => 'Dil';

  @override
  String get languageSystem => 'Sistem varsayılanı';

  @override
  String get demoWorkspaceName => 'Demo çalışma alanı';

  @override
  String get noticeDismiss => 'Kapat';

  @override
  String get brandLogoLabel => 'Autopilot Companion logosu';

  @override
  String get privacyButton => 'Gizlilik';

  @override
  String get privacyTitle => 'Gizlilik ve uygulama verileri';

  @override
  String get privacyBody =>
      'Kamera yalnızca tarayıcı içinde kullanılır. Görüntüler cihazda işlenir ve hiçbir zaman Carecon veya Microsoft’a yüklenmez. Windows kamera görüntüleri, kod çözüldükten sonra geçici uygulama klasöründen silinir.\n\nCihaz tanımlayıcıları, cihaz adları ve kullanıcı atamaları, istenen yönetim görevi için seçilen kiracıdaki Microsoft Graph ile doğrudan paylaşılır. Reklam ve analiz telemetrisi yoktur.\n\nKiracı kimliği ve genel istemci kimliği yerel olarak depolanır. Erişim belirteçleri ve cihaz verileri yalnızca bellekte kalır. \"Uygulama oturumunu sonlandır\" bunları siler, ancak Windows oturumunuzu veya tarayıcıdaki Microsoft hesabınızı kapatmaz.\n\nYalnızca Ayarlar’da \"Kimlik bilgilerini kaydet\" seçeneğini açarsanız kullanıcı adınız, parolanız veya istemci gizli anahtarınız bu cihazın anahtar zincirinde veya anahtar deposunda şifrelenmiş olarak saklanır. Bunları Ayarlar’dan istediğiniz zaman silebilirsiniz.\n\nAyarlar’da uygulama kilidini açarsanız uygulama yalnızca işletim sisteminiz sizi parmak izi, yüz veya cihaz PIN’i ile doğruladıktan sonra açılır. Uygulama biyometrik verileri hiçbir zaman almaz veya saklamaz.\n\nUygulama kullanıcı hesabı oluşturmaz. İş hesapları kuruluşunuz tarafından yönetilir ve silinir. Microsoft, kiracı ilkelerinize göre oturum açma ve yönetim olaylarını günlüğe kaydedebilir.';

  @override
  String get privacyLicenses => 'Açık kaynak lisansları';

  @override
  String get privacyClose => 'Anladım';

  @override
  String get loginHeroChip => 'ÖN SAĞLAMA, YENİDEN TASARLANDI';

  @override
  String get loginHeroTitle => 'Tara.\nYapılandır.\nDağıt.';

  @override
  String get loginHeroSubtitle =>
      'White glove QR kodundan doğru cihaz yapılandırmasına. BT ekibiniz için tek ve net bir iş akışı.';

  @override
  String get chipQrBarcode => 'QR ve barkod';

  @override
  String get loginTitle => 'Kiracınız.\nÇalışma alanınız.';

  @override
  String get loginIntro =>
      'Microsoft iş hesabınızla oturum açın. Sistem tarayıcısında güvenli şekilde, MFA desteğiyle.';

  @override
  String get tenantIdLabel => 'Dizin (kiracı) kimliği';

  @override
  String get clientIdLabel => 'Uygulama (istemci) kimliği';

  @override
  String get clientSecretNote =>
      'Genel bir uygulama kaydı gerektirir. Hiçbir zaman istemci gizli anahtarı girmeyin. Uygulama yalnızca temsilci izinleri alır.';

  @override
  String get signingIn => 'Oturum açılıyor …';

  @override
  String get signInButton => 'Microsoft ile oturum aç';

  @override
  String get exploreDemo => 'Çevrimdışı demoyu keşfet';

  @override
  String get clearConfig => 'Yapılandırmayı temizle';

  @override
  String get accountFallback => 'Microsoft hesabı';

  @override
  String get navWorkspace => 'Çalışma alanı';

  @override
  String get navConnection => 'Bağlantı';

  @override
  String get endSessionTooltip =>
      'Uygulama oturumunu sonlandır (Windows oturumunu kapatmaz)';

  @override
  String get demoBanner =>
      'DEMO • Yalnızca kurgusal veriler. Microsoft ile bağlantı yok. Değişiklikler, bu demo çalışma alanından ayrılana kadar bellekte kalır.';

  @override
  String get metricDevicesLoaded => 'Yüklenen cihazlar';

  @override
  String get metricLoadedMore => 'Yüklendi • daha fazlası var';

  @override
  String get metricOnDevice => 'Cihazda işlenir';

  @override
  String get metricOffline => 'Çevrimdışı';

  @override
  String get metricDelegated => 'Temsilci erişimi';

  @override
  String get devicesTitle => 'Autopilot cihazları';

  @override
  String get reloadDevices => 'Cihazları yeniden yükle';

  @override
  String get searchSerialHint => 'Seri numarası ara';

  @override
  String get emptyDevicesTitle => 'Cihaz bulunamadı';

  @override
  String get emptyDevicesError => 'Cihazlar yüklenemedi';

  @override
  String get emptyDevicesBody =>
      'Seri numarasına göre arayın veya ön sağlama (White Glove) QR kodunu tarayın.';

  @override
  String get noGroupTag => 'Grup etiketi yok';

  @override
  String get loadMoreDevices => 'Daha fazla cihaz yükle';

  @override
  String get heroKicker => 'SIRADAKİ İSTEMCİYE HAZIR';

  @override
  String get heroHeadline => 'Tek tarama.\nHer şey yerinde.';

  @override
  String get heroBody =>
      'Cihazı tanımlayın, atamayı gözden geçirin, yapılandırmayı ayarlayın.\nDolambaçsız ön sağlama iş akışınız.';

  @override
  String get scanDeviceCode => 'Cihaz kodunu tara';

  @override
  String get connectionTitle => 'Bağlantı ve şeffaflık';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Kiracı: $tenant\nHesap: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot, planlanan cihaz adının, grup etiketinin ve Autopilot kullanıcısının kaynağıdır. Entra ID ve Intune ayrı olarak okunur. Burada yapılan değişiklikler zaten yönetilen Windows cihazlarının adını değiştirmez ve Intune birincil kullanıcısını değiştirmez.\n\nÖn sağlama aşamasında Entra ve Intune kayıtları henüz bulunmayabilir. Uygulama hiçbir zaman dağıtım, sıfırlama veya yeniden başlatma başlatmaz.';

  @override
  String get showPrivacyNotice => 'Gizlilik bildirimini göster';

  @override
  String get findDeviceTitle => 'Koddan cihaz bul';

  @override
  String get findDeviceIntro =>
      'Kod herhangi bir değişiklik yapmaz. Şu anda oturum açılmış kiracıda arayın:';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot kimliği: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Seri numarası: $serial';
  }

  @override
  String get notIncluded => 'Dahil değil';

  @override
  String findTenant(Object tenant) {
    return 'Kiracı: $tenant';
  }

  @override
  String get findDeviceAction => 'Cihaz bul';

  @override
  String get configureDevice => 'Cihazı yapılandır';

  @override
  String get reloadState => 'Durumu yeniden yükle';

  @override
  String get demoDeviceBanner =>
      'DEMO • Gerçek cihazlarda değişiklik yapılmaz.';

  @override
  String get newClient => 'Yeni istemci';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'Taslak silinsin mi?';

  @override
  String get reloadDiscardBody =>
      'Yeniden yükleme, kaydedilmemiş girdilerinizi siler.';

  @override
  String get leaveDiscardBody => 'Ayrılırken kaydedilmemiş girdiler silinir.';

  @override
  String get confirmDemo => 'Demoda uygula';

  @override
  String get confirmChange => 'Değişikliği onayla';

  @override
  String get reloadedDemo =>
      'Veriler demodan yeniden okundu. Bulut değişiklikleri gecikmeyle görünebilir. Lütfen hedef değerleri doğrulayın.';

  @override
  String get reloadedCloud =>
      'Veriler Microsoft’tan yeniden okundu. Bulut değişiklikleri gecikmeyle görünebilir. Lütfen hedef değerleri doğrulayın.';

  @override
  String get saveConfirmTitle => 'Autopilot yapılandırması değiştirilsin mi?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Cihaz: $serial\nAutopilot kimliği: $id\n\nPlanlanan ad: $oldName → $newName\nGrup etiketi: $oldTag → $newTag\n\nBu işlem Autopilot yapılandırmasını değiştirir, zaten yönetilen bir Windows cihazının geçerli adını değiştirmez. Yeni bir grup etiketi nedeniyle profil ve grup atamaları değişebilir.';
  }

  @override
  String get saveDoneDemo =>
      'Demo değişikliği uygulandı. Geçerli durumu görmek için yeniden yükleyin.';

  @override
  String get saveDoneCloud =>
      'Microsoft değişiklik isteğini kabul etti (HTTP 204). Bu, dağıtımın ve profillerin değişikliği aldığını henüz doğrulamaz. Lütfen kısa bir süre bekleyip yeniden yükleyin.';

  @override
  String get assignRemoveTitle => 'Autopilot ataması kaldırılsın mı?';

  @override
  String get assignTitle => 'Autopilot kullanıcısı atansın mı?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Cihaz: $serial\n\nMevcut: $current\nYeni: $next\n\nBu işlem yalnızca Autopilot kullanıcısını değiştirir; Intune birincil kullanıcısını ve Entra cihazının sahibini değiştirmez.';
  }

  @override
  String get notAssignedShort => 'Atanmadı';

  @override
  String get noAssignmentShort => 'Atama yok';

  @override
  String get assignDoneDemo =>
      'Atama isteği demoda depolandı. Lütfen durumu yeniden yükleyip doğrulayın.';

  @override
  String get assignDoneCloud =>
      'Atama isteği Microsoft tarafından kabul edildi. Lütfen durumu yeniden yükleyip doğrulayın.';

  @override
  String get scanNameTitle => 'Cihaz adını tara';

  @override
  String get useScannedNameTitle => 'Taranan ad kullanılsın mı?';

  @override
  String useScannedNameBody(Object name) {
    return 'Yeni taslak: $name\n\nHenüz bulutta değişiklik yok.';
  }

  @override
  String get autopilotConfigTitle => 'Autopilot yapılandırması';

  @override
  String get autopilotConfigIntro =>
      'Dağıtım için hedef değerler. Seri numarası ve donanım kimliği değişmez.';

  @override
  String get plannedNameLabel => 'Planlanan Windows cihaz adı';

  @override
  String get plannedNameHelper =>
      'Boş = adlandırma dağıtım profiline göre yapılır';

  @override
  String get scanNameTooltip => 'Cihaz adını QR koddan / barkoddan oku';

  @override
  String get groupTagLabel => 'Grup etiketi';

  @override
  String get reviewSave => 'Değişiklikleri gözden geçir ve kaydet';

  @override
  String get reloadCloudState => 'Bulut durumunu yeniden yükle';

  @override
  String get autopilotUserTitle => 'Autopilot kullanıcısı';

  @override
  String get noDisplayName => 'Görünen ad atanmadı';

  @override
  String get noUserAssigned => 'Kullanıcı atanmadı';

  @override
  String get selectUser => 'Kullanıcı seç';

  @override
  String get removeAssignment => 'Atamayı kaldır';

  @override
  String get identityTitle => 'Kimlik ve geçerli yönetim durumu';

  @override
  String get labelAutopilotId => 'Autopilot kimliği';

  @override
  String get labelSerialReadOnly => 'Seri numarası (salt okunur)';

  @override
  String get labelEnrollmentState => 'Kayıt durumu';

  @override
  String contextNotLoaded(Object error) {
    return 'Intune/Entra verileri tam yüklenemedi: $error';
  }

  @override
  String get noIntuneRecord =>
      'Henüz Intune kaydı yok veya bağlı kayıt silindi. Bu, ön sağlama sırasında normal olabilir.';

  @override
  String get labelCurrentName => 'Geçerli ad';

  @override
  String get labelOs => 'İşletim sistemi';

  @override
  String get labelCompliance => 'Uyumluluk';

  @override
  String get labelLastSync => 'Son eşitleme';

  @override
  String get labelIntuneUser => 'Intune kullanıcısı';

  @override
  String get noEntraIdentity => 'Henüz Entra cihaz kimliği bulunamadı.';

  @override
  String get labelDisplayName => 'Görünen ad';

  @override
  String get labelDeviceId => 'Cihaz kimliği';

  @override
  String get labelJoinType => 'Katılım türü';

  @override
  String get labelEnabled => 'Etkin';

  @override
  String get pickerTitle => 'Kiracıda kullanıcı ara';

  @override
  String get pickerLabel => 'Ad veya UPN (önek)';

  @override
  String get pickerLimit => 'En fazla 25 sonuç. Gerekirse aramayı daraltın.';

  @override
  String get pickerSearch => 'Ara';

  @override
  String get scanCodeTitle => 'Kodu tara';

  @override
  String get scanNotice =>
      'Kamera yalnızca izin verdikten sonra başlar. QR kodlar ve barkodlar bu cihazda çözülür. Fotoğraf yüklenmez ve hiçbir değişiklik otomatik uygulanmaz.';

  @override
  String get startCamera => 'Kamerayı başlat';

  @override
  String get captureDecode => 'Yakala ve çöz';

  @override
  String get stopCamera => 'Kamerayı durdur';

  @override
  String get importImage => 'Görüntü içe aktar';

  @override
  String get manualTitle => 'Donanım tarayıcı veya elle giriş';

  @override
  String get manualHint =>
      'USB ve Bluetooth tarayıcılar bu alana yazar ve genellikle Enter ile bitirir.';

  @override
  String get codeContentLabel => 'Kod içeriği';

  @override
  String get codeContentHint => 'Seri numarası, cihaz adı veya QR metni';

  @override
  String get useText => 'Metni kullan';

  @override
  String get cameraPreview => 'Kamera önizlemesi';

  @override
  String get cameraOff => 'Kamera kapalı';

  @override
  String get imageTypeLabel => 'Kod görüntüsü';

  @override
  String get statusUnauthorized =>
      'Oturum süresi doldu. Lütfen yeniden oturum açın.';

  @override
  String get statusForbidden =>
      'İzin eksik. Yönetici onayını, Intune rolünü ve lisansı kontrol edin.';

  @override
  String get statusNotFound =>
      'Cihaz bulunamadı. Kodu ve etkin kiracıyı kontrol edin.';

  @override
  String get statusConflict =>
      'Başka bir değişiklikle çakışma. Cihazı yeniden yükleyin.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft istekleri kısıtlıyor. $seconds saniye sonra yeniden deneyin.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft istekleri kısıtlıyor. Birkaç saniye sonra yeniden deneyin.';

  @override
  String get statusRejected =>
      'Microsoft Graph isteği reddetti. Değişiklikleri yeniden denemeden önce yeniden yükleyin.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' İstek kimliği: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Lütfen geçerli bir GUID girin.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 karakter: harf, rakam, kısa çizgi; yalnızca rakam olamaz.';

  @override
  String get msgGroupTagTooLong => 'Grup etiketi: en fazla 128 karakter.';

  @override
  String get msgNoControlCharacters => 'Denetim karakterlerine izin verilmez.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Denetim karakterlerine izin verilmez.';

  @override
  String get msgScanEmpty => 'Lütfen bir kod girin veya tarayın.';

  @override
  String get msgScanTooLarge => 'Kod çok büyük (en fazla 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Lütfen en az iki karakter girin.';

  @override
  String get msgSearchTooShort => 'Aramak için en az iki karakter girin.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Kod boş veya çok büyük (en fazla 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Çok bloklu QR kodları desteklenmez. Bunun yerine seri numarasını tarayın.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Cihaz kodunda geçersiz alan: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'QR koddaki ZtdId geçerli bir GUID değil.';

  @override
  String get msgTenantIdInvalid =>
      'QR koddaki TenantId geçerli bir GUID değil.';

  @override
  String get msgCodeWithoutIdentifier =>
      'QR kodda ZtdId, SerialNumber veya DeviceName bulunamadı.';

  @override
  String get msgTextCodeInvalid =>
      'Metin kodu çok uzun veya denetim karakterleri içeriyor.';

  @override
  String get msgUrlRejected =>
      'Web adresleri cihaz kodu değildir ve hiçbir zaman açılmaz.';

  @override
  String get msgJsonInvalid => 'QR kod geçerli JSON içermiyor.';

  @override
  String get msgJsonObjectRequired =>
      'Cihaz kodu bir JSON nesnesi içermelidir.';

  @override
  String get msgTenantMismatch =>
      'Bu QR kod farklı bir kiracıya ait. Hiçbir istek gönderilmedi.';

  @override
  String get msgNameOnlyCode =>
      'Kod yalnızca bir cihaz adı içeriyor. Lütfen bir seri numarası veya ön sağlama kodu tarayın.';

  @override
  String get msgNoNameInCode =>
      'Bu kodda cihaz adı yok. Lütfen bir ad etiketi tarayın.';

  @override
  String get msgGuidsRequired =>
      'Kiracı kimliği ve istemci kimliği geçerli GUID olmalıdır.';

  @override
  String get msgInvalidCallback => 'Geçersiz oturum açma geri çağırma adresi.';

  @override
  String get msgBrowserNotOpened => 'Sistem tarayıcısı açılamadı.';

  @override
  String get msgSignInExpired => 'Oturum açma işleminin süresi doldu.';

  @override
  String get msgSignInUnmatched => 'Oturum açma yanıtı eşleştirilemedi.';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft oturum açma işlemi reddedildi: $error. Kiracıyı, izinleri ve Koşullu Erişim’i kontrol edin.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft yetkilendirme kodu döndürmedi.';

  @override
  String get msgSignInDiscarded => 'Bu oturum açma işlemi iptal edildi.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Oturum açma iptal edildi veya tarayıcı hatası ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'Oturum açma için ağ bağlantısı yok.';

  @override
  String get msgSignInUnreachable =>
      'Microsoft oturum açma hizmetine ulaşılamıyor.';

  @override
  String get msgSignInTimeout =>
      'Microsoft oturum açma işlemi zaman aşımına uğradı.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Belirteç isteği başarısız oldu (HTTP $status). Yeniden oturum açın ve yönetici onayını kontrol edin.';
  }

  @override
  String get msgTokenInvalid => 'Microsoft’tan geçersiz belirteç yanıtı.';

  @override
  String get msgTokenIncomplete => 'Microsoft’tan eksik belirteç yanıtı.';

  @override
  String get msgSessionExpired =>
      'Oturumun süresi doldu. Lütfen yeniden oturum açın.';

  @override
  String get msgSessionEnded => 'Uygulama oturumu zaten sonlandırıldı.';

  @override
  String get msgRenewNoNetwork => 'Oturum açmayı yenilemek için bağlantı yok.';

  @override
  String get msgRenewUnreachable =>
      'Oturum açma hizmetine ulaşılamıyor. Yeniden deneyin.';

  @override
  String get msgRenewTimeout => 'Oturumun yenilenmesi zaman aşımına uğradı.';

  @override
  String get msgSignInResponseInvalid =>
      'Oturum açma yanıtı geçersizdi. Yeniden deneyin.';

  @override
  String get msgConfigLoadFailed =>
      'Kayıtlı yapılandırma yüklenemedi. Kimlikleri yeniden girin.';

  @override
  String get msgConfigSaveFailed => 'Yapılandırma kaydedilemedi.';

  @override
  String get msgConfigDeleteFailed => 'Kayıtlı yapılandırma silinemedi.';

  @override
  String get msgUntrustedEndpoint =>
      'Güvenilmeyen Graph devam adresi engellendi.';

  @override
  String get msgInvalidDeviceId =>
      'Geçersiz cihaz kimliği. Hiçbir istek gönderilmedi.';

  @override
  String get msgGraphNoNetwork =>
      'Ağ bağlantısı yok. Değişiklikler onaylanmadı; yeniden denemeden önce yeniden yükleyin.';

  @override
  String get msgGraphUnreachable =>
      'Graph’a ulaşılamıyor. Yeniden kaydetmeden önce yeniden yükleyin.';

  @override
  String get msgGraphTimeout =>
      'Zaman aşımı. Sunucu değişiklikleri zaten uygulamış olabilir. Lütfen yeniden yükleyin.';

  @override
  String get msgGraphUnreadable => 'Graph yanıtı okunamadı.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Microsoft Graph’tan beklenmeyen veri biçimi.';

  @override
  String get msgDemoDeviceNotFound => 'Demo cihazı bulunamadı.';

  @override
  String get msgConfigChanged =>
      'Yapılandırma bu arada değiştirildi. Lütfen yeniden yükleyin ve taslağınızı yeniden gözden geçirin.';

  @override
  String get msgAssignmentChanged =>
      'Kullanıcı ataması bu arada değiştirildi. Lütfen yeniden yükleyin.';

  @override
  String get msgNoUsersFound => 'Kullanıcı bulunamadı.';

  @override
  String get msgImageFormat => 'Lütfen bir PNG veya JPEG görüntüsü kullanın.';

  @override
  String get msgImageTooLarge =>
      'Geçersiz veya çok büyük görüntü (en fazla 25 megapiksel).';

  @override
  String get msgImageCorrupt => 'Görüntü dosyası bozuk veya desteklenmiyor.';

  @override
  String get msgImageUnreadable => 'Görüntü okunamadı.';

  @override
  String get msgNoCodeFound =>
      'Okunabilir QR kod veya barkod bulunamadı. Yaklaşın, yansımadan kaçının ve yeniden deneyin.';

  @override
  String get msgCameraNotFound =>
      'Kamera bulunamadı. Bunun yerine görüntü içe aktarmayı kullanın.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Kamera kullanılamıyor ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'Görüntü çok büyük. En fazla 20 MB.';

  @override
  String get msgImageFileUnopenable => 'Görüntü dosyası açılamadı.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Görüntü seçimi kullanılamıyor ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Yakalama başarısız oldu ($code).';
  }

  @override
  String get msgCaptureProcessFailed => 'Geçici yakalama işlenemedi.';

  @override
  String get msgCaptureDeleteFailed =>
      'Geçici yakalama silinemedi. Uygulama önbelleğini kontrol edin.';

  @override
  String get msgFieldRequired => 'Bu alan zorunludur.';

  @override
  String get msgInvalidCredentials => 'Geçersiz kullanıcı adı veya parola.';

  @override
  String get msgMfaRequired =>
      'Bu hesap çok faktörlü kimlik doğrulaması gerektiriyor. Bunun yerine \"Kullanıcı oturumu (tarayıcı)\" seçeneğini kullanın.';

  @override
  String get msgConditionalAccessBlocked =>
      'Bir Koşullu Erişim ilkesi oturum açmayı engelledi. \"Kullanıcı oturumu (tarayıcı)\" seçeneğini kullanın veya yöneticinize başvurun.';

  @override
  String get msgConsentRequired =>
      'Uygulama izinleri için onay eksik. Yöneticinizden yönetici onayı vermesini isteyin.';

  @override
  String get msgClientSecretInvalid =>
      'İstemci gizli anahtarı geçersiz. Gizli anahtar kimliğini değil, gizli anahtar değerini girin.';

  @override
  String get msgClientSecretExpired =>
      'İstemci gizli anahtarının süresi doldu. Uygulama kaydında yeni bir gizli anahtar oluşturun.';

  @override
  String get msgAppNotFound =>
      'Oturum açma uygulaması bu kiracıda kullanılamıyor. Yöneticinizden izin vermesini isteyin veya kendi uygulama kaydınızla tarayıcı oturumunu kullanın.';

  @override
  String get msgTenantNotFound =>
      'Kiracı bulunamadı. Kiracı kimliğini veya kullanıcı adının etki alanını kontrol edin.';

  @override
  String get msgUsernameInvalid =>
      'Kiracının bulunabilmesi için kullanıcı adını ad@sirket.com biçiminde girin.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Kullanıcı adı ve parola kullanmak için uygulama kaydında \"Genel istemci akışlarına izin ver\" seçeneğini etkinleştirin.';

  @override
  String get msgCredentialStoreFailed =>
      'Kimlik bilgileri bu cihazda güvenli şekilde kaydedilemedi veya okunamadı.';

  @override
  String get settingsTitle => 'Ayarlar';

  @override
  String get settingsTooltip => 'Ayarlar';

  @override
  String get authSectionTitle => 'Kimlik doğrulama yöntemi';

  @override
  String get authInteractiveTitle => 'Kullanıcı oturumu (tarayıcı)';

  @override
  String get authInteractiveBody =>
      'Microsoft iş hesabınızla sistem tarayıcısında oturum açın. MFA ve Koşullu Erişim desteklenir. Önerilir.';

  @override
  String get authPasswordTitle => 'Kullanıcı adı ve parola';

  @override
  String get authPasswordBody =>
      'Doğrudan uygulamada kullanıcı adı ve parola ile oturum açın. Kiracı kimliği veya uygulama kimliği gerekmez: kiracı kullanıcı adınızdan bulunur.';

  @override
  String get authPasswordWarning =>
      'Microsoft bu akışı önermez. Hesap MFA gerektiriyorsa uygulama otomatik olarak kodla oturum açmaya devam eder. Koşullu Erişim ilkeleri veya kuruluşunuz yine de engelleyebilir ve Microsoft Intune PowerShell uygulamasına izin verilmiş olmalıdır. Mümkün olduğunda tarayıcı oturumunu kullanın.';

  @override
  String get authDeviceCodeTitle => 'Kodla kullanıcı oturumu (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Çok faktörlü kimlik doğrulama (MFA) dahil, Microsoft iş hesabınızla herhangi bir cihazda oturum açın. Kiracı kimliği veya uygulama kimliği gerekmez: kiracı kullanıcı adınızdan bulunur.';

  @override
  String get authDeviceCodeShort => 'Kodla oturum açma (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Kullanıcı adınızı girin. Kısa bir kod alır ve çok faktörlü kimlik doğrulama dahil Microsoft sayfasında oturum açarsınız. Parolanız bu uygulamaya hiçbir zaman girilmez.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Genel Microsoft Intune PowerShell istemcisini kullanır. MFA desteklenir. Bazı kuruluşlar bu oturum açma yöntemini Koşullu Erişim ile engeller.';

  @override
  String get signInDeviceCode => 'Kodla oturum aç';

  @override
  String get deviceCodeDialogTitle => 'Kodla oturum aç';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Herhangi bir cihazda $url adresini açın ve bu kodu girin. Ardından oturum açın ve istenirse çok faktörlü kimlik doğrulamayı onaylayın.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Bu hesap çok faktörlü kimlik doğrulama gerektiriyor, bu nedenle oturum açma bir kodla devam ediyor.';

  @override
  String get deviceCodeOpen => 'Oturum açma sayfasını aç';

  @override
  String get deviceCodeCopy => 'Kodu kopyala';

  @override
  String get deviceCodeCopied => 'Kod kopyalandı.';

  @override
  String get deviceCodeWaiting =>
      'Oturum açma işlemini tamamlamanız bekleniyor …';

  @override
  String get deviceCodeCodeLabel => 'Oturum açma kodu';

  @override
  String get msgDeviceCodeExpired =>
      'Kodun süresi, oturum açma tamamlanmadan önce doldu. Yeniden deneyin.';

  @override
  String get msgDeviceCodeDeclined => 'Oturum açma reddedildi.';

  @override
  String get authEnterpriseTitle =>
      'Kurumsal uygulama (istemci gizli anahtarı)';

  @override
  String get authEnterpriseBody =>
      'Bir uygulama kaydı ve istemci gizli anahtarı ile uygulamanın kendisi olarak bağlanın. Oturum açmış kullanıcı olmadan uygulama izinlerini kullanır.';

  @override
  String get authEnterpriseWarning =>
      'İstemci gizli anahtarı uygulama genelinde erişim sağlar. En az ayrıcalıklı, ayrılmış bir uygulama kaydı kullanın, gizli anahtarı düzenli olarak yenileyin ve uygulama izinleri için yönetici onayı verin.';

  @override
  String get credentialsSectionTitle => 'Kimlik bilgileri';

  @override
  String get saveCredentialsTitle => 'Kimlik bilgilerini bu cihaza kaydet';

  @override
  String get saveCredentialsBody =>
      'Yeniden yazmanız gerekmesin diye kullanıcı adını, parolayı veya istemci gizli anahtarını sistem anahtar zincirinde veya anahtar deposunda şifrelenmiş olarak saklar. Varsayılan olarak kapalıdır.';

  @override
  String get savedCredentialsPresent => 'Kimlik bilgileri bu cihazda kayıtlı.';

  @override
  String get savedCredentialsNone => 'Kayıtlı kimlik bilgisi yok.';

  @override
  String get deleteCredentials => 'Kayıtlı kimlik bilgilerini sil';

  @override
  String get credentialsDeleted => 'Kayıtlı kimlik bilgileri silindi.';

  @override
  String get languageSectionTitle => 'Dil';

  @override
  String authMethodLabel(Object method) {
    return 'Kimlik doğrulama: $method';
  }

  @override
  String get changeAuth => 'Değiştir';

  @override
  String get authInteractiveShort => 'Kullanıcı oturumu';

  @override
  String get authPasswordShort => 'Kullanıcı adı ve parola';

  @override
  String get authEnterpriseShort => 'Kurumsal uygulama';

  @override
  String get usernameLabel => 'Kullanıcı adı (UPN)';

  @override
  String get passwordLabel => 'Parola';

  @override
  String get clientSecretLabel => 'İstemci gizli anahtarı değeri';

  @override
  String get showSecret => 'Göster';

  @override
  String get hideSecret => 'Gizle';

  @override
  String get loginIntroPassword =>
      'Microsoft iş hesabınızla oturum açın. Kiracı kullanıcı adınızdan bulunur. Parola doğrudan Microsoft’a gönderilir ve yalnızca Ayarlar’da kaydetmeyi açarsanız saklanır.';

  @override
  String get loginIntroEnterprise =>
      'Kurumsal uygulama kaydınızla bağlanın. İstemci gizli anahtarı doğrudan Microsoft’a gönderilir ve yalnızca Ayarlar’da kaydetmeyi açarsanız saklanır.';

  @override
  String get clientSecretNotePassword =>
      'Orijinal Windows Autopilot Companion gibi genel Microsoft Intune PowerShell istemcisini kullanır. MFA yok. Uygulama yalnızca temsilci izinleri alır.';

  @override
  String get clientSecretNoteEnterprise =>
      'Uygulama izinleri ve yönetici onayı olan bir uygulama kaydı gerektirir. Uygulama, oturum açmış kullanıcı olmadan çalışır.';

  @override
  String get signInEnterprise => 'Kurumsal uygulamayla bağlan';

  @override
  String enterpriseUser(Object clientId) {
    return 'Kurumsal uygulama $clientId';
  }

  @override
  String get rememberNote =>
      'Kimlik bilgileri başarılı oturum açmadan sonra güvenli şekilde kaydedilir (bkz. Ayarlar).';

  @override
  String get msgBiometricUnsupported =>
      'Bu cihazda uygulamanın kullanabileceği parmak izi, yüz veya ekran kilidi yok.';

  @override
  String get msgBiometricNotEnrolled =>
      'Bu cihazda parmak izi, yüz veya ekran kilidi ayarlanmamış. Önce cihaz ayarlarında birini ayarlayın.';

  @override
  String get msgBiometricFailed =>
      'Kimlik doğrulanamadı. Lütfen yeniden deneyin.';

  @override
  String get msgBiometricLockedOut =>
      'Çok fazla başarısız deneme. Biraz bekleyin veya cihazın kilidini PIN ile açın, ardından yeniden deneyin.';

  @override
  String get appProtectionSectionTitle => 'Uygulama koruması';

  @override
  String get appLockTitle => 'Biyometri ile kilidi aç';

  @override
  String get appLockBody =>
      'Uygulamayı açmak için parmak izi, yüz veya cihaz PIN’i gerekir. Kayıtlı kimlik bilgileri, uygulamanın kilidini açana kadar kilitli kalır.';

  @override
  String get appLockEnableReason =>
      'Uygulama kilidini açmak için kimliğinizi doğrulayın';

  @override
  String get appLockDisableReason =>
      'Uygulama kilidini kapatmak için kimliğinizi doğrulayın';

  @override
  String get appLockEnabledNote => 'Uygulama kilidi açık.';

  @override
  String get appLockDisabledNote => 'Uygulama kilidi kapalı.';

  @override
  String get appLockTimeoutTitle => 'Uygulamayı kilitle';

  @override
  String get lockTimeoutImmediately => 'Uygulamadan çıkınca hemen';

  @override
  String get lockTimeoutOneMinute => '1 dakika sonra';

  @override
  String get lockTimeoutFiveMinutes => '5 dakika sonra';

  @override
  String get lockTimeoutFifteenMinutes => '15 dakika sonra';

  @override
  String get saveCredentialsLockHint =>
      'İpucu: Kayıtlı kimlik bilgileri yalnızca uygulamanın kilidini açtıktan sonra kullanılabilsin diye \"Uygulama koruması\" altında uygulama kilidini açın.';

  @override
  String get lockTitle => 'Uygulama kilitli';

  @override
  String get lockBody =>
      'Uygulamayı ve kayıtlı kimlik bilgilerinizi açmak için kimliğinizi doğrulayın.';

  @override
  String get lockUnlockButton => 'Kilidi aç';

  @override
  String get lockUnlockReason =>
      'Autopilot Companion uygulamasının kilidini aç';

  @override
  String get lockResetLink => 'Kilit açılamıyor mu? Uygulamayı sıfırla';

  @override
  String get lockResetTitle => 'Uygulama sıfırlansın mı?';

  @override
  String get lockResetBody =>
      'Bu işlem kayıtlı kimlik bilgilerini, kayıtlı kiracı ve uygulama kimliklerini siler ve uygulama kilidini kapatır. Dil ve oturum açma yöntemi korunur.';

  @override
  String get lockResetConfirm => 'Verileri sil ve sıfırla';

  @override
  String get loginAppTitle =>
      'Microsoft Intune Autopilot için Companion uygulaması';

  @override
  String get loginAppSubtitle =>
      'Windows Autopilot cihazlarını QR kod veya barkodla bulun ve ön sağlama (white glove) için hazırlayın: cihaz adı, grup etiketi ve atanan kullanıcı.';

  @override
  String get loginRefsTitle => 'Dayanak';

  @override
  String get loginRefsIntro =>
      'Microsoft’un Xamarin örnek uygulamasının halefidir; Power Apps sürümündeki fikirlerle genişletilmiştir.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (Microsoft örnek uygulaması, arşivlenmiş)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Carecon’un bağımsız uygulamasıdır. Microsoft ile bağlantılı değildir, Microsoft tarafından onaylanmamış veya desteklenmemiştir. Microsoft, Intune, Windows ve Entra, Microsoft şirketler grubunun ticari markalarıdır.';

  @override
  String get openInBrowser => 'Tarayıcıda aç';

  @override
  String get navApps => 'Uygulamalar';

  @override
  String get appsTitle => 'Intune uygulama araması';

  @override
  String get appsIntro =>
      'Intune Management Extension günlüğündeki bir uygulama kimliğini veya uygulama adının bir bölümünü girin. Bu, örneğin Enrollment Status Page (ESP) başarısız olduğunda bir kimliğin arkasındaki uygulamayı gösterir.';

  @override
  String get appsSearchHint => 'Uygulama kimliği veya uygulama adı';

  @override
  String get appsSearchAction => 'Uygulama ara';

  @override
  String get appsPaste => 'Panodan yapıştır';

  @override
  String appsResultCount(Object count) {
    return 'Sonuçlar: $count';
  }

  @override
  String get appsEmptyTitle => 'Uygulama bulunamadı';

  @override
  String get appsEmptyBody =>
      'Kimliği veya adı kontrol edin. Hesabın Intune uygulamalarını okuma izni olmalıdır.';

  @override
  String get appsIdLabel => 'Uygulama kimliği';

  @override
  String get appsCopyId => 'Uygulama kimliğini kopyala';

  @override
  String get appsIdCopied => 'Uygulama kimliği kopyalandı.';

  @override
  String get appsAssigned => 'Atandı';

  @override
  String get appsNotAssigned => 'Atanmadı';

  @override
  String appsPublisher(Object publisher) {
    return 'Yayımcı: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Oluşturulma: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Değiştirilme: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Bir uygulama kimliği (GUID) veya uygulama adının en az iki karakterini girin.';

  @override
  String get msgIntuneAppNotFound =>
      'Bu kimliğe sahip Intune uygulaması bulunamadı.';

  @override
  String get msgInvalidAppId =>
      'Geçersiz uygulama kimliği. Hiçbir istek gönderilmedi.';

  @override
  String get groupTagsLoading => 'Grup etiketleri Intune’dan yükleniyor …';

  @override
  String get groupTagsReload => 'Grup etiketlerini yeniden yükle';

  @override
  String get groupTagHelper =>
      'Yalnızca Intune’da zaten kullanılan grup etiketleri seçilebilir. Yeni bir etiket onayınızı gerektirir.';

  @override
  String get groupTagAddNew => 'Yeni grup etiketi ekle …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (yeni)';
  }

  @override
  String get groupTagNewTitle => 'Yeni grup etiketi';

  @override
  String get groupTagNewLabel => 'Yeni grup etiketinin adı';

  @override
  String get groupTagNewContinue => 'Devam';

  @override
  String get groupTagConfirmTitle => 'Yeni grup etiketi oluşturulsun mu?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” bu kiracıda henüz hiçbir Autopilot cihazı tarafından kullanılmıyor. Değişiklikleri kaydettiğinizde oluşturulur. Yazımı kontrol edin; çünkü dinamik gruplar ve Autopilot atamaları etikete bağlıdır.';
  }

  @override
  String get groupTagConfirmAction => 'Etiket oluştur';
}
