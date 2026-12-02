<a id="top"></a>

# Autopilot Companion – Gabay ng User

| | |
|---|---|
| **Product** | Autopilot Companion App (Android, iOS, Windows) |
| **Bersyon** | 1.2.0 |
| **Mga wika** | 30 wika, tingnan ang [Wika](#sec-9) at ang [mga pagsasalin](../README.md) |
| **Orihinal sa Ingles** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Lahat ng wika** | [README.md](../README.md) |

**Kasaysayan ng dokumento**

| Bersyon | Petsa | May-akda | Pagbabago |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Pagsasalin ng gabay sa Ingles, bersyon 1.4.0. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Na-update para sa tab na I-enroll, bersyon 1.5.0 ng gabay sa Ingles. |
| 1.2.0 | 2026-12-01 | Wolfgang Bäck                     | Enrollment queue: mag-scan ng ilang device, simulan ang mga ito nang sabay, status bawat device, laktawan ang paghihintay, mag-alis ng mga device (seksyon 5.2, mga screenshot 33–38); bagong tab na Kamakailan na may mga device na na-enroll sa nakalipas na 30 minuto hanggang 24 na oras o custom na oras (seksyon 5.3, mga screenshot 39–40); demo user na si Peter Parker (peter@contoso.com) at group tag na Bern_DE. |
| 1.3.0 | 2026-12-01 | Wolfgang Bäck                     | Na-update para sa bersyon 1.7.0 ng gabay sa Ingles. Tab na Kamakailan: i-tap ang isang device para makita ang group tag, nakatalagang user at mga grupo nito (seksyon 5.3, screenshot 41). |
| 1.4.0 | 2026-12-01 | Wolfgang Bäck                     | Na-update para sa bersyon 1.9.0 ng gabay sa Ingles. Scanner para sa mga umiikot na QR code: overview ng mga bahagi, mga kulang na bahagi, tagal ng isang ikot, magsimulang muli, awtomatikong capture sa Windows (seksyon 5.2). |
| 1.5.0 | 2026-12-02 | Wolfgang Bäck                     | Na-update para sa bersyon 1.11.0 ng gabay sa Ingles. User name lang ang kailangan ng pag-sign in gamit ang browser; opsyonal na seksyon ang sariling app registration (seksyon 3.1). |

Ipinapakita ng mga screenshot ang interface sa Ingles sa isang telepono maliban kung nakasaad. Nabuo ang mga ito mula mismo sa app
(`tool/generate_manual_screenshots.ps1`), kaya tugma ang mga ito sa kasalukuyang bersyon.

Ipinapakita ng mga screenshot ang interface sa Ingles; ang mga pangalan ng button at field sa teksto ay nasa Filipino, tulad ng sa app.

---

<a id="contents"></a>

## Nilalaman

1. [Ano ang ginagawa ng app](#sec-1)
2. [I-install](#sec-2)
3. [Mag-sign in](#sec-3)
4. [Mga Setting](#sec-4)
5. [Workspace](#sec-5)
6. [Mag-scan ng code](#sec-6)
7. [I-configure ang device](#sec-7)
8. [Demo mode](#sec-8)
9. [Wika](#sec-9)
10. [Privacy at seguridad](#sec-10)
11. [Pag-troubleshoot](#sec-11)

---

<a id="sec-1"></a>

## 1. Ano ang ginagawa ng app

Tinutulungan ng Autopilot Companion ang mga IT staff na ihanda ang mga Windows device sa panahon ng **Windows Autopilot pre-provisioning
(White Glove)**. Kinikilala ninyo ang device gamit ang QR code, barcode o serial number nito at pagkatapos, sa Microsoft
Intune / Autopilot:

- baguhin ang **planadong pangalan ng device** (computer name),
- baguhin ang **group tag**,
- **magtalaga o mag-alis ng Autopilot user**,
- tingnan ang read-only na estado ng device sa **Intune at Entra ID**.

Hindi kailanman nagsisimula ang app ng deployment, reseal o restart, at hindi kailanman nagbabago ng anuman ang na-scan na code nang mag-isa.
Kailangan ng inyong kumpirmasyon ang bawat pagbabago.

**Kailangan ninyo**

- Isang Microsoft work account sa tenant na nagmamay-ari ng mga device, na may Intune role na maaaring mamahala ng
  mga Windows Autopilot device.
- Para sa paraan ng pag-sign in gamit ang enterprise app: ang tenant ID at ang application (client) ID ng isang app
  registration (tingnan ang [ENTRA_SETUP.md](ENTRA_SETUP.md)). Hindi kailangan ng mga pag-sign in ng user (browser,
  code, password) ang alinman sa mga ito.

**Kumpara sa dalawang app na pinagbatayan nito**

Ang app na ito ang kahalili ng naka-archive na Xamarin sample
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) mula sa Microsoft at kinukuha nito
ang mga function ng
[Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
ng Mike’s MDM Blog. Ang “–” ay nangangahulugang hindi inilalarawan ang function sa pinagmulang iyon.

| Function | Microsoft sample | Power Apps companion | Ang app na ito |
|---|:---:|:---:|:---:|
| Mag-sign in sa sariling tenant | ✔ | ✔ | ✔ (4 na paraan, MFA) |
| Magtrabaho sa ibang tenant (guest / partner) | ✔ (tenant ID) | – | ✔ |
| Maghanap ng device gamit ang serial number | ✔ | ✔ | ✔ |
| I-scan ang pre-provisioning QR code | ✔ | ✔ | ✔ |
| Mag-scan ng barcode ng serial number | – | ✔ | ✔ (pati mga label ng pangalan ng device) |
| Baguhin ang group tag | ✔ | ✔ | ✔ |
| Pumili ng group tag mula sa listahan | – | ✔ | ✔ (drop-down ng mga tag na ginagamit sa Intune, mga bagong tag na may kumpirmasyon, [7.1](#sec-7-1)) |
| Baguhin ang planadong pangalan ng device | ✔ | – | ✔ |
| Magtalaga, magpalit o mag-alis ng user | ✔ | ✔ | ✔ |
| Ipakita ang mga detalye ng Intune / Entra device | – | ✔ | ✔ |
| Maghanap ng Intune app gamit ang ID (pag-troubleshoot ng ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), pati gamit ang pangalan |
| Mag-enroll ng bagong device (hardware hash) na may group tag, user at mga grupo | Script na `Get-WindowsAutopilotInfo -Online` lamang | – | ✔ ([5.2](#sec-5-2)), sa pamamagitan ng mga QR code, naghihintay hanggang matapos |
| Android, iOS at Windows mula sa iisang code base | Xamarin (hindi na sinusuportahan) | Power Apps | ✔ Flutter |
| App lock, 30 wika, offline na demo | – | – | ✔ |

<a id="sec-2"></a>

## 2. I-install

| Platform | Paano |
|---|---|
| **Windows 10/11 (x64)** | Patakbuhin ang `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, o i-unzip ang `AutopilotCompanion-1.1.0-Windows-x64.zip` at simulan ang `autopilot_companion.exe`. |
| **Android 7.0+** | Kopyahin ang `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` sa telepono, buksan ito at payagan ang “Install unknown apps” para sa inyong file manager. Payagan ang camera kapag hiniling ng scanner. |
| **iOS** | Binubuo gamit ang Xcode sa isang Mac at ipinapamahagi sa pamamagitan ng TestFlight o App Store. |

Ang mga file ay nasa folder na `dist` kasama ang `SHA256SUMS.txt` upang ma-verify ang mga download.

<a id="sec-3"></a>

## 3. Mag-sign in

Hinihingi ng pahina ng pag-sign in ang mga detalye ng napiling paraan. Gumagana ang **Subukan ang offline na demo** nang walang
Microsoft account ([demo mode](#sec-8)). Ang dalawang button sa kanang itaas ay nagpapalit ng
[wika](#sec-9) at nagbubukas ng [mga setting](#sec-4).

| 1. Browser (inirerekomenda) | 2. Code (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. User name at password** | **4. Enterprise app** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

Ipinapakita ng linyang **Authentication: …** ang kasalukuyang paraan. Binubuksan ng **Baguhin** ang mga setting.

Nagsisimula ang card sa pamagat na **Companion app para sa Microsoft Intune Autopilot**. Sa dulo nito, ang **Batay sa** ay may link sa
sample app ng Microsoft at sa Power Apps companion na pinagbatayan ng app na ito (bumubukas ang mga ito sa browser). Isa itong
independiyenteng app ng Carecon at hindi kaanib ng Microsoft.

<a id="sec-3-1"></a>

### 3.1 Pag-sign in ng user (browser) – inirerekomenda

Sinusuportahan ang MFA at Conditional Access. **Hindi kailangan ng tenant ID at app ID.**

1. Ilagay ang inyong **User name (UPN)**, halimbawa `alex@contoso.com`. Kinukuha ang tenant mula sa domain nito.
2. I-tap ang **Mag-sign in gamit ang Microsoft**. Bubukas ang pahina ng Microsoft sa browser na nakalagay na ang inyong
   pangalan; ilagay ang inyong password at aprubahan ang MFA.
3. Babalik ang browser sa app, na magbubukas ng workspace.

Kailangan ng admin consent nang isang beses ang unang pag-sign in sa isang tenant, tingnan ang
[Entra setup](ENTRA_SETUP.md). Kung hinaharangan ng inyong organisasyon ang built-in na Microsoft client (at sa kasong
iyon lamang): buksan ang **Sariling app registration (opsyonal)** at ilagay ang **Directory (tenant) ID** at ang
**Application (client) ID** ng inyong app registration. Natatandaan sa device na ito ang mga ID na ito (hindi sila
lihim); inaalis ang mga ito ng **I-clear ang configuration**.

<a id="sec-3-2"></a>

### 3.2 Pag-sign in ng user gamit ang code (MFA)

Ang pinakamadaling paraan para sa mga account na may MFA. **Hindi kailangan ang tenant ID at app ID.**

1. Ilagay ang inyong **User name (UPN)**, halimbawa `alex@contoso.com`, at i-tap ang **Mag-sign in gamit ang code**.
2. Magpapakita ang isang dialog ng maikling code at ng pahina ng Microsoft.
3. I-tap ang **Buksan ang pahina ng pag-sign in**, o buksan ang pahina sa ibang device, halimbawa sa inyong telepono. Ilagay ang code, mag-sign in at
   aprubahan ang MFA. Inilalagay ng **Kopyahin ang code** ang code sa clipboard.
4. Awtomatikong magsa-sign in ang app sa sandaling matapos ninyo ito. Humihinto sa paghihintay ang **Kanselahin**. Valid ang code sa loob ng 15 minuto.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>

### 3.3 User name at password

Para sa mga test tenant at account na walang MFA. **Hindi kailangan ang tenant ID at app ID.**

1. Ilagay ang **User name (UPN)** (`name@company.com`) at **Password**. Ipinapakita o itinatago ng icon ng mata ang password.
2. I-tap ang **Mag-sign in gamit ang Microsoft**.

**Kung nangangailangan ng MFA ang account, awtomatikong magpapatuloy ang app sa pag-sign in gamit ang code** at ipapaliwanag kung bakit:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Hindi inirerekomenda ng Microsoft ang mga password sa mga app. Maaaring harangin ng Conditional Access ang paraang ito; gamitin na lamang ang pag-sign in sa browser.

<a id="sec-3-4"></a>

### 3.4 Enterprise app (client secret)

Kumikilos ang app bilang mismong app registration, nang walang naka-sign in na user.

1. Ilagay ang **tenant ID**, ang **application (client) ID** at ang **value ng client secret** (hindi ang secret ID).
2. I-tap ang **Kumonekta gamit ang enterprise app**.

Gumamit ng nakalaang registration na may pinakamababang kinakailangang pahintulot at regular na palitan ang secret.

<a id="sec-3-5"></a>

### 3.5 Mga error sa input

Minamarkahan ang mga kulang o maling field bago may ipadala sa Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Sa desktop o tablet, nagpapakita ang pahina ng karagdagang panel sa tabi ng form:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>

## 4. Mga Setting

Buksan ang mga setting gamit ang icon ng gear sa pahina ng pag-sign in (o **Baguhin** sa linyang *Authentication*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Paraan ng authentication** – pumili ng isa sa apat na paraan. Agad na nase-save ang pinili at ginagamit ito ng
pahina ng pag-sign in. May ipinapakitang paalala ang ilang paraan, halimbawa na hindi inirerekomenda ng Microsoft ang mga password. Sa pag-sign in sa browser, humihiling din ang switch na
**Magdagdag ng mga bagong device sa mga grupo** ng mga pahintulot na `Group.Read.All` at `GroupMember.ReadWrite.All`
(nangangailangan ng admin consent; naka-off bilang default upang patuloy na gumana ang mga kasalukuyang pag-sign in).

**Mga kredensyal**

- Ang **I-save ang mga kredensyal sa device na ito** ay **naka-off bilang default**. Kapag naka-on ito at matagumpay ang pag-sign in, iniimbak ng app
  ang inyong user name, password o client secret nang naka-encrypt sa key store ng system (Keychain sa iOS,
  Keystore sa Android, Credential Manager sa Windows). Awtomatiko silang pupunuan muli sa susunod na pagsisimula.
- Sa pag-sign in gamit ang code, user name lamang ang iniimbak. Hindi kailanman nag-iimbak ng password ang pag-sign in sa browser.
- Inaalis ng **Burahin ang mga naka-save na kredensyal** ang lahat. Binubura rin ito kapag ino-off ang opsyon.

**Wika** – piliin ang wika ng app (tingnan ang [Wika](#sec-9)).

<a id="sec-4-1"></a>

### 4.1 Proteksyon ng app (biometric unlock)

Maaari ninyong hilingin ang fingerprint, pag-scan ng mukha o PIN ng device sa bawat pagbubukas ng app. Sa gayon, ang mga naka-save na kredensyal
ay mananatiling naka-lock sa likod ng identity ng inyong device, kahit hawak ng ibang tao ang naka-unlock na telepono o PC.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Buksan ang **Mga Setting → Proteksyon ng app** at i-on ang **I-unlock gamit ang biometrics**. Hihilingin ng system na kumpirmahin
   ninyo ang inyong identity nang isang beses. Kailangan din ang parehong kumpirmasyon upang i-**off** ang lock.
2. Piliin ang **I-lock ang app**: *Agad pag-alis sa app*, *Pagkalipas ng 1 minuto* (default), *Pagkalipas ng 5 minuto* o
   *Pagkalipas ng 15 minuto*. Magla-lock muli ang app kapag bumalik kayo pagkalipas ng oras na ito.
3. Kapag naka-on ang lock, nagsisimula ang app sa **lock screen**. Awtomatikong lumalabas ang prompt ng system; i-tap ang **I-unlock**
   upang ipakita itong muli. Walang naka-load na anuman sa app, kasama ang mga naka-save na kredensyal, bago ninyo ito i-unlock.
4. Sa Android at iOS, nakatago ang nilalaman ng app habang nasa background ang app o nasa app switcher.
   Sa Windows, nagla-lock ang app kapag naka-minimize ito nang mas matagal kaysa sa napiling oras.

Mga tala:

- Gumagana ang lock sa **Face ID / Touch ID** (iOS), **fingerprint / mukha / PIN / pattern** (Android) at
  **Windows Hello** (Windows). Laging tinatanggap bilang fallback ang PIN o password ng device, kaya hindi kayo mai-lock out ng sensor na pumapalya.
  Kung walang screen lock o biometrics na naka-set up ang device, mensahe ang ipapakita ng switch.
- Hindi kailanman nakikita o iniimbak ng app ang biometric data. Ang operating system ang gumagawa ng pagsusuri.
- Hindi nagti-trigger ng lock ang pag-sign in, ang prompt ng pahintulot sa camera at ang image picker.
- Kung hindi na ninyo ma-unlock ang app (halimbawa, naalis ang screen lock ng device), i-tap ang
  **Hindi ma-unlock? I-reset ang app** sa lock screen. Pagkatapos ng kumpirmasyon, **binubura** nito ang mga naka-save na kredensyal, ang naka-save na
  tenant at app ID at ang setting ng lock. Hindi nito kailanman binubuksan ang mga iyon. Mananatili ang wika at paraan ng pag-sign in.
- Pinoprotektahan ng lock laban sa kaswal na access. Hindi nito pinoprotektahan laban sa rooted o jailbroken na device.
- Tip: kapag in-on ninyo ang **I-save ang mga kredensyal**, ipinapaalala ng pahina ng mga setting na i-on din ang app lock.

<a id="sec-5"></a>

## 5. Workspace

Pagkatapos mag-sign in, ipinapakita ng workspace ang mga Autopilot device ng inyong tenant.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Header**: menu ng wika, paunawa sa privacy at **Tapusin ang session ng app** (ang icon ng arrow). Binubura ng pagtatapos ng session
  ang mga token mula sa memorya. **Hindi** kayo nito isa-sign out sa Windows o sa inyong Microsoft account sa browser.
- Sinisimulan ng **I-scan ang code ng device** ang [scanner](#sec-6).
- **Mga Autopilot device**: i-tap ang isang device upang [i-configure ito](#sec-7). Ang **I-reload ang mga device** (pabilog na
  arrow) o ang pag-pull pababa ng listahan ay nagre-refresh nito. Naglo-load ng susunod na pahina ang **Mag-load ng higit pang device**.
- **Maghanap ng serial number**: i-type ang bahagi ng serial number at pindutin ang arrow o Enter.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

May limang tab ang workspace: **Workspace** (mga device), **I-enroll** (mga bagong device, tingnan ang [5.2](#sec-5-2)),
**Kamakailan** (mga device na kamakailang na-enroll, tingnan ang [5.3](#sec-5-3)), **Mga App** (paghahanap ng app, tingnan sa ibaba) at **Koneksyon**.

<a id="sec-5-1"></a>

### 5.1 Mga App: maghanap ng Intune app

Sinasagot ng tab na **Mga App** ang tanong na “aling app ang nasa likod ng ID na ito?”. Ang log ng Intune Management Extension at ang pag-troubleshoot
ng Enrollment Status Page (ESP) ay tumutukoy sa mga app gamit lamang ang kanilang ID, halimbawa kapag hindi na-install ang isang app
sa panahon ng Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Mag-type o mag-paste ng **App ID** (GUID) o bahagi ng **pangalan ng app** o ng publisher. Pinapaste ng icon ng clipboard ang text
   at agad na naghahanap. Kung magpa-paste kayo ng buong linya ng log, ginagamit ang unang GUID dito.
2. I-tap ang arrow o pindutin ang Enter. Ang isang ID ay nagpapakita ng isang app lamang. Ang isang pangalan ay nagpapakita ng hanggang 50 tumutugmang app, nakaayos ayon sa pangalan.
3. Ipinapakita ng bawat resulta ang pangalan, publisher, uri (halimbawa `win32LobApp`), kung nakatalaga ito, ang estado nito, ang
   app ID (piliin ang text o i-tap ang **Kopyahin ang app ID**), ang mga petsa at ang simula ng paglalarawan.

Read-only ang paghahanap. Kailangan nito ng pahintulot ng Intune na magbasa ng mga app
(`DeviceManagementApps.Read.All`, tingnan ang [ENTRA_SETUP.md](ENTRA_SETUP.md)). May tatlong kathang-isip na app ang demo mode,
halimbawa ang ID na `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

Ipinapakita ng tab na **Koneksyon** ang tenant, account at kung ano ang kaya at hindi kayang gawin ng app:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Sa malawak na screen, lumilipat ang mga tab sa isang side rail:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>

### 5.2 Mag-enroll ng mga bagong device

Ang tab na **I-enroll** ay nagrerehistro ng bagong-bagong device sa Windows Autopilot, tulad ng `Get-WindowsAutopilotInfo -Online`,
ngunit nang hindi nagsa-sign in sa bagong device: ipinapakita ng device ang hardware hash nito bilang mga QR code, binabasa
ito ng app gamit ang camera, ini-import ang device sa Intune at naghihintay hanggang matapos ang lahat.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

Naglalaman ang tab ng mga hakbang-hakbang na tagubilin, na may mga command na maaaring kopyahin:

1. **Magbukas ng command window sa bagong device.** Sa panahon ng Windows setup (OOBE) pindutin ang Shift+F10, pagkatapos
   i-type ang `powershell`. Sa device na tumatakbo na, buksan ang Windows PowerShell bilang administrator.
2. **I-install ang script.** Patakbuhin ang `Set-ExecutionPolicy Bypass -Scope Process -Force` at
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Buuin ang hardware hash.** Patakbuhin ang
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   Binabasa ng script ang hash at ipinapakita ito bilang serye ng mga QR code sa isang window. Opsyonal ang `-GroupTag`,
   `-AssignedUser`, `-AssignedComputerName` at `-AddToGroup` at inilalagay ang mga ito sa mga QR code; maaari rin ninyong
   piliin ang mga ito sa app. Bago ang parameter na `-QRCode` sa community script
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Hangga’t hindi pa ito nailalathala sa PowerShell Gallery, i-download ang
   script `Community Version/get-windowsautopilotinfocommunity.ps1` mula sa branch `feature/qrcode-for-companion-app`
   ng `wbaeck/WindowsAutopilotInfo` at patakbuhin ito mula sa file.
4. **I-scan ang hardware hash.** I-tap ang **I-scan ang hardware hash** at itutok ang camera sa mga code. Hindi kasya sa
   isang QR code ang hardware hash, kaya ipinapakita ng window ang mga bahagi nang isa-isa. Hindi mahalaga ang
   pagkakasunod-sunod at binabalewala ang mga umuulit na code; ipinapakita ng progress bar kung ilang bahagi na ang nakuha.
5. **Magtalaga ng group tag, pangunahing user at mga grupo** (tingnan sa ibaba) at i-tap ang **Idagdag sa queue**. Ulitin ang mga hakbang 3 hanggang 5 para sa bawat
   karagdagang device: kinokolekta ng **queue** ang lahat ng na-scan na device.
6. **Simulan ang queue at hintaying matapos ito.** Sabay-sabay na ini-import at ine-enroll ang lahat ng device sa queue.
   Ipinapakita ng queue ang status ng bawat device (tingnan sa ibaba). Maaari ninyong laktawan ang paghihintay o umalis sa pahina.
7. **I-restart at magpatuloy sa Autopilot.** Kapag sinabi ng queue na **Handa na** ang isang device, i-restart ang device na iyon
   (`Restart-Computer` / `shutdown /r /t 0`) at ipagpatuloy ang Autopilot deployment.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Ang isang hardware hash ay may humigit-kumulang 4,000 character o higit pa, kaya nagpapakita ang script ng hanggang labing-isang QR code nang isa-isa, bawat isa sa loob ng 1 segundo bilang default (`-QRDelay`), nang paulit-ulit. Ituon ang camera sa screen hanggang makolekta ang lahat ng bahagi. Nagpapakita ang scanner ng may-numerong overview ng mga bahagi (nagiging berde ang mga nakolektang bahagi), inililista ang mga numerong kulang pa, at sinasabi kung gaano katagal ang isang ikot (halimbawa, ang 11 code ay mga 11 segundo sa default na bilis). Maaari kayong magsimula sa kahit anong code; hindi mahalaga ang pagkakasunod-sunod. Sa Windows, kumukuha ng larawan ang camera nang kusa mga isang beses bawat segundo; sa mga telepono, kinukumpirma ng maikling vibration ang bawat bagong bahagi. Ang **Magsimulang muli** ay kinakalimutan ang mga nakolektang bahagi (awtomatiko rin itong nangyayari kapag in-scan ninyo ang mga code ng ibang device).

May parehong mga input ang scanner tulad ng sa [Mag-scan ng code](#sec-6): live camera sa Android at iOS, still capture sa
Windows, **Mag-import ng larawan**, at keyboard o na-paste na text. Bukod dito, binabasa ng **Mag-import ng CSV file** ang file na
isinusulat ng `Get-WindowsAutopilotInfo -OutputFile` (may header o wala, pati ang mga column na **Group Tag** at
**Assigned User**), at maaari ninyong i-paste ang CSV text.

**Mga setting ng bagong device**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Group Tag**: ang drop-down ng mga tag na ginagamit sa Intune, eksaktong tulad ng sa [7.1](#sec-7-1). Ang group tag na
  kasama ng mga QR code at bago sa tenant ay **hindi** awtomatikong pinipili: i-tap ang **Suriin ang bagong group tag**
  at kumpirmahin ito.
- **Pangunahing user**: Hinahanap ng **Pumili ng user** ang tenant. Ang user mula sa mga QR code ay hinahanap gamit ang kanyang UPN.
- **Mga grupo**: Hinahanap ng **Magdagdag ng grupo** ang mga security group ayon sa pangalan. Idinadagdag ang device sa mga ito
  kapag nairehistro na ito. Hindi iniaalok ang mga grupong may dynamic membership at ang mga Microsoft 365 group dahil hindi
  sila direktang makatanggap ng mga device.
- Ipinapakita ang planadong pangalan ng device mula sa `-AssignedComputerName` at itinatakda ito pagkatapos ng registration.
- Inililista ang mga pangalan mula sa mga QR code na wala sa tenant, at maaari kayong pumili muli.

I-tap ang **Idagdag sa queue**. Wala pang ipinapadala sa Microsoft: naghihintay lang ang device sa queue. Kinukumpirma ng isang mensahe na
naidagdag ang device, at ipinapakita ng tab na **I-enroll** ang queue kasama ang bilang ng mga device sa bawat estado. Isang beses lang
maaaring mapasama sa queue ang isang serial number.

**Ang enrollment queue**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Mag-scan ng kasing dami ng device na gusto ninyo at idagdag ang mga ito sa queue. Ipinapakita ng **Buksan ang queue** ang lahat ng device; sinisimulan ng **Simulan lahat (n)**
ang mga device na naghihintay.

- **Simulan**: humihingi ng kumpirmasyon ang isang dialog (screenshot 35). Saka lamang ini-import ang mga hardware hash sa Windows
  Autopilot ng tenant. Pinoproseso ang mga device nang **magkakasabay**, hanggang sampu sa isang pagkakataon; naghihintay ang iba
  ng bakanteng puwesto.
- **Status bawat device**: ipinapakita ng bawat device ang estado nito – *Nasa queue*, *Isinasagawa* kasama ang kasalukuyang hakbang
  (“Hakbang 2 ng 7: I-import ang hardware hash” at isang progress bar), *Handa na*, *Nakarehistro*, *Kailangan ng atensyon*, *Nabigo* o
  *Huminto*. I-tap ang isang device para makita ang group tag, user, mga grupo at lahat ng pitong hakbang kasama ang kanilang status at mga problema.
  Binibilang ng buod sa itaas ang mga device ayon sa estado.
- **Laktawan ang paghihintay**: nagpapasya ang **Hintayin ang deployment profile** (switch) kung maghihintay ang isang device hanggang
  maitalaga ang deployment profile. Kapag naka-off, **Nakarehistro** na ang device sa sandaling ma-import ito at mailapat ang inyong mga
  pinili. Tinatapos ng **Huwag nang maghintay** (bawat device) at ng **Huwag nang maghintay (lahat ng device)** ang paghihintay para sa
  Entra object o sa profile ng mga device na naghihintay sa ngayon. Maaari rin kayong umalis sa pahina ng queue at magpatuloy sa ibang gawain:
  nagpapatuloy ang mga enrollment sa background hangga’t bukas ang app.
- **Alisin**: inaalis ng icon ng basurahan ang isang device, at ang **Alisin lahat** ay nagbabakante sa queue. Parehong humihingi ng kumpirmasyon
  (screenshot 38). Humihinto ang isinasagawang enrollment pagkatapos ng kasalukuyang request; nananatiling nakarehistro sa Autopilot
  ang device na na-import na.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

Ito ang mga hakbang ng isang device: tiyaking hindi pa nakarehistro ang serial number, i-import ang hardware hash, hintayin
ang Autopilot registration, itakda ang group tag at pangalan ng device, italaga ang user, idagdag ang device sa mga grupo at
hintayin ang deployment profile. Dapat magtagumpay ang unang tatlong hakbang; kung mabigo ang isang device doon, mamarkahan itong **Nabigo** at
nagpapatuloy ang iba pang device. Kung mabigo ang isang susunod na hakbang (halimbawa ang isang grupo), ipinapakita ang problema sa hakbang na iyon at
nagtatapos ang device bilang **Kailangan ng atensyon**.

Kapag tapos na ang lahat ng device at bawat isa ay **Handa na** o **Nakarehistro**, sasabihin ng queue na **Handa na ang lahat ng device**: i-restart
ang mga bagong device at magpatuloy sa Autopilot. Kung hindi, sasabihin nito na **Natapos ang enrollment na may mga problema**; buksan ang mga device
na nangangailangan ng atensyon, gamitin ang **Buksan ang pahina ng device** para ayusin ang natitira at ang **Hintayin muli ang profile** para maghintay muli
(maaaring mas matagalan ang profile para sa mga dynamic na grupo). Mabagal na proseso sa Microsoft ang import at ang mga pagtatalaga;
normal ang ilang minuto. Nasa memory lamang ang queue: wala na itong laman pagkatapos ninyong tapusin ang app
session, at hindi kailanman isinusulat sa disk ang mga hardware hash.

Mga pahintulot: nangangailangan ang pag-import ng `DeviceManagementServiceConfig.ReadWrite.All`. Upang maghanap ng mga grupo
at magdagdag ng device sa mga ito, kailangan din ng pag-sign in sa browser ng `Group.Read.All` at `GroupMember.ReadWrite.All`;
hinihiling lamang ang mga ito kapag in-on ninyo ang **Mga Setting → Magdagdag ng mga bagong device sa mga grupo**, dahil
nangangailangan ang mga ito ng admin consent (tingnan ang [ENTRA_SETUP.md](ENTRA_SETUP.md)).
May button na **Gumamit ng sample na hardware hash (demo)** ang demo mode na nagdaragdag ng kathang-isip na device (user na si Peter Parker,
peter@contoso.com, group tag na Bern_DE) sa queue; pindutin ito nang ilang beses para maglagay ng maraming device sa queue.

<a id="sec-5-3"></a>

### 5.3 Mga device na kamakailang na-enroll

Inililista ng tab na **Kamakailan** ang mga device na na-enroll sa Intune sa loob ng isang yugto ng panahon, pinakabago muna. Nakakatulong ito para tiyakin na
talagang dumating ang mga device ng isang batch, halimbawa pagkatapos ninyong i-restart ang mga ito para sa Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Piliin ang **30 min**, **1 oras**, **4 oras**, **12 oras** o **24 oras**, o ang **Custom**, mag-type ng buong bilang ng oras (1 hanggang 720) at
  i-tap ang **Ipakita**. Nilo-load muli ng **I-refresh** (pabilog na arrow) ang listahan.
- Ipinapakita ng bawat device ang pangalan, serial number, user, manufacturer, modelo, bersyon ng operating system, oras ng enrollment
  (halimbawa “12 min ang nakalipas”) at ang compliance state (**Compliant** o **Hindi compliant**).
- I-tap ang isang device para buksan ang **Mga detalye ng device** nito (screenshot 41): serial number, hardware, operating system at oras ng enrollment mula sa Intune, at mula sa Autopilot ang **Group Tag** at ang nakatalagang user (ang primary user sa Intune kung walang user sa Autopilot), pati ang **Mga grupo** na kinabibilangan ng device. Kung hindi nakarehistro ang device sa Autopilot, sasabihin ito ng pahina. Kailangan ng pagbabasa ng mga grupo ang Graph permission na `Group.Read.All` (tingnan ang **Mga Setting → Magdagdag ng mga bagong device sa mga grupo**); kung wala ito, nagpapakita ang pahina ng paalala at ng iba pang detalye.

<a id="sec-6"></a>

## 6. Mag-scan ng code

Binabasa ng scanner ang mga QR code (halimbawa ang Autopilot pre-provisioning code), mga barcode (serial number) at
mga label ng pangalan ng device.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Pinagmulan | Paano |
|---|---|
| **Camera** | I-tap ang **Simulan ang camera** at payagan ang camera. Sa Android at iOS, awtomatikong natutukoy ang code. Sa Windows, i-tap ang **Kumuha at i-decode**. Ino-off ito ng **Ihinto ang camera**. |
| **Larawan** | Binabasa ng **Mag-import ng larawan** ang PNG o JPEG (hanggang 20 MB). |
| **Hardware scanner / keyboard** | Nagta-type ang mga USB at Bluetooth scanner sa **Nilalaman ng code** at karaniwang nagtatapos sa Enter. Maaari rin ninyong i-type ang text at i-tap ang **Gamitin ang text**. |

Dine-decode sa device ang mga larawan at hindi kailanman ina-upload. Magsisimula lamang ang camera pagkatapos ninyong i-tap ang button.

**Pagkatapos ng pag-scan mula sa workspace**, ipinapakita ng app kung ano ang nakita nito at nagtatanong bago maghanap:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

I-tap ang **Hanapin ang device**. Ang code na may Autopilot ID ay nagbubukas ng device na iyon. Ang serial number ay nagbubukas ng device na may eksaktong
serial number na iyon. Tinatanggihan ang code ng ibang tenant. Hindi kailanman binubuksan ang mga web address sa mga code.

<a id="sec-7"></a>

## 7. I-configure ang device

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Planadong pangalan ng Windows device** – ang pangalang ibinibigay sa device sa panahon ng deployment. Ang walang laman ay nangangahulugang
   ang deployment profile ang magbibigay ng pangalan sa device. 1–15 letra, digit o gitling, hindi puro digit. Binabasa ng icon ng QR sa field ang
   pangalan mula sa isang label.
2. **Group Tag** – isang drop-down na listahan. Tingnan ang [Group tag](#sec-7-1) sa ibaba.
3. I-tap ang **Suriin at i-save ang mga pagbabago**. Ipinapakita ng buod ang luma at bagong mga value. Kumpirmahin gamit ang **Kumpirmahin ang pagbabago**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. May pagkaantala ang paglalapat ng Microsoft sa mga pagbabago sa Autopilot. Mananatiling naka-lock ang mga field; i-tap ang **I-reload ang estado sa cloud** pagkatapos ng
   maikling paghihintay at suriin ang mga value. Kung may ibang nagbago ng device samantala, hihinto ang app at hihilingin sa inyong mag-reload.

<a id="sec-7-1"></a>

### 7.1 Group tag

Hindi tina-type ang group tag. Ang field na **Group Tag** ay isang drop-down na listahan ng mga group tag na ginagamit na ng mga Autopilot device
ng inyong tenant sa Intune (nilo-load kapag nagbukas ang pahina, nakaayos ayon sa pangalan). Ipinapakita rin ng listahan ang sariling
tag ng device.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Pumili ng tag** mula sa listahan. Mga tag lamang na ginagamit na ang maaaring piliin.
- **I-clear ang tag** gamit ang unang entry, **Walang group tag**.
- **Magdagdag ng bagong tag** gamit ang **Magdagdag ng bagong group tag**. Ilagay ang pangalan (hanggang 128 character, walang control character)
  at i-tap ang **Magpatuloy**. Pagkatapos, itatanong ng app ang **Gumawa ng bagong group tag?** at babanggitin ang tag. Pagkatapos lamang ninyong kumpirmahin gamit ang
  **Gumawa ng tag** ito mapipili. Lalabas ito bilang *pangalan (bago)* hanggang ma-save. Kung umiiral na ang pangalan (kahit sa ibang
  laki ng letra), pipiliin ang umiiral na tag at walang itatanong.
- Wala pang naisusulat. Ang pagbabago, kasama ang bagong tag, ay mailalapat lamang sa pamamagitan ng **Suriin at i-save ang mga pagbabago** at ng kumpirmasyon nito.
- Habang nilo-load ang listahan, naka-disable ang field. Kung hindi ito ma-load, ipapakita ang error kasama ang **I-reload ang mga group tag**;
  maaari pa rin ninyong i-clear ang tag o magdagdag ng bago nang may kumpirmasyon.

Maingat na suriin ang baybay ng bagong tag: nakadepende rito ang mga dynamic device group at pagtatalaga ng Autopilot.
Ang mga Intune role at scope tag ng inyong account ang nagpapasya kung sino ang maaaring magbago ng aling mga device, hindi ang listahang ito.

**Autopilot user** – Hinahanap ng **Pumili ng user** ang tenant ayon sa pangalan o simula ng UPN (hanggang 25 resulta). Nililinis ng **Alisin ang pagtatalaga**
ang user. Parehong humihingi ng kumpirmasyon.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

Ipinapakita ng **Identity at kasalukuyang estado ng pamamahala** ang Autopilot ID, serial number (read-only) at, kung available,
ang mga record ng Intune at Entra ID. Maaaring wala ang mga ito sa panahon ng pre-provisioning, na normal lamang.

Hindi nagpapalit ng pangalan ng Windows device na pinamamahalaan na ang mga pagbabago rito at hindi nito binabago ang pangunahing user sa Intune.

<a id="sec-8"></a>

## 8. Demo mode

Binubuksan ng **Subukan ang offline na demo** ang workspace na may dalawang kathang-isip na device. Walang ipinapadala sa Microsoft at
nananatili sa memorya ang mga pagbabago hanggang umalis kayo sa demo. Gamitin ito upang subukan ang app, para sa pagsasanay o para sa store review.
May banner na **DEMO** ang mga demo screen.

<a id="sec-9"></a>

## 9. Wika

Sumusunod ang app sa wika ng device at sumusuporta sa 30 wika: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română at ਪੰਜਾਬੀ.
Ang ibang wika ay nagpapakita ng Ingles. Ang Arabic, Persian at Urdu ay isinusulat mula kanan pakaliwa at nakasalamin ang buong layout.
Palitan ang wika gamit ang icon ng pagsasalin (o sa mga setting). Nagsa-scroll ang listahan:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

Ibinabalik ng **Default ng system** ang wika ng device. Natatandaan ang pinili. Sa Android 13+ at iOS, maaari rin ninyong
itakda ang wika kada app sa mga setting ng system.

<a id="sec-10"></a>

## 10. Privacy at seguridad

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Pinoproseso sa device ang mga larawan at hindi kailanman ina-upload. Walang ad, walang analytics.
- Ipinagpapalit lamang ang data ng device sa Microsoft Graph sa tenant na ginamit ninyo sa pag-sign in. Ipinapadala lamang
  ang hardware hash ng bagong device sa Microsoft Graph kapag sinimulan ninyo ang enrollment queue.
- Nananatili sa memorya ang mga token at data ng device at itinatapon kapag natapos ang session ng app.
- Ang tenant ID, ang app ID at ang wika lamang ang iniimbak nang malinaw na text. Ang mga password at client secret ay iniimbak
  lamang kung i-on ninyo ang **I-save ang mga kredensyal**, at tanging sa key store ng operating system.
- Pinapahintulutan ng opsyonal na **app lock** ([4.1](#sec-4-1)) ang operating system na i-verify kayo gamit ang
  fingerprint, mukha o PIN ng device bago magbukas ang app. Hindi kailanman nakararating sa app ang biometric data.
- Gumagamit ang pag-sign in ng mga pahina ng Microsoft (browser o code). Binubuksan lamang ang pahina ng code para sa mga HTTPS address ng Microsoft.
- Ipinapakita ng **Privacy** ang paunawa anumang oras, kasama ang mga lisensya ng open source.

<a id="sec-11"></a>

## 11. Pag-troubleshoot

| Mensahe | Ano ang gagawin |
|---|---|
| Di-wastong user name o password. | Suriin ang account. Subukan ang pag-sign in gamit ang browser o code. |
| Nangangailangan ng multi-factor authentication ang account na ito… | Gamitin ang **Pag-sign in ng user gamit ang code (MFA)** o ang pag-sign in sa browser. |
| Hinarang ng patakaran ng Conditional Access ang pag-sign in. | Hinaharang ng inyong organisasyon ang paraang ito. Gamitin ang pag-sign in sa browser gamit ang inyong app registration. |
| Hindi available ang app sa pag-sign in sa tenant na ito. | Hindi pinapayagan sa tenant ang Microsoft Graph Command Line Tools app. Magtanong sa inyong administrator o gamitin ang pag-sign in sa browser. |
| Kulang ang consent para sa mga pahintulot ng app. | Dapat magbigay ng admin consent ang isang administrator. |
| Hindi nakita ang tenant. | Suriin ang domain ng user name o ang tenant ID. |
| Ilagay ang user name bilang name@company.com… | Kinukuha ang tenant mula sa domain ng user name. |
| Nag-expire ang code… / Tinanggihan ang pag-sign in. | Simulan muli ang pag-sign in gamit ang code. |
| Di-wasto ang client secret / nag-expire na ang client secret. | Ilagay ang **value** ng secret, hindi ang secret ID, o gumawa ng bagong secret. |
| HTTP 403: Kulang ang pahintulot… | Walang Intune role ang account, o kulang ang admin consent. |
| HTTP 404: Hindi nakita ang device… | Maling code o maling tenant. |
| HTTP 429: Nililimitahan ng Microsoft ang mga kahilingan… | Maghintay ng ipinakitang bilang ng segundo at subukang muli. |
| Ang QR code na ito ay kabilang sa ibang tenant. | Naka-sign in kayo sa ibang tenant kaysa sa nasa QR code. |
| Walang nakitang nababasang QR code o barcode. | Lumapit, iwasan ang silaw, o i-type ang serial number. |
| Hindi available ang camera. | Payagan ang camera sa mga setting ng system o gamitin ang **Mag-import ng larawan** / manu-manong input. |
| Hindi ligtas na ma-save o mabasa ang mga kredensyal sa device na ito. | Naka-lock o hindi available ang key store ng device. I-off ang **I-save ang mga kredensyal** o i-unlock ang device. |
| Walang naka-set up na fingerprint, mukha o screen lock sa device na ito… | Mag-set up ng screen lock o biometrics sa mga setting ng device, pagkatapos ay i-on muli ang app lock. |
| Masyadong maraming nabigong pagsubok… | Maghintay sandali o i-unlock ang device gamit ang PIN nito, pagkatapos ay i-tap muli ang **I-unlock**. |
| Hindi ma-verify ang identity. | I-tap ang **I-unlock** at subukang muli. Gamitin ang PIN ng device kung patuloy na pumapalya ang sensor. |
| Maglagay ng app ID (GUID) o hindi bababa sa dalawang character ng pangalan ng app. | Kailangan ng paghahanap ng app ang buong GUID o dalawa o higit pang character ng pangalan. |
| Walang nakitang app / Walang nakitang Intune app na may ganitong ID. | Suriin ang ID at ang tenant. Hinahanap ang mga pangalan sa pangalan ng app at sa publisher. |
| HTTP 403 sa tab na **Mga App**. | Kulang sa account o sa app registration ang `DeviceManagementApps.Read.All` o isang Intune role na maaaring magbasa ng mga app. |
| Hindi ma-load ang mga group tag (error kasama ang **I-reload ang mga group tag**). | Suriin ang koneksyon at ang pahintulot ng Intune, pagkatapos ay i-tap ang **I-reload ang mga group tag**. Gumagana pa rin ang pag-clear ng tag o pagdaragdag ng bago. |
| Hindi ko na ma-unlock ang app. | I-tap ang **Hindi ma-unlock? I-reset ang app** sa lock screen (binubura ang mga naka-save na kredensyal at ID). |
| Hindi ito hardware hash data mula sa Get-WindowsAutopilotInfo. / Hindi kumpleto ang hardware hash… | Hindi QR part o CSV ng script ang text. I-scan ang mga QR code na ipinapakita ng `-QRCode` o i-import ang CSV ng `-OutputFile`. |
| Hindi magkatugma ang mga na-scan na bahagi. | Nasira ang isang code o kabilang ito sa ibang device. I-scan muli ang serye mula sa simula. |
| May device na may serial number na … na nakarehistro na sa Autopilot. | Umiiral na ang device. Buksan ito sa listahan ng device sa halip na i-enroll muli. |
| Nasa queue na ang device na …. | Isang beses lang maaaring mapasama sa queue ang bawat serial number. Buksan ang queue para makita ito, o alisin muna ito. |
| Maglagay ng buong bilang ng oras mula 1 hanggang 720. | Dapat nasa pagitan ng 1 at 720 oras ang custom na yugto ng tab na **Kamakailan**. |
| Tinanggihan ng Microsoft ang hardware hash… (code …) | Tinanggihan ng Microsoft ang import, halimbawa dahil kabilang ang hash sa ibang tenant. Tingnan ang code sa dokumentasyon ng Microsoft. |
| Masyadong natagalan ito. Maaaring matapos pa rin ang import… | Mabagal ang Microsoft. Tingnan ang listahan ng device pagkalipas ng ilang minuto. |
| Hindi maidagdag ang device sa grupo… | Dynamic ang grupo, o kulang ang `GroupMember.ReadWrite.All` sa pag-sign in (i-on ang **Magdagdag ng mga bagong device sa mga grupo** sa mga setting at mag-sign in muli), o maaaring hindi ninyo maaaring baguhin ang grupong ito. |
| Wala pang Entra device object… | Hindi pa tapos ang registration. Idagdag ang mga grupo mamaya sa pahina ng device o sa Entra. |

Kung may natitirang problema, itala ang **Request ID** na ipinapakita kasama ng mga HTTP error at ibigay ito sa inyong administrator.
Inilalarawan ang setup ng app registration sa [ENTRA_SETUP.md](ENTRA_SETUP.md).
