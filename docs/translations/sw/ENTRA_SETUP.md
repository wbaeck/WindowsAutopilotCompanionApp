<a id="top"></a>
# Usanidi wa Microsoft Entra kwa Autopilot Companion

[Asili ya Kiingereza: ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Historia ya hati**

| Toleo | Tarehe | Mwandishi | Badiliko |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Carecon Engineering (AI-assisted) | Toleo la awali: njia za kuingia, ruhusa, kitambulisho cha kuingia kilichohifadhiwa. |
| 1.1.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Kufuli ya programu, ruhusa ya utafutaji wa programu za Intune, dokezo kuhusu ruhusa ya group tag. Imetafsiriwa katika lugha 30 (`translations/`). |
| 1.1.0-sw | 2026-11-30 | Carecon Engineering (AI-assisted) | Tafsiri ya mwongozo wa Kiingereza, toleo 1.1.0. |
| 1.2.1 | 2026-12-01 | Carecon Engineering (AI-assisted) | Imesasishwa kwa toleo la Kiingereza la mwongozo 1.2.0 (kusajili vifaa vipya, ruhusa za vikundi). |

Programu inaweza kuunganishwa na tenant kwa njia nne. Chagua njia katika **Mipangilio → Njia ya uthibitishaji**.
Njia za kivinjari na programu ya biashara hutumia usajili wako wa programu; njia za msimbo na nenosiri hutumia
mteja wa umma uliojengewa ndani na hazihitaji vitambulisho.

| Njia | Grant | Vitambulisho vinavyohitajika | Ruhusa | Inahitaji siri | MFA / Conditional Access |
|---|---|---|---|---|---|
| **Kuingia kwa mtumiaji (kivinjari)** – inapendekezwa | Authorization code + PKCE | Tenant + kitambulisho cha programu | Delegated | Hapana | Inasaidiwa |
| **Kuingia kwa mtumiaji kwa msimbo (MFA)** | Device code | Hakuna (jina la mtumiaji) | Delegated | Hapana | **Inasaidiwa** |
| **Jina la mtumiaji na nenosiri** | Resource owner password (ROPC) | Hakuna (jina la mtumiaji) | Delegated | Hapana | Huendelea kama kuingia kwa msimbo MFA inapohitajika |
| **Programu ya biashara (siri ya mteja)** | Client credentials | Tenant + kitambulisho cha programu | Application | Ndiyo | Haihusiki (hakuna mtumiaji) |

<a id="common"></a>
## Hatua za pamoja

1. Entra admin center → **App registrations** → **New registration** (tenant moja).
2. Nakili **Directory (tenant) ID** na **Application (client) ID** kwenye ukurasa wa kuingia.

<a id="browser"></a>
## Kuingia kwa mtumiaji (kivinjari)

- **Authentication → Add a platform → Mobile and desktop applications**. Ongeza redirect URI hizi:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Allow public client flows**: haihitajiki.
- **API permissions → Microsoft Graph → Delegated**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (kwa utafutaji wa **Programu** pekee), `Device.Read.All`. Toa idhini ya msimamizi.
- Mtumiaji aliyeingia anahitaji jukumu la Intune linaloruhusiwa kusimamia vifaa vya Windows Autopilot. Jukumu hilo hilo na
  ruhusa hiyo hiyo (`DeviceManagementServiceConfig.ReadWrite.All`) hutumika kusoma group tag ambazo
  ukurasa wa kifaa hutoa katika orodha kunjuzi ya **Group Tag** (tag za vifaa vyote vya Autopilot vya tenant) na
  **kusajili vifaa vipya** (kuleta hash ya maunzi kwa uletaji wa kifaa wa Autopilot).
- Ili kuongeza vifaa vipya kwenye vikundi katika kichupo cha **Sajili** (kutafuta vikundi, kuongeza wanachama) kuingia
  kunahitaji pia ruhusa za delegated `Group.Read.All` na `GroupMember.ReadWrite.All`. Ziongeze kwenye usajili wa programu,
  toa idhini ya msimamizi, na uwashe **Mipangilio → Ongeza vifaa vipya kwenye vikundi**. Swichi imezimwa kwa chaguo-msingi
  kwa sababu idhini isiyokuwepo huzuia kuingia kwa kivinjari. Mtumiaji aliyeingia lazima aruhusiwe kubadilisha uanachama wa
  vikundi (kwa mfano mmiliki wa kikundi au jukumu kama *Groups Administrator*). Vikundi vyenye uanachama unaobadilika
  haviwezi kupokea vifaa moja kwa moja na havitolewi.

<a id="code"></a>
## Kuingia kwa mtumiaji kwa msimbo (MFA)

Tumia hii wakati akaunti inahitaji uthibitishaji wa vipengele vingi (MFA). Ni njia rahisi zaidi ya kuingia
kwa MFA kwa sababu **haihitaji kitambulisho cha tenant, kitambulisho cha programu wala usajili wa programu**.

1. Chagua **Mipangilio → Njia ya uthibitishaji → Kuingia kwa mtumiaji kwa msimbo (MFA)** na uweke jina lako la mtumiaji
   (`alex@contoso.com`). Tenant huchukuliwa kutoka kikoa chake.
2. Programu inaonyesha msimbo mfupi na ukurasa wa Microsoft (`microsoft.com/devicelogin`). Gusa **Fungua ukurasa wa
   kuingia**, au fungua ukurasa kwenye kifaa kingine chochote (kwa mfano simu yako).
3. Weka msimbo, ingia na uidhinishe MFA. Programu huendelea yenyewe.

Vidokezo:

- Programu huingia kwa mteja wa umma wa *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`), kama Windows Autopilot Companion ya awali ilivyofanya.
  Tenant lazima iruhusu programu hii (*Enterprise applications → Microsoft Intune PowerShell*).
  Isipopatikana, programu huripoti *"Programu ya kuingia haipatikani katika tenant hii"*;
  tumia kuingia kwa kivinjari na usajili wako wa programu basi.
- Conditional Access inaweza kuzuia mtiririko wa device code (sharti la *Authentication flows*). Programu kisha huonyesha
  *"Sera ya Conditional Access imezuia kuingia"*; tumia kuingia kwa kivinjari.
- Msimbo ni halali kwa dakika 15. Ghairi hufunga kisanduku cha mazungumzo na kuacha kusubiri.
- Ni kurasa za HTTPS za Microsoft pekee zinazoonyeshwa au kufunguliwa. Hakuna nenosiri linaloingizwa kwenye programu.
- Kwa **Hifadhi kitambulisho cha kuingia** ni jina la mtumiaji pekee huhifadhiwa.

<a id="password"></a>
## Jina la mtumiaji na nenosiri

Kwa tenant za majaribio au akaunti za huduma zilizosamehewa MFA pekee. Microsoft haishauri njia hii.

**Ikiwa akaunti inahitaji MFA, programu huendelea kiotomatiki kwa kuingia kwa msimbo hapo juu**, kwa hiyo akaunti za
MFA bado zinaweza kuingia.

**Hakuna usajili wa programu, kitambulisho cha tenant wala cha programu kinachohitajika.** Programu hufanya kile ambacho Windows Autopilot
Companion ya awali ilifanya:

- Tenant huchukuliwa kutoka kikoa cha jina la mtumiaji (`alex@contoso.com` → `contoso.com`).
- Programu huingia kwa mteja wa umma wa *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`) na kuomba ruhusa ambazo zimeidhinishwa kwa ajili yake
  (`https://graph.microsoft.com/.default`). Ili kutumia mteja mwingine wa umma, jenga kwa
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. Kusajili vifaa vipya kwenye vikundi kunafanya kazi tu ikiwa ruhusa za vikundi
  zilizo hapo juu zimeidhinishwa kwa mteja huyo.
- Tenant lazima iruhusu programu hiyo (idhini ya mtumiaji au msimamizi kwa programu ya biashara ya Intune PowerShell) na
  mtumiaji anahitaji jukumu la Intune linaloruhusiwa kusimamia vifaa vya Windows Autopilot.
- Akaunti isihitaji MFA, passkey wala sera ya Conditional Access inayozuia mtiririko huu.
  Vinginevyo programu huonyesha *"Akaunti hii inahitaji uthibitishaji wa vipengele vingi"* au
  *"Sera ya Conditional Access imezuia kuingia"*. Tumia kuingia kwa kivinjari basi.
- Akaunti za wageni: tumia kuingia kwa kivinjari, au ingia kwa jina la mtumiaji la tenant lengwa.

<a id="enterprise"></a>
## Programu ya biashara (siri ya mteja)

Programu hufanya kazi kama usajili wa programu wenyewe, bila mtumiaji aliyeingia.

- **Certificates & secrets → New client secret**. Weka **thamani** ya siri (si kitambulisho cha siri) kwenye programu.
  Weka muda mfupi wa kuisha na ibadilishe mara kwa mara.
- **API permissions → Microsoft Graph → Application**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (kwa utafutaji wa **Programu** pekee),
  `Device.Read.All`, `User.Read.All`, na kwa kuongeza vifaa vipya kwenye vikundi `Group.Read.All` na
  `GroupMember.ReadWrite.All`. Toa idhini ya msimamizi.
- Tumia usajili maalum wenye ruhusa chache kabisa. Siri hutoa ufikiaji wa tenant nzima kwa
  yeyote anayeishikilia.
- Programu huomba scope ya `https://graph.microsoft.com/.default`, kwa hiyo ni ruhusa za programu zilizotolewa tu
  ndizo zinazotumika.

<a id="saving"></a>
## Kuhifadhi kitambulisho cha kuingia

Kwa chaguo-msingi hakuna kitu cha siri kinachohifadhiwa. Katika **Mipangilio → Kitambulisho cha kuingia** unaweza kuwasha
**Hifadhi kitambulisho cha kuingia kwenye kifaa hiki**:

- Jina la mtumiaji, nenosiri na siri ya mteja huandikwa kwenye hifadhi ya mfumo wa uendeshaji baada ya kuingia
  kwa mafanikio: Keychain (iOS), usimbaji fiche unaotegemea Keystore (Android), Credential Manager (Windows).
- Havihifadhiwi kamwe kwenye preferences, kumbukumbu wala nakala rudufu (nakala rudufu ya Android imezimwa).
- Kuzima chaguo, **Futa kitambulisho kilichohifadhiwa** na **Futa usanidi** kwenye ukurasa wa kuingia
  huvifuta. Tokeni hubaki kwenye kumbukumbu kila wakati na hutupwa kipindi cha programu kinapoisha.
- Kuingia kwa kivinjari hakuhifadhi kamwe nenosiri; Microsoft hutunza kipindi hicho.

<a id="saving-lock"></a>
### Linda kitambulisho cha kuingia kilichohifadhiwa kwa kufuli ya programu

Kitambulisho cha kuingia kilichohifadhiwa huhifadhiwa kwa usimbaji fiche, lakini kinaweza kusomwa na yeyote anayeweza kufungua programu kwenye kifaa kilichofunguliwa.
Kwa vifaa vya kushirikiwa au vya mkononi washa **Mipangilio → Ulinzi wa programu → Fungua kwa kibayometriki**:

- Programu hufunguka tu baada ya mfumo wa uendeshaji kumthibitisha mtumiaji kwa alama ya kidole, uso au PIN ya kifaa
  (BiometricPrompt kwenye Android, Face ID / Touch ID kwenye iOS, Windows Hello kwenye Windows). Programu haipokei kamwe
  data ya kibayometriki.
- Baada ya kuanza upya kabisa maudhui ya programu, na pamoja nayo kitambulisho cha kuingia kilichohifadhiwa, hayapakiwi hata kabla ya kufungua.
- Kufuli hujifunga tena baada ya muda uliochaguliwa chinichini (mara moja, dakika 1, 5 au 15). Kuingia kwenye
  kivinjari, kidokezo cha ruhusa ya kamera na kichagua picha havikuanzishi.
- Kuwasha au kuzima kufuli kunahitaji ukaguzi uliofanikiwa. **Huwezi kufungua? Weka upya programu** kwenye skrini ya kufuli hufuta
  kitambulisho cha kuingia kilichohifadhiwa, vitambulisho vilivyohifadhiwa na mpangilio wa kufuli badala ya kuikwepa kufuli.
- Mpangilio wa kufuli ni mapendeleo ya kawaida ya programu: hulinda dhidi ya ufikiaji wa kawaida, si dhidi ya kifaa kilichofanyiwa rooting au
  jailbreak. Tumia usimamizi wa vifaa (utiifu wa Intune, sera ya PIN ya kifaa) kwa hilo.
- Kidokezo cha Intune/MDM: sera ya PIN ya kifaa au kibayometriki ni sharti. Bila kufuli ya skrini programu inakataa
  kuwasha kufuli.

<a id="errors"></a>
## Ujumbe wa hitilafu

| Ujumbe | Sababu ya kawaida |
|---|---|
| Jina la mtumiaji au nenosiri si sahihi | Kitambulisho cha kuingia si sahihi (AADSTS50126) |
| Inahitaji uthibitishaji wa vipengele vingi | MFA imewekwa kuwa lazima (AADSTS50076/50079): tumia kuingia kwa kivinjari |
| Conditional Access imezuia kuingia | AADSTS53003 na zinazohusiana |
| Idhini ya msimamizi haipo | AADSTS65001: toa idhini ya msimamizi |
| Siri ya mteja si sahihi / imeisha muda | AADSTS7000215 / 7000222: weka thamani ya siri au unda mpya |
| Kitambulisho cha programu hakijapatikana katika tenant hii | AADSTS700016: kagua kitambulisho cha mteja na tenant |
| Washa "Allow public client flows" | AADSTS7000218: mteja wa umma wa tenant haukubali jina la mtumiaji na nenosiri |
| Kifaa hakikuweza kuongezwa kwenye kikundi | Kikundi kinabadilika, au `GroupMember.ReadWrite.All` haijatolewa / haikuombwa (swichi ya mipangilio), au mtumiaji haruhusiwi kubadilisha kikundi |
