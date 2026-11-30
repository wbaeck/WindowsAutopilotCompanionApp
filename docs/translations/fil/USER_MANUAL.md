<a id="top"></a>

# Autopilot Companion – Gabay ng User

| | |
|---|---|
| **Product** | Autopilot Companion App (Android, iOS, Windows) |
| **Bersyon** | 1.1.0 |
| **Mga wika** | 30 wika, tingnan ang [Wika](#sec-9) at ang [mga pagsasalin](../README.md) |
| **Orihinal sa Ingles** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Lahat ng wika** | [README.md](../README.md) |

**Kasaysayan ng dokumento**

| Bersyon | Petsa | May-akda | Pagbabago |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Pagsasalin ng gabay sa Ingles, bersyon 1.4.0. |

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
- Para sa mga paraan ng pag-sign in gamit ang browser at enterprise app: ang tenant ID at ang application (client) ID ng isang
  app registration (tingnan ang [ENTRA_SETUP.md](ENTRA_SETUP.md)). Hindi kailangan ng iba pang paraan ang alinman sa mga ito.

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
| Android, iOS at Windows mula sa iisang code base | Xamarin (hindi na sinusuportahan) | Power Apps | ✔ Flutter |
| App lock, 30 wika, offline na demo | – | – | ✔ |

<a id="sec-2"></a>

## 2. I-install

| Platform | Paano |
|---|---|
| **Windows 10/11 (x64)** | Patakbuhin ang `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, o i-unzip ang `AutopilotCompanion-1.1.0-Windows-x64.zip` at simulan ang `autopilot_companion.exe`. |
| **Android 7.0+** | Kopyahin ang `AutopilotCompanion-1.1.0-Android-debug.apk` sa telepono, buksan ito at payagan ang “Install unknown apps” para sa inyong file manager. Payagan ang camera kapag hiniling ng scanner. |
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

Sinusuportahan ang MFA at Conditional Access.

1. Ilagay ang **Directory (tenant) ID** at ang **Application (client) ID** ng inyong app registration.
2. I-tap ang **Mag-sign in gamit ang Microsoft**. Bubukas ang system browser; mag-sign in at aprubahan ang MFA.
3. Babalik ang browser sa app, na magbubukas ng workspace.

Natatandaan sa device na ito ang dalawang ID (hindi sila lihim). Inaalis ang mga ito ng **I-clear ang configuration**.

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
pahina ng pag-sign in. May ipinapakitang paalala ang ilang paraan, halimbawa na hindi inirerekomenda ng Microsoft ang mga password.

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

May tatlong tab ang workspace: **Workspace** (mga device), **Mga App** (paghahanap ng app, tingnan sa ibaba) at **Koneksyon**.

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
- Ipinagpapalit lamang ang data ng device sa Microsoft Graph sa tenant na ginamit ninyo sa pag-sign in.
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
| Hindi available ang app sa pag-sign in sa tenant na ito. | Hindi pinapayagan sa tenant ang Microsoft Intune PowerShell app. Magtanong sa inyong administrator o gamitin ang pag-sign in sa browser. |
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

Kung may natitirang problema, itala ang **Request ID** na ipinapakita kasama ng mga HTTP error at ibigay ito sa inyong administrator.
Inilalarawan ang setup ng app registration sa [ENTRA_SETUP.md](ENTRA_SETUP.md).
