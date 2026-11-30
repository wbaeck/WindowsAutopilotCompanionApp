// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get cancel => 'Batal';

  @override
  String get tryAgain => 'Coba lagi';

  @override
  String get languageTooltip => 'Bahasa';

  @override
  String get languageSystem => 'Default sistem';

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
      'Kamera hanya digunakan di dalam pemindai. Gambar diproses di perangkat dan tidak pernah diunggah ke Carecon atau Microsoft. Hasil tangkapan kamera Windows dihapus dari folder aplikasi sementara setelah didekode.\n\nPengidentifikasi perangkat, nama perangkat, dan penetapan pengguna dipertukarkan langsung dengan Microsoft Graph di tenant yang dipilih untuk tugas manajemen yang diminta. Tidak ada iklan dan tidak ada telemetri analitik.\n\nID tenant dan ID klien publik disimpan secara lokal. Token akses dan data perangkat hanya tersimpan di memori. \"Akhiri sesi aplikasi\" menghapusnya, tetapi tidak mengeluarkan Anda dari Windows atau dari akun Microsoft Anda di browser.\n\nHanya jika Anda mengaktifkan \"Simpan kredensial\" di Pengaturan, nama pengguna, kata sandi, atau rahasia klien Anda disimpan dalam bentuk terenkripsi di keychain atau keystore perangkat ini. Anda dapat menghapusnya kapan saja di Pengaturan.\n\nJika Anda mengaktifkan kunci aplikasi di Pengaturan, aplikasi baru terbuka setelah sistem operasi Anda memverifikasi identitas Anda dengan sidik jari, wajah, atau PIN perangkat. Aplikasi tidak pernah menerima atau menyimpan data biometrik.\n\nAplikasi tidak membuat akun pengguna. Akun kerja dikelola dan dihapus oleh organisasi Anda. Microsoft dapat mencatat peristiwa masuk dan manajemen sesuai kebijakan tenant Anda.';

  @override
  String get privacyLicenses => 'Lisensi sumber terbuka';

  @override
  String get privacyClose => 'Mengerti';

  @override
  String get loginHeroChip => 'PRE-PROVISIONING, DIKONSEPKAN ULANG';

  @override
  String get loginHeroTitle => 'Pindai.\nKonfigurasi.\nSebarkan.';

  @override
  String get loginHeroSubtitle =>
      'Dari kode QR white glove hingga konfigurasi perangkat yang tepat. Satu alur kerja yang jelas untuk tim IT Anda.';

  @override
  String get chipQrBarcode => 'QR & barcode';

  @override
  String get loginTitle => 'Tenant Anda.\nRuang kerja Anda.';

  @override
  String get loginIntro =>
      'Masuk dengan akun kerja Microsoft Anda. Aman di browser sistem, dengan dukungan MFA.';

  @override
  String get tenantIdLabel => 'ID direktori (tenant)';

  @override
  String get clientIdLabel => 'ID aplikasi (klien)';

  @override
  String get clientSecretNote =>
      'Memerlukan pendaftaran aplikasi publik. Jangan pernah memasukkan rahasia klien. Aplikasi hanya menerima izin yang didelegasikan.';

  @override
  String get signingIn => 'Sedang masuk …';

  @override
  String get signInButton => 'Masuk dengan Microsoft';

  @override
  String get exploreDemo => 'Jelajahi demo offline';

  @override
  String get clearConfig => 'Hapus konfigurasi';

  @override
  String get accountFallback => 'Akun Microsoft';

  @override
  String get navWorkspace => 'Ruang kerja';

  @override
  String get navConnection => 'Koneksi';

  @override
  String get endSessionTooltip =>
      'Akhiri sesi aplikasi (tidak keluar dari Windows)';

  @override
  String get demoBanner =>
      'DEMO • Hanya data fiktif. Tidak ada koneksi ke Microsoft. Perubahan tetap di memori sampai Anda meninggalkan ruang kerja demo ini.';

  @override
  String get metricDevicesLoaded => 'Perangkat dimuat';

  @override
  String get metricLoadedMore => 'Dimuat • masih ada lagi';

  @override
  String get metricOnDevice => 'Diproses di perangkat';

  @override
  String get metricOffline => 'Offline';

  @override
  String get metricDelegated => 'Akses yang didelegasikan';

  @override
  String get devicesTitle => 'Perangkat Autopilot';

  @override
  String get reloadDevices => 'Muat ulang perangkat';

  @override
  String get searchSerialHint => 'Cari nomor seri';

  @override
  String get emptyDevicesTitle => 'Tidak ada perangkat ditemukan';

  @override
  String get emptyDevicesError => 'Perangkat tidak dapat dimuat';

  @override
  String get emptyDevicesBody =>
      'Cari berdasarkan nomor seri atau pindai kode QR pre-provisioning (White Glove).';

  @override
  String get noGroupTag => 'Tanpa tag grup';

  @override
  String get loadMoreDevices => 'Muat perangkat lainnya';

  @override
  String get heroKicker => 'SIAP UNTUK KLIEN BERIKUTNYA';

  @override
  String get heroHeadline => 'Satu pindaian.\nSemuanya di tempat yang tepat.';

  @override
  String get heroBody =>
      'Identifikasi perangkat, tinjau penetapan, sesuaikan konfigurasi.\nAlur kerja pre-provisioning Anda tanpa jalan memutar.';

  @override
  String get scanDeviceCode => 'Pindai kode perangkat';

  @override
  String get connectionTitle => 'Koneksi & transparansi';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Tenant: $tenant\nAkun: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot adalah sumber nama perangkat yang direncanakan, tag grup, dan pengguna Autopilot. Entra ID dan Intune dibaca secara terpisah. Perubahan yang dibuat di sini tidak mengganti nama perangkat Windows yang sudah dikelola dan tidak mengubah pengguna utama Intune.\n\nSelama fase pre-provisioning, rekaman Entra dan Intune mungkin belum ada. Aplikasi tidak pernah memulai penyebaran, reseal, atau mulai ulang.';

  @override
  String get showPrivacyNotice => 'Tampilkan pemberitahuan privasi';

  @override
  String get findDeviceTitle => 'Cari perangkat dari kode';

  @override
  String get findDeviceIntro =>
      'Kode ini tidak melakukan perubahan apa pun. Cari di tenant yang sedang digunakan untuk masuk:';

  @override
  String findAutopilotId(Object id) {
    return 'ID Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Nomor seri: $serial';
  }

  @override
  String get notIncluded => 'Tidak disertakan';

  @override
  String findTenant(Object tenant) {
    return 'Tenant: $tenant';
  }

  @override
  String get findDeviceAction => 'Cari perangkat';

  @override
  String get configureDevice => 'Konfigurasi perangkat';

  @override
  String get reloadState => 'Muat ulang status';

  @override
  String get demoDeviceBanner =>
      'DEMO • Tidak ada perangkat nyata yang diubah.';

  @override
  String get newClient => 'Klien baru';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'Buang draf?';

  @override
  String get reloadDiscardBody =>
      'Memuat ulang akan membuang input Anda yang belum disimpan.';

  @override
  String get leaveDiscardBody =>
      'Input yang belum disimpan akan dibuang saat Anda keluar.';

  @override
  String get confirmDemo => 'Terapkan di demo';

  @override
  String get confirmChange => 'Konfirmasi perubahan';

  @override
  String get reloadedDemo =>
      'Data dibaca ulang dari demo. Perubahan di cloud mungkin baru terlihat setelah beberapa saat. Harap periksa nilai target.';

  @override
  String get reloadedCloud =>
      'Data dibaca ulang dari Microsoft. Perubahan di cloud mungkin baru terlihat setelah beberapa saat. Harap periksa nilai target.';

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
    return 'Perangkat: $serial\nID Autopilot: $id\n\nNama yang direncanakan: $oldName → $newName\nTag grup: $oldTag → $newTag\n\nIni mengubah konfigurasi Autopilot, bukan nama saat ini dari perangkat Windows yang sudah dikelola. Profil dan penetapan grup dapat berubah karena tag grup baru.';
  }

  @override
  String get saveDoneDemo =>
      'Perubahan demo diterapkan. Muat ulang untuk melihat status terkini.';

  @override
  String get saveDoneCloud =>
      'Microsoft menerima permintaan perubahan (HTTP 204). Ini belum memastikan bahwa penyebaran dan profil sudah memprosesnya. Harap muat ulang setelah menunggu sebentar.';

  @override
  String get assignRemoveTitle => 'Hapus penetapan Autopilot?';

  @override
  String get assignTitle => 'Tetapkan pengguna Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Perangkat: $serial\n\nSaat ini: $current\nBaru: $next\n\nTindakan ini hanya mengubah pengguna Autopilot, bukan pengguna utama Intune dan bukan pemilik perangkat Entra.';
  }

  @override
  String get notAssignedShort => 'Belum ditetapkan';

  @override
  String get noAssignmentShort => 'Tanpa penetapan';

  @override
  String get assignDoneDemo =>
      'Permintaan penetapan disimpan di demo. Harap muat ulang dan periksa statusnya.';

  @override
  String get assignDoneCloud =>
      'Permintaan penetapan diterima oleh Microsoft. Harap muat ulang dan periksa statusnya.';

  @override
  String get scanNameTitle => 'Pindai nama perangkat';

  @override
  String get useScannedNameTitle => 'Gunakan nama hasil pindai?';

  @override
  String useScannedNameBody(Object name) {
    return 'Draf baru: $name\n\nBelum ada perubahan di cloud.';
  }

  @override
  String get autopilotConfigTitle => 'Konfigurasi Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Nilai target untuk penyebaran. Nomor seri dan ID perangkat keras tetap tidak berubah.';

  @override
  String get plannedNameLabel => 'Nama perangkat Windows yang direncanakan';

  @override
  String get plannedNameHelper => 'Kosong = penamaan oleh profil penyebaran';

  @override
  String get scanNameTooltip => 'Baca nama perangkat dari kode QR / barcode';

  @override
  String get groupTagLabel => 'Tag grup';

  @override
  String get reviewSave => 'Tinjau & simpan perubahan';

  @override
  String get reloadCloudState => 'Muat ulang status cloud';

  @override
  String get autopilotUserTitle => 'Pengguna Autopilot';

  @override
  String get noDisplayName => 'Tidak ada nama tampilan yang ditetapkan';

  @override
  String get noUserAssigned => 'Tidak ada pengguna yang ditetapkan';

  @override
  String get selectUser => 'Pilih pengguna';

  @override
  String get removeAssignment => 'Hapus penetapan';

  @override
  String get identityTitle => 'Identitas & status manajemen saat ini';

  @override
  String get labelAutopilotId => 'ID Autopilot';

  @override
  String get labelSerialReadOnly => 'Nomor seri (hanya baca)';

  @override
  String get labelEnrollmentState => 'Status pendaftaran';

  @override
  String contextNotLoaded(Object error) {
    return 'Data Intune/Entra belum dimuat sepenuhnya: $error';
  }

  @override
  String get noIntuneRecord =>
      'Belum ada rekaman Intune, atau rekaman terkait telah dihapus. Hal ini bisa normal selama pre-provisioning.';

  @override
  String get labelCurrentName => 'Nama saat ini';

  @override
  String get labelOs => 'Sistem operasi';

  @override
  String get labelCompliance => 'Kepatuhan';

  @override
  String get labelLastSync => 'Sinkronisasi terakhir';

  @override
  String get labelIntuneUser => 'Pengguna Intune';

  @override
  String get noEntraIdentity =>
      'Belum ada identitas perangkat Entra yang ditemukan.';

  @override
  String get labelDisplayName => 'Nama tampilan';

  @override
  String get labelDeviceId => 'ID perangkat';

  @override
  String get labelJoinType => 'Jenis gabung';

  @override
  String get labelEnabled => 'Diaktifkan';

  @override
  String get pickerTitle => 'Cari pengguna di tenant';

  @override
  String get pickerLabel => 'Nama atau UPN (awalan)';

  @override
  String get pickerLimit =>
      'Maksimal 25 hasil. Persempit pencarian jika perlu.';

  @override
  String get pickerSearch => 'Cari';

  @override
  String get scanCodeTitle => 'Pindai kode';

  @override
  String get scanNotice =>
      'Kamera baru dimulai setelah Anda mengizinkannya. Kode QR dan barcode didekode di perangkat ini. Tidak ada foto yang diunggah dan tidak ada perubahan yang diterapkan secara otomatis.';

  @override
  String get startCamera => 'Mulai kamera';

  @override
  String get captureDecode => 'Ambil & dekode';

  @override
  String get stopCamera => 'Hentikan kamera';

  @override
  String get importImage => 'Impor gambar';

  @override
  String get manualTitle => 'Pemindai perangkat keras atau input manual';

  @override
  String get manualHint =>
      'Pemindai USB dan Bluetooth mengetik ke kolom ini dan biasanya diakhiri dengan Enter.';

  @override
  String get codeContentLabel => 'Isi kode';

  @override
  String get codeContentHint => 'Nomor seri, nama perangkat, atau teks QR';

  @override
  String get useText => 'Gunakan teks';

  @override
  String get cameraPreview => 'Pratinjau kamera';

  @override
  String get cameraOff => 'Kamera nonaktif';

  @override
  String get imageTypeLabel => 'Gambar kode';

  @override
  String get statusUnauthorized => 'Sesi telah berakhir. Silakan masuk lagi.';

  @override
  String get statusForbidden =>
      'Izin tidak ada. Periksa persetujuan admin, peran Intune, dan lisensi.';

  @override
  String get statusNotFound =>
      'Perangkat tidak ditemukan. Periksa kode dan tenant yang aktif.';

  @override
  String get statusConflict =>
      'Konflik dengan perubahan lain. Muat ulang perangkat.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft membatasi permintaan. Coba lagi setelah $seconds detik.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft membatasi permintaan. Coba lagi setelah beberapa detik.';

  @override
  String get statusRejected =>
      'Microsoft Graph menolak permintaan. Muat ulang sebelum mencoba mengubah lagi.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' ID permintaan: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Masukkan GUID yang valid.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 karakter: huruf, angka, tanda hubung; tidak boleh hanya angka.';

  @override
  String get msgGroupTagTooLong => 'Tag grup: maksimal 128 karakter.';

  @override
  String get msgNoControlCharacters => 'Karakter kontrol tidak diizinkan.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Karakter kontrol tidak diizinkan.';

  @override
  String get msgScanEmpty => 'Masukkan atau pindai kode.';

  @override
  String get msgScanTooLarge => 'Kode terlalu besar (maks. 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Masukkan minimal dua karakter.';

  @override
  String get msgSearchTooShort =>
      'Masukkan minimal dua karakter untuk mencari.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Kode kosong atau terlalu besar (maks. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Kode QR multi-blok tidak didukung. Pindai nomor seri sebagai gantinya.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Kolom tidak valid dalam kode perangkat: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId dalam kode QR bukan GUID yang valid.';

  @override
  String get msgTenantIdInvalid =>
      'TenantId dalam kode QR bukan GUID yang valid.';

  @override
  String get msgCodeWithoutIdentifier =>
      'ZtdId, SerialNumber, atau DeviceName tidak ditemukan dalam kode QR.';

  @override
  String get msgTextCodeInvalid =>
      'Kode teks terlalu panjang atau berisi karakter kontrol.';

  @override
  String get msgUrlRejected =>
      'Alamat web bukan kode perangkat dan tidak pernah dibuka.';

  @override
  String get msgJsonInvalid => 'Kode QR tidak berisi JSON yang valid.';

  @override
  String get msgJsonObjectRequired => 'Kode perangkat harus berisi objek JSON.';

  @override
  String get msgTenantMismatch =>
      'Kode QR ini milik tenant lain. Tidak ada permintaan yang dikirim.';

  @override
  String get msgNameOnlyCode =>
      'Kode ini hanya berisi nama perangkat. Pindai nomor seri atau kode pre-provisioning.';

  @override
  String get msgNoNameInCode =>
      'Tidak ada nama perangkat dalam kode ini. Pindai label nama.';

  @override
  String get msgGuidsRequired =>
      'ID tenant dan ID klien harus berupa GUID yang valid.';

  @override
  String get msgInvalidCallback => 'Alamat callback masuk tidak valid.';

  @override
  String get msgBrowserNotOpened => 'Browser sistem tidak dapat dibuka.';

  @override
  String get msgSignInExpired => 'Proses masuk telah kedaluwarsa.';

  @override
  String get msgSignInUnmatched => 'Respons masuk tidak dapat dicocokkan.';

  @override
  String msgSignInRejected(Object error) {
    return 'Proses masuk Microsoft ditolak: $error. Periksa tenant, izin, dan Akses Bersyarat.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft tidak mengembalikan kode otorisasi.';

  @override
  String get msgSignInDiscarded => 'Proses masuk ini telah dibuang.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Proses masuk dibatalkan atau terjadi kesalahan browser ($code).';
  }

  @override
  String get msgSignInNoNetwork =>
      'Tidak ada koneksi jaringan untuk proses masuk.';

  @override
  String get msgSignInUnreachable =>
      'Layanan masuk Microsoft tidak dapat dijangkau.';

  @override
  String get msgSignInTimeout => 'Waktu proses masuk Microsoft habis.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Permintaan token gagal (HTTP $status). Masuk lagi dan periksa persetujuan admin.';
  }

  @override
  String get msgTokenInvalid => 'Respons token dari Microsoft tidak valid.';

  @override
  String get msgTokenIncomplete =>
      'Respons token dari Microsoft tidak lengkap.';

  @override
  String get msgSessionExpired => 'Sesi telah berakhir. Silakan masuk lagi.';

  @override
  String get msgSessionEnded => 'Sesi aplikasi sudah berakhir.';

  @override
  String get msgRenewNoNetwork =>
      'Tidak ada koneksi untuk memperbarui proses masuk.';

  @override
  String get msgRenewUnreachable =>
      'Layanan masuk tidak dapat dijangkau. Coba lagi.';

  @override
  String get msgRenewTimeout => 'Waktu pembaruan sesi habis.';

  @override
  String get msgSignInResponseInvalid =>
      'Respons masuk tidak valid. Coba lagi.';

  @override
  String get msgConfigLoadFailed =>
      'Konfigurasi tersimpan tidak dapat dimuat. Masukkan ID lagi.';

  @override
  String get msgConfigSaveFailed => 'Konfigurasi tidak dapat disimpan.';

  @override
  String get msgConfigDeleteFailed =>
      'Konfigurasi tersimpan tidak dapat dihapus.';

  @override
  String get msgUntrustedEndpoint =>
      'Alamat lanjutan Graph yang tidak tepercaya diblokir.';

  @override
  String get msgInvalidDeviceId =>
      'ID perangkat tidak valid. Tidak ada permintaan yang dikirim.';

  @override
  String get msgGraphNoNetwork =>
      'Tidak ada koneksi jaringan. Perubahan belum dikonfirmasi; muat ulang sebelum mencoba lagi.';

  @override
  String get msgGraphUnreachable =>
      'Graph tidak dapat dijangkau. Muat ulang sebelum menyimpan lagi.';

  @override
  String get msgGraphTimeout =>
      'Waktu habis. Server mungkin sudah menerapkan perubahan. Harap muat ulang.';

  @override
  String get msgGraphUnreadable => 'Respons Graph tidak dapat dibaca.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Format data dari Microsoft Graph tidak terduga.';

  @override
  String get msgDemoDeviceNotFound => 'Perangkat demo tidak ditemukan.';

  @override
  String get msgConfigChanged =>
      'Konfigurasi telah diubah sementara itu. Harap muat ulang dan tinjau draf Anda lagi.';

  @override
  String get msgAssignmentChanged =>
      'Penetapan pengguna telah diubah sementara itu. Harap muat ulang.';

  @override
  String get msgNoUsersFound => 'Tidak ada pengguna ditemukan.';

  @override
  String get msgImageFormat => 'Gunakan gambar PNG atau JPEG.';

  @override
  String get msgImageTooLarge =>
      'Gambar tidak valid atau terlalu besar (maks. 25 megapiksel).';

  @override
  String get msgImageCorrupt => 'File gambar rusak atau tidak didukung.';

  @override
  String get msgImageUnreadable => 'Gambar tidak dapat dibaca.';

  @override
  String get msgNoCodeFound =>
      'Kode QR atau barcode yang dapat dibaca tidak ditemukan. Dekatkan, hindari silau, lalu coba lagi.';

  @override
  String get msgCameraNotFound =>
      'Kamera tidak ditemukan. Gunakan impor gambar sebagai gantinya.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Kamera tidak tersedia ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'Gambar terlalu besar. Maksimal 20 MB.';

  @override
  String get msgImageFileUnopenable => 'File gambar tidak dapat dibuka.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Pemilihan gambar tidak tersedia ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Pengambilan gambar gagal ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Hasil tangkapan sementara tidak dapat diproses.';

  @override
  String get msgCaptureDeleteFailed =>
      'Hasil tangkapan sementara tidak dapat dihapus. Periksa cache aplikasi.';

  @override
  String get msgFieldRequired => 'Kolom ini wajib diisi.';

  @override
  String get msgInvalidCredentials =>
      'Nama pengguna atau kata sandi tidak valid.';

  @override
  String get msgMfaRequired =>
      'Akun ini memerlukan autentikasi multifaktor. Gunakan \"Masuk pengguna (browser)\" sebagai gantinya.';

  @override
  String get msgConditionalAccessBlocked =>
      'Kebijakan Akses Bersyarat memblokir proses masuk. Gunakan \"Masuk pengguna (browser)\" atau hubungi administrator Anda.';

  @override
  String get msgConsentRequired =>
      'Persetujuan untuk izin aplikasi belum ada. Minta administrator Anda untuk memberikan persetujuan admin.';

  @override
  String get msgClientSecretInvalid =>
      'Rahasia klien tidak valid. Masukkan nilai rahasia, bukan ID rahasia.';

  @override
  String get msgClientSecretExpired =>
      'Rahasia klien telah kedaluwarsa. Buat rahasia baru di pendaftaran aplikasi.';

  @override
  String get msgAppNotFound =>
      'Aplikasi masuk tidak tersedia di tenant ini. Minta administrator Anda untuk mengizinkannya, atau gunakan masuk melalui browser dengan pendaftaran aplikasi Anda sendiri.';

  @override
  String get msgTenantNotFound =>
      'Tenant tidak ditemukan. Periksa ID tenant atau domain dari nama pengguna.';

  @override
  String get msgUsernameInvalid =>
      'Masukkan nama pengguna sebagai nama@perusahaan.com agar tenant dapat ditemukan.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Aktifkan \"Izinkan alur klien publik\" di pendaftaran aplikasi untuk menggunakan nama pengguna dan kata sandi.';

  @override
  String get msgCredentialStoreFailed =>
      'Kredensial tidak dapat disimpan atau dibaca dengan aman di perangkat ini.';

  @override
  String get settingsTitle => 'Pengaturan';

  @override
  String get settingsTooltip => 'Pengaturan';

  @override
  String get authSectionTitle => 'Metode autentikasi';

  @override
  String get authInteractiveTitle => 'Masuk pengguna (browser)';

  @override
  String get authInteractiveBody =>
      'Masuk dengan akun kerja Microsoft Anda di browser sistem. Mendukung MFA dan Akses Bersyarat. Direkomendasikan.';

  @override
  String get authPasswordTitle => 'Nama pengguna & kata sandi';

  @override
  String get authPasswordBody =>
      'Masuk dengan nama pengguna dan kata sandi langsung di aplikasi. ID tenant atau ID aplikasi tidak diperlukan: tenant ditemukan dari nama pengguna Anda.';

  @override
  String get authPasswordWarning =>
      'Microsoft tidak menyarankan alur ini. Jika akun memerlukan MFA, aplikasi akan otomatis dilanjutkan dengan masuk menggunakan kode. Kebijakan Akses Bersyarat atau organisasi Anda mungkin tetap memblokirnya, dan aplikasi Microsoft Intune PowerShell harus diizinkan. Gunakan masuk melalui browser jika memungkinkan.';

  @override
  String get authDeviceCodeTitle => 'Masuk pengguna dengan kode (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Masuk dengan akun kerja Microsoft Anda di perangkat apa pun, termasuk autentikasi multifaktor (MFA). ID tenant atau ID aplikasi tidak diperlukan: tenant ditemukan dari nama pengguna Anda.';

  @override
  String get authDeviceCodeShort => 'Masuk dengan kode (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Masukkan nama pengguna Anda. Anda akan mendapat kode singkat dan masuk di halaman Microsoft, termasuk autentikasi multifaktor. Kata sandi Anda tidak pernah dimasukkan di aplikasi ini.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Menggunakan klien publik Microsoft Intune PowerShell. MFA didukung. Beberapa organisasi memblokir metode masuk ini dengan Akses Bersyarat.';

  @override
  String get signInDeviceCode => 'Masuk dengan kode';

  @override
  String get deviceCodeDialogTitle => 'Masuk dengan kode';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Buka $url di perangkat apa pun dan masukkan kode ini. Lalu masuk dan konfirmasikan autentikasi multifaktor jika diminta.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Akun ini memerlukan autentikasi multifaktor, sehingga proses masuk dilanjutkan dengan kode.';

  @override
  String get deviceCodeOpen => 'Buka halaman masuk';

  @override
  String get deviceCodeCopy => 'Salin kode';

  @override
  String get deviceCodeCopied => 'Kode disalin.';

  @override
  String get deviceCodeWaiting => 'Menunggu Anda menyelesaikan proses masuk …';

  @override
  String get deviceCodeCodeLabel => 'Kode masuk';

  @override
  String get msgDeviceCodeExpired =>
      'Kode kedaluwarsa sebelum proses masuk selesai. Coba lagi.';

  @override
  String get msgDeviceCodeDeclined => 'Proses masuk ditolak.';

  @override
  String get authEnterpriseTitle => 'Aplikasi enterprise (rahasia klien)';

  @override
  String get authEnterpriseBody =>
      'Terhubung sebagai aplikasi itu sendiri dengan pendaftaran aplikasi dan rahasia klien. Menggunakan izin aplikasi tanpa pengguna yang masuk.';

  @override
  String get authEnterpriseWarning =>
      'Rahasia klien memberikan akses ke seluruh aplikasi. Gunakan pendaftaran aplikasi khusus dengan hak akses minimal, rotasi rahasia secara berkala, dan berikan persetujuan admin untuk izin aplikasi.';

  @override
  String get credentialsSectionTitle => 'Kredensial';

  @override
  String get saveCredentialsTitle => 'Simpan kredensial di perangkat ini';

  @override
  String get saveCredentialsBody =>
      'Menyimpan nama pengguna, kata sandi, atau rahasia klien secara terenkripsi di keychain atau keystore sistem sehingga Anda tidak perlu mengetiknya lagi. Nonaktif secara default.';

  @override
  String get savedCredentialsPresent =>
      'Kredensial tersimpan di perangkat ini.';

  @override
  String get savedCredentialsNone => 'Tidak ada kredensial yang tersimpan.';

  @override
  String get deleteCredentials => 'Hapus kredensial tersimpan';

  @override
  String get credentialsDeleted => 'Kredensial tersimpan telah dihapus.';

  @override
  String get languageSectionTitle => 'Bahasa';

  @override
  String authMethodLabel(Object method) {
    return 'Autentikasi: $method';
  }

  @override
  String get changeAuth => 'Ubah';

  @override
  String get authInteractiveShort => 'Masuk pengguna';

  @override
  String get authPasswordShort => 'Nama pengguna & kata sandi';

  @override
  String get authEnterpriseShort => 'Aplikasi enterprise';

  @override
  String get usernameLabel => 'Nama pengguna (UPN)';

  @override
  String get passwordLabel => 'Kata sandi';

  @override
  String get clientSecretLabel => 'Nilai rahasia klien';

  @override
  String get showSecret => 'Tampilkan';

  @override
  String get hideSecret => 'Sembunyikan';

  @override
  String get loginIntroPassword =>
      'Masuk dengan akun kerja Microsoft Anda. Tenant ditemukan dari nama pengguna Anda. Kata sandi dikirim langsung ke Microsoft dan hanya disimpan jika Anda mengaktifkan penyimpanan di Pengaturan.';

  @override
  String get loginIntroEnterprise =>
      'Terhubung dengan pendaftaran aplikasi enterprise Anda. Rahasia klien dikirim langsung ke Microsoft dan hanya disimpan jika Anda mengaktifkan penyimpanan di Pengaturan.';

  @override
  String get clientSecretNotePassword =>
      'Menggunakan klien publik Microsoft Intune PowerShell, seperti Windows Autopilot Companion yang asli. Tanpa MFA. Aplikasi hanya menerima izin yang didelegasikan.';

  @override
  String get clientSecretNoteEnterprise =>
      'Memerlukan pendaftaran aplikasi dengan izin aplikasi dan persetujuan admin. Aplikasi bertindak tanpa pengguna yang masuk.';

  @override
  String get signInEnterprise => 'Hubungkan dengan aplikasi enterprise';

  @override
  String enterpriseUser(Object clientId) {
    return 'Aplikasi enterprise $clientId';
  }

  @override
  String get rememberNote =>
      'Kredensial disimpan dengan aman setelah berhasil masuk (lihat Pengaturan).';

  @override
  String get msgBiometricUnsupported =>
      'Perangkat ini tidak memiliki sidik jari, wajah, atau kunci layar yang dapat digunakan aplikasi.';

  @override
  String get msgBiometricNotEnrolled =>
      'Belum ada sidik jari, wajah, atau kunci layar yang disiapkan di perangkat ini. Siapkan terlebih dahulu di pengaturan perangkat.';

  @override
  String get msgBiometricFailed =>
      'Identitas tidak dapat diverifikasi. Silakan coba lagi.';

  @override
  String get msgBiometricLockedOut =>
      'Terlalu banyak percobaan gagal. Tunggu sebentar atau buka kunci perangkat dengan PIN, lalu coba lagi.';

  @override
  String get appProtectionSectionTitle => 'Perlindungan aplikasi';

  @override
  String get appLockTitle => 'Buka kunci dengan biometrik';

  @override
  String get appLockBody =>
      'Sidik jari, wajah, atau PIN perangkat diperlukan untuk membuka aplikasi. Kredensial tersimpan tetap terkunci sampai Anda membuka kunci aplikasi.';

  @override
  String get appLockEnableReason =>
      'Konfirmasikan identitas Anda untuk mengaktifkan kunci aplikasi';

  @override
  String get appLockDisableReason =>
      'Konfirmasikan identitas Anda untuk menonaktifkan kunci aplikasi';

  @override
  String get appLockEnabledNote => 'Kunci aplikasi aktif.';

  @override
  String get appLockDisabledNote => 'Kunci aplikasi nonaktif.';

  @override
  String get appLockTimeoutTitle => 'Kunci aplikasi';

  @override
  String get lockTimeoutImmediately => 'Segera saat meninggalkan aplikasi';

  @override
  String get lockTimeoutOneMinute => 'Setelah 1 menit';

  @override
  String get lockTimeoutFiveMinutes => 'Setelah 5 menit';

  @override
  String get lockTimeoutFifteenMinutes => 'Setelah 15 menit';

  @override
  String get saveCredentialsLockHint =>
      'Tips: aktifkan kunci aplikasi di \"Perlindungan aplikasi\" agar kredensial tersimpan hanya dapat digunakan setelah Anda membuka kunci aplikasi.';

  @override
  String get lockTitle => 'Aplikasi terkunci';

  @override
  String get lockBody =>
      'Verifikasi identitas Anda untuk membuka aplikasi dan kredensial tersimpan Anda.';

  @override
  String get lockUnlockButton => 'Buka kunci';

  @override
  String get lockUnlockReason => 'Buka kunci Autopilot Companion App';

  @override
  String get lockResetLink => 'Tidak bisa membuka kunci? Reset aplikasi';

  @override
  String get lockResetTitle => 'Reset aplikasi?';

  @override
  String get lockResetBody =>
      'Ini menghapus kredensial tersimpan serta ID tenant dan ID aplikasi yang tersimpan, dan menonaktifkan kunci aplikasi. Bahasa dan metode masuk tetap dipertahankan.';

  @override
  String get lockResetConfirm => 'Hapus data dan reset';

  @override
  String get loginAppTitle =>
      'Aplikasi pendamping untuk Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Temukan perangkat Windows Autopilot dengan kode QR atau barcode dan siapkan untuk pre-provisioning (white glove): nama perangkat, tag grup, dan pengguna yang ditetapkan.';

  @override
  String get loginRefsTitle => 'Berdasarkan';

  @override
  String get loginRefsIntro =>
      'Penerus aplikasi contoh Xamarin dari Microsoft, diperluas dengan ide dari versi Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (aplikasi contoh Microsoft, diarsipkan)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Aplikasi independen oleh Carecon. Tidak berafiliasi dengan, didukung, atau disponsori oleh Microsoft. Microsoft, Intune, Windows, dan Entra adalah merek dagang dari grup perusahaan Microsoft.';

  @override
  String get openInBrowser => 'Buka di browser';

  @override
  String get navApps => 'Aplikasi';

  @override
  String get appsTitle => 'Pencarian aplikasi Intune';

  @override
  String get appsIntro =>
      'Masukkan ID aplikasi dari log Intune Management Extension atau sebagian nama aplikasi. Ini menunjukkan aplikasi di balik sebuah ID, misalnya saat Enrollment Status Page (ESP) gagal.';

  @override
  String get appsSearchHint => 'ID aplikasi atau nama aplikasi';

  @override
  String get appsSearchAction => 'Cari aplikasi';

  @override
  String get appsPaste => 'Tempel dari clipboard';

  @override
  String appsResultCount(Object count) {
    return 'Hasil: $count';
  }

  @override
  String get appsEmptyTitle => 'Tidak ada aplikasi ditemukan';

  @override
  String get appsEmptyBody =>
      'Periksa ID atau namanya. Akun memerlukan izin untuk membaca aplikasi Intune.';

  @override
  String get appsIdLabel => 'ID aplikasi';

  @override
  String get appsCopyId => 'Salin ID aplikasi';

  @override
  String get appsIdCopied => 'ID aplikasi disalin.';

  @override
  String get appsAssigned => 'Ditetapkan';

  @override
  String get appsNotAssigned => 'Belum ditetapkan';

  @override
  String appsPublisher(Object publisher) {
    return 'Penerbit: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Dibuat: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Diubah: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Masukkan ID aplikasi (GUID) atau minimal dua karakter nama aplikasi.';

  @override
  String get msgIntuneAppNotFound =>
      'Tidak ada aplikasi Intune dengan ID ini yang ditemukan.';

  @override
  String get msgInvalidAppId =>
      'ID aplikasi tidak valid. Tidak ada permintaan yang dikirim.';

  @override
  String get groupTagsLoading => 'Memuat tag grup dari Intune …';

  @override
  String get groupTagsReload => 'Muat ulang tag grup';

  @override
  String get groupTagHelper =>
      'Hanya tag grup yang sudah digunakan di Intune yang dapat dipilih. Tag baru memerlukan konfirmasi Anda.';

  @override
  String get groupTagAddNew => 'Tambahkan tag grup baru …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (baru)';
  }

  @override
  String get groupTagNewTitle => 'Tag grup baru';

  @override
  String get groupTagNewLabel => 'Nama tag grup baru';

  @override
  String get groupTagNewContinue => 'Lanjutkan';

  @override
  String get groupTagConfirmTitle => 'Buat tag grup baru?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” belum digunakan oleh perangkat Autopilot mana pun di tenant ini. Tag dibuat saat Anda menyimpan perubahan. Periksa ejaannya, karena grup dinamis dan penetapan Autopilot bergantung pada tag tersebut.';
  }

  @override
  String get groupTagConfirmAction => 'Buat tag';
}
