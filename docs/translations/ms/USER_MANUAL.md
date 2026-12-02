<a id="top"></a>

# Autopilot Companion – Manual Pengguna

| | |
|---|---|
| **Produk** | Autopilot Companion App (Android, iOS, Windows) |
| **Versi** | 1.1.0 |
| **Bahasa** | 30 bahasa, lihat [Bahasa](#sec-9) dan [terjemahan](../README.md) |
| **Asal bahasa Inggeris** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Semua bahasa** | [README.md](../README.md) |

**Sejarah dokumen**

| Versi | Tarikh | Pengarang | Perubahan |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Terjemahan manual bahasa Inggeris, versi 1.4.0. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Dikemas kini untuk tab Daftar, manual bahasa Inggeris versi 1.5.0. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Baris gilir pendaftaran: imbas beberapa peranti, mulakan bersama-sama, status bagi setiap peranti, langkau penantian, keluarkan peranti (bahagian 5.2, tangkapan skrin 33–38); tab Terkini baharu dengan peranti yang didaftarkan dalam 30 minit hingga 24 jam yang lalu atau jam tersuai (bahagian 5.3, tangkapan skrin 39–40); pengguna demo Peter Parker (peter@contoso.com) dan tag kumpulan Bern_DE. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Tab Terkini: ketik peranti untuk melihat tag kumpulan, pengguna yang ditetapkan dan kumpulannya (bahagian 5.3, tangkapan skrin 41); manual bahasa Inggeris versi 1.7.0. |
| 1.9.0 | 2026-12-01 | Wolfgang Bäck                     | Pengimbas untuk kod QR berputar: gambaran keseluruhan bahagian, bahagian yang tiada, masa satu pusingan, mulakan semula, tangkapan automatik pada Windows (bahagian 5.2); manual bahasa Inggeris versi 1.9.0. |
| 1.10.0 | 2026-12-02 | Wolfgang Bäck                     | Log masuk pelayar hanya memerlukan nama pengguna; pendaftaran aplikasi sendiri ialah bahagian pilihan (bahagian 3.1); manual bahasa Inggeris versi 1.11.0. |
Tangkapan skrin menunjukkan antara muka bahasa Inggeris pada telefon melainkan dinyatakan sebaliknya. Tangkapan skrin ini dijana daripada aplikasi itu sendiri
(`tool/generate_manual_screenshots.ps1`), jadi ia sepadan dengan versi semasa.

Tangkapan skrin menunjukkan antara muka bahasa Inggeris; nama butang dan medan dalam teks diberikan dalam Bahasa Melayu, seperti dalam aplikasi.

---

<a id="contents"></a>

## Kandungan

1. [Fungsi aplikasi](#sec-1)
2. [Pemasangan](#sec-2)
3. [Log masuk](#sec-3)
4. [Tetapan](#sec-4)
5. [Ruang kerja](#sec-5)
6. [Mengimbas kod](#sec-6)
7. [Mengkonfigurasi peranti](#sec-7)
8. [Mod demo](#sec-8)
9. [Bahasa](#sec-9)
10. [Privasi dan keselamatan](#sec-10)
11. [Penyelesaian masalah](#sec-11)

---

<a id="sec-1"></a>

## 1. Fungsi aplikasi

Autopilot Companion membantu kakitangan IT menyediakan peranti Windows semasa **pra-peruntukan Windows Autopilot
(White Glove)**. Anda mengenal pasti peranti melalui kod QR, kod bar atau nombor sirinya dan kemudian, dalam Microsoft
Intune / Autopilot:

- menukar **nama peranti yang dirancang** (nama komputer),
- menukar **tag kumpulan**,
- **menugaskan atau mengalih keluar pengguna Autopilot**,
- melihat keadaan **Intune dan Entra ID** peranti yang bersifat baca sahaja.

Aplikasi tidak pernah memulakan penggunaan, penyegelan semula atau mula semula, dan kod yang diimbas tidak pernah mengubah apa-apa dengan sendirinya.
Setiap perubahan memerlukan pengesahan anda.

**Anda memerlukan**

- Akaun kerja Microsoft dalam penyewa yang memiliki peranti tersebut, dengan peranan Intune yang boleh mengurus
  peranti Windows Autopilot.
- Untuk kaedah log masuk aplikasi perusahaan: ID penyewa dan ID aplikasi (klien) bagi sebuah pendaftaran aplikasi (lihat
  [ENTRA_SETUP.md](ENTRA_SETUP.md)). Log masuk pengguna (pelayar, kod, kata laluan) tidak memerlukan kedua-duanya.

**Perbandingan dengan dua aplikasi yang menjadi asas aplikasi ini**

Aplikasi ini ialah pengganti aplikasi sampel Xamarin yang telah diarkibkan
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) daripada Microsoft dan mengambil alih
fungsi
[Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
oleh Mike’s MDM Blog. “–” bermaksud fungsi itu tidak diterangkan dalam sumber tersebut.

| Fungsi | Sampel Microsoft | Power Apps companion | Aplikasi ini |
|---|:---:|:---:|:---:|
| Log masuk ke penyewa anda sendiri | ✔ | ✔ | ✔ (4 kaedah, MFA) |
| Bekerja dalam penyewa lain (tetamu / rakan kongsi) | ✔ (ID penyewa) | – | ✔ |
| Mencari peranti mengikut nombor siri | ✔ | ✔ | ✔ |
| Mengimbas kod QR pra-peruntukan | ✔ | ✔ | ✔ |
| Mengimbas kod bar nombor siri | – | ✔ | ✔ (juga label nama peranti) |
| Menukar tag kumpulan | ✔ | ✔ | ✔ |
| Memilih tag kumpulan daripada senarai | – | ✔ | ✔ (senarai juntai bawah tag yang digunakan dalam Intune, tag baharu dengan pengesahan, [7.1](#sec-7-1)) |
| Menukar nama peranti yang dirancang | ✔ | – | ✔ |
| Menugaskan, menukar atau mengalih keluar pengguna | ✔ | ✔ | ✔ |
| Menunjukkan butiran peranti Intune / Entra | – | ✔ | ✔ |
| Mencari aplikasi Intune mengikut ID (penyelesaian masalah ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), juga mengikut nama |
| Mendaftarkan peranti baharu (cincang perkakasan) dengan tag kumpulan, pengguna dan kumpulan | Skrip `Get-WindowsAutopilotInfo -Online` sahaja | – | ✔ ([5.2](#sec-5-2)), melalui kod QR, menunggu sehingga selesai |
| Android, iOS dan Windows daripada satu pangkalan kod | Xamarin (tidak lagi disokong) | Power Apps | ✔ Flutter |
| Kunci aplikasi, 30 bahasa, demo luar talian | – | – | ✔ |

<a id="sec-2"></a>

## 2. Pemasangan

| Platform | Cara |
|---|---|
| **Windows 10/11 (x64)** | Jalankan `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, atau nyahzip `AutopilotCompanion-1.1.0-Windows-x64.zip` dan mulakan `autopilot_companion.exe`. |
| **Android 7.0+** | Salin `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` ke telefon, buka fail itu dan benarkan “Install unknown apps” untuk pengurus fail anda. Benarkan kamera apabila pengimbas memintanya. |
| **iOS** | Dibina dengan Xcode pada Mac dan diedarkan melalui TestFlight atau App Store. |

Fail berada dalam folder `dist` bersama `SHA256SUMS.txt` untuk mengesahkan muat turun.

<a id="sec-3"></a>

## 3. Log masuk

Halaman log masuk meminta butiran bagi kaedah yang dipilih. **Terokai demo luar talian** berfungsi tanpa akaun
Microsoft ([mod demo](#sec-8)). Dua butang di bahagian atas kanan menukar
[bahasa](#sec-9) dan membuka [tetapan](#sec-4).

| 1. Pelayar (disyorkan) | 2. Kod (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Nama pengguna & kata laluan** | **4. Aplikasi perusahaan** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

Baris **Pengesahan: …** menunjukkan kaedah semasa. **Tukar** membuka tetapan.

Kad bermula dengan tajuk **Aplikasi pendamping untuk Microsoft Intune Autopilot**. Di hujungnya, **Berdasarkan** memaut ke
aplikasi sampel Microsoft dan ke Power Apps companion yang menjadi asas aplikasi ini (ia dibuka dalam pelayar). Ini ialah
aplikasi bebas oleh Carecon dan tidak berafiliasi dengan Microsoft.

<a id="sec-3-1"></a>

### 3.1 Log masuk pengguna (pelayar) – disyorkan

Menyokong MFA dan Akses Bersyarat. **Tiada ID penyewa dan tiada ID aplikasi diperlukan.**

1. Masukkan **Nama pengguna (UPN)** anda, contohnya `alex@contoso.com`. Penyewa diambil daripada domainnya.
2. Ketik **Log masuk dengan Microsoft**. Halaman Microsoft dibuka dalam pelayar dengan nama anda sudah diisi; masukkan
   kata laluan anda dan luluskan MFA.
3. Pelayar kembali ke aplikasi, yang kemudian membuka ruang kerja.

Log masuk pertama dalam sesebuah penyewa memerlukan persetujuan pentadbir sekali, lihat
[Persediaan Entra](ENTRA_SETUP.md). Hanya jika organisasi anda menyekat klien Microsoft terbina dalam: buka
**Pendaftaran aplikasi sendiri (pilihan)** dan masukkan **ID Direktori (penyewa)** dan **ID Aplikasi (klien)** bagi
pendaftaran aplikasi anda. ID ini diingati pada peranti ini (ia bukan rahsia); **Kosongkan konfigurasi** mengalih
keluarnya.

<a id="sec-3-2"></a>

### 3.2 Log masuk pengguna dengan kod (MFA)

Cara paling mudah untuk akaun dengan MFA. **ID penyewa dan ID aplikasi tidak diperlukan.**

1. Masukkan **Nama pengguna (UPN)** anda, contohnya `alex@contoso.com`, dan ketik **Log masuk dengan kod**.
2. Dialog menunjukkan kod pendek dan halaman Microsoft.
3. Ketik **Buka halaman log masuk**, atau buka halaman itu pada peranti lain, contohnya telefon anda. Masukkan kod, log masuk dan
   luluskan MFA. **Salin kod** meletakkan kod pada papan keratan.
4. Aplikasi log masuk dengan sendirinya sebaik sahaja anda selesai. **Batal** menghentikan penantian. Kod sah selama 15 minit.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>

### 3.3 Nama pengguna & kata laluan

Untuk penyewa ujian dan akaun tanpa MFA. **ID penyewa dan ID aplikasi tidak diperlukan.**

1. Masukkan **Nama pengguna (UPN)** (`name@company.com`) dan **Kata laluan**. Ikon mata menunjukkan atau menyembunyikan kata laluan.
2. Ketik **Log masuk dengan Microsoft**.

**Jika akaun memerlukan MFA, aplikasi meneruskan secara automatik dengan log masuk menggunakan kod** dan menerangkan sebabnya:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft tidak menggalakkan penggunaan kata laluan dalam aplikasi. Akses Bersyarat boleh menyekat kaedah ini; gunakan log masuk pelayar jika begitu.

<a id="sec-3-4"></a>

### 3.4 Aplikasi perusahaan (rahsia klien)

Aplikasi bertindak sebagai pendaftaran aplikasi itu sendiri, tanpa pengguna yang dilog masuk.

1. Masukkan **ID penyewa**, **ID Aplikasi (klien)** dan **Nilai rahsia klien** (bukan ID rahsia).
2. Ketik **Sambung dengan aplikasi perusahaan**.

Gunakan pendaftaran khusus dengan keistimewaan minimum dan tukar rahsia secara berkala.

<a id="sec-3-5"></a>

### 3.5 Ralat input

Medan yang tiada atau salah ditandakan sebelum apa-apa dihantar kepada Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Pada desktop atau tablet, halaman menunjukkan panel tambahan di sebelah borang:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>

## 4. Tetapan

Buka tetapan dengan ikon gear pada halaman log masuk (atau **Tukar** dalam baris *Pengesahan*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Kaedah pengesahan** – pilih salah satu daripada empat kaedah. Pilihan disimpan serta-merta dan digunakan oleh halaman
log masuk. Sesetengah kaedah menunjukkan petunjuk, contohnya bahawa Microsoft tidak menggalakkan kata laluan. Dengan log masuk pelayar, suis
**Tambah peranti baharu ke kumpulan** juga meminta kebenaran `Group.Read.All` dan `GroupMember.ReadWrite.All`
(memerlukan persetujuan pentadbir; dimatikan secara lalai supaya log masuk sedia ada terus berfungsi).

**Bukti kelayakan**

- **Simpan bukti kelayakan pada peranti ini** adalah **dimatikan secara lalai**. Apabila dihidupkan dan log masuk berjaya, aplikasi
  menyimpan nama pengguna, kata laluan atau rahsia klien anda dalam bentuk disulitkan dalam stor kunci sistem (Keychain pada iOS,
  Keystore pada Android, Credential Manager pada Windows). Ia diisi semula pada permulaan seterusnya.
- Dengan log masuk menggunakan kod, hanya nama pengguna disimpan. Log masuk pelayar tidak pernah menyimpan kata laluan.
- **Padam bukti kelayakan yang disimpan** mengalih keluar semuanya. Mematikan pilihan itu juga memadamkannya.

**Bahasa** – pilih bahasa aplikasi (lihat [Bahasa](#sec-9)).

<a id="sec-4-1"></a>

### 4.1 Perlindungan aplikasi (buka kunci biometrik)

Anda boleh mewajibkan cap jari, imbasan wajah atau PIN peranti setiap kali aplikasi dibuka. Dengan itu bukti kelayakan yang disimpan
kekal terkunci di sebalik identiti peranti anda, walaupun orang lain memegang telefon atau PC yang sudah dibuka kuncinya.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Buka **Tetapan → Perlindungan aplikasi** dan hidupkan **Buka kunci dengan biometrik**. Sistem meminta anda mengesahkan
   identiti anda sekali. **Mematikan** kunci memerlukan pengesahan yang sama.
2. Pilih **Kunci aplikasi**: *Serta-merta apabila meninggalkan aplikasi*, *Selepas 1 minit* (lalai), *Selepas 5 minit* atau
   *Selepas 15 minit*. Aplikasi dikunci semula apabila anda kembali selepas tempoh ini.
3. Apabila kunci dihidupkan, aplikasi bermula dengan **skrin kunci**. Gesaan sistem muncul dengan sendirinya; ketik **Buka kunci**
   untuk menunjukkannya semula. Tiada apa-apa daripada aplikasi, termasuk bukti kelayakan yang disimpan, dimuatkan sebelum anda membuka kunci.
4. Pada Android dan iOS, kandungan aplikasi disembunyikan semasa aplikasi berada di latar belakang atau dalam pensuis aplikasi.
   Pada Windows, aplikasi dikunci apabila diminimumkan lebih lama daripada tempoh yang dipilih.

Nota:

- Kunci ini berfungsi dengan **Face ID / Touch ID** (iOS), **cap jari / wajah / PIN / corak** (Android) dan
  **Windows Hello** (Windows). PIN atau kata laluan peranti sentiasa diterima sebagai alternatif, jadi penderia yang gagal tidak pernah
  mengunci anda di luar. Jika peranti tidak mempunyai kunci skrin atau biometrik yang disediakan, suis menunjukkan mesej sebaliknya.
- Aplikasi tidak pernah melihat atau menyimpan data biometrik. Sistem pengendalian yang melakukan semakan.
- Log masuk, gesaan kebenaran kamera dan pemilih imej tidak mencetuskan kunci.
- Jika anda tidak lagi dapat membuka kunci aplikasi (contohnya kunci skrin peranti telah dialih keluar), ketik
  **Tidak dapat membuka kunci? Tetapkan semula aplikasi** pada skrin kunci. Selepas pengesahan, ini **memadamkan** bukti kelayakan yang disimpan,
  ID penyewa dan aplikasi yang disimpan serta tetapan kunci. Ia tidak pernah membukanya. Bahasa dan kaedah log masuk dikekalkan.
- Kunci ini melindungi daripada akses sambil lalu. Ia tidak melindungi peranti yang telah di-root atau di-jailbreak.
- Petua: apabila anda menghidupkan **Simpan bukti kelayakan**, halaman tetapan mengingatkan anda supaya menghidupkan kunci aplikasi juga.

<a id="sec-5"></a>

## 5. Ruang kerja

Selepas log masuk, ruang kerja menunjukkan peranti Autopilot penyewa anda.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Pengepala**: menu bahasa, notis privasi dan **Tamatkan sesi aplikasi** (ikon anak panah). Menamatkan sesi
  memadamkan token daripada memori. Ia **tidak** melog keluar anda daripada Windows atau akaun Microsoft anda dalam pelayar.
- **Imbas kod peranti** memulakan [pengimbas](#sec-6).
- **Peranti Autopilot**: ketik peranti untuk [mengkonfigurasinya](#sec-7). **Muat semula peranti** (anak panah
  bulat) atau tarik senarai ke bawah untuk menyegarkannya. **Muatkan lagi peranti** memuatkan halaman seterusnya.
- **Cari nombor siri**: taip sebahagian daripada nombor siri dan tekan anak panah atau Enter.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

Ruang kerja mempunyai lima tab: **Ruang kerja** (peranti), **Daftar** (peranti baharu, lihat [5.2](#sec-5-2)),
**Terkini** (peranti yang baru didaftarkan, lihat [5.3](#sec-5-3)), **Aplikasi** (carian aplikasi, lihat di bawah) dan
**Sambungan**.

<a id="sec-5-1"></a>

### 5.1 Aplikasi: mencari aplikasi Intune

Tab **Aplikasi** menjawab soalan “aplikasi manakah di sebalik ID ini?”. Log Intune Management Extension dan
penyelesaian masalah Enrollment Status Page (ESP) menamakan aplikasi dengan ID sahaja, contohnya apabila aplikasi gagal dipasang
semasa Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Taip atau tampal **ID aplikasi** (GUID) atau sebahagian daripada **nama aplikasi** atau penerbit. Ikon papan keratan menampal teks
   dan mencari serta-merta. Jika anda menampal seluruh baris log, GUID pertama di dalamnya digunakan.
2. Ketik anak panah atau tekan Enter. ID menunjukkan satu aplikasi itu. Nama menunjukkan sehingga 50 aplikasi yang sepadan, disusun mengikut nama.
3. Setiap hasil menunjukkan nama, penerbit, jenis (contohnya `win32LobApp`), sama ada ia ditugaskan, keadaannya,
   ID aplikasi (pilih teks atau ketik **Salin ID aplikasi**), tarikh dan permulaan penerangan.

Carian ini bersifat baca sahaja. Ia memerlukan kebenaran Intune untuk membaca aplikasi
(`DeviceManagementApps.Read.All`, lihat [ENTRA_SETUP.md](ENTRA_SETUP.md)). Mod demo mempunyai tiga aplikasi rekaan,
contohnya ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

Tab **Sambungan** menunjukkan penyewa, akaun serta perkara yang boleh dan tidak boleh dilakukan oleh aplikasi:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Pada skrin lebar, tab beralih ke rel sisi:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>

### 5.2 Mendaftarkan peranti baharu

Tab **Daftar** mendaftarkan peranti yang benar-benar baharu dalam Windows Autopilot, seperti `Get-WindowsAutopilotInfo -Online`,
tetapi tanpa log masuk pada peranti baharu: peranti itu menunjukkan cincang perkakasannya sebagai kod QR, dan aplikasi
membacanya dengan kamera, mengimport peranti ke dalam Intune dan menunggu sehingga semuanya selesai.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

Tab ini mengandungi arahan langkah demi langkah, dengan arahan yang boleh disalin:

1. **Buka tetingkap arahan pada peranti baharu.** Semasa persediaan Windows (OOBE) tekan Shift+F10, kemudian taip
   `powershell`. Pada peranti yang sedang berjalan, buka Windows PowerShell sebagai pentadbir.
2. **Pasang skrip.** Jalankan `Set-ExecutionPolicy Bypass -Scope Process -Force` dan
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Jana cincang perkakasan.** Jalankan
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   Skrip membaca cincang itu dan menunjukkannya sebagai siri kod QR dalam sebuah tetingkap. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` dan `-AddToGroup` adalah pilihan dan dimasukkan ke dalam kod QR; anda juga boleh memilihnya
   dalam aplikasi. Parameter `-QRCode` baharu dalam skrip community
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Sehingga ia diterbitkan dalam PowerShell Gallery, muat turun
   skrip `Community Version/get-windowsautopilotinfocommunity.ps1` daripada cabang `feature/qrcode-for-companion-app`
   bagi `wbaeck/WindowsAutopilotInfo` dan jalankannya daripada fail.
4. **Imbas cincang perkakasan.** Ketik **Imbas cincang perkakasan** dan halakan kamera ke arah kod. Cincang perkakasan
   tidak muat dalam satu kod QR, jadi tetingkap menunjukkan bahagian satu demi satu. Urutan tidak penting dan kod yang
   berulang diabaikan; bar kemajuan menunjukkan berapa banyak bahagian yang sudah ada.
5. **Tetapkan tag kumpulan, pengguna utama dan kumpulan** (lihat di bawah) dan ketik **Tambah ke baris gilir**. Ulangi
   langkah 3 hingga 5 untuk setiap peranti lain: **baris gilir** mengumpulkan semua peranti yang diimbas.
6. **Mulakan baris gilir dan tunggu sehingga selesai.** Semua peranti dalam baris gilir diimport dan didaftarkan pada
   masa yang sama. Baris gilir menunjukkan status setiap peranti (lihat di bawah). Anda boleh melangkau penantian atau
   meninggalkan halaman.
7. **Mulakan semula dan teruskan dengan Autopilot.** Apabila baris gilir menyatakan **Siap** untuk sesuatu peranti,
   mulakan semula peranti itu (`Restart-Computer` / `shutdown /r /t 0`) dan teruskan dengan penggunaan Autopilot.


<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Hash perkakasan mempunyai kira-kira 4,000 aksara atau lebih, jadi skrip memaparkan sehingga kira-kira sebelas kod QR satu demi satu, setiap satu selama 1 saat secara lalai (`-QRDelay`), dalam gelung. Halakan kamera pada skrin sehingga semua bahagian dikumpulkan. Pengimbas menunjukkan gambaran keseluruhan bahagian yang bernombor (bahagian yang telah dikumpulkan bertukar hijau), menyenaraikan nombor yang masih tiada dan memberitahu berapa lama satu pusingan (contohnya 11 kod mengambil kira-kira 11 saat pada kelajuan lalai). Anda boleh bermula pada mana-mana kod, susunan tidak penting. Pada Windows, kamera mengambil gambar sendiri kira-kira setiap saat; pada telefon, getaran pendek mengesahkan setiap bahagian baharu. **Mulakan semula** melupakan bahagian yang telah dikumpulkan (ini juga berlaku secara automatik apabila anda mengimbas kod peranti lain).

Pengimbas mempunyai input yang sama seperti dalam [Mengimbas kod](#sec-6): kamera langsung pada Android dan iOS, tangkapan
pegun pada Windows, **Import imej**, dan teks papan kekunci atau yang ditampal. Selain itu **Import fail CSV** membaca fail yang
ditulis oleh `Get-WindowsAutopilotInfo -OutputFile` (dengan atau tanpa pengepala, juga lajur **Group Tag** dan
**Assigned User**), dan anda boleh menampal teks CSV.

**Tetapan peranti baharu**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Tag Kumpulan**: senarai juntai bawah tag yang digunakan dalam Intune, sama seperti dalam [7.1](#sec-7-1). Tag kumpulan yang
  datang bersama kod QR dan baharu kepada penyewa **tidak** dipilih secara automatik: ketik **Semak tag kumpulan baharu**
  dan sahkannya.
- **Pengguna utama**: **Pilih pengguna** mencari dalam penyewa. Pengguna daripada kod QR dicari mengikut UPN-nya.
- **Kumpulan**: **Tambah kumpulan** mencari kumpulan keselamatan mengikut nama. Peranti ditambah kepada kumpulan itu
  setelah didaftarkan. Kumpulan dengan keahlian dinamik dan kumpulan Microsoft 365 tidak ditawarkan kerana ia tidak boleh
  menerima peranti secara terus.
- Nama peranti yang dirancang daripada `-AssignedComputerName` ditunjukkan dan ditetapkan selepas pendaftaran.
- Nama daripada kod QR yang tidak wujud dalam penyewa disenaraikan, dan anda boleh memilih semula.

Ketik **Tambah ke baris gilir**. Belum ada apa-apa yang dihantar ke Microsoft: peranti hanya menunggu dalam baris gilir.
Satu mesej mengesahkan bahawa peranti telah ditambah, dan tab **Daftar** menunjukkan baris gilir dengan bilangan peranti
bagi setiap keadaan. Nombor siri hanya boleh ada sekali dalam baris gilir.

**Baris gilir pendaftaran**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Imbas seberapa banyak peranti yang anda mahu dan tambahkannya ke baris gilir. **Buka baris gilir** menunjukkan semua
peranti; **Mulakan semua (n)** memulakan peranti yang sedang menunggu.

- **Mulakan**: satu dialog meminta pengesahan (tangkapan skrin 35). Hanya selepas itu cincang perkakasan diimport ke dalam
  Windows Autopilot penyewa. Peranti diproses **selari**, paling banyak sepuluh pada masa yang sama; yang lain menunggu
  tempat kosong.
- **Status bagi setiap peranti**: setiap peranti menunjukkan keadaannya – *Dalam baris gilir*, *Sedang berjalan* dengan
  langkah semasa (“Langkah 2 daripada 7: Import cincang perkakasan” dan bar kemajuan), *Siap*, *Didaftarkan*,
  *Perlu perhatian*, *Gagal* atau *Dihentikan*. Ketik peranti untuk melihat tag kumpulan, pengguna, kumpulan dan ketujuh-tujuh
  langkahnya dengan status dan masalahnya. Ringkasan di bahagian atas mengira peranti bagi setiap keadaan.
- **Langkau penantian**: **Tunggu profil penggunaan** (suis) menentukan sama ada peranti menunggu sehingga profil
  penggunaan ditetapkan. Apabila dimatikan, peranti **Didaftarkan** sebaik sahaja ia diimport dan pilihan anda
  digunakan. **Jangan tunggu lagi** (bagi setiap peranti) dan **Jangan tunggu lagi (semua peranti)** menamatkan penantian
  untuk objek Entra atau profil peranti yang sedang menunggu pada masa itu. Anda juga boleh meninggalkan halaman baris
  gilir dan meneruskan kerja: pendaftaran berjalan di latar belakang selagi aplikasi kekal terbuka.
- **Keluarkan**: ikon tong sampah mengeluarkan satu peranti, **Keluarkan semua** mengosongkan baris gilir. Kedua-duanya
  meminta pengesahan (tangkapan skrin 38). Pendaftaran yang sedang berjalan dihentikan selepas permintaan semasanya;
  peranti yang sudah diimport kekal didaftarkan dalam Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

Langkah bagi sesuatu peranti ialah: semak bahawa nombor siri belum didaftarkan, import cincang perkakasan, tunggu
pendaftaran Autopilot, tetapkan tag kumpulan dan nama peranti, tetapkan pengguna, tambah peranti ke kumpulan dan tunggu
profil penggunaan. Tiga langkah pertama mesti berjaya; jika sesuatu peranti gagal di situ, ia ditandakan **Gagal** dan
peranti lain diteruskan. Jika langkah kemudian gagal (contohnya satu kumpulan), masalah ditunjukkan pada langkah itu dan
peranti itu berakhir sebagai **Perlu perhatian**.

Apabila semua peranti selesai dan setiap satu **Siap** atau **Didaftarkan**, baris gilir menyatakan **Semua peranti sudah
siap**: mulakan semula peranti baharu dan teruskan dengan Autopilot. Jika tidak, ia menyatakan **Pendaftaran selesai
dengan masalah**; buka peranti yang perlu diberi perhatian, gunakan **Buka halaman peranti** untuk membetulkan selebihnya
dan **Tunggu profil sekali lagi** untuk menunggu semula (profil boleh mengambil masa lebih lama untuk kumpulan dinamik).
Import dan penetapan ialah proses yang perlahan di Microsoft; masa beberapa minit adalah normal. Baris gilir hanya
disimpan dalam memori: ia kosong semula selepas anda menamatkan sesi aplikasi, dan cincang perkakasan tidak pernah ditulis
ke cakera.

Kebenaran: import memerlukan `DeviceManagementServiceConfig.ReadWrite.All`. Untuk mencari kumpulan dan menambah peranti ke
kumpulan, log masuk pelayar juga memerlukan `Group.Read.All` dan `GroupMember.ReadWrite.All`; kebenaran ini hanya diminta apabila
anda menghidupkan **Tetapan → Tambah peranti baharu ke kumpulan**, kerana ia memerlukan persetujuan pentadbir (lihat [ENTRA_SETUP.md](ENTRA_SETUP.md)).
Mod demo mempunyai butang **Gunakan cincang perkakasan contoh (demo)** yang menambah peranti rekaan (pengguna Peter Parker,
peter@contoso.com, tag kumpulan Bern_DE) ke dalam baris gilir; tekannya beberapa kali untuk menambah beberapa peranti.

<a id="sec-5-3"></a>

### 5.3 Peranti yang baru didaftarkan

Tab **Terkini** menyenaraikan peranti yang didaftarkan dalam Intune dalam sesuatu tempoh, yang terbaharu dahulu. Ia
membantu menyemak bahawa peranti dalam satu kelompok benar-benar telah tiba, contohnya selepas anda memulakannya semula
untuk Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Pilih **30 min**, **1 j**, **4 j**, **12 j** atau **24 j**, atau **Tersuai**, taip nombor bulat jam (1 hingga 720) dan
  ketik **Tunjuk**. **Muat semula** (anak panah bulat) memuatkan senarai sekali lagi.
- Setiap peranti menunjukkan nama, nombor siri, pengguna, pengeluar, model, versi sistem pengendalian, masa pendaftaran
  (contohnya “5 min lalu”) dan sama ada peranti itu **Mematuhi** atau **Tidak mematuhi**. Ringkasan di bahagian atas
  mengira peranti dalam tempoh itu. Jika terlalu banyak peranti, hanya sebahagian dibaca dan aplikasi mencadangkan tempoh
  yang lebih pendek.
- Ketik peranti untuk membuka **Butiran peranti**nya (tangkapan skrin 41): nombor siri, perkakasan, sistem pengendalian dan masa pendaftaran daripada Intune, dan daripada Autopilot **Tag Kumpulan** serta pengguna yang ditetapkan (pengguna utama Intune jika Autopilot tiada), ditambah **Kumpulan** yang menjadi keahlian peranti itu. Peranti yang tidak didaftarkan dalam Autopilot dinyatakan sedemikian. Membaca kumpulan memerlukan kebenaran Graph `Group.Read.All` (lihat **Tetapan → Tambah peranti baharu ke kumpulan**); tanpanya halaman menunjukkan petunjuk dan butiran selebihnya.

<a id="sec-6"></a>

## 6. Mengimbas kod

Pengimbas membaca kod QR (contohnya kod pra-peruntukan Autopilot), kod bar (nombor siri) dan
label nama peranti.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Sumber | Cara |
|---|---|
| **Kamera** | Ketik **Mulakan kamera** dan benarkan kamera. Pada Android dan iOS, kod dikesan secara automatik. Pada Windows, ketik **Tangkap & nyahkod**. **Hentikan kamera** mematikannya. |
| **Imej** | **Import imej** membaca PNG atau JPEG (sehingga 20 MB). |
| **Pengimbas perkakasan / papan kekunci** | Pengimbas USB dan Bluetooth menaip ke dalam **Kandungan kod** dan biasanya diakhiri dengan Enter. Anda juga boleh menaip teks dan mengetik **Gunakan teks**. |

Imej dinyahkod pada peranti dan tidak pernah dimuat naik. Kamera hanya dimulakan selepas anda mengetik butang.

**Selepas mengimbas daripada ruang kerja**, aplikasi menunjukkan apa yang ditemuinya dan bertanya sebelum mencari:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Ketik **Cari peranti**. Kod dengan ID Autopilot membuka peranti itu. Nombor siri membuka peranti dengan nombor siri
yang sama tepat. Kod daripada penyewa lain ditolak. Alamat web dalam kod tidak pernah dibuka.

<a id="sec-7"></a>

## 7. Mengkonfigurasi peranti

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Nama peranti Windows yang dirancang** – nama yang diberikan kepada peranti semasa penggunaan. Kosong bermaksud profil
   penggunaan menamakan peranti. 1–15 huruf, digit atau tanda sempang, bukan digit sahaja. Ikon QR dalam medan membaca
   nama daripada label.
2. **Tag Kumpulan** – senarai juntai bawah. Lihat [Tag kumpulan](#sec-7-1) di bawah.
3. Ketik **Semak & simpan perubahan**. Ringkasan menunjukkan nilai lama dan baharu. Sahkan dengan **Sahkan perubahan**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft menggunakan perubahan Autopilot dengan kelewatan. Medan kekal terkunci; ketik **Muat semula keadaan awan** selepas
   menunggu sebentar dan semak nilai. Jika orang lain mengubah peranti sementara itu, aplikasi berhenti dan meminta anda memuat semula.

<a id="sec-7-1"></a>

### 7.1 Tag kumpulan

Tag kumpulan tidak ditaip. Medan **Tag Kumpulan** ialah senarai juntai bawah dengan tag kumpulan yang sudah digunakan oleh peranti Autopilot
penyewa anda dalam Intune (dimuatkan apabila halaman dibuka, disusun mengikut nama). Senarai ini juga menunjukkan
tag peranti itu sendiri.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Pilih tag** daripada senarai. Hanya tag yang sudah digunakan boleh dipilih.
- **Kosongkan tag** dengan entri pertama, **Tiada tag kumpulan**.
- **Tambah tag baharu** dengan **Tambah tag kumpulan baharu …**. Masukkan nama (sehingga 128 aksara, tiada aksara kawalan)
  dan ketik **Teruskan**. Aplikasi kemudian bertanya **Cipta tag kumpulan baharu?** dan menyebut nama tag. Hanya selepas anda mengesahkan dengan
  **Cipta tag** ia dipilih. Ia muncul sebagai *nama (baharu)* sehingga disimpan. Jika nama itu sudah wujud (walaupun dalam
  huruf besar/kecil yang berbeza), tag sedia ada dipilih dan tiada soalan ditanya.
- Belum ada apa-apa yang ditulis. Perubahan, termasuk tag baharu, hanya dilaksanakan dengan **Semak & simpan perubahan** dan pengesahannya.
- Semasa senarai dimuatkan, medan dilumpuhkan. Jika senarai tidak dapat dimuatkan, ralat ditunjukkan dengan **Muat semula tag kumpulan**;
  anda masih boleh mengosongkan tag atau menambah tag baharu dengan pengesahan.

Semak ejaan tag baharu dengan teliti: kumpulan peranti dinamik dan tugasan Autopilot bergantung padanya.
Siapa yang boleh mengubah peranti mana ditentukan oleh peranan Intune dan tag skop akaun anda, bukan oleh senarai ini.

**Pengguna Autopilot** – **Pilih pengguna** mencari dalam penyewa mengikut nama atau awalan UPN (paling banyak 25 padanan). **Alih keluar tugasan**
mengosongkan pengguna. Kedua-duanya meminta pengesahan.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Identiti & keadaan pengurusan semasa** menunjukkan ID Autopilot, nombor siri (baca sahaja) dan, apabila tersedia,
rekod Intune dan Entra ID. Rekod ini mungkin tiada semasa pra-peruntukan, dan ini normal.

Perubahan di sini tidak menamakan semula peranti Windows yang sudah diurus dan tidak mengubah pengguna utama Intune.

<a id="sec-8"></a>

## 8. Mod demo

**Terokai demo luar talian** membuka ruang kerja dengan dua peranti rekaan. Tiada apa-apa dihantar kepada Microsoft dan
perubahan kekal dalam memori sehingga anda meninggalkan demo. Gunakannya untuk mencuba aplikasi, untuk latihan atau untuk semakan stor.
Skrin demo mempunyai sepanduk **DEMO**.

<a id="sec-9"></a>

## 9. Bahasa

Aplikasi mengikut bahasa peranti dan menyokong 30 bahasa: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română dan ਪੰਜਾਬੀ.
Bahasa lain menunjukkan bahasa Inggeris. Bahasa Arab, Parsi dan Urdu ditulis dari kanan ke kiri dan keseluruhan reka letak dicerminkan.
Tukar bahasa dengan ikon terjemahan (atau dalam tetapan). Senarai boleh digulung:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Lalai sistem** kembali kepada bahasa peranti. Pilihan diingati. Pada Android 13+ dan iOS, anda juga boleh
menetapkan bahasa bagi setiap aplikasi dalam tetapan sistem.

<a id="sec-10"></a>

## 10. Privasi dan keselamatan

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Imej diproses pada peranti dan tidak pernah dimuat naik. Tiada iklan, tiada analitik.
- Data peranti hanya dipertukarkan dengan Microsoft Graph dalam penyewa yang anda log masuk. Cincang perkakasan peranti
  baharu hanya dihantar kepada Microsoft Graph apabila anda memulakan baris gilir pendaftaran.
- Token dan data peranti kekal dalam memori dan dibuang apabila sesi aplikasi tamat.
- Hanya ID penyewa, ID aplikasi dan bahasa disimpan dalam teks biasa. Kata laluan dan rahsia klien disimpan
  hanya jika anda menghidupkan **Simpan bukti kelayakan**, dan kemudian hanya dalam stor kunci sistem pengendalian.
- **Kunci aplikasi** pilihan ([4.1](#sec-4-1)) membolehkan sistem pengendalian mengesahkan anda dengan
  cap jari, wajah atau PIN peranti sebelum aplikasi dibuka. Data biometrik tidak pernah sampai kepada aplikasi.
- Log masuk menggunakan halaman Microsoft (pelayar atau kod). Halaman kod hanya dibuka untuk alamat HTTPS Microsoft.
- **Privasi** menunjukkan notis pada bila-bila masa, bersama lesen sumber terbuka.

<a id="sec-11"></a>

## 11. Penyelesaian masalah

| Mesej | Tindakan |
|---|---|
| Nama pengguna atau kata laluan tidak sah. | Semak akaun. Cuba log masuk pelayar atau kod. |
| Akaun ini memerlukan pengesahan berbilang faktor… | Gunakan **Log masuk pengguna dengan kod (MFA)** atau log masuk pelayar. |
| Dasar Akses Bersyarat telah menyekat log masuk. | Organisasi anda menyekat kaedah ini. Gunakan log masuk pelayar dengan pendaftaran aplikasi anda. |
| Aplikasi log masuk tidak tersedia dalam penyewa ini. | Aplikasi Microsoft Graph Command Line Tools tidak dibenarkan dalam penyewa. Hubungi pentadbir anda atau gunakan log masuk pelayar. |
| Persetujuan untuk kebenaran aplikasi tiada. | Pentadbir mesti memberikan persetujuan pentadbir. |
| Penyewa tidak ditemui. | Semak domain nama pengguna atau ID penyewa. |
| Masukkan nama pengguna sebagai nama@syarikat.com… | Penyewa diambil daripada domain nama pengguna. |
| Kod telah tamat tempoh… / Log masuk telah ditolak. | Mulakan semula log masuk dengan kod. |
| Rahsia klien tidak sah / telah tamat tempoh. | Masukkan **nilai** rahsia, bukan ID rahsia, atau cipta rahsia baharu. |
| HTTP 403: Kebenaran tiada… | Akaun tidak mempunyai peranan Intune, atau persetujuan pentadbir tiada. |
| HTTP 404: Peranti tidak ditemui… | Kod salah atau penyewa salah. |
| HTTP 429: Microsoft menyekat kadar permintaan… | Tunggu bilangan saat yang ditunjukkan dan cuba lagi. |
| Kod QR ini milik penyewa lain. | Anda log masuk ke penyewa lain daripada yang terdapat dalam kod QR. |
| Tiada kod QR atau kod bar yang boleh dibaca ditemui. | Dekatkan, elakkan silau, atau taip nombor siri. |
| Kamera tidak tersedia. | Benarkan kamera dalam tetapan sistem atau gunakan **Import imej** / input manual. |
| Bukti kelayakan tidak dapat disimpan atau dibaca dengan selamat pada peranti ini. | Stor kunci peranti dikunci atau tidak tersedia. Matikan **Simpan bukti kelayakan** atau buka kunci peranti. |
| Tiada cap jari, wajah atau kunci skrin disediakan pada peranti ini… | Sediakan kunci skrin atau biometrik dalam tetapan peranti, kemudian hidupkan kunci aplikasi semula. |
| Terlalu banyak percubaan gagal… | Tunggu sebentar atau buka kunci peranti dengan PIN, kemudian ketik **Buka kunci** semula. |
| Identiti tidak dapat disahkan. | Ketik **Buka kunci** dan cuba lagi. Gunakan PIN peranti jika penderia terus gagal. |
| Masukkan ID aplikasi (GUID) atau sekurang-kurangnya dua aksara nama aplikasi. | Carian aplikasi memerlukan GUID penuh atau dua aksara atau lebih bagi nama. |
| Tiada aplikasi ditemui / Tiada aplikasi Intune dengan ID ini ditemui. | Semak ID dan penyewa. Nama dicari dalam nama aplikasi dan penerbit. |
| HTTP 403 dalam tab **Aplikasi**. | Akaun atau pendaftaran aplikasi tidak mempunyai `DeviceManagementApps.Read.All` atau peranan Intune yang boleh membaca aplikasi. |
| Tag kumpulan tidak dapat dimuatkan (ralat dengan **Muat semula tag kumpulan**). | Semak sambungan dan kebenaran Intune, kemudian ketik **Muat semula tag kumpulan**. Mengosongkan tag atau menambah tag baharu masih berfungsi. |
| Saya tidak lagi dapat membuka kunci aplikasi. | Ketik **Tidak dapat membuka kunci? Tetapkan semula aplikasi** pada skrin kunci (memadamkan bukti kelayakan dan ID yang disimpan). |
| Ini bukan data cincang perkakasan daripada Get-WindowsAutopilotInfo. / Cincang perkakasan tidak lengkap… | Teks itu bukan bahagian QR atau CSV skrip. Imbas kod QR yang ditunjukkan oleh `-QRCode` atau import CSV `-OutputFile`. |
| Bahagian yang diimbas tidak sepadan. | Satu kod rosak atau milik peranti lain. Imbas semula siri itu dari awal. |
| Peranti dengan nombor siri … sudah didaftarkan dalam Autopilot. | Peranti itu sudah wujud. Buka dalam senarai peranti dan bukannya mendaftarkannya lagi. |
| Peranti … sudah ada dalam baris gilir. | Setiap nombor siri hanya boleh ada sekali dalam baris gilir. Buka baris gilir untuk melihatnya, atau keluarkan dahulu. |
| Masukkan nombor bulat jam dari 1 hingga 720. | Tempoh tersuai pada tab **Terkini** mestilah antara 1 dan 720 jam. |
| Microsoft menolak cincang perkakasan… (kod …) | Microsoft menolak import, contohnya kerana cincang itu milik penyewa lain. Semak kod dalam dokumentasi Microsoft. |
| Ini mengambil masa terlalu lama. Import mungkin masih selesai… | Microsoft perlahan. Semak senarai peranti selepas beberapa minit. |
| Peranti tidak dapat ditambah ke kumpulan… | Kumpulan itu dinamik, atau log masuk tidak mempunyai `GroupMember.ReadWrite.All` (hidupkan **Tambah peranti baharu ke kumpulan** dalam tetapan dan log masuk semula), atau anda mungkin tidak dibenarkan mengubah kumpulan ini. |
| Objek peranti Entra belum wujud… | Pendaftaran belum selesai. Tambah kumpulan kemudian pada halaman peranti atau dalam Entra. |

Jika masalah berterusan, catat **ID Permintaan** yang ditunjukkan bersama ralat HTTP dan berikan kepada pentadbir anda.
Penyediaan pendaftaran aplikasi diterangkan dalam [ENTRA_SETUP.md](ENTRA_SETUP.md).
