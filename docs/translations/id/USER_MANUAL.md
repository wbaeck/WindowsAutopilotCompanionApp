<a id="top"></a>
# Autopilot Companion – Panduan Pengguna

| | |
|---|---|
| **Produk** | Autopilot Companion App (Android, iOS, Windows) |
| **Versi** | 1.1.0 |
| **Bahasa** | 30 bahasa, lihat [Bahasa](#sec-9) dan [terjemahan](../README.md) |
| **Versi asli bahasa Inggris** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Semua bahasa** | [README.md](../README.md) |

**Riwayat dokumen**

| Versi | Tanggal | Penulis | Perubahan |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Terjemahan panduan bahasa Inggris, versi 1.4.0. |

Tangkapan layar menampilkan antarmuka bahasa Inggris di ponsel, kecuali dinyatakan lain. Tangkapan layar dibuat dari
aplikasi itu sendiri (`tool/generate_manual_screenshots.ps1`), sehingga sesuai dengan versi saat ini.

Tangkapan layar menampilkan antarmuka bahasa Inggris; nama tombol dan kolom dalam teks diberikan dalam bahasa Indonesia, seperti di aplikasi.

---

<a id="contents"></a>
## Daftar isi

1. [Fungsi aplikasi](#sec-1)
2. [Instalasi](#sec-2)
3. [Masuk](#sec-3)
4. [Pengaturan](#sec-4)
5. [Ruang kerja](#sec-5)
6. [Memindai kode](#sec-6)
7. [Mengonfigurasi perangkat](#sec-7)
8. [Mode demo](#sec-8)
9. [Bahasa](#sec-9)
10. [Privasi dan keamanan](#sec-10)
11. [Pemecahan masalah](#sec-11)

---

<a id="sec-1"></a>
## 1. Fungsi aplikasi

Autopilot Companion membantu staf IT menyiapkan perangkat Windows selama **pre-provisioning Windows Autopilot
(White Glove)**. Anda mengidentifikasi perangkat melalui kode QR, barcode, atau nomor serinya, lalu di Microsoft
Intune / Autopilot Anda dapat:

- mengubah **nama perangkat yang direncanakan** (nama komputer),
- mengubah **tag grup**,
- **menetapkan atau menghapus pengguna Autopilot**,
- melihat status **Intune dan Entra ID** perangkat yang bersifat hanya baca.

Aplikasi tidak pernah memulai penyebaran, reseal, atau mulai ulang, dan kode yang dipindai tidak pernah mengubah apa pun dengan sendirinya.
Setiap perubahan memerlukan konfirmasi Anda.

**Yang Anda perlukan**

- Akun kerja Microsoft di tenant yang memiliki perangkat tersebut, dengan peran Intune yang boleh mengelola
  perangkat Windows Autopilot.
- Untuk metode masuk browser dan aplikasi enterprise: ID tenant dan ID aplikasi (klien) dari sebuah
  pendaftaran aplikasi (lihat [ENTRA_SETUP.md](ENTRA_SETUP.md)). Metode lainnya tidak memerlukan keduanya.

**Perbandingan dengan dua aplikasi yang menjadi dasar aplikasi ini**

Aplikasi ini adalah penerus aplikasi contoh Xamarin yang diarsipkan,
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) dari Microsoft, dan mengambil alih
fungsi-fungsi
[Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
dari Mike’s MDM Blog. “–” berarti fungsi tersebut tidak dijelaskan di sumber itu.

| Fungsi | Aplikasi contoh Microsoft | Power Apps companion | Aplikasi ini |
|---|:---:|:---:|:---:|
| Masuk ke tenant Anda sendiri | ✔ | ✔ | ✔ (4 metode, MFA) |
| Bekerja di tenant lain (tamu / mitra) | ✔ (ID tenant) | – | ✔ |
| Mencari perangkat berdasarkan nomor seri | ✔ | ✔ | ✔ |
| Memindai kode QR pre-provisioning | ✔ | ✔ | ✔ |
| Memindai barcode nomor seri | – | ✔ | ✔ (juga label nama perangkat) |
| Mengubah tag grup | ✔ | ✔ | ✔ |
| Memilih tag grup dari daftar | – | ✔ | ✔ (daftar tarik-turun tag yang digunakan di Intune, tag baru dengan konfirmasi, [7.1](#sec-7-1)) |
| Mengubah nama perangkat yang direncanakan | ✔ | – | ✔ |
| Menetapkan, mengubah, atau menghapus pengguna | ✔ | ✔ | ✔ |
| Menampilkan detail perangkat Intune / Entra | – | ✔ | ✔ |
| Mencari aplikasi Intune berdasarkan ID (pemecahan masalah ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), juga berdasarkan nama |
| Android, iOS, dan Windows dari satu basis kode | Xamarin (tidak lagi didukung) | Power Apps | ✔ Flutter |
| Kunci aplikasi, 30 bahasa, demo offline | – | – | ✔ |

<a id="sec-2"></a>
## 2. Instalasi

| Platform | Cara |
|---|---|
| **Windows 10/11 (x64)** | Jalankan `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, atau ekstrak `AutopilotCompanion-1.1.0-Windows-x64.zip` dan mulai `autopilot_companion.exe`. |
| **Android 7.0+** | Salin `AutopilotCompanion-1.1.0-Android-debug.apk` ke ponsel, buka, dan izinkan “Instal aplikasi tidak dikenal” untuk pengelola file Anda. Izinkan kamera saat pemindai memintanya. |
| **iOS** | Dibuat dengan Xcode di Mac dan didistribusikan melalui TestFlight atau App Store. |

File-file tersebut ada di folder `dist` bersama `SHA256SUMS.txt` untuk memverifikasi unduhan.

<a id="sec-3"></a>
## 3. Masuk

Halaman masuk meminta detail dari metode yang dipilih. **Jelajahi demo offline** berfungsi tanpa akun
Microsoft ([mode demo](#sec-8)). Kedua tombol di kanan atas mengganti
[bahasa](#sec-9) dan membuka [pengaturan](#sec-4).

| 1. Browser (direkomendasikan) | 2. Kode (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Nama pengguna & kata sandi** | **4. Aplikasi enterprise** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

Baris **Autentikasi: …** menampilkan metode saat ini. **Ubah** membuka pengaturan.

Kartu diawali dengan judul **Aplikasi pendamping untuk Microsoft Intune Autopilot**. Di bagian akhirnya, **Berdasarkan** menautkan ke
aplikasi contoh Microsoft dan ke Power Apps companion yang menjadi dasar aplikasi ini (keduanya dibuka di browser). Ini adalah
aplikasi independen oleh Carecon dan tidak berafiliasi dengan Microsoft.

<a id="sec-3-1"></a>
### 3.1 Masuk pengguna (browser) – direkomendasikan

Mendukung MFA dan Akses Bersyarat.

1. Masukkan **ID direktori (tenant)** dan **ID aplikasi (klien)** dari pendaftaran aplikasi Anda.
2. Ketuk **Masuk dengan Microsoft**. Browser sistem terbuka; masuklah dan setujui MFA.
3. Browser kembali ke aplikasi, yang kemudian membuka ruang kerja.

Kedua ID diingat di perangkat ini (keduanya tidak rahasia). **Hapus konfigurasi** menghapusnya.

<a id="sec-3-2"></a>
### 3.2 Masuk pengguna dengan kode (MFA)

Cara termudah untuk akun dengan MFA. **ID tenant dan ID aplikasi tidak diperlukan.**

1. Masukkan **Nama pengguna (UPN)** Anda, misalnya `alex@contoso.com`, lalu ketuk **Masuk dengan kode**.
2. Sebuah dialog menampilkan kode singkat dan halaman Microsoft.
3. Ketuk **Buka halaman masuk**, atau buka halaman tersebut di perangkat lain, misalnya ponsel Anda. Masukkan kode, masuk, dan
   setujui MFA. **Salin kode** menaruh kode di clipboard.
4. Aplikasi masuk dengan sendirinya begitu Anda selesai. **Batal** menghentikan penantian. Kode berlaku selama 15 menit.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>
### 3.3 Nama pengguna & kata sandi

Untuk tenant uji dan akun tanpa MFA. **ID tenant dan ID aplikasi tidak diperlukan.**

1. Masukkan **Nama pengguna (UPN)** (`name@company.com`) dan **Kata sandi**. Ikon mata menampilkan atau menyembunyikan kata sandi.
2. Ketuk **Masuk dengan Microsoft**.

**Jika akun memerlukan MFA, aplikasi otomatis melanjutkan dengan masuk menggunakan kode** dan menjelaskan alasannya:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft tidak menyarankan penggunaan kata sandi di aplikasi. Akses Bersyarat dapat memblokir metode ini; gunakan masuk melalui browser jika demikian.

<a id="sec-3-4"></a>
### 3.4 Aplikasi enterprise (rahasia klien)

Aplikasi bertindak sebagai pendaftaran aplikasi itu sendiri, tanpa pengguna yang masuk.

1. Masukkan **ID tenant**, **ID aplikasi (klien)**, dan **nilai rahasia klien** (bukan ID rahasia).
2. Ketuk **Hubungkan dengan aplikasi enterprise**.

Gunakan pendaftaran khusus dengan hak akses minimal dan rotasi rahasia secara berkala.

<a id="sec-3-5"></a>
### 3.5 Kesalahan input

Kolom yang kosong atau salah ditandai sebelum apa pun dikirim ke Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Pada desktop atau tablet, halaman menampilkan panel tambahan di samping formulir:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>
## 4. Pengaturan

Buka pengaturan dengan ikon roda gigi di halaman masuk (atau **Ubah** di baris *Autentikasi*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Metode autentikasi** – pilih salah satu dari empat metode. Pilihan disimpan seketika dan digunakan oleh
halaman masuk. Beberapa metode menampilkan petunjuk, misalnya bahwa Microsoft tidak menyarankan penggunaan kata sandi.

**Kredensial**

- **Simpan kredensial di perangkat ini** **nonaktif secara default**. Jika diaktifkan dan proses masuk berhasil, aplikasi
  menyimpan nama pengguna, kata sandi, atau rahasia klien Anda secara terenkripsi di penyimpanan kunci sistem (Keychain di iOS,
  Keystore di Android, Credential Manager di Windows). Data tersebut diisi kembali saat aplikasi dimulai berikutnya.
- Pada masuk dengan kode, hanya nama pengguna yang disimpan. Masuk melalui browser tidak pernah menyimpan kata sandi.
- **Hapus kredensial tersimpan** menghapus semuanya. Menonaktifkan opsi ini juga menghapusnya.

**Bahasa** – pilih bahasa aplikasi (lihat [Bahasa](#sec-9)).

<a id="sec-4-1"></a>
### 4.1 Perlindungan aplikasi (buka kunci biometrik)

Anda dapat mewajibkan sidik jari, pemindaian wajah, atau PIN perangkat setiap kali aplikasi dibuka. Dengan demikian, kredensial tersimpan
tetap terkunci di balik identitas perangkat Anda, bahkan jika orang lain memegang ponsel atau PC yang tidak terkunci.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Buka **Pengaturan → Perlindungan aplikasi** dan aktifkan **Buka kunci dengan biometrik**. Sistem meminta Anda mengonfirmasi
   identitas satu kali. Mengubah kunci menjadi **nonaktif** memerlukan konfirmasi yang sama.
2. Pilih **Kunci aplikasi**: *Segera saat meninggalkan aplikasi*, *Setelah 1 menit* (default), *Setelah 5 menit*, atau
   *Setelah 15 menit*. Aplikasi terkunci lagi saat Anda kembali setelah waktu tersebut.
3. Saat kunci aktif, aplikasi dimulai dengan **layar kunci**. Perintah sistem muncul dengan sendirinya; ketuk **Buka kunci**
   untuk menampilkannya lagi. Tidak ada bagian aplikasi, termasuk kredensial tersimpan, yang dimuat sebelum Anda membuka kunci.
4. Di Android dan iOS, isi aplikasi disembunyikan saat aplikasi berada di latar belakang atau di pengalih aplikasi.
   Di Windows, aplikasi terkunci saat diminimalkan lebih lama dari waktu yang dipilih.

Catatan:

- Kunci ini berfungsi dengan **Face ID / Touch ID** (iOS), **sidik jari / wajah / PIN / pola** (Android), dan
  **Windows Hello** (Windows). PIN atau kata sandi perangkat selalu diterima sebagai cadangan, sehingga sensor yang gagal tidak pernah
  mengunci Anda di luar. Jika perangkat tidak memiliki kunci layar atau biometrik yang disiapkan, sakelar menampilkan pesan sebagai gantinya.
- Aplikasi tidak pernah melihat atau menyimpan data biometrik. Sistem operasi yang melakukan pemeriksaan.
- Masuk, perintah izin kamera, dan pemilih gambar tidak memicu kunci.
- Jika Anda tidak dapat lagi membuka kunci aplikasi (misalnya kunci layar perangkat dihapus), ketuk
  **Tidak bisa membuka kunci? Reset aplikasi** di layar kunci. Setelah konfirmasi, tindakan ini **menghapus** kredensial tersimpan, ID
  tenant dan aplikasi yang tersimpan, serta pengaturan kunci. Tindakan ini tidak pernah membukanya. Bahasa dan metode masuk tetap dipertahankan.
- Kunci ini melindungi dari akses sembarangan. Kunci ini tidak melindungi perangkat yang di-root atau di-jailbreak.
- Tips: saat Anda mengaktifkan **Simpan kredensial**, halaman pengaturan mengingatkan Anda untuk mengaktifkan kunci aplikasi juga.

<a id="sec-5"></a>
## 5. Ruang kerja

Setelah masuk, ruang kerja menampilkan perangkat Autopilot di tenant Anda.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Header**: menu bahasa, pemberitahuan privasi, dan **Akhiri sesi aplikasi** (ikon panah). Mengakhiri sesi
  menghapus token dari memori. Ini **tidak** mengeluarkan Anda dari Windows atau dari akun Microsoft Anda di browser.
- **Pindai kode perangkat** memulai [pemindai](#sec-6).
- **Perangkat Autopilot**: ketuk perangkat untuk [mengonfigurasinya](#sec-7). **Muat ulang perangkat** (panah
  melingkar) atau tarik daftar ke bawah untuk menyegarkannya. **Muat perangkat lainnya** memuat halaman berikutnya.
- **Cari nomor seri**: ketik sebagian nomor seri dan tekan panah atau Enter.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

Ruang kerja memiliki tiga tab: **Ruang kerja** (perangkat), **Aplikasi** (pencarian aplikasi, lihat di bawah), dan **Koneksi**.

<a id="sec-5-1"></a>
### 5.1 Aplikasi: mencari aplikasi Intune

Tab **Aplikasi** menjawab pertanyaan “aplikasi apa di balik ID ini?”. Log Intune Management Extension dan
pemecahan masalah Enrollment Status Page (ESP) hanya menyebut aplikasi berdasarkan ID-nya, misalnya saat aplikasi gagal diinstal
selama Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Ketik atau tempel **ID aplikasi** (GUID) atau sebagian **nama aplikasi** atau penerbit. Ikon clipboard menempelkan teks
   dan langsung mencari. Jika Anda menempelkan seluruh baris log, GUID pertama di dalamnya yang digunakan.
2. Ketuk panah atau tekan Enter. Sebuah ID menampilkan satu aplikasi tersebut. Sebuah nama menampilkan hingga 50 aplikasi yang cocok, diurutkan berdasarkan nama.
3. Setiap hasil menampilkan nama, penerbit, jenis (misalnya `win32LobApp`), apakah ditetapkan, statusnya,
   ID aplikasi (pilih teks atau ketuk **Salin ID aplikasi**), tanggal, dan awal deskripsi.

Pencarian ini bersifat hanya baca. Pencarian ini memerlukan izin Intune untuk membaca aplikasi
(`DeviceManagementApps.Read.All`, lihat [ENTRA_SETUP.md](ENTRA_SETUP.md)). Mode demo memiliki tiga aplikasi fiktif,
misalnya ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

Tab **Koneksi** menampilkan tenant, akun, dan apa yang dapat dan tidak dapat dilakukan aplikasi:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Pada layar lebar, tab berpindah ke rail samping:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-6"></a>
## 6. Memindai kode

Pemindai membaca kode QR (misalnya kode pre-provisioning Autopilot), barcode (nomor seri), dan
label nama perangkat.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Sumber | Cara |
|---|---|
| **Kamera** | Ketuk **Mulai kamera** dan izinkan kamera. Di Android dan iOS, kode terdeteksi secara otomatis. Di Windows ketuk **Ambil & dekode**. **Hentikan kamera** mematikannya. |
| **Gambar** | **Impor gambar** membaca PNG atau JPEG (hingga 20 MB). |
| **Pemindai perangkat keras / keyboard** | Pemindai USB dan Bluetooth mengetik ke **Isi kode** dan biasanya diakhiri dengan Enter. Anda juga dapat mengetik teksnya dan mengetuk **Gunakan teks**. |

Gambar didekode di perangkat dan tidak pernah diunggah. Kamera baru dimulai setelah Anda mengetuk tombolnya.

**Setelah pemindaian dari ruang kerja**, aplikasi menampilkan apa yang ditemukannya dan bertanya sebelum mencari:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Ketuk **Cari perangkat**. Kode dengan ID Autopilot membuka perangkat tersebut. Nomor seri membuka perangkat dengan nomor seri
yang persis sama. Kode dari tenant lain ditolak. Alamat web dalam kode tidak pernah dibuka.

<a id="sec-7"></a>
## 7. Mengonfigurasi perangkat

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Nama perangkat Windows yang direncanakan** – nama yang diberikan kepada perangkat selama penyebaran. Kosong berarti profil
   penyebaran yang menamai perangkat. 1–15 huruf, angka, atau tanda hubung, tidak boleh hanya angka. Ikon QR di kolom membaca
   nama dari label.
2. **Tag grup** – daftar tarik-turun. Lihat [Tag grup](#sec-7-1) di bawah.
3. Ketuk **Tinjau & simpan perubahan**. Ringkasan menampilkan nilai lama dan baru. Konfirmasikan dengan **Konfirmasi perubahan**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft menerapkan perubahan Autopilot dengan penundaan. Kolom tetap terkunci; ketuk **Muat ulang status cloud** setelah
   menunggu sebentar dan periksa nilainya. Jika orang lain mengubah perangkat sementara itu, aplikasi berhenti dan meminta Anda memuat ulang.

<a id="sec-7-1"></a>
### 7.1 Tag grup

Tag grup tidak diketik. Kolom **Tag grup** adalah daftar tarik-turun berisi tag grup yang sudah digunakan perangkat Autopilot
di tenant Anda di Intune (dimuat saat halaman dibuka, diurutkan berdasarkan nama). Daftar ini juga menampilkan tag milik
perangkat itu sendiri.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Pilih tag** dari daftar. Hanya tag yang sudah digunakan yang dapat dipilih.
- **Hapus tag** dengan entri pertama, **Tanpa tag grup**.
- **Tambahkan tag baru** dengan **Tambahkan tag grup baru**. Masukkan nama (hingga 128 karakter, tanpa karakter kontrol)
  dan ketuk **Lanjutkan**. Aplikasi kemudian menanyakan **Buat tag grup baru?** dan menyebutkan tag tersebut. Hanya setelah Anda mengonfirmasi dengan
  **Buat tag** tag tersebut dipilih. Tag ditampilkan sebagai *nama (baru)* sampai disimpan. Jika nama sudah ada (bahkan dengan
  huruf besar/kecil yang berbeda), tag yang sudah ada yang dipilih dan tidak ada pertanyaan yang diajukan.
- Belum ada yang ditulis. Perubahan, termasuk tag baru, baru diterapkan dengan **Tinjau & simpan perubahan** dan konfirmasinya.
- Saat daftar dimuat, kolom dinonaktifkan. Jika tidak dapat dimuat, kesalahan ditampilkan dengan **Muat ulang tag grup**;
  Anda tetap dapat menghapus tag atau menambahkan yang baru dengan konfirmasi.

Periksa ejaan tag baru dengan cermat: grup perangkat dinamis dan penetapan Autopilot bergantung padanya.
Siapa yang boleh mengubah perangkat mana ditentukan oleh peran Intune dan tag cakupan akun Anda, bukan oleh daftar ini.

**Pengguna Autopilot** – **Pilih pengguna** mencari di tenant berdasarkan nama atau awalan UPN (maksimal 25 hasil). **Hapus penetapan**
menghapus pengguna. Keduanya meminta konfirmasi.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Identitas & status manajemen saat ini** menampilkan ID Autopilot, nomor seri (hanya baca) dan, bila tersedia,
rekaman Intune dan Entra ID. Rekaman tersebut dapat tidak ada selama pre-provisioning, dan itu normal.

Perubahan di sini tidak mengganti nama perangkat Windows yang sudah dikelola dan tidak mengubah pengguna utama Intune.

<a id="sec-8"></a>
## 8. Mode demo

**Jelajahi demo offline** membuka ruang kerja dengan dua perangkat fiktif. Tidak ada yang dikirim ke Microsoft dan
perubahan tetap di memori sampai Anda meninggalkan demo. Gunakan untuk mencoba aplikasi, untuk pelatihan, atau untuk peninjauan toko aplikasi.
Layar demo menampilkan banner **DEMO**.

<a id="sec-9"></a>
## 9. Bahasa

Aplikasi mengikuti bahasa perangkat dan mendukung 30 bahasa: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română dan ਪੰਜਾਬੀ.
Bahasa lain menampilkan bahasa Inggris. Bahasa Arab, Persia, dan Urdu ditulis dari kanan ke kiri dan seluruh tata letak dicerminkan.
Ubah bahasa dengan ikon terjemahan (atau di pengaturan). Daftar dapat digulir:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Default sistem** kembali ke bahasa perangkat. Pilihan Anda diingat. Di Android 13+ dan iOS, Anda juga dapat
mengatur bahasa per aplikasi di pengaturan sistem.

<a id="sec-10"></a>
## 10. Privasi dan keamanan

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Gambar diproses di perangkat dan tidak pernah diunggah. Tanpa iklan, tanpa analitik.
- Data perangkat hanya dipertukarkan dengan Microsoft Graph di tenant tempat Anda masuk.
- Token dan data perangkat tetap di memori dan dibuang saat sesi aplikasi berakhir.
- Hanya ID tenant, ID aplikasi, dan bahasa yang disimpan sebagai teks biasa. Kata sandi dan rahasia klien disimpan
  hanya jika Anda mengaktifkan **Simpan kredensial**, dan itu pun hanya di penyimpanan kunci sistem operasi.
- **Kunci aplikasi** opsional ([4.1](#sec-4-1)) membuat sistem operasi memverifikasi Anda dengan
  sidik jari, wajah, atau PIN perangkat sebelum aplikasi dibuka. Data biometrik tidak pernah sampai ke aplikasi.
- Proses masuk menggunakan halaman Microsoft (browser atau kode). Halaman kode hanya dibuka untuk alamat HTTPS Microsoft.
- **Privasi** menampilkan pemberitahuan kapan saja, beserta lisensi sumber terbuka.

<a id="sec-11"></a>
## 11. Pemecahan masalah

| Pesan | Yang harus dilakukan |
|---|---|
| Nama pengguna atau kata sandi tidak valid. | Periksa akun. Coba masuk melalui browser atau kode. |
| Akun ini memerlukan autentikasi multifaktor… | Gunakan **Masuk pengguna dengan kode (MFA)** atau masuk melalui browser. |
| Kebijakan Akses Bersyarat memblokir proses masuk. | Organisasi Anda memblokir metode ini. Gunakan masuk melalui browser dengan pendaftaran aplikasi Anda. |
| Aplikasi masuk tidak tersedia di tenant ini. | Aplikasi Microsoft Intune PowerShell tidak diizinkan di tenant. Hubungi administrator Anda atau gunakan masuk melalui browser. |
| Persetujuan untuk izin aplikasi belum ada. | Administrator harus memberikan persetujuan admin. |
| Tenant tidak ditemukan. | Periksa domain nama pengguna atau ID tenant. |
| Masukkan nama pengguna sebagai nama@perusahaan.com… | Tenant diambil dari domain nama pengguna. |
| Kode kedaluwarsa… / Proses masuk ditolak. | Mulai kembali proses masuk dengan kode. |
| Rahasia klien tidak valid / telah kedaluwarsa. | Masukkan **nilai** rahasia, bukan ID rahasia, atau buat rahasia baru. |
| HTTP 403: Izin tidak ada… | Akun tidak memiliki peran Intune, atau persetujuan admin belum ada. |
| HTTP 404: Perangkat tidak ditemukan… | Kode salah atau tenant salah. |
| HTTP 429: Microsoft membatasi permintaan… | Tunggu sejumlah detik yang ditampilkan lalu coba lagi. |
| Kode QR ini milik tenant lain. | Anda masuk ke tenant yang berbeda dari tenant di kode QR. |
| Kode QR atau barcode yang dapat dibaca tidak ditemukan. | Dekatkan, hindari silau, atau ketik nomor seri. |
| Kamera tidak tersedia. | Izinkan kamera di pengaturan sistem atau gunakan **Impor gambar** / input manual. |
| Kredensial tidak dapat disimpan atau dibaca dengan aman di perangkat ini. | Penyimpanan kunci perangkat terkunci atau tidak tersedia. Nonaktifkan **Simpan kredensial** atau buka kunci perangkat. |
| Belum ada sidik jari, wajah, atau kunci layar yang disiapkan di perangkat ini… | Siapkan kunci layar atau biometrik di pengaturan perangkat, lalu aktifkan kembali kunci aplikasi. |
| Terlalu banyak percobaan gagal… | Tunggu sebentar atau buka kunci perangkat dengan PIN, lalu ketuk **Buka kunci** lagi. |
| Identitas tidak dapat diverifikasi. | Ketuk **Buka kunci** dan coba lagi. Gunakan PIN perangkat jika sensor terus gagal. |
| Masukkan ID aplikasi (GUID) atau minimal dua karakter nama aplikasi. | Pencarian aplikasi memerlukan GUID lengkap atau dua karakter atau lebih dari nama. |
| Tidak ada aplikasi ditemukan / Tidak ada aplikasi Intune dengan ID ini yang ditemukan. | Periksa ID dan tenant. Nama dicari pada nama aplikasi dan penerbit. |
| HTTP 403 di tab **Aplikasi**. | Akun atau pendaftaran aplikasi tidak memiliki `DeviceManagementApps.Read.All` atau peran Intune yang boleh membaca aplikasi. |
| Tag grup tidak dapat dimuat (kesalahan dengan **Muat ulang tag grup**). | Periksa koneksi dan izin Intune, lalu ketuk **Muat ulang tag grup**. Menghapus tag atau menambahkan yang baru tetap berfungsi. |
| Saya tidak bisa lagi membuka kunci aplikasi. | Ketuk **Tidak bisa membuka kunci? Reset aplikasi** di layar kunci (menghapus kredensial dan ID tersimpan). |

Jika masalah tetap ada, catat **ID permintaan** yang ditampilkan pada kesalahan HTTP dan berikan kepada administrator Anda.
Penyiapan pendaftaran aplikasi dijelaskan di [ENTRA_SETUP.md](ENTRA_SETUP.md).
