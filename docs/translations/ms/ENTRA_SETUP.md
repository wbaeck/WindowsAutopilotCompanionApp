<a id="top"></a>

# Persediaan Microsoft Entra untuk Autopilot Companion

Asal bahasa Inggeris: [ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Sejarah dokumen**

| Versi | Tarikh | Pengarang | Perubahan |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Carecon Engineering (AI-assisted) | Versi awal: kaedah log masuk, kebenaran, bukti kelayakan yang disimpan. |
| 1.1.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Kunci aplikasi, kebenaran carian aplikasi Intune, nota kebenaran tag kumpulan. Diterjemahkan ke dalam 30 bahasa (`translations/`). |
| 1.1.1 | 2026-11-30 | Carecon Engineering (AI-assisted) | Terjemahan panduan bahasa Inggeris, versi 1.1.0. |
| 1.2.1 | 2026-12-01 | Carecon Engineering (AI-assisted) | Dikemas kini untuk panduan bahasa Inggeris versi 1.2.0 (mendaftarkan peranti baharu, kebenaran kumpulan). |

Aplikasi boleh disambungkan ke penyewa dengan empat cara. Pilih kaedah dalam **Tetapan → Kaedah pengesahan**.
Kaedah pelayar dan aplikasi perusahaan menggunakan pendaftaran aplikasi anda sendiri; kaedah kod dan kata laluan menggunakan
klien awam terbina dalam dan tidak memerlukan ID.

| Kaedah | Geran | ID diperlukan | Kebenaran | Memerlukan rahsia | MFA / Akses Bersyarat |
|---|---|---|---|---|---|
| **Log masuk pengguna (pelayar)** – disyorkan | Kod kebenaran + PKCE | ID penyewa + ID aplikasi | Diwakilkan | Tidak | Disokong |
| **Log masuk pengguna dengan kod (MFA)** | Kod peranti | Tiada (nama pengguna) | Diwakilkan | Tidak | **Disokong** |
| **Nama pengguna & kata laluan** | Kata laluan pemilik sumber (ROPC) | Tiada (nama pengguna) | Diwakilkan | Tidak | Diteruskan sebagai log masuk dengan kod apabila MFA diperlukan |
| **Aplikasi perusahaan (rahsia klien)** | Bukti kelayakan klien | ID penyewa + ID aplikasi | Aplikasi | Ya | t/b (tiada pengguna) |

<a id="common-steps"></a>

## Langkah umum

1. Pusat pentadbiran Entra → **Pendaftaran aplikasi** → **Pendaftaran baharu** (penyewa tunggal).
2. Salin **ID Direktori (penyewa)** dan **ID Aplikasi (klien)** ke halaman log masuk.

<a id="browser"></a>

## Log masuk pengguna (pelayar)

- **Pengesahan → Tambah platform → Aplikasi mudah alih dan desktop**. Tambah URI ubah hala ini:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Allow public client flows**: tidak diperlukan.
- **Kebenaran API → Microsoft Graph → Diwakilkan**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (hanya untuk carian **Aplikasi**), `Device.Read.All`. Berikan persetujuan pentadbir.
- Pengguna yang log masuk memerlukan peranan Intune yang boleh mengurus peranti Windows Autopilot. Peranan yang sama dan
  kebenaran yang sama (`DeviceManagementServiceConfig.ReadWrite.All`) digunakan untuk membaca tag kumpulan yang
  ditawarkan oleh halaman peranti dalam senarai juntai bawah **Tag Kumpulan** (tag semua peranti Autopilot dalam penyewa) dan untuk
  **mendaftarkan peranti baharu** (mengimport cincang perkakasan dengan import peranti Autopilot).
- Untuk menambah peranti baharu ke kumpulan dalam tab **Daftar** (mencari kumpulan, menambah ahli), log masuk juga memerlukan
  kebenaran diwakilkan `Group.Read.All` dan `GroupMember.ReadWrite.All`. Tambahkannya pada pendaftaran aplikasi, berikan
  persetujuan pentadbir, dan hidupkan **Tetapan → Tambah peranti baharu ke kumpulan**. Suis ini dimatikan secara lalai kerana
  persetujuan yang tiada menyekat log masuk pelayar. Pengguna yang log masuk mesti dibenarkan mengubah keahlian kumpulan
  (contohnya pemilik kumpulan atau peranan seperti *Groups Administrator*). Kumpulan dengan keahlian dinamik tidak boleh
  menerima peranti secara terus dan tidak ditawarkan.

<a id="device-code"></a>

## Log masuk pengguna dengan kod (MFA)

Gunakan ini apabila akaun memerlukan pengesahan berbilang faktor (MFA). Ini cara paling mudah untuk log masuk
dengan MFA kerana ia **tidak memerlukan ID penyewa, ID aplikasi dan pendaftaran aplikasi**.

1. Pilih **Tetapan → Kaedah pengesahan → Log masuk pengguna dengan kod (MFA)** dan masukkan nama pengguna anda
   (`alex@contoso.com`). Penyewa diambil daripada domainnya.
2. Aplikasi menunjukkan kod pendek dan halaman Microsoft (`microsoft.com/devicelogin`). Ketik **Buka halaman
   log masuk**, atau buka halaman itu pada peranti lain (contohnya telefon anda).
3. Masukkan kod, log masuk dan luluskan MFA. Aplikasi meneruskan dengan sendirinya.

Nota:

- Aplikasi log masuk dengan klien awam *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`), seperti yang dilakukan oleh Windows Autopilot Companion yang asal.
  Penyewa mesti membenarkan aplikasi ini (*Aplikasi perusahaan → Microsoft Intune PowerShell*).
  Jika ia tidak tersedia, aplikasi melaporkan *“Aplikasi log masuk tidak tersedia dalam penyewa ini”*;
  gunakan log masuk pelayar dengan pendaftaran aplikasi anda sendiri jika begitu.
- Akses Bersyarat boleh menyekat aliran kod peranti (syarat *Aliran pengesahan*). Aplikasi kemudian menunjukkan
  *“Dasar Akses Bersyarat telah menyekat log masuk”*; gunakan log masuk pelayar.
- Kod sah selama 15 minit. Batal menutup dialog dan berhenti menunggu.
- Hanya halaman HTTPS Microsoft ditunjukkan atau dibuka. Tiada kata laluan dimasukkan dalam aplikasi.
- Dengan **Simpan bukti kelayakan**, hanya nama pengguna disimpan.

<a id="password"></a>

## Nama pengguna & kata laluan

Hanya untuk penyewa ujian atau akaun perkhidmatan yang dikecualikan daripada MFA. Microsoft tidak menggalakkan aliran ini.

**Jika akaun memerlukan MFA, aplikasi meneruskan secara automatik dengan log masuk menggunakan kod di atas**, jadi akaun
MFA masih boleh log masuk.

**Tiada pendaftaran aplikasi, ID penyewa atau ID aplikasi diperlukan.** Aplikasi melakukan apa yang dilakukan oleh Windows Autopilot
Companion yang asal:

- Penyewa diambil daripada domain nama pengguna (`alex@contoso.com` → `contoso.com`).
- Aplikasi log masuk dengan klien awam *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`) dan meminta kebenaran yang telah dipersetujui untuknya
  (`https://graph.microsoft.com/.default`). Untuk menggunakan klien awam lain, bina dengan
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. Mendaftarkan peranti baharu ke dalam kumpulan hanya berfungsi jika kebenaran
  kumpulan di atas telah dipersetujui untuk klien itu.
- Penyewa mesti membenarkan aplikasi itu (persetujuan pengguna atau pentadbir untuk aplikasi perusahaan Intune PowerShell) dan
  pengguna memerlukan peranan Intune yang boleh mengurus peranti Windows Autopilot.
- Akaun tidak boleh memerlukan MFA, passkey atau dasar Akses Bersyarat yang menyekat aliran ini.
  Jika tidak, aplikasi menunjukkan *“Akaun ini memerlukan pengesahan berbilang faktor”* atau
  *“Dasar Akses Bersyarat telah menyekat log masuk”*. Gunakan log masuk pelayar jika begitu.
- Akaun tetamu: gunakan log masuk pelayar, atau log masuk dengan nama pengguna penyewa sasaran.

<a id="enterprise"></a>

## Aplikasi perusahaan (rahsia klien)

Aplikasi bertindak sebagai pendaftaran aplikasi itu sendiri, tanpa pengguna yang dilog masuk.

- **Sijil & rahsia → Rahsia klien baharu**. Masukkan **nilai** rahsia (bukan ID rahsia) dalam aplikasi.
  Tetapkan tempoh tamat yang singkat dan tukar secara berkala.
- **Kebenaran API → Microsoft Graph → Aplikasi**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (hanya untuk carian **Aplikasi**),
  `Device.Read.All`, `User.Read.All`, dan untuk menambah peranti baharu ke kumpulan `Group.Read.All` dan
  `GroupMember.ReadWrite.All`. Berikan persetujuan pentadbir.
- Gunakan pendaftaran khusus dengan keistimewaan minimum. Rahsia memberikan akses seluruh penyewa kepada
  sesiapa yang memegangnya.
- Aplikasi meminta skop `https://graph.microsoft.com/.default`, jadi tepat kebenaran aplikasi yang diberikan
  yang terpakai.

<a id="saving-credentials"></a>

## Menyimpan bukti kelayakan

Secara lalai tiada apa-apa yang rahsia disimpan. Dalam **Tetapan → Bukti kelayakan** anda boleh menghidupkan
**Simpan bukti kelayakan pada peranti ini**:

- Nama pengguna, kata laluan dan rahsia klien ditulis ke stor sistem pengendalian selepas log masuk
  berjaya: Keychain (iOS), penyulitan berasaskan Keystore (Android), Credential Manager (Windows).
- Ia tidak pernah disimpan dalam keutamaan, log atau sandaran (sandaran Android dilumpuhkan).
- Mematikan pilihan itu, **Padam bukti kelayakan yang disimpan** dan **Kosongkan konfigurasi** pada halaman log masuk
  memadamkannya. Token sentiasa kekal dalam memori dan dibuang apabila sesi aplikasi tamat.
- Log masuk pelayar tidak pernah menyimpan kata laluan; Microsoft menyimpan sesi itu.

<a id="app-lock"></a>

### Lindungi bukti kelayakan yang disimpan dengan kunci aplikasi

Bukti kelayakan yang disimpan disulitkan, tetapi ia boleh dibaca oleh sesiapa yang boleh membuka aplikasi pada peranti yang tidak berkunci.
Untuk peranti kongsi atau mudah alih, hidupkan **Tetapan → Perlindungan aplikasi → Buka kunci dengan biometrik**:

- Aplikasi dibuka hanya selepas sistem pengendalian mengesahkan pengguna dengan cap jari, wajah atau PIN peranti
  (BiometricPrompt pada Android, Face ID / Touch ID pada iOS, Windows Hello pada Windows). Aplikasi tidak pernah menerima
  data biometrik.
- Selepas permulaan sejuk, kandungan aplikasi, dan bersamanya bukti kelayakan yang disimpan, tidak dimuatkan sebelum dibuka kunci.
- Kunci diaktifkan semula selepas tempoh yang dipilih di latar belakang (serta-merta, 1, 5 atau 15 minit). Log masuk dalam
  pelayar, gesaan kebenaran kamera dan pemilih imej tidak mencetuskannya.
- Menghidupkan atau mematikan kunci memerlukan semakan yang berjaya. **Tidak dapat membuka kunci? Tetapkan semula aplikasi** pada skrin kunci memadamkan
  bukti kelayakan yang disimpan, ID yang disimpan dan tetapan kunci dan bukannya memintas kunci.
- Tetapan kunci ialah keutamaan aplikasi biasa: ia melindungi daripada akses sambil lalu, bukan daripada peranti yang telah di-root atau
  di-jailbreak. Gunakan pengurusan peranti (pematuhan Intune, dasar PIN peranti) untuk itu.
- Petua Intune/MDM: dasar PIN peranti atau biometrik ialah prasyarat. Tanpa kunci skrin, aplikasi enggan
  menghidupkan kunci.

<a id="error-messages"></a>

## Mesej ralat

| Mesej | Punca lazim |
|---|---|
| Nama pengguna atau kata laluan tidak sah | Bukti kelayakan salah (AADSTS50126) |
| Memerlukan pengesahan berbilang faktor | MFA dikuatkuasakan (AADSTS50076/50079): gunakan log masuk pelayar |
| Akses Bersyarat menyekat log masuk | AADSTS53003 dan yang berkaitan |
| Persetujuan pentadbir tiada | AADSTS65001: berikan persetujuan pentadbir |
| Rahsia klien tidak sah / tamat tempoh | AADSTS7000215 / 7000222: masukkan nilai rahsia atau cipta yang baharu |
| ID Aplikasi tidak ditemui dalam penyewa ini | AADSTS700016: semak ID klien dan penyewa |
| Dayakan "Allow public client flows" | AADSTS7000218: klien awam penyewa tidak membenarkan nama pengguna dan kata laluan |
| Peranti tidak dapat ditambah ke kumpulan | Kumpulan itu dinamik, atau `GroupMember.ReadWrite.All` tidak diberikan / tidak diminta (suis tetapan), atau pengguna tidak dibenarkan mengubah kumpulan |
