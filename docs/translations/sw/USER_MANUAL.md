<a id="top"></a>
# Autopilot Companion – Mwongozo wa Mtumiaji

| | |
|---|---|
| **Bidhaa** | Autopilot Companion App (Android, iOS, Windows) |
| **Toleo** | 1.1.0 |
| **Lugha** | Lugha 30, angalia [Lugha](#sec-9) na [tafsiri](../README.md) |
| **Toleo asili la Kiingereza** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Lugha zote** | [README.md](../README.md) |

**Historia ya hati**

| Toleo | Tarehe | Mwandishi | Badiliko |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Tafsiri ya mwongozo wa Kiingereza, toleo 1.4.0. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Imesasishwa kwa kichupo cha Sajili, toleo la Kiingereza la mwongozo 1.5.0. |
| 1.2.0 | 2026-12-01 | Wolfgang Bäck                     | Foleni ya usajili: changanua vifaa kadhaa, vianze pamoja, hali ya kila kifaa, kuruka kusubiri, kuondoa vifaa (sehemu ya 5.2, picha za skrini 33–38); kichupo kipya cha Za hivi karibuni chenye vifaa vilivyosajiliwa katika dakika 30 hadi saa 24 zilizopita au saa maalum (sehemu ya 5.3, picha za skrini 39–40); mtumiaji wa onyesho Peter Parker (peter@contoso.com) na group tag Bern_DE; toleo la Kiingereza la mwongozo 1.6.0. |
| 1.3.0 | 2026-12-01 | Wolfgang Bäck                     | Kichupo cha Za hivi karibuni: gusa kifaa ili kuona group tag yake, mtumiaji aliyekabidhiwa na vikundi (sehemu ya 5.3, picha ya skrini 41); toleo la Kiingereza la mwongozo 1.7.0. |
| 1.4.0 | 2026-12-01 | Wolfgang Bäck                     | Kichanganuzi cha misimbo QR inayozunguka: muhtasari wa sehemu, sehemu zinazokosekana, muda wa raundi moja, kuanza upya, kunasa kiotomatiki kwenye Windows (sehemu ya 5.2); toleo la Kiingereza la mwongozo 1.9.0. |
| 1.5.0 | 2026-12-02 | Wolfgang Bäck                     | Kuingia kwa kivinjari kunahitaji jina la mtumiaji pekee; usajili wako mwenyewe wa programu ni sehemu ya hiari (sehemu ya 3.1); toleo la Kiingereza la mwongozo 1.11.0. |

Picha za skrini zinaonyesha kiolesura cha Kiingereza kwenye simu isipokuwa pale inapotajwa vinginevyo. Zinatengenezwa
kutoka kwenye programu yenyewe (`tool/generate_manual_screenshots.ps1`), kwa hiyo zinalingana na toleo la sasa.

Picha za skrini zinaonyesha kiolesura cha Kiingereza; majina ya vitufe na sehemu katika maandishi yametolewa kwa Kiswahili, kama yalivyo kwenye programu.

---

<a id="sec-contents"></a>
## Yaliyomo

1. [Programu hufanya nini](#sec-1)
2. [Usakinishaji](#sec-2)
3. [Kuingia](#sec-3)
4. [Mipangilio](#sec-4)
5. [Eneo la kazi](#sec-5)
6. [Kuchanganua msimbo](#sec-6)
7. [Kusanidi kifaa](#sec-7)
8. [Hali ya onyesho](#sec-8)
9. [Lugha](#sec-9)
10. [Faragha na usalama](#sec-10)
11. [Utatuzi wa matatizo](#sec-11)

---

<a id="sec-1"></a>
## 1. Programu hufanya nini

Autopilot Companion huwasaidia wafanyakazi wa TEHAMA kuandaa vifaa vya Windows wakati wa **Windows Autopilot pre-provisioning
(White Glove)**. Unatambua kifaa kwa msimbo wake wa QR, msimbopau au nambari ya ufuatiliaji kisha, katika Microsoft
Intune / Autopilot:

- ubadilishe **jina lililopangwa la kifaa** (jina la kompyuta),
- ubadilishe **group tag**,
- **ugawe au uondoe mtumiaji wa Autopilot**,
- uangalie hali ya kifaa ya **Intune na Entra ID** ya kusoma tu.

Programu haianzishi kamwe usambazaji, reseal wala kuwasha upya, na msimbo uliochanganuliwa haubadilishi chochote wenyewe.
Kila mabadiliko yanahitaji uthibitisho wako.

**Unachohitaji**

- Akaunti ya kazi ya Microsoft katika tenant inayomiliki vifaa, yenye jukumu la Intune linaloruhusiwa kusimamia
  vifaa vya Windows Autopilot.
- Kwa njia ya kuingia ya programu ya biashara: kitambulisho cha tenant na kitambulisho cha programu (mteja) cha usajili
  wa programu (angalia [ENTRA_SETUP.md](ENTRA_SETUP.md)). Kuingia kwa mtumiaji (kivinjari, msimbo, nenosiri) hakuhitaji
  vyote viwili.

**Ulinganisho na programu mbili ambazo hii imejengwa juu yake**

Programu hii ni mrithi wa programu ya mfano ya Xamarin iliyohifadhiwa kwenye kumbukumbu
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) kutoka Microsoft na inachukua
kazi za
[Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
ya Mike’s MDM Blog. “–” inamaanisha kazi hiyo haijaelezwa katika chanzo hicho.

| Kazi | Programu ya mfano ya Microsoft | Power Apps companion | Programu hii |
|---|:---:|:---:|:---:|
| Kuingia kwenye tenant yako mwenyewe | ✔ | ✔ | ✔ (njia 4, MFA) |
| Kufanya kazi katika tenant nyingine (mgeni / mshirika) | ✔ (kitambulisho cha tenant) | – | ✔ |
| Kutafuta vifaa kwa nambari ya ufuatiliaji | ✔ | ✔ | ✔ |
| Kuchanganua msimbo wa QR wa pre-provisioning | ✔ | ✔ | ✔ |
| Kuchanganua msimbopau wa nambari ya ufuatiliaji | – | ✔ | ✔ (pia lebo za majina ya vifaa) |
| Kubadilisha group tag | ✔ | ✔ | ✔ |
| Kuchagua group tag kutoka kwenye orodha | – | ✔ | ✔ (orodha kunjuzi ya tag zinazotumika katika Intune, tag mpya kwa uthibitisho, [7.1](#sec-7-1)) |
| Kubadilisha jina lililopangwa la kifaa | ✔ | – | ✔ |
| Kugawa, kubadilisha au kuondoa mtumiaji | ✔ | ✔ | ✔ |
| Kuonyesha maelezo ya kifaa cha Intune / Entra | – | ✔ | ✔ |
| Kutafuta programu ya Intune kwa kitambulisho (utatuzi wa ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), pia kwa jina |
| Kusajili kifaa kipya (hash ya maunzi) pamoja na group tag, mtumiaji na vikundi | hati ya `Get-WindowsAutopilotInfo -Online` pekee | – | ✔ ([5.2](#sec-5-2)), kwa misimbo ya QR, husubiri hadi ikamilike |
| Android, iOS na Windows kutoka msimbo-chanzo mmoja | Xamarin (haitumiki tena) | Power Apps | ✔ Flutter |
| Kufuli ya programu, lugha 30, onyesho la nje ya mtandao | – | – | ✔ |

<a id="sec-2"></a>
## 2. Usakinishaji

| Jukwaa | Jinsi |
|---|---|
| **Windows 10/11 (x64)** | Endesha `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, au toa faili kutoka `AutopilotCompanion-1.1.0-Windows-x64.zip` na uanzishe `autopilot_companion.exe`. |
| **Android 7.0+** | Nakili `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` kwenye simu, ifungue na uruhusu “Install unknown apps” kwa kidhibiti chako cha faili. Ruhusu kamera kichanganuzi kitakapoomba. |
| **iOS** | Hujengwa kwa Xcode kwenye Mac na husambazwa kupitia TestFlight au App Store. |

Faili ziko kwenye folda ya `dist` pamoja na `SHA256SUMS.txt` ili kuthibitisha vipakuliwa.

<a id="sec-3"></a>
## 3. Kuingia

Ukurasa wa kuingia unaomba maelezo ya njia iliyochaguliwa. **Gundua onyesho la nje ya mtandao** hufanya kazi bila akaunti ya
Microsoft ([hali ya onyesho](#sec-8)). Vitufe viwili vilivyo juu kulia hubadilisha
[lugha](#sec-9) na kufungua [mipangilio](#sec-4).

| 1. Kivinjari (kinapendekezwa) | 2. Msimbo (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Jina la mtumiaji na nenosiri** | **4. Programu ya biashara** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

Mstari **Uthibitishaji: …** unaonyesha njia ya sasa. **Badilisha** hufungua mipangilio.

Kadi huanza na kichwa **Programu ya Companion ya Microsoft Intune Autopilot**. Mwishoni mwake, **Msingi wake** huunganisha kwenye
programu ya mfano ya Microsoft na kwenye Power Apps companion ambazo programu hii imejengwa juu yake (hufunguka kwenye kivinjari). Hii ni
programu huru ya Carecon na haihusiani na Microsoft.

<a id="sec-3-1"></a>
### 3.1 Kuingia kwa mtumiaji (kivinjari) – kunapendekezwa

Inasaidia MFA na Conditional Access. **Hakuna kitambulisho cha tenant wala kitambulisho cha programu kinachohitajika.**

1. Weka **Jina la mtumiaji (UPN)** lako, kwa mfano `alex@contoso.com`. Tenant huchukuliwa kutoka kwa kikoa chake.
2. Gusa **Ingia kwa Microsoft**. Ukurasa wa Microsoft hufunguka kwenye kivinjari jina lako likiwa limejazwa; weka
   nenosiri lako na uidhinishe MFA.
3. Kivinjari kinarudi kwenye programu, ambayo hufungua eneo la kazi.

Kuingia kwa mara ya kwanza katika tenant kunahitaji idhini ya msimamizi mara moja, angalia
[Usanidi wa Entra](ENTRA_SETUP.md). Ikiwa tu shirika lako linazuia mteja wa Microsoft uliojengewa ndani: fungua
**Usajili wako mwenyewe wa programu (si lazima)** na uweke **Kitambulisho cha saraka (tenant)** na **Kitambulisho cha
programu (mteja)** cha usajili wa programu yako. Vitambulisho hivi hukumbukwa kwenye kifaa hiki (si siri); **Futa
usanidi** huviondoa.

<a id="sec-3-2"></a>
### 3.2 Kuingia kwa mtumiaji kwa msimbo (MFA)

Njia rahisi zaidi kwa akaunti zenye MFA. **Hakuna kitambulisho cha tenant wala cha programu kinachohitajika.**

1. Weka **Jina la mtumiaji (UPN)** lako, kwa mfano `alex@contoso.com`, kisha gusa **Ingia kwa msimbo**.
2. Kisanduku cha mazungumzo kinaonyesha msimbo mfupi na ukurasa wa Microsoft.
3. Gusa **Fungua ukurasa wa kuingia**, au fungua ukurasa kwenye kifaa kingine, kwa mfano simu yako. Weka msimbo, ingia na
   uidhinishe MFA. **Nakili msimbo** huweka msimbo kwenye ubao wa kunakili.
4. Programu huingia yenyewe mara tu unapomaliza. **Ghairi** huacha kusubiri. Msimbo ni halali kwa dakika 15.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>
### 3.3 Jina la mtumiaji na nenosiri

Kwa tenant za majaribio na akaunti zisizo na MFA. **Hakuna kitambulisho cha tenant wala cha programu kinachohitajika.**

1. Weka **Jina la mtumiaji (UPN)** (`name@company.com`) na **Nenosiri**. Ikoni ya jicho huonyesha au huficha nenosiri.
2. Gusa **Ingia kwa Microsoft**.

**Ikiwa akaunti inahitaji MFA, programu huendelea kiotomatiki kwa kuingia kwa msimbo** na kueleza sababu:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft haishauri kutumia nenosiri kwenye programu. Conditional Access inaweza kuzuia njia hii; tumia kuingia kwa kivinjari basi.

<a id="sec-3-4"></a>
### 3.4 Programu ya biashara (siri ya mteja)

Programu hufanya kazi kama usajili wa programu wenyewe, bila mtumiaji aliyeingia.

1. Weka **kitambulisho cha tenant**, **kitambulisho cha programu (mteja)** na **thamani ya siri ya mteja** (si kitambulisho cha siri).
2. Gusa **Unganisha na programu ya biashara**.

Tumia usajili maalum wenye ruhusa chache kabisa na ubadilishe siri mara kwa mara.

<a id="sec-3-5"></a>
### 3.5 Makosa ya uingizaji

Sehemu zinazokosekana au zisizo sahihi huwekewa alama kabla ya kitu chochote kutumwa kwa Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Kwenye kompyuta ya mezani au kishikwambi ukurasa unaonyesha paneli ya ziada kando ya fomu:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>
## 4. Mipangilio

Fungua mipangilio kwa ikoni ya gia kwenye ukurasa wa kuingia (au **Badilisha** katika mstari wa *Uthibitishaji*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Njia ya uthibitishaji** – chagua mojawapo ya njia nne. Chaguo huhifadhiwa mara moja na hutumiwa na ukurasa wa
kuingia. Baadhi ya njia huonyesha kidokezo, kwa mfano kwamba Microsoft haishauri nenosiri. Kwa kuingia kwa kivinjari swichi **Ongeza vifaa vipya kwenye vikundi** pia huomba ruhusa
`Group.Read.All` na `GroupMember.ReadWrite.All` (inahitaji idhini ya msimamizi; imezimwa kwa chaguo-msingi ili kuingia kwa sasa kuendelee kufanya kazi).

**Kitambulisho cha kuingia**

- **Hifadhi kitambulisho cha kuingia kwenye kifaa hiki** imezimwa **kwa chaguo-msingi**. Ikiwa imewashwa na kuingia kumefanikiwa, programu
  huhifadhi jina lako la mtumiaji, nenosiri au siri ya mteja kwa usimbaji fiche kwenye hifadhi ya funguo ya mfumo (Keychain kwenye iOS,
  Keystore kwenye Android, Credential Manager kwenye Windows). Hujazwa tena wakati wa kuanza kunakofuata.
- Kwa kuingia kwa msimbo ni jina la mtumiaji pekee huhifadhiwa. Kuingia kwa kivinjari hakuhifadhi kamwe nenosiri.
- **Futa kitambulisho kilichohifadhiwa** huondoa kila kitu. Kuzima chaguo hilo pia huvifuta.

**Lugha** – chagua lugha ya programu (angalia [Lugha](#sec-9)).

<a id="sec-4-1"></a>
### 4.1 Ulinzi wa programu (kufungua kwa kibayometriki)

Unaweza kuhitaji alama ya kidole, uchanganuzi wa uso au PIN ya kifaa kila programu inapofunguliwa. Kitambulisho cha kuingia
kilichohifadhiwa hivyo hubaki kimefungiwa nyuma ya utambulisho wa kifaa chako, hata kama mtu mwingine ameshika simu au PC iliyofunguliwa.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Fungua **Mipangilio → Ulinzi wa programu** na uwashe **Fungua kwa kibayometriki**. Mfumo hukuomba uthibitishe
   utambulisho wako mara moja. Kuzima kufuli **kunahitaji** uthibitisho huo huo.
2. Chagua **Funga programu**: *Mara moja unapoondoka kwenye programu*, *Baada ya dakika 1* (chaguo-msingi), *Baada ya dakika 5* au
   *Baada ya dakika 15*. Programu hujifunga tena unaporudi baada ya muda huu.
3. Kufuli ikiwa imewashwa, programu huanza na **skrini ya kufuli**. Kidokezo cha mfumo hutokea chenyewe; gusa **Fungua**
   ili kukionyesha tena. Hakuna chochote cha programu, ikijumuisha kitambulisho cha kuingia kilichohifadhiwa, kinachopakiwa kabla hujafungua.
4. Kwenye Android na iOS maudhui ya programu hufichwa programu ikiwa chinichini au kwenye kibadilisha programu.
   Kwenye Windows programu hujifunga inapopunguzwa kwa muda mrefu kuliko muda uliochaguliwa.

Vidokezo:

- Kufuli hufanya kazi na **Face ID / Touch ID** (iOS), **alama ya kidole / uso / PIN / mchoro** (Android) na
  **Windows Hello** (Windows). PIN au nenosiri la kifaa hukubaliwa kila wakati kama mbadala, kwa hiyo kihisi kinachoshindwa hakikufungii
  nje. Ikiwa kifaa hakina kufuli ya skrini au kibayometriki iliyosanidiwa, kitufe cha kuwasha huonyesha ujumbe badala yake.
- Programu haioni wala kuhifadhi data ya kibayometriki. Mfumo wa uendeshaji hufanya ukaguzi.
- Kuingia, kidokezo cha ruhusa ya kamera na kichagua picha havianzishi kufuli.
- Ikiwa huwezi tena kufungua programu (kwa mfano kufuli ya skrini ya kifaa iliondolewa), gusa
  **Huwezi kufungua? Weka upya programu** kwenye skrini ya kufuli. Baada ya uthibitisho hii **hufuta** kitambulisho cha kuingia kilichohifadhiwa,
  vitambulisho vya tenant na programu vilivyohifadhiwa na mpangilio wa kufuli. Haivifungui kamwe. Lugha na njia ya kuingia hubaki.
- Kufuli hulinda dhidi ya ufikiaji wa kawaida. Haililindi dhidi ya kifaa kilichofanyiwa rooting au jailbreak.
- Kidokezo: unapowasha **Hifadhi kitambulisho cha kuingia**, ukurasa wa mipangilio unakukumbusha kuwasha pia kufuli ya programu.

<a id="sec-5"></a>
## 5. Eneo la kazi

Baada ya kuingia, eneo la kazi linaonyesha vifaa vya Autopilot vya tenant yako.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Kichwa**: menyu ya lugha, ilani ya faragha na **Maliza kipindi cha programu** (ikoni ya mshale). Kumaliza kipindi
  hufuta tokeni kutoka kwenye kumbukumbu. **Hakikutoi** kwenye Windows wala kwenye akaunti yako ya Microsoft kwenye kivinjari.
- **Changanua msimbo wa kifaa** huanzisha [kichanganuzi](#sec-6).
- **Vifaa vya Autopilot**: gusa kifaa ili [ukisanidi](#sec-7). **Pakia upya vifaa** (mshale wa duara)
  au vuta orodha chini ili kuisasisha. **Pakia vifaa zaidi** hupakia ukurasa unaofuata.
- **Tafuta nambari ya ufuatiliaji**: andika sehemu ya nambari ya ufuatiliaji na ubonyeze mshale au Enter.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

Eneo la kazi lina vichupo vitano: **Eneo la kazi** (vifaa), **Sajili** (vifaa vipya, angalia [5.2](#sec-5-2)),
**Za hivi karibuni** (vifaa vilivyosajiliwa hivi karibuni, angalia [5.3](#sec-5-3)), **Programu** (utafutaji wa programu, angalia hapa chini) na **Muunganisho**.

<a id="sec-5-1"></a>
### 5.1 Programu: tafuta programu ya Intune

Kichupo cha **Programu** hujibu swali “ni programu gani iliyo nyuma ya kitambulisho hiki?”. Kumbukumbu ya Intune Management Extension na
utatuzi wa Enrollment Status Page (ESP) hutaja programu kwa kitambulisho chake pekee, kwa mfano programu inaposhindwa kusakinishwa
wakati wa Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Andika au bandika **kitambulisho cha programu** (GUID) au sehemu ya **jina la programu** au mchapishaji. Ikoni ya ubao wa kunakili hubandika maandishi
   na kutafuta mara moja. Ukibandika mstari mzima wa kumbukumbu, GUID ya kwanza ndani yake hutumika.
2. Gusa mshale au bonyeza Enter. Kitambulisho huonyesha programu hiyo moja. Jina huonyesha hadi programu 50 zinazolingana, zilizopangwa kwa jina.
3. Kila matokeo huonyesha jina, mchapishaji, aina (kwa mfano `win32LobApp`), kama imegawiwa, hali yake,
   kitambulisho cha programu (chagua maandishi au gusa **Nakili kitambulisho cha programu**), tarehe na mwanzo wa maelezo.

Utafutaji ni wa kusoma tu. Unahitaji ruhusa ya Intune ya kusoma programu
(`DeviceManagementApps.Read.All`, angalia [ENTRA_SETUP.md](ENTRA_SETUP.md)). Hali ya onyesho ina programu tatu za kubuni,
kwa mfano kitambulisho `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

Kichupo cha **Muunganisho** kinaonyesha tenant, akaunti na kile ambacho programu inaweza na isichoweza kufanya:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Kwenye skrini pana vichupo huhamia kwenye reli ya pembeni:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>

### 5.2 Sajili vifaa vipya

Kichupo cha **Sajili** husajili kifaa kipya kabisa katika Windows Autopilot, kama `Get-WindowsAutopilotInfo -Online`, lakini
bila kuingia kwenye kifaa kipya: kifaa kinaonyesha hash yake ya maunzi kama misimbo ya QR, na programu huisoma kwa
kamera, huleta kifaa kwenye Intune na husubiri hadi kila kitu kikamilike.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

Kichupo kina maelekezo ya hatua kwa hatua, pamoja na amri zinazoweza kunakiliwa:

1. **Fungua dirisha la amri kwenye kifaa kipya.** Wakati wa usanidi wa Windows (OOBE) bonyeza Shift+F10, kisha andika
   `powershell`. Kwenye kifaa kinachoendeshwa fungua Windows PowerShell kama msimamizi.
2. **Sakinisha hati.** Endesha `Set-ExecutionPolicy Bypass -Scope Process -Force` na
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Tengeneza hash ya maunzi.** Endesha
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   Hati husoma hash na kuionyesha kama mfululizo wa misimbo ya QR katika dirisha. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` na `-AddToGroup` ni za hiari na huwekwa kwenye misimbo ya QR; unaweza pia kuzichagua
   kwenye programu. Kigezo cha `-QRCode` ni kipya katika hati ya community
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Hadi itakapochapishwa kwenye PowerShell Gallery, pakua
   hati `Community Version/get-windowsautopilotinfocommunity.ps1` kutoka tawi `feature/qrcode-for-companion-app`
   la `wbaeck/WindowsAutopilotInfo` na uiendeshe kutoka kwenye faili.
4. **Changanua hash ya maunzi.** Gusa **Changanua hash ya maunzi** na elekeza kamera kwenye misimbo. Hash ya maunzi
   haitoshei kwenye msimbo mmoja wa QR, kwa hiyo dirisha linaonyesha sehemu moja baada ya nyingine. Mpangilio haujalishi
   na misimbo inayorudiwa hupuuzwa; upau wa maendeleo unaonyesha sehemu ngapi zipo.
5. **Gawa group tag, mtumiaji mkuu na vikundi** (angalia hapa chini) kisha gusa **Ongeza kwenye foleni**. Rudia hatua 3 hadi 5 kwa kila
   kifaa kingine: **foleni** hukusanya vifaa vyote vilivyochanganuliwa.
6. **Anza foleni na usubiri hadi ikamilike.** Vifaa vyote vya foleni huletwa na kusajiliwa kwa wakati mmoja.
   Foleni inaonyesha hali ya kila kifaa (angalia hapa chini). Unaweza kuruka kusubiri au kuondoka kwenye ukurasa.
7. **Anzisha upya na uendelee na Autopilot.** Foleni inaposema **Tayari** kwa kifaa, anzisha upya kifaa hicho
   (`Restart-Computer` / `shutdown /r /t 0`) na uendelee na usambazaji wa Autopilot.


<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Hash ya vifaa ina takriban herufi 4,000 au zaidi, kwa hiyo hati huonyesha hadi misimbo QR kumi na moja moja baada ya nyingine, kila mmoja kwa sekunde 1 kwa chaguo-msingi (`-QRDelay`), kwa mzunguko. Shikilia kamera kwenye skrini hadi sehemu zote zikusanywe. Kichanganuzi huonyesha muhtasari wenye nambari wa sehemu (sehemu zilizokusanywa hubadilika kuwa kijani), huorodhesha nambari ambazo bado hazipo na husema raundi moja inachukua muda gani (kwa mfano misimbo 11 huchukua takriban sekunde 11 kwa kasi chaguo-msingi). Unaweza kuanza kwenye msimbo wowote, mpangilio haujalishi. Kwenye Windows kamera hupiga picha yenyewe takriban kila sekunde; kwenye simu mtetemo mfupi huthibitisha kila sehemu mpya. **Anza upya** hufuta sehemu zilizokusanywa (hii hutokea pia kiotomatiki unapochanganua misimbo ya kifaa kingine).

Kichanganuzi kina ingizo zilezile kama katika [Kuchanganua msimbo](#sec-6): kamera ya moja kwa moja kwenye Android na iOS,
kunasa picha kwenye Windows, **Leta picha**, na maandishi ya kibodi au yaliyobandikwa. Zaidi ya hayo **Leta faili ya CSV** husoma faili
ambayo `Get-WindowsAutopilotInfo -OutputFile` huandika (yenye kichwa au bila, pia safu wima za **Group Tag** na
**Assigned User**), na unaweza kubandika maandishi ya CSV.

**Mipangilio ya kifaa kipya**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Group Tag**: orodha kunjuzi ya tag zinazotumika katika Intune, hasa kama katika [7.1](#sec-7-1). Group tag iliyokuja
  na misimbo ya QR na ambayo ni mpya kwa tenant **haichaguliwi** kiotomatiki: gusa **Kagua group tag mpya** na
  ithibitishe.
- **Mtumiaji mkuu**: **Chagua mtumiaji** hutafuta tenant. Mtumiaji kutoka kwenye misimbo ya QR hutafutwa kwa UPN yake.
- **Vikundi**: **Ongeza kikundi** hutafuta vikundi vya usalama kwa jina. Kifaa huongezwa kwao kikishasajiliwa.
  Vikundi vyenye uanachama unaobadilika na vikundi vya Microsoft 365 havitolewi kwa sababu haviwezi kupokea vifaa moja kwa moja.
- Jina lililopangwa la kifaa kutoka `-AssignedComputerName` linaonyeshwa na kuwekwa baada ya usajili.
- Majina kutoka kwenye misimbo ya QR ambayo hayapo kwenye tenant yanaorodheshwa, na unaweza kuchagua tena.

Gusa **Ongeza kwenye foleni**. Bado hakuna kinachotumwa kwa Microsoft: kifaa kinasubiri tu kwenye foleni. Ujumbe unathibitisha kwamba
kifaa kimeongezwa, na kichupo cha **Sajili** kinaonyesha foleni pamoja na idadi ya vifaa kwa kila hali. Nambari ya ufuatiliaji inaweza kuwa
kwenye foleni mara moja tu.

**Foleni ya usajili**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Changanua vifaa vingi upendavyo na uviongeze kwenye foleni. **Fungua foleni** inaonyesha vifaa vyote; **Anza vyote (n)** huanza
vifaa vinavyosubiri.

- **Anza**: kisanduku cha mazungumzo kinaomba uthibitisho (picha ya skrini 35). Hapo tu ndipo hash za maunzi huletwa kwenye Windows
  Autopilot ya tenant. Vifaa huchakatwa **kwa wakati mmoja**, visivyozidi kumi kwa pamoja; vingine husubiri
  nafasi iliyo wazi.
- **Hali ya kila kifaa**: kila kifaa kinaonyesha hali yake – *Kwenye foleni*, *Inaendelea* pamoja na hatua ya sasa
  (“Hatua 2 kati ya 7: Leta hash ya maunzi” na upau wa maendeleo), *Tayari*, *Kimesajiliwa*, *Kinahitaji umakini*, *Imeshindwa* au
  *Imesimamishwa*. Gusa kifaa ili kuona group tag yake, mtumiaji, vikundi na hatua zote saba pamoja na hali na matatizo yake.
  Muhtasari wa juu unahesabu vifaa kwa kila hali.
- **Kuruka kusubiri**: **Subiri wasifu wa usambazaji** (swichi) huamua kama kifaa kinasubiri hadi wasifu wa usambazaji
  ugawiwe. Ikizimwa, kifaa huwa **Kimesajiliwa** mara tu kinapoletwa na chaguo zako zimetumika. **Usisubiri tena** (kwa kila kifaa) na
  **Usisubiri tena (vifaa vyote)** humaliza kusubiri kitu cha Entra au wasifu wa vifaa vinavyosubiri sasa hivi. Unaweza pia kuondoka
  kwenye ukurasa wa foleni na kuendelea na kazi: usajili unaendelea chinichini programu ikiwa wazi.
- **Kuondoa**: ikoni ya pipa huondoa kifaa kimoja, **Ondoa vyote** hufuta foleni. Zote mbili huomba uthibitisho
  (picha ya skrini 38). Usajili unaoendelea husimamishwa baada ya ombi lake la sasa; kifaa ambacho tayari kimeletwa kinabaki
  kimesajiliwa katika Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

Hatua za kifaa ni: kagua kama nambari ya ufuatiliaji haijasajiliwa bado, leta hash ya maunzi, subiri
usajili wa Autopilot, weka group tag na jina la kifaa, gawa mtumiaji, ongeza kifaa kwenye vikundi na subiri wasifu wa
usambazaji. Hatua tatu za kwanza lazima zifanikiwe; kifaa kikishindwa hapo, huwekwa alama **Imeshindwa** na vifaa vingine
vinaendelea. Hatua ya baadaye ikishindwa (kwa mfano kikundi), tatizo huonyeshwa kwenye hatua hiyo na kifaa humalizika kama
**Kinahitaji umakini**.

Vifaa vyote vikishakamilika na kila kimoja ni **Tayari** au **Kimesajiliwa**, foleni inasema **Vifaa vyote viko tayari**: anzisha upya
vifaa vipya na uendelee na Autopilot. Vinginevyo inasema **Usajili umeisha na matatizo**; fungua vifaa
vinavyohitaji umakini, tumia **Fungua ukurasa wa kifaa** kusahihisha yaliyobaki na **Subiri wasifu tena** kusubiri
tena (wasifu unaweza kuchukua muda mrefu zaidi kwa vikundi vinavyobadilika). Uletaji na ugawaji ni michakato
polepole huko Microsoft; muda wa dakika kadhaa ni wa kawaida. Foleni inahifadhiwa kwenye kumbukumbu tu: inakuwa tupu tena baada ya kumaliza
kipindi cha programu, na hash za maunzi haziandikwi kamwe kwenye diski.

Ruhusa: kuleta kunahitaji `DeviceManagementServiceConfig.ReadWrite.All`. Ili kutafuta vikundi na kuongeza vifaa kwenye vikundi,
kuingia kwa kivinjari kunahitaji pia `Group.Read.All` na `GroupMember.ReadWrite.All`; huombwa tu unapowasha
**Mipangilio → Ongeza vifaa vipya kwenye vikundi**, kwa sababu zinahitaji idhini ya msimamizi (angalia [ENTRA_SETUP.md](ENTRA_SETUP.md)).
Hali ya onyesho ina kitufe cha **Tumia hash ya maunzi ya mfano (demo)** kinachoongeza kifaa cha kubuni (mtumiaji Peter Parker,
peter@contoso.com, group tag Bern_DE) kwenye foleni; kibonye mara kadhaa ili kuweka vifaa kadhaa kwenye foleni.

<a id="sec-5-3"></a>

### 5.3 Vifaa vilivyosajiliwa hivi karibuni

Kichupo cha **Za hivi karibuni** huorodhesha vifaa vilivyosajiliwa katika Intune ndani ya kipindi, vipya zaidi vikiwa juu. Husaidia kuthibitisha kwamba
vifaa vya kundi vimefika kweli, kwa mfano baada ya kuvianzisha upya kwa Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Chagua **dak 30**, **saa 1**, **saa 4**, **saa 12** au **saa 24**, au **Maalum**, andika nambari kamili ya saa (1 hadi 720) kisha
  gusa **Onyesha**. **Onyesha upya** (mshale wa duara) hupakia orodha tena.
- Kila kifaa kinaonyesha jina, nambari ya ufuatiliaji, mtumiaji, mtengenezaji, modeli, toleo la mfumo wa uendeshaji,
  muda wa usajili (kwa mfano “dak 5 zilizopita”) na hali ya utiifu.
- Gusa kifaa ili kufungua **Maelezo ya kifaa** (picha ya skrini 41): nambari ya ufuatiliaji, maunzi, mfumo wa uendeshaji na muda wa usajili kutoka Intune, na kutoka Autopilot **Group Tag** na mtumiaji aliyekabidhiwa (mtumiaji mkuu wa Intune ikiwa Autopilot haina), pamoja na **Vikundi** ambavyo kifaa ni mwanachama wake. Kifaa ambacho hakijasajiliwa katika Autopilot kinaonyesha hilo. Kusoma vikundi kunahitaji ruhusa ya Graph `Group.Read.All` (angalia **Mipangilio → Ongeza vifaa vipya kwenye vikundi**); bila hiyo ukurasa unaonyesha kidokezo na maelezo mengine yote.

<a id="sec-6"></a>
## 6. Kuchanganua msimbo

Kichanganuzi husoma misimbo ya QR (kwa mfano msimbo wa pre-provisioning wa Autopilot), misimbopau (nambari ya ufuatiliaji) na
lebo za majina ya vifaa.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Chanzo | Jinsi |
|---|---|
| **Kamera** | Gusa **Washa kamera** na uruhusu kamera. Kwenye Android na iOS msimbo hugunduliwa kiotomatiki. Kwenye Windows gusa **Nasa na usimbue**. **Zima kamera** huizima. |
| **Picha** | **Leta picha** husoma PNG au JPEG (hadi MB 20). |
| **Kichanganuzi cha maunzi / kibodi** | Vichanganuzi vya USB na Bluetooth huandika kwenye **Maudhui ya msimbo** na kwa kawaida humaliza kwa Enter. Unaweza pia kuandika maandishi na kugusa **Tumia maandishi**. |

Picha husimbuliwa kwenye kifaa na hazipakiwi kamwe. Kamera huanza tu baada ya kugusa kitufe.

**Baada ya kuchanganua kutoka eneo la kazi**, programu inaonyesha ilichopata na kuuliza kabla ya kutafuta:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Gusa **Tafuta kifaa**. Msimbo wenye kitambulisho cha Autopilot hufungua kifaa hicho. Nambari ya ufuatiliaji hufungua kifaa chenye
nambari hiyo hasa ya ufuatiliaji. Msimbo wa tenant nyingine hukataliwa. Anwani za wavuti ndani ya misimbo hazifunguliwi kamwe.

<a id="sec-7"></a>
## 7. Kusanidi kifaa

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Jina lililopangwa la kifaa cha Windows** – jina linalopewa kifaa wakati wa usambazaji. Tupu humaanisha wasifu wa usambazaji
   hukipa kifaa jina. Herufi, tarakimu au vistari 1–15, si tarakimu pekee. Ikoni ya QR kwenye sehemu hiyo husoma
   jina kutoka kwenye lebo.
2. **Group Tag** – orodha kunjuzi. Angalia [Group tag](#sec-7-1) hapa chini.
3. Gusa **Kagua na uhifadhi mabadiliko**. Muhtasari unaonyesha thamani za zamani na mpya. Thibitisha kwa **Thibitisha mabadiliko**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft hutekeleza mabadiliko ya Autopilot kwa kuchelewa. Sehemu hubaki zimefungwa; gusa **Pakia upya hali ya wingu** baada ya
   kusubiri kidogo na ukague thamani. Ikiwa mtu mwingine alibadilisha kifaa katika kipindi hicho, programu husimama na kukuomba upakie upya.

<a id="sec-7-1"></a>
### 7.1 Group tag

Group tag haiandikwi kwa mkono. Sehemu ya **Group Tag** ni orodha kunjuzi yenye group tag ambazo vifaa vya Autopilot
vya tenant yako tayari vinatumia katika Intune (hupakiwa ukurasa unapofunguka, zimepangwa kwa jina). Orodha pia inaonyesha tag
ya kifaa chenyewe.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Chagua tag** kutoka kwenye orodha. Ni tag zinazotumika tayari pekee zinazoweza kuchaguliwa.
- **Futa tag** kwa kipengee cha kwanza, **Hakuna group tag**.
- **Ongeza tag mpya** kwa **Ongeza group tag mpya**. Weka jina (hadi herufi 128, bila vibambo vya udhibiti)
  na uguse **Endelea**. Kisha programu huuliza **Kuunda group tag mpya?** na kutaja tag hiyo. Ni baada tu ya kuthibitisha kwa
  **Unda tag** ndipo inachaguliwa. Huonekana kama *jina (mpya)* hadi ihifadhiwe. Ikiwa jina tayari lipo (hata kwa
  herufi kubwa au ndogo tofauti), tag iliyopo huchaguliwa na hakuna swali linaloulizwa.
- Bado hakuna kinachoandikwa. Mabadiliko, ikijumuisha tag mpya, hutekelezwa tu kwa **Kagua na uhifadhi mabadiliko** na uthibitisho wake.
- Orodha inapopakiwa, sehemu imezimwa. Ikiwa haiwezi kupakiwa, hitilafu huonyeshwa pamoja na **Pakia upya group tag**;
  bado unaweza kufuta tag au kuongeza mpya kwa uthibitisho.

Kagua tahajia ya tag mpya kwa makini: vikundi vya vifaa vinavyobadilika na ugawaji wa Autopilot hutegemea tag hiyo.
Ni nani anayeweza kubadilisha vifaa gani huamuliwa na majukumu ya Intune na scope tag za akaunti yako, si na orodha hii.

**Mtumiaji wa Autopilot** – **Chagua mtumiaji** hutafuta tenant kwa jina au mwanzo wa UPN (matokeo 25 kwa upeo). **Ondoa ugawaji**
huondoa mtumiaji. Vyote viwili huomba uthibitisho.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Utambulisho na hali ya sasa ya usimamizi** inaonyesha kitambulisho cha Autopilot, nambari ya ufuatiliaji (kusoma tu) na, inapopatikana,
rekodi za Intune na Entra ID. Zinaweza kukosekana wakati wa pre-provisioning, jambo ambalo ni la kawaida.

Mabadiliko hapa hayabadilishi jina la kifaa cha Windows kilicho tayari chini ya usimamizi na hayabadilishi mtumiaji mkuu wa Intune.

<a id="sec-8"></a>
## 8. Hali ya onyesho

**Gundua onyesho la nje ya mtandao** hufungua eneo la kazi lenye vifaa viwili vya kubuni. Hakuna kinachotumwa kwa Microsoft na
mabadiliko hubaki kwenye kumbukumbu hadi utakapoondoka kwenye onyesho. Litumie kujaribu programu, kwa mafunzo au kwa ukaguzi wa duka la programu.
Skrini za onyesho zina bango la **ONYESHO**.

<a id="sec-9"></a>
## 9. Lugha

Programu hufuata lugha ya kifaa na inasaidia lugha 30: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română na ਪੰਜਾਬੀ.
Lugha nyingine huonyesha Kiingereza. Kiarabu, Kiajemi na Kiurdu huandikwa kutoka kulia kwenda kushoto na muundo mzima huakisiwa.
Badilisha lugha kwa ikoni ya tafsiri (au katika mipangilio). Orodha huteleza:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Chaguo-msingi la mfumo** hurudi kwenye lugha ya kifaa. Chaguo hukumbukwa. Kwenye Android 13+ na iOS unaweza pia
kuweka lugha kwa kila programu katika mipangilio ya mfumo.

<a id="sec-10"></a>
## 10. Faragha na usalama

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Picha huchakatwa kwenye kifaa na hazipakiwi kamwe. Hakuna matangazo, hakuna uchanganuzi.
- Data ya kifaa hubadilishwa tu na Microsoft Graph katika tenant uliyoingia nayo. Hash ya maunzi ya kifaa kipya
  hutumwa kwa Microsoft Graph tu unapoanzisha foleni ya usajili.
- Tokeni na data ya kifaa hubaki kwenye kumbukumbu na hutupwa kipindi cha programu kinapoisha.
- Ni kitambulisho cha tenant, kitambulisho cha programu na lugha pekee vinavyohifadhiwa kama maandishi wazi. Nenosiri na siri za mteja huhifadhiwa
  tu ukiwasha **Hifadhi kitambulisho cha kuingia**, na hapo tu kwenye hifadhi ya funguo ya mfumo wa uendeshaji.
- **Kufuli ya programu** ya hiari ([4.1](#sec-4-1)) huruhusu mfumo wa uendeshaji kukuthibitisha kwa
  alama ya kidole, uso au PIN ya kifaa kabla programu haijafunguka. Data ya kibayometriki haifikii programu kamwe.
- Kuingia hutumia kurasa za Microsoft (kivinjari au msimbo). Ukurasa wa msimbo hufunguliwa tu kwa anwani za HTTPS za Microsoft.
- **Faragha** huonyesha ilani wakati wowote, pamoja na leseni za chanzo huria.

<a id="sec-11"></a>
## 11. Utatuzi wa matatizo

| Ujumbe | Cha kufanya |
|---|---|
| Jina la mtumiaji au nenosiri si sahihi. | Kagua akaunti. Jaribu kuingia kwa kivinjari au kwa msimbo. |
| Akaunti hii inahitaji uthibitishaji wa vipengele vingi… | Tumia **Kuingia kwa mtumiaji kwa msimbo (MFA)** au kuingia kwa kivinjari. |
| Sera ya Conditional Access imezuia kuingia. | Shirika lako linazuia njia hii. Tumia kuingia kwa kivinjari na usajili wako wa programu. |
| Programu ya kuingia haipatikani katika tenant hii. | Programu ya Microsoft Graph Command Line Tools haijaruhusiwa katika tenant. Mwombe msimamizi wako au tumia kuingia kwa kivinjari. |
| Idhini ya ruhusa za programu haipo. | Msimamizi lazima atoe idhini ya msimamizi. |
| Tenant haijapatikana. | Kagua kikoa cha jina la mtumiaji au kitambulisho cha tenant. |
| Weka jina la mtumiaji kama jina@kampuni.com… | Tenant huchukuliwa kutoka kikoa cha jina la mtumiaji. |
| Msimbo uliisha muda… / Kuingia kulikataliwa. | Anzisha tena kuingia kwa msimbo. |
| Siri ya mteja si sahihi / imeisha muda. | Weka **thamani** ya siri, si kitambulisho cha siri, au unda siri mpya. |
| HTTP 403: Ruhusa haipo… | Akaunti haina jukumu la Intune, au idhini ya msimamizi haipo. |
| HTTP 404: Kifaa hakijapatikana… | Msimbo si sahihi au tenant si sahihi. |
| HTTP 429: Microsoft inapunguza kasi ya maombi… | Subiri idadi ya sekunde iliyoonyeshwa na ujaribu tena. |
| Msimbo huu wa QR ni wa tenant tofauti. | Umeingia kwenye tenant tofauti na ile iliyo kwenye msimbo wa QR. |
| Hakuna msimbo wa QR au msimbopau unaosomeka uliopatikana. | Sogea karibu, epuka mng’ao, au andika nambari ya ufuatiliaji. |
| Kamera haipatikani. | Ruhusu kamera katika mipangilio ya mfumo au tumia **Leta picha** / uingizaji wa mkono. |
| Kitambulisho cha kuingia hakikuweza kuhifadhiwa au kusomwa kwa usalama kwenye kifaa hiki. | Hifadhi ya funguo ya kifaa imefungwa au haipatikani. Zima **Hifadhi kitambulisho cha kuingia** au fungua kifaa. |
| Hakuna alama ya kidole, uso wala kufuli ya skrini iliyosanidiwa kwenye kifaa hiki… | Sanidi kufuli ya skrini au kibayometriki katika mipangilio ya kifaa, kisha uwashe tena kufuli ya programu. |
| Majaribio mengi yameshindwa… | Subiri kidogo au fungua kifaa kwa PIN yake, kisha uguse **Fungua** tena. |
| Utambulisho haukuweza kuthibitishwa. | Gusa **Fungua** na ujaribu tena. Tumia PIN ya kifaa ikiwa kihisi kinaendelea kushindwa. |
| Weka kitambulisho cha programu (GUID) au angalau herufi mbili za jina la programu. | Utafutaji wa programu unahitaji GUID kamili au herufi mbili au zaidi za jina. |
| Hakuna programu iliyopatikana / Hakuna programu ya Intune yenye kitambulisho hiki iliyopatikana. | Kagua kitambulisho na tenant. Majina hutafutwa katika jina la programu na mchapishaji. |
| HTTP 403 katika kichupo cha **Programu**. | Akaunti au usajili wa programu hauna `DeviceManagementApps.Read.All` au jukumu la Intune linaloruhusiwa kusoma programu. |
| Group tag hazikuweza kupakiwa (hitilafu pamoja na **Pakia upya group tag**). | Kagua muunganisho na ruhusa ya Intune, kisha uguse **Pakia upya group tag**. Kufuta tag au kuongeza mpya bado kunafanya kazi. |
| Siwezi tena kufungua programu. | Gusa **Huwezi kufungua? Weka upya programu** kwenye skrini ya kufuli (hufuta kitambulisho cha kuingia kilichohifadhiwa na vitambulisho). |
| Hii si data ya hash ya maunzi kutoka Get-WindowsAutopilotInfo. / Hash ya maunzi haijakamilika… | Maandishi si sehemu ya QR wala CSV ya hati. Changanua misimbo ya QR inayoonyeshwa na `-QRCode` au leta CSV ya `-OutputFile`. |
| Sehemu zilizochanganuliwa hazilingani. | Msimbo uliharibika au ni wa kifaa kingine. Changanua mfululizo upya tangu mwanzo. |
| Kifaa chenye nambari ya ufuatiliaji … tayari kimesajiliwa katika Autopilot. | Kifaa tayari kipo. Kifungue kwenye orodha ya vifaa badala ya kukisajili tena. |
| Kifaa … tayari kiko kwenye foleni. | Kila nambari ya ufuatiliaji inaweza kuwa kwenye foleni mara moja tu. Fungua foleni ili kuiona, au iondoe kwanza. |
| Weka nambari kamili ya saa kuanzia 1 hadi 720. | Kipindi maalum cha kichupo cha **Za hivi karibuni** lazima kiwe kati ya saa 1 na 720. |
| Microsoft imekataa hash ya maunzi… (msimbo …) | Microsoft imekataa uletaji, kwa mfano kwa sababu hash ni ya tenant nyingine. Kagua msimbo katika nyaraka za Microsoft. |
| Hii imechukua muda mrefu sana. Uletaji unaweza bado kukamilika… | Microsoft ni polepole. Kagua orodha ya vifaa baada ya dakika chache. |
| Kifaa hakikuweza kuongezwa kwenye kikundi… | Kikundi kinabadilika, au kuingia hakuna `GroupMember.ReadWrite.All` (washa **Ongeza vifaa vipya kwenye vikundi** katika mipangilio na uingie tena), au huenda huruhusiwi kubadilisha kikundi hiki. |
| Kitu cha kifaa cha Entra bado hakipo… | Usajili haujakamilika. Ongeza vikundi baadaye kwenye ukurasa wa kifaa au katika Entra. |

Tatizo likiendelea, andika **Kitambulisho cha ombi** kinachoonyeshwa pamoja na hitilafu za HTTP na ukipe msimamizi wako.
Usanidi wa usajili wa programu umeelezwa katika [ENTRA_SETUP.md](ENTRA_SETUP.md).
