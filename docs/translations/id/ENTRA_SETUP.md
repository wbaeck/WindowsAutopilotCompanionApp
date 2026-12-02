<a id="top"></a>
# Penyiapan Microsoft Entra untuk Autopilot Companion

[Versi asli bahasa Inggris: ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Riwayat dokumen**

| Versi | Tanggal | Penulis | Perubahan |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Versi awal: metode masuk, izin, kredensial tersimpan. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Kunci aplikasi, izin pencarian aplikasi Intune, catatan izin tag grup. Diterjemahkan ke 30 bahasa (`translations/`). |
| 1.0.0 (terjemahan) | 2026-11-30 | Wolfgang Bäck                     | Terjemahan panduan penyiapan bahasa Inggris, versi 1.1.0. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Diperbarui untuk panduan bahasa Inggris versi 1.2.0 (pendaftaran perangkat baru, izin grup). |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | Diperbarui untuk panduan bahasa Inggris versi 1.4.0 (masuk melalui browser hanya memerlukan nama pengguna; pendaftaran aplikasi sendiri opsional). |

Aplikasi dapat terhubung ke tenant dengan empat cara. Pilih metodenya di **Pengaturan → Metode autentikasi**.
Metode masuk pengguna (browser, kode, kata sandi) menggunakan klien publik bawaan dan tidak memerlukan ID, hanya nama
pengguna. Aplikasi enterprise selalu menggunakan pendaftaran aplikasi Anda sendiri; masuk melalui browser dapat
menggunakannya secara opsional.

| Metode | Grant | ID yang diperlukan | Izin | Memerlukan rahasia | MFA / Akses Bersyarat |
|---|---|---|---|---|---|
| **Masuk pengguna (browser)** – direkomendasikan | Authorization code + PKCE | Tidak ada (nama pengguna); pendaftaran aplikasi sendiri opsional | Didelegasikan | Tidak | Didukung |
| **Masuk pengguna dengan kode (MFA)** | Device code | Tidak ada (nama pengguna) | Didelegasikan | Tidak | **Didukung** |
| **Nama pengguna & kata sandi** | Resource owner password (ROPC) | Tidak ada (nama pengguna) | Didelegasikan | Tidak | Dilanjutkan sebagai masuk dengan kode jika MFA diperlukan |
| **Aplikasi enterprise (rahasia klien)** | Client credentials | Tenant + ID aplikasi | Aplikasi | Ya | T/A (tanpa pengguna) |

<a id="common-steps"></a>
## Langkah umum (pendaftaran aplikasi sendiri)

Hanya untuk aplikasi enterprise, atau untuk masuk melalui browser jika organisasi Anda memblokir klien bawaan.

1. Pusat admin Entra → **Pendaftaran aplikasi** → **Pendaftaran baru** (tenant tunggal).
2. Salin **ID direktori (tenant)** dan **ID aplikasi (klien)** ke halaman masuk
   (masuk melalui browser: **Pendaftaran aplikasi sendiri (opsional)**).

<a id="browser"></a>
## Masuk pengguna (browser)

Direkomendasikan. Mendukung MFA, kunci sandi (passkey), dan Akses Bersyarat. **Tidak memerlukan ID tenant, ID aplikasi,
maupun pendaftaran aplikasi**:

1. Masukkan nama pengguna Anda (`alex@contoso.com`). Tenant diambil dari domainnya; halaman Microsoft terbuka dengan
   nama yang sudah terisi.
2. Masukkan kata sandi dan MFA di halaman Microsoft (browser dalam aplikasi di Android/iOS, browser sistem di Windows).
3. Aplikasi masuk dengan klien publik Microsoft *Microsoft Graph Command Line Tools*
   (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) dan URI pengalihan terdaftarnya `http://localhost`: aplikasi mendengarkan
   pada port lokal acak dan menerima jawabannya di sana.
4. Izin yang didelegasikan di bawah ini memerlukan **persetujuan admin** satu kali (*Setujui atas nama organisasi Anda*
   saat administrator pertama kali masuk, atau *Aplikasi enterprise → Microsoft Graph Command Line Tools → Izin*).

### Opsional: pendaftaran aplikasi sendiri

Hanya diperlukan jika organisasi Anda memblokir klien bawaan. Buka **Pendaftaran aplikasi sendiri (opsional)** di
halaman masuk dan masukkan ID tenant dan ID aplikasi; keduanya diingat di perangkat ini. Konfigurasikan pendaftarannya:

- **Autentikasi → Tambahkan platform → Aplikasi seluler dan desktop**. Tambahkan URI pengalihan berikut:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Izinkan alur klien publik**: tidak diperlukan.
- **Izin API → Microsoft Graph → Didelegasikan**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (hanya untuk pencarian **Aplikasi**), `Device.Read.All`. Berikan persetujuan admin.
- Pengguna yang masuk memerlukan peran Intune yang boleh mengelola perangkat Windows Autopilot. Peran yang sama dan
  izin yang sama (`DeviceManagementServiceConfig.ReadWrite.All`) digunakan untuk membaca tag grup yang
  ditawarkan halaman perangkat di daftar tarik-turun **Tag grup** (tag dari semua perangkat Autopilot di tenant) dan untuk
  **mendaftarkan perangkat baru** (mengimpor hash perangkat keras dengan impor perangkat Autopilot).
- Untuk menambahkan perangkat baru ke grup di tab **Pendaftaran** (mencari grup, menambahkan anggota), proses masuk juga memerlukan izin
  yang didelegasikan `Group.Read.All` dan `GroupMember.ReadWrite.All`. Tambahkan izin tersebut ke pendaftaran aplikasi, berikan
  persetujuan admin, dan aktifkan **Pengaturan → Tambahkan perangkat baru ke grup**. Sakelar ini nonaktif secara default karena
  persetujuan yang belum ada memblokir proses masuk melalui browser. Pengguna yang masuk harus diizinkan mengubah keanggotaan grup
  (misalnya pemilik grup atau peran seperti *Groups Administrator*). Grup dengan keanggotaan dinamis tidak dapat menerima perangkat
  secara langsung dan tidak ditawarkan.

Izin dan peran Intune di atas juga berlaku untuk klien bawaan.

<a id="device-code"></a>
## Masuk pengguna dengan kode (MFA)

Gunakan ini jika akun memerlukan autentikasi multifaktor (MFA). Ini adalah cara termudah untuk masuk
dengan MFA karena **tidak memerlukan ID tenant, ID aplikasi, maupun pendaftaran aplikasi**.

1. Pilih **Pengaturan → Metode autentikasi → Masuk pengguna dengan kode (MFA)** dan masukkan nama pengguna Anda
   (`alex@contoso.com`). Tenant diambil dari domainnya.
2. Aplikasi menampilkan kode singkat dan halaman Microsoft (`microsoft.com/devicelogin`). Ketuk **Buka halaman
   masuk**, atau buka halaman tersebut di perangkat lain (misalnya ponsel Anda).
3. Masukkan kode, masuk, dan setujui MFA. Aplikasi melanjutkan dengan sendirinya.

Catatan:

- Aplikasi masuk dengan klien publik *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`), seperti yang dilakukan Windows Autopilot Companion yang asli.
  Tenant harus mengizinkan aplikasi ini (*Aplikasi enterprise → Microsoft Graph Command Line Tools*).
  Jika tidak tersedia, aplikasi melaporkan *“Aplikasi masuk tidak tersedia di tenant ini”*;
  gunakan masuk melalui browser dengan pendaftaran aplikasi Anda sendiri.
- Akses Bersyarat dapat memblokir alur device code (kondisi *Alur autentikasi*). Aplikasi kemudian menampilkan
  *“Kebijakan Akses Bersyarat memblokir proses masuk”*; gunakan masuk melalui browser.
- Kode berlaku selama 15 menit. Batal menutup dialog dan berhenti menunggu.
- Hanya halaman HTTPS Microsoft yang ditampilkan atau dibuka. Tidak ada kata sandi yang dimasukkan di aplikasi.
- Dengan **Simpan kredensial**, hanya nama pengguna yang disimpan.

<a id="password"></a>
## Nama pengguna & kata sandi

Hanya untuk tenant uji atau akun layanan yang dikecualikan dari MFA. Microsoft tidak menyarankan alur ini.

**Jika akun memerlukan MFA, aplikasi otomatis melanjutkan dengan masuk menggunakan kode di atas**, sehingga akun
MFA tetap dapat masuk.

**Tidak diperlukan pendaftaran aplikasi, ID tenant, atau ID aplikasi.** Aplikasi melakukan apa yang dilakukan Windows Autopilot
Companion yang asli:

- Tenant diambil dari domain nama pengguna (`alex@contoso.com` → `contoso.com`).
- Aplikasi masuk dengan klien publik *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) dan meminta izin yang telah disetujui untuknya
  (`https://graph.microsoft.com/.default`). Untuk menggunakan klien publik lain, build dengan
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. Pendaftaran perangkat baru ke grup hanya berfungsi jika izin grup
  di atas telah disetujui untuk klien tersebut.
- Tenant harus mengizinkan aplikasi tersebut (persetujuan pengguna atau admin untuk aplikasi enterprise Microsoft Graph Command Line Tools) dan
  pengguna memerlukan peran Intune yang boleh mengelola perangkat Windows Autopilot.
- Akun tidak boleh memerlukan MFA, passkey, atau kebijakan Akses Bersyarat yang memblokir alur ini.
  Jika tidak, aplikasi menampilkan *“Akun ini memerlukan autentikasi multifaktor”* atau
  *“Kebijakan Akses Bersyarat memblokir proses masuk”*. Gunakan masuk melalui browser jika demikian.
- Akun tamu: gunakan masuk melalui browser, atau masuk dengan nama pengguna dari tenant target.

<a id="enterprise"></a>
## Aplikasi enterprise (rahasia klien)

Aplikasi bertindak sebagai pendaftaran aplikasi itu sendiri, tanpa pengguna yang masuk.

- **Sertifikat & rahasia → Rahasia klien baru**. Masukkan **nilai** rahasia (bukan ID rahasia) di aplikasi.
  Tetapkan masa berlaku yang singkat dan rotasi secara berkala.
- **Izin API → Microsoft Graph → Aplikasi**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (hanya untuk pencarian **Aplikasi**),
  `Device.Read.All`, `User.Read.All`, dan untuk menambahkan perangkat baru ke grup `Group.Read.All` dan
  `GroupMember.ReadWrite.All`. Berikan persetujuan admin.
- Gunakan pendaftaran khusus dengan hak akses minimal. Rahasia memberikan akses ke seluruh tenant kepada
  siapa pun yang memegangnya.
- Aplikasi meminta cakupan `https://graph.microsoft.com/.default`, sehingga tepat izin aplikasi yang
  diberikan yang berlaku.

<a id="saving-credentials"></a>
## Menyimpan kredensial

Secara default tidak ada rahasia yang disimpan. Di **Pengaturan → Kredensial** Anda dapat mengaktifkan
**Simpan kredensial di perangkat ini**:

- Nama pengguna, kata sandi, dan rahasia klien ditulis ke penyimpanan sistem operasi setelah berhasil
  masuk: Keychain (iOS), enkripsi berbasis Keystore (Android), Credential Manager (Windows).
- Data tersebut tidak pernah disimpan di preferensi, log, atau pencadangan (pencadangan Android dinonaktifkan).
- Menonaktifkan opsi ini, **Hapus kredensial tersimpan**, dan **Hapus konfigurasi** di halaman masuk
  menghapusnya. Token selalu tetap di memori dan dibuang saat sesi aplikasi berakhir.
- Masuk melalui browser tidak pernah menyimpan kata sandi; Microsoft yang menyimpan sesi tersebut.

<a id="app-lock"></a>
### Lindungi kredensial tersimpan dengan kunci aplikasi

Kredensial tersimpan disimpan secara terenkripsi, tetapi dapat dibaca oleh siapa pun yang dapat membuka aplikasi di perangkat yang tidak terkunci.
Untuk perangkat bersama atau seluler, aktifkan **Pengaturan → Perlindungan aplikasi → Buka kunci dengan biometrik**:

- Aplikasi hanya terbuka setelah sistem operasi memverifikasi pengguna dengan sidik jari, wajah, atau PIN perangkat
  (BiometricPrompt di Android, Face ID / Touch ID di iOS, Windows Hello di Windows). Aplikasi tidak pernah menerima
  data biometrik.
- Setelah cold start, isi aplikasi, dan bersamanya kredensial tersimpan, bahkan tidak dimuat sebelum dibuka kuncinya.
- Kunci aktif kembali setelah waktu yang dipilih di latar belakang (segera, 1, 5, atau 15 menit). Masuk melalui
  browser, perintah izin kamera, dan pemilih gambar tidak memicunya.
- Mengaktifkan atau menonaktifkan kunci memerlukan pemeriksaan yang berhasil. **Tidak bisa membuka kunci? Reset aplikasi** di layar kunci menghapus
  kredensial tersimpan, ID tersimpan, dan pengaturan kunci, alih-alih melewati kunci.
- Pengaturan kunci adalah preferensi aplikasi biasa: melindungi dari akses sembarangan, bukan dari perangkat yang di-root atau
  di-jailbreak. Gunakan manajemen perangkat (kepatuhan Intune, kebijakan PIN perangkat) untuk itu.
- Tips Intune/MDM: kebijakan PIN perangkat atau biometrik adalah prasyarat. Tanpa kunci layar, aplikasi menolak
  mengaktifkan kunci.

<a id="error-messages"></a>
## Pesan kesalahan

| Pesan | Penyebab umum |
|---|---|
| Nama pengguna atau kata sandi tidak valid | Kredensial salah (AADSTS50126) |
| Memerlukan autentikasi multifaktor | MFA diwajibkan (AADSTS50076/50079): gunakan masuk melalui browser |
| Akses Bersyarat memblokir proses masuk | AADSTS53003 dan terkait |
| Persetujuan administrator belum ada | AADSTS65001: berikan persetujuan admin |
| Rahasia klien tidak valid / kedaluwarsa | AADSTS7000215 / 7000222: masukkan nilai rahasia atau buat yang baru |
| ID aplikasi tidak ditemukan di tenant ini | AADSTS700016: periksa ID klien dan tenant |
| Aktifkan "Izinkan alur klien publik" | AADSTS7000218: klien publik tenant tidak mengizinkan nama pengguna dan kata sandi |
| Perangkat tidak dapat ditambahkan ke grup | Grup bersifat dinamis, atau `GroupMember.ReadWrite.All` belum diberikan / tidak diminta (sakelar di pengaturan), atau pengguna tidak boleh mengubah grup tersebut |
