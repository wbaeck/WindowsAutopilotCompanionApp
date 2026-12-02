// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get cancel => 'Batal';

  @override
  String get tryAgain => 'Cuba lagi';

  @override
  String get languageTooltip => 'Bahasa';

  @override
  String get languageSystem => 'Lalai sistem';

  @override
  String get demoWorkspaceName => 'Ruang Kerja Demo';

  @override
  String get noticeDismiss => 'Tutup';

  @override
  String get brandLogoLabel => 'Logo Autopilot Companion';

  @override
  String get privacyButton => 'Privasi';

  @override
  String get privacyTitle => 'Privasi & data aplikasi';

  @override
  String get privacyBody =>
      'Kamera hanya digunakan di dalam pengimbas. Imej diproses pada peranti dan tidak pernah dimuat naik ke Carecon atau Microsoft. Tangkapan kamera Windows dipadamkan daripada folder sementara aplikasi selepas dinyahkod.\n\nPengecam peranti, nama peranti dan tugasan pengguna dipertukarkan terus dengan Microsoft Graph dalam penyewa yang dipilih untuk tugas pengurusan yang diminta. Tiada iklan dan tiada telemetri analitik.\n\nID penyewa dan ID klien awam disimpan secara setempat. Token akses dan data peranti kekal dalam memori sahaja. \"Tamatkan sesi aplikasi\" memadamkannya tetapi tidak melog keluar anda daripada Windows atau akaun Microsoft anda dalam pelayar.\n\nHanya jika anda mengaktifkan \"Simpan bukti kelayakan\" dalam Tetapan, nama pengguna, kata laluan atau rahsia klien anda disimpan dalam bentuk disulitkan dalam rantai kunci atau stor kunci peranti ini. Anda boleh memadamkannya dalam Tetapan pada bila-bila masa.\n\nJika anda mengaktifkan kunci aplikasi dalam Tetapan, aplikasi hanya dibuka selepas sistem pengendalian mengesahkan anda melalui cap jari, wajah atau PIN peranti. Aplikasi tidak pernah menerima atau menyimpan data biometrik.\n\nAplikasi ini tidak mencipta akaun pengguna. Akaun kerja diurus dan dipadamkan oleh organisasi anda. Microsoft mungkin merekodkan peristiwa log masuk dan pengurusan mengikut dasar penyewa anda.';

  @override
  String get privacyLicenses => 'Lesen sumber terbuka';

  @override
  String get privacyClose => 'Faham';

  @override
  String get loginHeroChip => 'PRA-PERUNTUKAN, DICIPTA SEMULA';

  @override
  String get loginHeroTitle => 'Imbas.\nKonfigurasi.\nGunakan.';

  @override
  String get loginHeroSubtitle =>
      'Daripada kod QR white glove hingga konfigurasi peranti yang tepat. Satu aliran kerja yang jelas untuk pasukan IT anda.';

  @override
  String get chipQrBarcode => 'QR & kod bar';

  @override
  String get loginTitle => 'Penyewa anda.\nRuang kerja anda.';

  @override
  String get loginIntro =>
      'Log masuk dengan akaun kerja Microsoft anda. Dengan selamat dalam pelayar sistem, dengan sokongan MFA.';

  @override
  String get tenantIdLabel => 'ID Direktori (penyewa)';

  @override
  String get clientIdLabel => 'ID Aplikasi (klien)';

  @override
  String get clientSecretNote =>
      'Tiada pendaftaran aplikasi diperlukan: aplikasi menggunakan klien awam Microsoft Graph Command Line Tools daripada Microsoft. Kata laluan dan MFA anda dimasukkan pada halaman Microsoft sahaja. Jangan sekali-kali memasukkan rahsia klien.';

  @override
  String get signingIn => 'Sedang log masuk …';

  @override
  String get signInButton => 'Log masuk dengan Microsoft';

  @override
  String get exploreDemo => 'Terokai demo luar talian';

  @override
  String get clearConfig => 'Kosongkan konfigurasi';

  @override
  String get accountFallback => 'Akaun Microsoft';

  @override
  String get navWorkspace => 'Ruang kerja';

  @override
  String get navConnection => 'Sambungan';

  @override
  String get endSessionTooltip =>
      'Tamatkan sesi aplikasi (tidak melog keluar daripada Windows)';

  @override
  String get demoBanner =>
      'DEMO • Data rekaan sahaja. Tiada sambungan ke Microsoft. Perubahan kekal dalam memori sehingga anda meninggalkan ruang kerja demo ini.';

  @override
  String get metricDevicesLoaded => 'Peranti dimuatkan';

  @override
  String get metricLoadedMore => 'Dimuatkan • lagi tersedia';

  @override
  String get metricOnDevice => 'Diproses pada peranti';

  @override
  String get metricOffline => 'Luar talian';

  @override
  String get metricDelegated => 'Akses diwakilkan';

  @override
  String get devicesTitle => 'Peranti Autopilot';

  @override
  String get reloadDevices => 'Muat semula peranti';

  @override
  String get searchSerialHint => 'Cari nombor siri';

  @override
  String get emptyDevicesTitle => 'Tiada peranti ditemui';

  @override
  String get emptyDevicesError => 'Peranti tidak dapat dimuatkan';

  @override
  String get emptyDevicesBody =>
      'Cari mengikut nombor siri atau imbas kod QR pra-peruntukan (White Glove).';

  @override
  String get noGroupTag => 'Tiada tag kumpulan';

  @override
  String get loadMoreDevices => 'Muatkan lagi peranti';

  @override
  String get heroKicker => 'SEDIA UNTUK KLIEN SETERUSNYA';

  @override
  String get heroHeadline => 'Satu imbasan.\nSemuanya di tempat yang betul.';

  @override
  String get heroBody =>
      'Kenal pasti peranti, semak tugasan, laraskan konfigurasi.\nAliran kerja pra-peruntukan anda tanpa jalan memutar.';

  @override
  String get scanDeviceCode => 'Imbas kod peranti';

  @override
  String get connectionTitle => 'Sambungan & ketelusan';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Penyewa: $tenant\nAkaun: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot ialah sumber bagi nama peranti yang dirancang, tag kumpulan dan pengguna Autopilot. Entra ID dan Intune dibaca secara berasingan. Perubahan yang dibuat di sini tidak menamakan semula peranti Windows yang sudah diurus dan tidak mengubah pengguna utama Intune.\n\nSemasa fasa pra-peruntukan, rekod Entra dan Intune mungkin masih belum wujud. Aplikasi tidak pernah memulakan penggunaan, penyegelan semula atau mula semula.';

  @override
  String get showPrivacyNotice => 'Tunjukkan notis privasi';

  @override
  String get findDeviceTitle => 'Cari peranti daripada kod';

  @override
  String get findDeviceIntro =>
      'Kod ini tidak melakukan sebarang perubahan. Cari dalam penyewa yang sedang dilog masuk:';

  @override
  String findAutopilotId(Object id) {
    return 'ID Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Nombor siri: $serial';
  }

  @override
  String get notIncluded => 'Tidak disertakan';

  @override
  String findTenant(Object tenant) {
    return 'Penyewa: $tenant';
  }

  @override
  String get findDeviceAction => 'Cari peranti';

  @override
  String get configureDevice => 'Konfigurasikan peranti';

  @override
  String get reloadState => 'Muat semula keadaan';

  @override
  String get demoDeviceBanner => 'DEMO • Tiada peranti sebenar diubah.';

  @override
  String get newClient => 'Klien baharu';

  @override
  String serialShort(Object serial) {
    return 'N/S $serial';
  }

  @override
  String get discardDraftTitle => 'Buang draf?';

  @override
  String get reloadDiscardBody =>
      'Memuat semula akan membuang input anda yang belum disimpan.';

  @override
  String get leaveDiscardBody =>
      'Input yang belum disimpan akan dibuang apabila keluar.';

  @override
  String get confirmDemo => 'Gunakan dalam demo';

  @override
  String get confirmChange => 'Sahkan perubahan';

  @override
  String get reloadedDemo =>
      'Data dibaca semula daripada demo. Perubahan awan mungkin kelihatan dengan kelewatan. Sila sahkan nilai sasaran.';

  @override
  String get reloadedCloud =>
      'Data dibaca semula daripada Microsoft. Perubahan awan mungkin kelihatan dengan kelewatan. Sila sahkan nilai sasaran.';

  @override
  String get saveConfirmTitle => 'Ubah konfigurasi Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Peranti: $serial\nID Autopilot: $id\n\nNama dirancang: $oldName → $newName\nTag Kumpulan: $oldTag → $newTag\n\nIni mengubah konfigurasi Autopilot, bukan nama semasa peranti Windows yang sudah diurus. Profil dan tugasan kumpulan mungkin berubah disebabkan tag kumpulan baharu.';
  }

  @override
  String get saveDoneDemo =>
      'Perubahan demo dilaksanakan. Muat semula untuk melihat keadaan semasa.';

  @override
  String get saveDoneCloud =>
      'Microsoft menerima permintaan perubahan (HTTP 204). Ini belum mengesahkan bahawa penggunaan dan profil telah mengambilnya. Sila muat semula selepas menunggu sebentar.';

  @override
  String get assignRemoveTitle => 'Alih keluar tugasan Autopilot?';

  @override
  String get assignTitle => 'Tugaskan pengguna Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Peranti: $serial\n\nSemasa: $current\nBaharu: $next\n\nTindakan ini hanya mengubah pengguna Autopilot, bukan pengguna utama Intune dan bukan pemilik peranti Entra.';
  }

  @override
  String get notAssignedShort => 'Belum ditugaskan';

  @override
  String get noAssignmentShort => 'Tiada tugasan';

  @override
  String get assignDoneDemo =>
      'Permintaan tugasan disimpan dalam demo. Sila muat semula dan sahkan keadaan.';

  @override
  String get assignDoneCloud =>
      'Permintaan tugasan diterima oleh Microsoft. Sila muat semula dan sahkan keadaan.';

  @override
  String get scanNameTitle => 'Imbas nama peranti';

  @override
  String get useScannedNameTitle => 'Gunakan nama yang diimbas?';

  @override
  String useScannedNameBody(Object name) {
    return 'Draf baharu: $name\n\nBelum ada perubahan awan.';
  }

  @override
  String get autopilotConfigTitle => 'Konfigurasi Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Nilai sasaran untuk penggunaan. Nombor siri dan ID perkakasan kekal tidak berubah.';

  @override
  String get plannedNameLabel => 'Nama peranti Windows yang dirancang';

  @override
  String get plannedNameHelper => 'Kosong = penamaan oleh profil penggunaan';

  @override
  String get scanNameTooltip => 'Baca nama peranti daripada kod QR / kod bar';

  @override
  String get groupTagLabel => 'Tag Kumpulan';

  @override
  String get reviewSave => 'Semak & simpan perubahan';

  @override
  String get reloadCloudState => 'Muat semula keadaan awan';

  @override
  String get autopilotUserTitle => 'Pengguna Autopilot';

  @override
  String get noDisplayName => 'Tiada nama paparan ditetapkan';

  @override
  String get noUserAssigned => 'Tiada pengguna ditugaskan';

  @override
  String get selectUser => 'Pilih pengguna';

  @override
  String get removeAssignment => 'Alih keluar tugasan';

  @override
  String get identityTitle => 'Identiti & keadaan pengurusan semasa';

  @override
  String get labelAutopilotId => 'ID Autopilot';

  @override
  String get labelSerialReadOnly => 'Nombor siri (baca sahaja)';

  @override
  String get labelEnrollmentState => 'Keadaan pendaftaran';

  @override
  String contextNotLoaded(Object error) {
    return 'Data Intune/Entra tidak dimuatkan sepenuhnya: $error';
  }

  @override
  String get noIntuneRecord =>
      'Belum ada rekod Intune, atau rekod berkaitan telah dipadamkan. Ini boleh jadi normal semasa pra-peruntukan.';

  @override
  String get labelCurrentName => 'Nama semasa';

  @override
  String get labelOs => 'Sistem pengendalian';

  @override
  String get labelCompliance => 'Pematuhan';

  @override
  String get labelLastSync => 'Segerak terakhir';

  @override
  String get labelIntuneUser => 'Pengguna Intune';

  @override
  String get noEntraIdentity => 'Belum ada identiti peranti Entra ditemui.';

  @override
  String get labelDisplayName => 'Nama paparan';

  @override
  String get labelDeviceId => 'ID Peranti';

  @override
  String get labelJoinType => 'Jenis sertai';

  @override
  String get labelEnabled => 'Didayakan';

  @override
  String get pickerTitle => 'Cari pengguna dalam penyewa';

  @override
  String get pickerLabel => 'Nama atau UPN (awalan)';

  @override
  String get pickerLimit =>
      'Paling banyak 25 hasil. Perhalusi carian jika perlu.';

  @override
  String get pickerSearch => 'Cari';

  @override
  String get scanCodeTitle => 'Imbas kod';

  @override
  String get scanNotice =>
      'Kamera hanya dimulakan selepas anda membenarkannya. Kod QR dan kod bar dinyahkod pada peranti ini. Tiada foto dimuat naik dan tiada perubahan dilaksanakan secara automatik.';

  @override
  String get startCamera => 'Mulakan kamera';

  @override
  String get captureDecode => 'Tangkap & nyahkod';

  @override
  String get stopCamera => 'Hentikan kamera';

  @override
  String get importImage => 'Import imej';

  @override
  String get manualTitle => 'Pengimbas perkakasan atau input manual';

  @override
  String get manualHint =>
      'Pengimbas USB dan Bluetooth menaip ke dalam medan ini dan biasanya diakhiri dengan Enter.';

  @override
  String get codeContentLabel => 'Kandungan kod';

  @override
  String get codeContentHint => 'Nombor siri, nama peranti atau teks QR';

  @override
  String get useText => 'Gunakan teks';

  @override
  String get cameraPreview => 'Pratonton kamera';

  @override
  String get cameraOff => 'Kamera dimatikan';

  @override
  String get imageTypeLabel => 'Imej kod';

  @override
  String get statusUnauthorized =>
      'Sesi telah tamat tempoh. Sila log masuk semula.';

  @override
  String get statusForbidden =>
      'Kebenaran tiada. Semak persetujuan pentadbir, peranan Intune dan lesen.';

  @override
  String get statusNotFound =>
      'Peranti tidak ditemui. Semak kod dan penyewa aktif.';

  @override
  String get statusConflict =>
      'Konflik dengan perubahan lain. Muat semula peranti.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft menyekat kadar permintaan. Cuba lagi selepas $seconds saat.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft menyekat kadar permintaan. Cuba lagi selepas beberapa saat.';

  @override
  String get statusRejected =>
      'Microsoft Graph menolak permintaan. Muat semula sebelum mencuba perubahan lagi.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' ID Permintaan: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Sila masukkan GUID yang sah.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 aksara: huruf, digit, tanda sempang; bukan digit sahaja.';

  @override
  String get msgGroupTagTooLong => 'Tag kumpulan: maksimum 128 aksara.';

  @override
  String get msgNoControlCharacters => 'Aksara kawalan tidak dibenarkan.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Aksara kawalan tidak dibenarkan.';

  @override
  String get msgScanEmpty => 'Sila masukkan atau imbas kod.';

  @override
  String get msgScanTooLarge => 'Kod terlalu besar (maks. 16 KB).';

  @override
  String get msgPickerQueryTooShort =>
      'Sila masukkan sekurang-kurangnya dua aksara.';

  @override
  String get msgSearchTooShort =>
      'Masukkan sekurang-kurangnya dua aksara untuk mencari.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Kod kosong atau terlalu besar (maks. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Kod QR berbilang blok tidak disokong. Imbas nombor siri sebaliknya.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Medan tidak sah dalam kod peranti: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId dalam kod QR bukan GUID yang sah.';

  @override
  String get msgTenantIdInvalid => 'TenantId dalam kod QR bukan GUID yang sah.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Tiada ZtdId, SerialNumber atau DeviceName ditemui dalam kod QR.';

  @override
  String get msgTextCodeInvalid =>
      'Kod teks terlalu panjang atau mengandungi aksara kawalan.';

  @override
  String get msgUrlRejected =>
      'Alamat web bukan kod peranti dan tidak pernah dibuka.';

  @override
  String get msgJsonInvalid => 'Kod QR tidak mengandungi JSON yang sah.';

  @override
  String get msgJsonObjectRequired =>
      'Kod peranti mesti mengandungi objek JSON.';

  @override
  String get msgTenantMismatch =>
      'Kod QR ini milik penyewa lain. Tiada permintaan dihantar.';

  @override
  String get msgNameOnlyCode =>
      'Kod ini hanya mengandungi nama peranti. Sila imbas nombor siri atau kod pra-peruntukan.';

  @override
  String get msgNoNameInCode =>
      'Tiada nama peranti dalam kod ini. Sila imbas label nama.';

  @override
  String get msgGuidsRequired =>
      'ID penyewa dan ID klien mestilah GUID yang sah.';

  @override
  String get msgInvalidCallback => 'Alamat panggil balik log masuk tidak sah.';

  @override
  String get msgBrowserNotOpened => 'Pelayar sistem tidak dapat dibuka.';

  @override
  String get msgSignInExpired => 'Log masuk telah tamat tempoh.';

  @override
  String get msgSignInUnmatched => 'Respons log masuk tidak dapat dipadankan.';

  @override
  String msgSignInRejected(Object error) {
    return 'Log masuk Microsoft ditolak: $error. Semak penyewa, kebenaran dan Akses Bersyarat.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft tidak mengembalikan kod kebenaran.';

  @override
  String get msgSignInDiscarded => 'Log masuk ini telah dibuang.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Log masuk dibatalkan atau ralat pelayar ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'Tiada sambungan rangkaian untuk log masuk.';

  @override
  String get msgSignInUnreachable => 'Log masuk Microsoft tidak dapat dicapai.';

  @override
  String get msgSignInTimeout => 'Log masuk Microsoft telah tamat masa.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Permintaan token gagal (HTTP $status). Log masuk semula dan semak persetujuan pentadbir.';
  }

  @override
  String get msgTokenInvalid => 'Respons token tidak sah daripada Microsoft.';

  @override
  String get msgTokenIncomplete =>
      'Respons token tidak lengkap daripada Microsoft.';

  @override
  String get msgSessionExpired =>
      'Sesi telah tamat tempoh. Sila log masuk semula.';

  @override
  String get msgSessionEnded => 'Sesi aplikasi sudah ditamatkan.';

  @override
  String get msgRenewNoNetwork =>
      'Tiada sambungan untuk memperbaharui log masuk.';

  @override
  String get msgRenewUnreachable =>
      'Perkhidmatan log masuk tidak dapat dicapai. Cuba lagi.';

  @override
  String get msgRenewTimeout => 'Pembaharuan sesi telah tamat masa.';

  @override
  String get msgSignInResponseInvalid =>
      'Respons log masuk tidak sah. Cuba lagi.';

  @override
  String get msgConfigLoadFailed =>
      'Konfigurasi yang disimpan tidak dapat dimuatkan. Masukkan semula ID.';

  @override
  String get msgConfigSaveFailed => 'Konfigurasi tidak dapat disimpan.';

  @override
  String get msgConfigDeleteFailed =>
      'Konfigurasi yang disimpan tidak dapat dipadamkan.';

  @override
  String get msgUntrustedEndpoint =>
      'Alamat sambungan Graph yang tidak dipercayai telah disekat.';

  @override
  String get msgInvalidDeviceId =>
      'ID peranti tidak sah. Tiada permintaan dihantar.';

  @override
  String get msgGraphNoNetwork =>
      'Tiada sambungan rangkaian. Perubahan tidak disahkan; muat semula sebelum mencuba lagi.';

  @override
  String get msgGraphUnreachable =>
      'Graph tidak dapat dicapai. Muat semula sebelum menyimpan semula.';

  @override
  String get msgGraphTimeout =>
      'Tamat masa. Pelayan mungkin sudah melaksanakan perubahan. Sila muat semula.';

  @override
  String get msgGraphUnreadable => 'Respons Graph tidak dapat dibaca.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Format data yang tidak dijangka daripada Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Peranti demo tidak ditemui.';

  @override
  String get msgConfigChanged =>
      'Konfigurasi telah diubah sementara itu. Sila muat semula dan semak draf anda sekali lagi.';

  @override
  String get msgAssignmentChanged =>
      'Tugasan pengguna telah diubah sementara itu. Sila muat semula.';

  @override
  String get msgNoUsersFound => 'Tiada pengguna ditemui.';

  @override
  String get msgImageFormat => 'Sila gunakan imej PNG atau JPEG.';

  @override
  String get msgImageTooLarge =>
      'Imej tidak sah atau terlalu besar (maks. 25 megapiksel).';

  @override
  String get msgImageCorrupt => 'Fail imej rosak atau tidak disokong.';

  @override
  String get msgImageUnreadable => 'Imej tidak dapat dibaca.';

  @override
  String get msgNoCodeFound =>
      'Tiada kod QR atau kod bar yang boleh dibaca ditemui. Dekatkan, elakkan silau dan cuba lagi.';

  @override
  String get msgCameraNotFound =>
      'Tiada kamera ditemui. Gunakan import imej sebaliknya.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Kamera tidak tersedia ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'Imej terlalu besar. Maksimum 20 MB.';

  @override
  String get msgImageFileUnopenable => 'Fail imej tidak dapat dibuka.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Pemilihan imej tidak tersedia ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Tangkapan gagal ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Tangkapan sementara tidak dapat diproses.';

  @override
  String get msgCaptureDeleteFailed =>
      'Tangkapan sementara tidak dapat dipadamkan. Semak cache aplikasi.';

  @override
  String get msgFieldRequired => 'Medan ini diperlukan.';

  @override
  String get msgInvalidCredentials =>
      'Nama pengguna atau kata laluan tidak sah.';

  @override
  String get msgMfaRequired =>
      'Akaun ini memerlukan pengesahan berbilang faktor. Gunakan \"Log masuk pengguna (pelayar)\" sebaliknya.';

  @override
  String get msgConditionalAccessBlocked =>
      'Dasar Akses Bersyarat telah menyekat log masuk. Gunakan \"Log masuk pengguna (pelayar)\" atau hubungi pentadbir anda.';

  @override
  String get msgConsentRequired =>
      'Persetujuan untuk kebenaran aplikasi tiada. Minta pentadbir anda memberikan persetujuan pentadbir.';

  @override
  String get msgClientSecretInvalid =>
      'Rahsia klien tidak sah. Masukkan nilai rahsia, bukan ID rahsia.';

  @override
  String get msgClientSecretExpired =>
      'Rahsia klien telah tamat tempoh. Cipta rahsia baharu dalam pendaftaran aplikasi.';

  @override
  String get msgAppNotFound =>
      'Aplikasi log masuk tidak tersedia dalam penyewa ini. Minta pentadbir anda membenarkannya, atau gunakan log masuk pelayar dengan pendaftaran aplikasi anda sendiri.';

  @override
  String get msgTenantNotFound =>
      'Penyewa tidak ditemui. Semak ID penyewa atau domain nama pengguna.';

  @override
  String get msgUsernameInvalid =>
      'Masukkan nama pengguna sebagai nama@syarikat.com supaya penyewa dapat ditemui.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Dayakan \"Allow public client flows\" dalam pendaftaran aplikasi untuk menggunakan nama pengguna dan kata laluan.';

  @override
  String get msgCredentialStoreFailed =>
      'Bukti kelayakan tidak dapat disimpan atau dibaca dengan selamat pada peranti ini.';

  @override
  String get settingsTitle => 'Tetapan';

  @override
  String get settingsTooltip => 'Tetapan';

  @override
  String get authSectionTitle => 'Kaedah pengesahan';

  @override
  String get authInteractiveTitle => 'Log masuk pengguna (pelayar)';

  @override
  String get authInteractiveBody =>
      'Log masuk dengan akaun kerja Microsoft anda dalam pelayar sistem. Menyokong MFA dan Akses Bersyarat. Disyorkan.';

  @override
  String get authPasswordTitle => 'Nama pengguna & kata laluan';

  @override
  String get authPasswordBody =>
      'Log masuk dengan nama pengguna dan kata laluan terus dalam aplikasi. ID penyewa atau ID aplikasi tidak diperlukan: penyewa ditemui daripada nama pengguna anda.';

  @override
  String get authPasswordWarning =>
      'Microsoft tidak menggalakkan aliran ini. Jika akaun memerlukan MFA, aplikasi akan menyambung secara automatik dengan log masuk menggunakan kod. Dasar Akses Bersyarat atau organisasi anda mungkin masih menyekatnya, dan aplikasi Microsoft Graph Command Line Tools mesti dibenarkan. Gunakan log masuk pelayar apabila boleh.';

  @override
  String get authDeviceCodeTitle => 'Log masuk pengguna dengan kod (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Log masuk dengan akaun kerja Microsoft anda pada mana-mana peranti, termasuk pengesahan berbilang faktor (MFA). ID penyewa atau ID aplikasi tidak diperlukan: penyewa ditemui daripada nama pengguna anda.';

  @override
  String get authDeviceCodeShort => 'Log masuk dengan kod (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Masukkan nama pengguna anda. Anda akan mendapat kod pendek dan log masuk pada halaman Microsoft, termasuk pengesahan berbilang faktor. Kata laluan anda tidak pernah dimasukkan dalam aplikasi ini.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Menggunakan klien awam Microsoft Graph Command Line Tools. MFA disokong. Sesetengah organisasi menyekat kaedah log masuk ini dengan Akses Bersyarat.';

  @override
  String get signInDeviceCode => 'Log masuk dengan kod';

  @override
  String get deviceCodeDialogTitle => 'Log masuk dengan kod';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Buka $url pada mana-mana peranti dan masukkan kod ini. Kemudian log masuk dan sahkan pengesahan berbilang faktor jika diminta.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Akaun ini memerlukan pengesahan berbilang faktor, jadi log masuk diteruskan dengan kod.';

  @override
  String get deviceCodeOpen => 'Buka halaman log masuk';

  @override
  String get deviceCodeCopy => 'Salin kod';

  @override
  String get deviceCodeCopied => 'Kod disalin.';

  @override
  String get deviceCodeWaiting => 'Menunggu anda menyelesaikan log masuk …';

  @override
  String get deviceCodeCodeLabel => 'Kod log masuk';

  @override
  String get msgDeviceCodeExpired =>
      'Kod telah tamat tempoh sebelum log masuk selesai. Cuba lagi.';

  @override
  String get msgDeviceCodeDeclined => 'Log masuk telah ditolak.';

  @override
  String get authEnterpriseTitle => 'Aplikasi perusahaan (rahsia klien)';

  @override
  String get authEnterpriseBody =>
      'Sambung sebagai aplikasi itu sendiri dengan pendaftaran aplikasi dan rahsia klien. Menggunakan kebenaran aplikasi tanpa pengguna yang dilog masuk.';

  @override
  String get authEnterpriseWarning =>
      'Rahsia klien memberikan akses seluruh aplikasi. Gunakan pendaftaran aplikasi khusus dengan keistimewaan minimum, tukar rahsia secara berkala dan berikan persetujuan pentadbir untuk kebenaran aplikasi.';

  @override
  String get credentialsSectionTitle => 'Bukti kelayakan';

  @override
  String get saveCredentialsTitle => 'Simpan bukti kelayakan pada peranti ini';

  @override
  String get saveCredentialsBody =>
      'Menyimpan nama pengguna, kata laluan atau rahsia klien dalam bentuk disulitkan dalam rantai kunci atau stor kunci sistem supaya anda tidak perlu menaipnya semula. Dimatikan secara lalai.';

  @override
  String get savedCredentialsPresent =>
      'Bukti kelayakan disimpan pada peranti ini.';

  @override
  String get savedCredentialsNone => 'Tiada bukti kelayakan disimpan.';

  @override
  String get deleteCredentials => 'Padam bukti kelayakan yang disimpan';

  @override
  String get credentialsDeleted =>
      'Bukti kelayakan yang disimpan telah dipadamkan.';

  @override
  String get languageSectionTitle => 'Bahasa';

  @override
  String authMethodLabel(Object method) {
    return 'Pengesahan: $method';
  }

  @override
  String get changeAuth => 'Tukar';

  @override
  String get authInteractiveShort => 'Log masuk pengguna';

  @override
  String get authPasswordShort => 'Nama pengguna & kata laluan';

  @override
  String get authEnterpriseShort => 'Aplikasi perusahaan';

  @override
  String get usernameLabel => 'Nama pengguna (UPN)';

  @override
  String get passwordLabel => 'Kata laluan';

  @override
  String get clientSecretLabel => 'Nilai rahsia klien';

  @override
  String get showSecret => 'Tunjuk';

  @override
  String get hideSecret => 'Sembunyi';

  @override
  String get loginIntroPassword =>
      'Log masuk dengan akaun kerja Microsoft anda. Penyewa ditemui daripada nama pengguna anda. Kata laluan dihantar terus kepada Microsoft dan hanya disimpan jika anda mengaktifkan penyimpanan dalam Tetapan.';

  @override
  String get loginIntroEnterprise =>
      'Sambung dengan pendaftaran aplikasi perusahaan anda. Rahsia klien dihantar terus kepada Microsoft dan hanya disimpan jika anda mengaktifkan penyimpanan dalam Tetapan.';

  @override
  String get clientSecretNotePassword =>
      'Menggunakan klien awam Microsoft Graph Command Line Tools daripada Microsoft, tiada pendaftaran aplikasi diperlukan. Tiada MFA. Aplikasi hanya menerima kebenaran yang diwakilkan.';

  @override
  String get clientSecretNoteEnterprise =>
      'Memerlukan pendaftaran aplikasi dengan kebenaran aplikasi dan persetujuan pentadbir. Aplikasi bertindak tanpa pengguna yang dilog masuk.';

  @override
  String get signInEnterprise => 'Sambung dengan aplikasi perusahaan';

  @override
  String enterpriseUser(Object clientId) {
    return 'Aplikasi perusahaan $clientId';
  }

  @override
  String get rememberNote =>
      'Bukti kelayakan disimpan dengan selamat selepas log masuk berjaya (lihat Tetapan).';

  @override
  String get msgBiometricUnsupported =>
      'Peranti ini tidak mempunyai cap jari, wajah atau kunci skrin yang boleh digunakan oleh aplikasi.';

  @override
  String get msgBiometricNotEnrolled =>
      'Tiada cap jari, wajah atau kunci skrin disediakan pada peranti ini. Sediakan satu dalam tetapan peranti dahulu.';

  @override
  String get msgBiometricFailed =>
      'Identiti tidak dapat disahkan. Sila cuba lagi.';

  @override
  String get msgBiometricLockedOut =>
      'Terlalu banyak percubaan gagal. Tunggu sebentar atau buka kunci peranti dengan PIN, kemudian cuba lagi.';

  @override
  String get appProtectionSectionTitle => 'Perlindungan aplikasi';

  @override
  String get appLockTitle => 'Buka kunci dengan biometrik';

  @override
  String get appLockBody =>
      'Cap jari, wajah atau PIN peranti diperlukan untuk membuka aplikasi. Bukti kelayakan yang disimpan kekal terkunci sehingga anda membuka kunci aplikasi.';

  @override
  String get appLockEnableReason =>
      'Sahkan identiti anda untuk mengaktifkan kunci aplikasi';

  @override
  String get appLockDisableReason =>
      'Sahkan identiti anda untuk menyahaktifkan kunci aplikasi';

  @override
  String get appLockEnabledNote => 'Kunci aplikasi diaktifkan.';

  @override
  String get appLockDisabledNote => 'Kunci aplikasi dinyahaktifkan.';

  @override
  String get appLockTimeoutTitle => 'Kunci aplikasi';

  @override
  String get lockTimeoutImmediately =>
      'Serta-merta apabila meninggalkan aplikasi';

  @override
  String get lockTimeoutOneMinute => 'Selepas 1 minit';

  @override
  String get lockTimeoutFiveMinutes => 'Selepas 5 minit';

  @override
  String get lockTimeoutFifteenMinutes => 'Selepas 15 minit';

  @override
  String get saveCredentialsLockHint =>
      'Petua: aktifkan kunci aplikasi di bawah \"Perlindungan aplikasi\" supaya bukti kelayakan yang disimpan hanya boleh digunakan selepas anda membuka kunci aplikasi.';

  @override
  String get lockTitle => 'Aplikasi dikunci';

  @override
  String get lockBody =>
      'Sahkan identiti anda untuk membuka aplikasi dan bukti kelayakan yang disimpan.';

  @override
  String get lockUnlockButton => 'Buka kunci';

  @override
  String get lockUnlockReason => 'Buka kunci Autopilot Companion App';

  @override
  String get lockResetLink =>
      'Tidak dapat membuka kunci? Tetapkan semula aplikasi';

  @override
  String get lockResetTitle => 'Tetapkan semula aplikasi?';

  @override
  String get lockResetBody =>
      'Ini memadamkan bukti kelayakan yang disimpan serta ID penyewa dan aplikasi yang disimpan, dan menyahaktifkan kunci aplikasi. Bahasa dan kaedah log masuk dikekalkan.';

  @override
  String get lockResetConfirm => 'Padam data dan tetapkan semula';

  @override
  String get loginAppTitle =>
      'Aplikasi pendamping untuk Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Cari peranti Windows Autopilot dengan kod QR atau kod bar dan sediakan untuk pra-peruntukan (white glove): nama peranti, tag kumpulan dan pengguna yang ditugaskan.';

  @override
  String get loginRefsTitle => 'Berdasarkan';

  @override
  String get loginRefsIntro =>
      'Pengganti aplikasi sampel Xamarin daripada Microsoft, diperluas dengan idea daripada versi Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (aplikasi sampel Microsoft, diarkibkan)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Aplikasi bebas oleh Carecon. Tidak berafiliasi dengan, disokong atau ditaja oleh Microsoft. Microsoft, Intune, Windows dan Entra ialah tanda dagangan kumpulan syarikat Microsoft.';

  @override
  String get openInBrowser => 'Buka dalam pelayar';

  @override
  String get navApps => 'Aplikasi';

  @override
  String get appsTitle => 'Carian aplikasi Intune';

  @override
  String get appsIntro =>
      'Masukkan ID aplikasi daripada log Intune Management Extension atau sebahagian daripada nama aplikasi. Ini menunjukkan aplikasi di sebalik sesuatu ID, contohnya apabila Enrollment Status Page (ESP) gagal.';

  @override
  String get appsSearchHint => 'ID aplikasi atau nama aplikasi';

  @override
  String get appsSearchAction => 'Cari aplikasi';

  @override
  String get appsPaste => 'Tampal daripada papan keratan';

  @override
  String appsResultCount(Object count) {
    return 'Hasil: $count';
  }

  @override
  String get appsEmptyTitle => 'Tiada aplikasi ditemui';

  @override
  String get appsEmptyBody =>
      'Semak ID atau nama. Akaun memerlukan kebenaran untuk membaca aplikasi Intune.';

  @override
  String get appsIdLabel => 'ID Aplikasi';

  @override
  String get appsCopyId => 'Salin ID aplikasi';

  @override
  String get appsIdCopied => 'ID aplikasi disalin.';

  @override
  String get appsAssigned => 'Ditugaskan';

  @override
  String get appsNotAssigned => 'Belum ditugaskan';

  @override
  String appsPublisher(Object publisher) {
    return 'Penerbit: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Dicipta: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Diubah: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Masukkan ID aplikasi (GUID) atau sekurang-kurangnya dua aksara nama aplikasi.';

  @override
  String get msgIntuneAppNotFound =>
      'Tiada aplikasi Intune dengan ID ini ditemui.';

  @override
  String get msgInvalidAppId =>
      'ID aplikasi tidak sah. Tiada permintaan dihantar.';

  @override
  String get groupTagsLoading => 'Memuatkan tag kumpulan daripada Intune …';

  @override
  String get groupTagsReload => 'Muat semula tag kumpulan';

  @override
  String get groupTagHelper =>
      'Hanya tag kumpulan yang sudah digunakan dalam Intune boleh dipilih. Tag baharu memerlukan pengesahan anda.';

  @override
  String get groupTagAddNew => 'Tambah tag kumpulan baharu …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (baharu)';
  }

  @override
  String get groupTagNewTitle => 'Tag kumpulan baharu';

  @override
  String get groupTagNewLabel => 'Nama tag kumpulan baharu';

  @override
  String get groupTagNewContinue => 'Teruskan';

  @override
  String get groupTagConfirmTitle => 'Cipta tag kumpulan baharu?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” belum digunakan oleh mana-mana peranti Autopilot dalam penyewa ini. Ia dicipta apabila anda menyimpan perubahan. Semak ejaan, kerana kumpulan dinamik dan tugasan Autopilot bergantung pada tag tersebut.';
  }

  @override
  String get groupTagConfirmAction => 'Cipta tag';

  @override
  String get navEnroll => 'Daftar';

  @override
  String get enrollTitle => 'Daftarkan peranti baharu';

  @override
  String get enrollIntro =>
      'Daftarkan peranti yang benar-benar baharu dalam Windows Autopilot dengan cincang perkakasan, seperti Get-WindowsAutopilotInfo -Online, dan tunggu sehingga semuanya siap.';

  @override
  String get enrollGuideTitle => 'Langkah demi langkah';

  @override
  String get enrollStep1Title => 'Buka tetingkap arahan pada peranti baharu';

  @override
  String get enrollStep1Body =>
      'Semasa persediaan Windows (OOBE) tekan Shift+F10, kemudian taip powershell dan tekan Enter. Pada peranti yang sudah berjalan, buka Windows PowerShell sebagai pentadbir.';

  @override
  String get enrollStep2Title => 'Pasang skrip';

  @override
  String get enrollStep2Body =>
      'Jalankan arahan ini. Ia memasang versi komuniti Get-WindowsAutopilotInfo, yang boleh memaparkan cincang perkakasan sebagai kod QR.';

  @override
  String get enrollStep3Title => 'Jana cincang perkakasan';

  @override
  String get enrollStep3Body =>
      'Jalankan skrip dengan -QRCode. Ia membaca cincang perkakasan dan memaparkannya sebagai siri kod QR pada skrin peranti baharu. Tag kumpulan, pengguna utama, nama peranti dan kumpulan ialah parameter pilihan; anda juga boleh memilihnya dalam apl.';

  @override
  String get enrollStep4Title => 'Imbas cincang perkakasan';

  @override
  String get enrollStep4Body =>
      'Ketik “Imbas cincang perkakasan” dan halakan kamera pada kod QR. Urutan tidak penting. Anda juga boleh mengimport fail CSV Get-WindowsAutopilotInfo atau menampal teksnya.';

  @override
  String get enrollStep5Title =>
      'Tetapkan tag kumpulan, pengguna utama dan kumpulan';

  @override
  String get enrollStep5Body =>
      'Semak apa yang dibawa oleh kod QR dan pilih tag kumpulan, pengguna utama serta kumpulan bagi peranti baharu. Kemudian tambahkan peranti ke dalam baris gilir. Ulangi langkah 3 hingga 5 untuk setiap peranti seterusnya.';

  @override
  String get enrollStep6Title =>
      'Mulakan baris gilir dan tunggu sehingga selesai';

  @override
  String get enrollStep6Body =>
      'Mulakan baris gilir. Apl mengimport semua peranti serentak, menunggu sehingga ia didaftarkan dan menggunakan pilihan anda. Baris gilir menunjukkan status setiap peranti. Anda boleh melangkau menunggu atau meninggalkan halaman; pendaftaran diteruskan selagi apl kekal terbuka. Ini biasanya mengambil masa beberapa minit.';

  @override
  String get enrollStep7Title => 'Mulakan semula dan teruskan dengan Autopilot';

  @override
  String get enrollStep7Body =>
      'Apabila baris gilir menyatakan sesebuah peranti sudah siap, mulakan semula peranti itu dan teruskan dengan penggunaan Autopilot.';

  @override
  String get enrollCopy => 'Salin';

  @override
  String get enrollCopied => 'Disalin ke papan keratan.';

  @override
  String get enrollScanButton => 'Imbas cincang perkakasan';

  @override
  String get enrollDemoSample => 'Gunakan cincang perkakasan contoh (demo)';

  @override
  String get hashScanTitle => 'Imbas cincang perkakasan';

  @override
  String get hashScanNotice =>
      'Halakan kamera pada kod QR di peranti baharu. Setiap kod ialah satu bahagian cincang perkakasan. Urutan tidak penting dan kod yang berulang diabaikan.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Bahagian $received daripada $total';
  }

  @override
  String get hashWaitingFirst => 'Menunggu kod pertama …';

  @override
  String get hashImportCsv => 'Import fail CSV';

  @override
  String get hashCsvTypeLabel => 'Fail CSV atau teks';

  @override
  String get hashManualHint =>
      'Atau tampal teks CSV Get-WindowsAutopilotInfo, atau teks sesuatu kod.';

  @override
  String get hashManualLabel => 'Data cincang perkakasan';

  @override
  String get enrollNewDeviceTitle => 'Peranti baharu';

  @override
  String get enrollSerialLabel => 'Nombor siri';

  @override
  String enrollHashLength(Object length) {
    return 'Cincang perkakasan: $length aksara';
  }

  @override
  String get enrollSettingsIntro =>
      'Pilih apa yang diterima peranti. Semua ini adalah pilihan. Nilai daripada kod QR sudah diisi.';

  @override
  String enrollPlannedName(Object name) {
    return 'Nama peranti yang dirancang: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'Tag kumpulan “$tag” daripada kod QR belum digunakan dalam penyewa ini.';
  }

  @override
  String get enrollTagFromCodeAction => 'Semak tag kumpulan baharu';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Tidak ditemui dalam penyewa ini, sila pilih semula: $items';
  }

  @override
  String get enrollUserTitle => 'Pengguna utama';

  @override
  String get enrollUserNone => 'Tiada pengguna utama';

  @override
  String get enrollGroupsTitle => 'Kumpulan';

  @override
  String get enrollGroupsHelp =>
      'Peranti ditambah ke kumpulan keselamatan ini sebaik sahaja ia didaftarkan. Kumpulan dengan keahlian dinamik tidak ditawarkan.';

  @override
  String get enrollNoGroups => 'Tiada kumpulan dipilih';

  @override
  String get enrollAddGroup => 'Tambah kumpulan';

  @override
  String get enrollRemoveGroup => 'Alih keluar kumpulan';

  @override
  String get groupPickerTitle => 'Cari kumpulan dalam penyewa';

  @override
  String get groupPickerLabel => 'Nama kumpulan (awalan)';

  @override
  String get groupPickerLimit =>
      'Maksimum 25 hasil. Perhalusi carian jika perlu.';

  @override
  String get enrollStart => 'Tambah ke baris gilir';

  @override
  String get enrollConfirmTitle => 'Mulakan pendaftaran?';

  @override
  String get enrollConfirmAction => 'Mulakan';

  @override
  String get enrollStepCheck => 'Semak bahawa peranti belum didaftarkan';

  @override
  String get enrollStepImport => 'Import cincang perkakasan';

  @override
  String get enrollStepRegister => 'Tunggu pendaftaran Autopilot';

  @override
  String get enrollStepGroupTag =>
      'Tetapkan tag kumpulan dan nama peranti yang dirancang';

  @override
  String get enrollStepUser => 'Tetapkan pengguna utama';

  @override
  String get enrollStepGroups => 'Tambah peranti ke kumpulan';

  @override
  String get enrollStepProfile => 'Tunggu profil penggunaan';

  @override
  String get enrollStatusWaiting => 'Menunggu';

  @override
  String get enrollStatusRunning => 'Berjalan';

  @override
  String get enrollStatusDone => 'Selesai';

  @override
  String get enrollStatusFailed => 'Gagal';

  @override
  String get enrollStatusSkipped => 'Dilangkau';

  @override
  String get enrollSkipWait => 'Jangan tunggu lagi';

  @override
  String get enrollIncompleteTitle => 'Pendaftaran selesai dengan masalah';

  @override
  String get enrollIncompleteBody =>
      'Buka peranti yang memerlukan perhatian dan semak langkah yang ditandakan gagal. Peranti mungkin tetap didaftarkan; anda boleh menyelesaikan selebihnya di halaman peranti tersebut.';

  @override
  String get enrollOpenDevice => 'Buka halaman peranti';

  @override
  String get enrollWaitAgain => 'Tunggu profil sekali lagi';

  @override
  String get msgHashFormatInvalid =>
      'Ini bukan data cincang perkakasan daripada Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'Nombor siri dalam data cincang perkakasan tiada atau tidak sah.';

  @override
  String get msgHashDataInvalid =>
      'Cincang perkakasan tidak lengkap atau bukan data Base64 yang sah.';

  @override
  String get msgHashPartInvalid =>
      'Kod QR ini bukan bahagian cincang perkakasan yang sah.';

  @override
  String get msgHashPartsMismatch =>
      'Bahagian yang diimbas tidak sepadan. Imbas semula siri itu dari awal.';

  @override
  String get msgNoGroupsFound => 'Tiada kumpulan ditemui.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'Peranti dengan nombor siri $serial sudah didaftarkan dalam Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft menolak cincang perkakasan: $error (kod $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'Ini mengambil masa terlalu lama. Import mungkin masih selesai di latar belakang; semak senarai peranti kemudian.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'Peranti tidak dapat ditambah ke kumpulan “$group”. Kumpulan dinamik tidak boleh menerima ahli secara terus.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Objek peranti Entra belum wujud, jadi tiada kumpulan dapat ditetapkan. Tambah kumpulan kemudian.';

  @override
  String get groupAccessTitle => 'Tambah peranti baharu ke kumpulan';

  @override
  String get groupAccessBody =>
      'Log masuk pelayar juga meminta kebenaran Group.Read.All dan GroupMember.ReadWrite.All. Ia memerlukan persetujuan pentadbir; tanpanya log masuk disekat. Kaedah log masuk yang lain menggunakan kebenaran pendaftaran aplikasi.';

  @override
  String get navRecent => 'Terkini';

  @override
  String get enrollQueueTitle => 'Baris gilir pendaftaran';

  @override
  String get enrollQueueIntro =>
      'Imbas beberapa peranti dan tambahkannya ke baris gilir, kemudian mulakan semuanya serentak. Peranti didaftarkan secara selari dan anda melihat status setiap peranti di sini.';

  @override
  String get enrollQueueEmpty =>
      'Baris gilir kosong. Imbas peranti dan tambahkannya ke baris gilir.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial telah ditambah ke baris gilir.';
  }

  @override
  String get enrollQueueOpen => 'Buka baris gilir';

  @override
  String get enrollQueueStartAll => 'Mulakan semua';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Peranti untuk dimulakan: $count.\n\nCincang perkakasan diimport ke Windows Autopilot penyewa ini dan peranti didaftarkan secara selari (paling banyak $parallel serentak). Apl mesti kekal terbuka sehingga pendaftaran selesai.';
  }

  @override
  String get enrollWaitProfileTitle => 'Tunggu profil penggunaan';

  @override
  String get enrollWaitProfileHelp =>
      'Apabila dimatikan, peranti dianggap selesai sebaik sahaja ia didaftarkan dan pilihan anda digunakan, tanpa menunggu profil penggunaan. Terpakai untuk pendaftaran yang bermula selepas ini.';

  @override
  String get enrollSkipWaitAll => 'Jangan tunggu lagi (semua peranti)';

  @override
  String get enrollQueueRemove => 'Keluarkan daripada baris gilir';

  @override
  String get enrollQueueRemoveTitle =>
      'Keluarkan peranti ini daripada baris gilir?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial dikeluarkan daripada baris gilir. Pendaftaran yang sedang berjalan dihentikan. Peranti yang sudah diimport kekal didaftarkan dalam Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'Keluarkan';

  @override
  String get enrollQueueClear => 'Keluarkan semua';

  @override
  String get enrollQueueClearTitle =>
      'Keluarkan semua peranti daripada baris gilir?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Peranti dalam baris gilir: $count. Pendaftaran yang sedang berjalan dihentikan. Peranti yang sudah diimport kekal didaftarkan dalam Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'Semua peranti sudah siap';

  @override
  String get enrollQueueReadyBody =>
      'Mulakan semula peranti baharu sekarang (dalam PowerShell: Restart-Computer, dalam tetingkap arahan: shutdown /r /t 0) dan teruskan dengan penggunaan Autopilot.';

  @override
  String get enrollBackgroundNote =>
      'Anda boleh meninggalkan halaman ini. Pendaftaran diteruskan selagi apl kekal terbuka.';

  @override
  String get enrollStateQueued => 'Dalam baris gilir';

  @override
  String get enrollStateRunning => 'Sedang berjalan';

  @override
  String get enrollStateReady => 'Siap';

  @override
  String get enrollStateRegistered => 'Didaftarkan';

  @override
  String get enrollStateAttention => 'Perlu perhatian';

  @override
  String get enrollStateFailed => 'Gagal';

  @override
  String get enrollStateStopped => 'Dihentikan';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Langkah $step daripada $total: $name';
  }

  @override
  String get enrollHintReady =>
      'Mulakan semula peranti (PowerShell: Restart-Computer) dan teruskan dengan Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Didaftarkan dan dikonfigurasikan. Profil penggunaan tidak ditunggu.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'Peranti $serial sudah ada dalam baris gilir.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'Masukkan nombor bulat jam dari 1 hingga 720.';

  @override
  String get recentTitle => 'Peranti yang baru didaftarkan';

  @override
  String get recentIntro =>
      'Peranti yang didaftarkan dalam Intune dalam tempoh yang dipilih, yang terbaharu dahulu.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours j';
  }

  @override
  String get recentCustom => 'Tersuai';

  @override
  String get recentCustomLabel => 'Jam (1–720)';

  @override
  String get recentCustomApply => 'Tunjuk';

  @override
  String get recentRefresh => 'Muat semula';

  @override
  String recentSummary(Object period, Object count) {
    return 'Didaftarkan dalam $period yang lalu: $count';
  }

  @override
  String get recentEmpty => 'Tiada peranti didaftarkan dalam tempoh ini.';

  @override
  String recentTruncated(Object count) {
    return 'Hanya $count peranti dibaca. Pilih tempoh yang lebih pendek untuk melihat semua peranti.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes min lalu';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours j lalu';
  }

  @override
  String get recentComplianceOk => 'Mematuhi';

  @override
  String get recentComplianceNot => 'Tidak mematuhi';

  @override
  String get recentComplianceUnknown => 'Pematuhan tidak diketahui';

  @override
  String get recentDetailsTitle => 'Butiran peranti';

  @override
  String get recentHardwareLabel => 'Perkakasan';

  @override
  String get recentSystemLabel => 'Sistem pengendalian';

  @override
  String get recentEnrolledLabel => 'Didaftarkan';

  @override
  String get recentNoAutopilot =>
      'Peranti ini tidak didaftarkan dalam Windows Autopilot, jadi ia tidak mempunyai tag kumpulan dan pengguna yang ditugaskan daripada Autopilot.';

  @override
  String get recentGroupsFailed =>
      'Kumpulan tidak dapat dibaca. Kebenaran Group.Read.All mungkin tiada (lihat Tetapan → Tambah peranti baharu ke kumpulan).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'Kod berubah dengan sendirinya, setiap saat secara lalai. Satu pusingan $total kod mengambil masa kira-kira $seconds saat pada kelajuan itu. Pastikan kamera sentiasa diarahkan ke skrin sehingga semua bahagian dikumpulkan.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Masih belum ada: $parts';
  }

  @override
  String get hashStartOver => 'Mulakan semula';

  @override
  String get hashAutoScan =>
      'Mengimbas secara automatik: pegang kamera dengan stabil di hadapan skrin. Satu gambar disemak kira-kira setiap saat.';

  @override
  String get ownAppRegistration => 'Pendaftaran aplikasi sendiri (pilihan)';

  @override
  String get ownAppRegistrationHint =>
      'Hanya diperlukan jika organisasi anda menyekat klien Microsoft. Biarkan kosong untuk menggunakan klien terbina dalam.';
}
