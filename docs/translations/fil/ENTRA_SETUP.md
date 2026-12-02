<a id="top"></a>

# Microsoft Entra setup para sa Autopilot Companion

[Orihinal sa Ingles](../../ENTRA_SETUP.md)

**Kasaysayan ng dokumento**

| Bersyon | Petsa | May-akda | Pagbabago |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Unang bersyon: mga paraan ng pag-sign in, mga pahintulot, mga naka-save na kredensyal. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | App lock, pahintulot para sa paghahanap ng Intune app, tala sa pahintulot ng group tag. Isinalin sa 30 wika (`translations/`). |
| 1.1.1 | 2026-11-30 | Wolfgang Bäck                     | Pagsasalin ng gabay sa Ingles, bersyon 1.1.0. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Na-update para sa bersyon 1.2.0 ng gabay sa Ingles (pag-enroll ng mga bagong device, mga pahintulot ng grupo). |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | Na-update para sa bersyon 1.4.0 ng gabay sa Ingles (user name lang ang kailangan ng pag-sign in gamit ang browser; opsyonal ang sariling app registration). |

Maaaring kumonekta ang app sa isang tenant sa apat na paraan. Piliin ang paraan sa **Mga Setting → Paraan ng authentication**.
Gumagamit ang mga pag-sign in ng user (browser, code, password) ng built-in na public client at hindi nangangailangan ng
mga ID, user name lang. Laging gumagamit ang enterprise app ng sarili ninyong app registration; maaaring gumamit ng isa
ang pag-sign in gamit ang browser kung nais.

| Paraan | Grant | Kinakailangang ID | Mga pahintulot | Nangangailangan ng secret | MFA / Conditional Access |
|---|---|---|---|---|---|
| **Pag-sign in ng user (browser)** – inirerekomenda | Authorization code + PKCE | Wala (user name); opsyonal ang sariling app registration | Delegated | Hindi | Sinusuportahan |
| **Pag-sign in ng user gamit ang code (MFA)** | Device code | Wala (user name) | Delegated | Hindi | **Sinusuportahan** |
| **User name at password** | Resource owner password (ROPC) | Wala (user name) | Delegated | Hindi | Nagpapatuloy bilang pag-sign in gamit ang code kapag kailangan ang MFA |
| **Enterprise app (client secret)** | Client credentials | Tenant + app ID | Application | Oo | n/a (walang user) |

<a id="common-steps"></a>

## Mga karaniwang hakbang (sariling app registration)

Para lamang sa enterprise app, o para sa pag-sign in gamit ang browser kapag hinaharangan ng inyong organisasyon ang built-in na client.

1. Entra admin center → **App registrations** → **New registration** (single tenant).
2. Kopyahin ang **Directory (tenant) ID** at **Application (client) ID** sa pahina ng pag-sign in
   (pag-sign in gamit ang browser: **Sariling app registration (opsyonal)**).

<a id="browser"></a>

## Pag-sign in ng user (browser)

Inirerekomenda. Sinusuportahan ang MFA, passkey at Conditional Access. **Hindi kailangan ng tenant ID, app ID o app
registration**:

1. Ilagay ang inyong user name (`alex@contoso.com`). Kinukuha ang tenant mula sa domain nito; bubukas ang pahina ng
   Microsoft na nakalagay na ang pangalan.
2. Ilagay ang password at MFA sa pahina ng Microsoft (in-app browser sa Android/iOS, system browser sa Windows).
3. Nagsa-sign in ang app gamit ang public na Microsoft client na *Microsoft Graph Command Line Tools*
   (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) at ang nakarehistro nitong redirect URI na `http://localhost`: nakikinig ang
   app sa isang random na lokal na port at doon tinatanggap ang sagot.
4. Kailangan ng mga delegated na pahintulot sa ibaba ng **admin consent** nang isang beses (*Consent on behalf of your
   organization* sa unang pag-sign in ng isang administrator, o *Enterprise applications → Microsoft Graph Command Line
   Tools → Permissions*).

### Opsyonal: sariling app registration

Kailangan lamang kung hinaharangan ng inyong organisasyon ang built-in na client. Buksan ang **Sariling app registration
(opsyonal)** sa pahina ng pag-sign in at ilagay ang tenant at app ID; natatandaan ang mga ito sa device na ito.
I-configure ang registration:

- **Authentication → Add a platform → Mobile and desktop applications**. Idagdag ang mga redirect URI na ito:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Allow public client flows**: hindi kinakailangan.
- **API permissions → Microsoft Graph → Delegated**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (para lamang sa paghahanap sa **Mga App**), `Device.Read.All`. Magbigay ng admin consent.
- Kailangan ng naka-sign in na user ng Intune role na maaaring mamahala ng mga Windows Autopilot device. Ang parehong role at ang
  parehong pahintulot (`DeviceManagementServiceConfig.ReadWrite.All`) ay ginagamit upang basahin ang mga group tag na iniaalok ng
  pahina ng device sa drop-down na **Group Tag** nito (ang mga tag ng lahat ng Autopilot device ng tenant) at upang
  **mag-enroll ng mga bagong device** (pag-import ng hardware hash gamit ang Autopilot device import).
- Upang magdagdag ng mga bagong device sa mga grupo sa tab na **I-enroll** (maghanap ng mga grupo, magdagdag ng mga miyembro),
  kailangan din ng pag-sign in ng mga delegated na pahintulot na `Group.Read.All` at `GroupMember.ReadWrite.All`. Idagdag ang mga ito
  sa app registration, magbigay ng admin consent, at i-on ang **Mga Setting → Magdagdag ng mga bagong device sa mga grupo**.
  Naka-off ang switch bilang default dahil hinaharang ng kulang na consent ang pag-sign in sa browser. Dapat pahintulutan ang
  naka-sign in na user na baguhin ang membership ng mga grupo (halimbawa group owner o isang role gaya ng *Groups Administrator*).
  Hindi direktang makatanggap ng mga device ang mga grupong may dynamic membership at hindi sila iniaalok.

Nalalapat din sa built-in na client ang mga pahintulot at ang Intune role sa itaas.

<a id="device-code"></a>

## Pag-sign in ng user gamit ang code (MFA)

Gamitin ito kapag nangangailangan ng multi-factor authentication (MFA) ang account. Ito ang pinakamadaling paraan upang mag-sign in
na may MFA dahil **hindi nito kailangan ng tenant ID, app ID o app registration**.

1. Piliin ang **Mga Setting → Paraan ng authentication → Pag-sign in ng user gamit ang code (MFA)** at ilagay ang inyong user name
   (`alex@contoso.com`). Kinukuha ang tenant mula sa domain nito.
2. Magpapakita ang app ng maikling code at ng pahina ng Microsoft (`microsoft.com/devicelogin`). I-tap ang **Buksan ang pahina ng pag-sign
   in**, o buksan ang pahina sa ibang device (halimbawa sa inyong telepono).
3. Ilagay ang code, mag-sign in at aprubahan ang MFA. Magpapatuloy nang mag-isa ang app.

Mga tala:

- Nagsa-sign in ang app gamit ang public na *Microsoft Graph Command Line Tools* client
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`), tulad ng ginawa ng orihinal na Windows Autopilot Companion.
  Dapat payagan ng tenant ang app na ito (*Enterprise applications → Microsoft Graph Command Line Tools*).
  Kung hindi ito available, iuulat ng app ang *“Hindi available ang app sa pag-sign in sa tenant na ito”*;
  gamitin na lamang ang pag-sign in sa browser gamit ang sarili ninyong app registration.
- Maaaring harangin ng Conditional Access ang device code flow (kondisyong *Authentication flows*). Ipapakita ng app ang
  *“Hinarang ng patakaran ng Conditional Access ang pag-sign in”*; gamitin ang pag-sign in sa browser.
- Valid ang code sa loob ng 15 minuto. Isinasara ng Kanselahin ang dialog at humihinto sa paghihintay.
- Mga pahina lamang ng Microsoft na HTTPS ang ipinapakita o binubuksan. Walang password na inilalagay sa app.
- Sa **I-save ang mga kredensyal**, user name lamang ang iniimbak.

<a id="password"></a>

## User name at password

Para lamang sa mga test tenant o service account na exempted sa MFA. Hindi inirerekomenda ng Microsoft ang flow na ito.

**Kung nangangailangan ng MFA ang account, awtomatikong magpapatuloy ang app sa pag-sign in gamit ang code sa itaas**, kaya
makakapag-sign in pa rin ang mga MFA account.

**Walang app registration, tenant ID o app ID na kailangan.** Ginagawa ng app ang ginawa ng orihinal na Windows Autopilot
Companion:

- Kinukuha ang tenant mula sa domain ng user name (`alex@contoso.com` → `contoso.com`).
- Nagsa-sign in ang app gamit ang public na *Microsoft Graph Command Line Tools* client
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) at humihiling ng mga pahintulot na may consent para dito
  (`https://graph.microsoft.com/.default`). Upang gumamit ng ibang public client, mag-build gamit ang
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. Gumagana lamang ang pag-enroll ng mga bagong device sa mga grupo kung may consent
  para sa client na iyon ang mga pahintulot ng grupo sa itaas.
- Dapat payagan ng tenant ang app na iyon (consent ng user o admin para sa Microsoft Graph Command Line Tools enterprise app) at
  kailangan ng user ng Intune role na maaaring mamahala ng mga Windows Autopilot device.
- Hindi dapat mangailangan ang account ng MFA, passkey o patakaran ng Conditional Access na humaharang sa flow na ito.
  Kung hindi, ipapakita ng app ang *“Nangangailangan ng multi-factor authentication ang account na ito”* o
  *“Hinarang ng patakaran ng Conditional Access ang pag-sign in”*. Gamitin na lamang ang pag-sign in sa browser.
- Mga guest account: gamitin ang pag-sign in sa browser, o mag-sign in gamit ang user name ng target na tenant.

<a id="enterprise"></a>

## Enterprise app (client secret)

Kumikilos ang app bilang mismong app registration, nang walang naka-sign in na user.

- **Certificates & secrets → New client secret**. Ilagay sa app ang **value** ng secret (hindi ang secret ID).
  Magtakda ng maikling expiry at regular itong palitan.
- **API permissions → Microsoft Graph → Application**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (para lamang sa paghahanap sa **Mga App**),
  `Device.Read.All`, `User.Read.All`, at para sa pagdaragdag ng mga bagong device sa mga grupo ang `Group.Read.All` at
  `GroupMember.ReadWrite.All`. Magbigay ng admin consent.
- Gumamit ng nakalaang registration na may pinakamababang kinakailangang pahintulot. Nagbibigay ang secret ng access sa buong tenant sa
  sinumang may hawak nito.
- Hinihiling ng app ang scope na `https://graph.microsoft.com/.default`, kaya eksaktong mga ibinigay na application
  permission lamang ang nalalapat.

<a id="saving-credentials"></a>

## Pag-save ng mga kredensyal

Bilang default, walang lihim na iniimbak. Sa **Mga Setting → Mga kredensyal** maaari ninyong i-on ang
**I-save ang mga kredensyal sa device na ito**:

- Isinusulat ang user name, password at client secret sa store ng operating system pagkatapos ng matagumpay na
  pag-sign in: Keychain (iOS), encryption na batay sa Keystore (Android), Credential Manager (Windows).
- Hindi kailanman iniimbak ang mga ito sa preferences, log o backup (naka-disable ang Android backup).
- Binubura ang mga ito ng pag-off sa opsyon, ng **Burahin ang mga naka-save na kredensyal** at ng **I-clear ang configuration** sa pahina ng pag-sign in.
  Laging nananatili sa memorya ang mga token at itinatapon kapag natapos ang session ng app.
- Hindi kailanman nag-iimbak ng password ang pag-sign in sa browser; pinananatili ng Microsoft ang session na iyon.

<a id="app-lock"></a>

### Protektahan ang mga naka-save na kredensyal gamit ang app lock

Naka-encrypt ang mga naka-save na kredensyal, ngunit nababasa ang mga ito ng sinumang makakabukas ng app sa naka-unlock na device.
Para sa mga shared o mobile na device, i-on ang **Mga Setting → Proteksyon ng app → I-unlock gamit ang biometrics**:

- Bubukas lamang ang app pagkatapos ma-verify ng operating system ang user gamit ang fingerprint, mukha o PIN ng device
  (BiometricPrompt sa Android, Face ID / Touch ID sa iOS, Windows Hello sa Windows). Hindi kailanman tumatanggap ang app ng
  biometric data.
- Pagkatapos ng cold start, hindi pa nilo-load ang nilalaman ng app, at kasama nito ang mga naka-save na kredensyal, bago ang unlock.
- Muling magla-lock ang lock pagkatapos ng napiling oras sa background (agad, 1, 5 o 15 minuto). Hindi ito tina-trigger ng pag-sign in sa
  browser, ng prompt ng pahintulot sa camera at ng image picker.
- Kailangan ng matagumpay na pagsusuri upang i-on o i-off ang lock. Ang **Hindi ma-unlock? I-reset ang app** sa lock screen ay nagbubura ng
  mga naka-save na kredensyal, mga naka-save na ID at setting ng lock sa halip na lampasan ang lock.
- Isang karaniwang preference ng app ang setting ng lock: pinoprotektahan nito laban sa kaswal na access, hindi laban sa rooted o
  jailbroken na device. Gamitin ang pamamahala ng device (Intune compliance, patakaran sa PIN ng device) para doon.
- Tip para sa Intune/MDM: kinakailangan muna ang patakaran sa PIN ng device o biometric. Kung walang screen lock, tatanggihan ng app na
  i-on ang lock.

<a id="errors"></a>

## Mga mensahe ng error

| Mensahe | Karaniwang sanhi |
|---|---|
| Di-wastong user name o password | Maling kredensyal (AADSTS50126) |
| Nangangailangan ng multi-factor authentication | Ipinatutupad ang MFA (AADSTS50076/50079): gamitin ang pag-sign in sa browser |
| Hinarang ng Conditional Access ang pag-sign in | AADSTS53003 at mga kaugnay |
| Kulang ang administrator consent | AADSTS65001: magbigay ng admin consent |
| Di-wasto / nag-expire na ang client secret | AADSTS7000215 / 7000222: ilagay ang value ng secret o gumawa ng bago |
| Hindi nakita ang Application ID sa tenant na ito | AADSTS700016: suriin ang client ID at tenant |
| I-enable ang "Allow public client flows" | AADSTS7000218: hindi pinapayagan ng public client ng tenant ang user name at password |
| Hindi maidagdag ang device sa grupo | Dynamic ang grupo, o hindi ibinigay / hindi hiniling ang `GroupMember.ReadWrite.All` (switch sa mga setting), o maaaring hindi pinapayagan ang user na baguhin ang grupo |
