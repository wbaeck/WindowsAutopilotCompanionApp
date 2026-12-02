<a id="top"></a>

# Microsoft Entra-configuratie voor Autopilot Companion

[English original](../../ENTRA_SETUP.md)

**Documentgeschiedenis**

| Versie | Datum | Auteur | Wijziging |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Eerste versie: aanmeldmethoden, machtigingen, opgeslagen referenties. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | App-vergrendeling, machtiging voor het opzoeken van Intune-apps, opmerking over de machtiging voor groepstags. Vertaald in 30 talen (`translations/`). |
| 1.1.1 | 2026-11-30 | Wolfgang Bäck                     | Vertaling van de Engelse handleiding, versie 1.1.0. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Bijgewerkt voor Engelse handleiding versie 1.2.0 (nieuwe apparaten inschrijven, groepsmachtigingen). |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | Bijgewerkt voor Engelse handleiding versie 1.4.0 (aanmelden via de browser vereist alleen de gebruikersnaam; eigen app-registratie optioneel). |

De app kan op vier manieren verbinding maken met een tenant. Kies de methode via **Instellingen → Verificatiemethode**.
De gebruikersaanmeldingen (browser, code, wachtwoord) gebruiken de ingebouwde openbare client en hebben geen id’s nodig,
alleen de gebruikersnaam. De enterprise-app gebruikt altijd uw eigen app-registratie; de aanmelding via de browser kan
er optioneel een gebruiken.

| Methode | Grant | Benodigde id’s | Machtigingen | Geheim nodig | MFA / Voorwaardelijke toegang |
|---|---|---|---|---|---|
| **Gebruikersaanmelding (browser)** – aanbevolen | Autorisatiecode + PKCE | Geen (gebruikersnaam); eigen app-registratie optioneel | Gedelegeerd | Nee | Ondersteund |
| **Gebruikersaanmelding met code (MFA)** | Apparaatcode | Geen (gebruikersnaam) | Gedelegeerd | Nee | **Ondersteund** |
| **Gebruikersnaam en wachtwoord** | Resource owner password (ROPC) | Geen (gebruikersnaam) | Gedelegeerd | Nee | Gaat verder als aanmelding met code wanneer MFA vereist is |
| **Enterprise-app (clientgeheim)** | Clientreferenties | Tenant- en app-id | Toepassing | Ja | n.v.t. (geen gebruiker) |

<a id="common-steps"></a>

## Gemeenschappelijke stappen (eigen app-registratie)

Alleen voor de enterprise-app, of voor de aanmelding via de browser als uw organisatie de ingebouwde client blokkeert.

1. Entra-beheercentrum → **App-registraties** → **Nieuwe registratie** (één tenant).
2. Kopieer de **Map-id (tenant-id)** en de **Toepassings-id (client-id)** naar de aanmeldpagina
   (aanmelding via de browser: **Eigen app-registratie (optioneel)**).

<a id="browser"></a>

## Gebruikersaanmelding (browser)

Aanbevolen. Ondersteunt MFA, passkeys en Voorwaardelijke toegang. **Er zijn geen tenant-id, geen app-id en geen
app-registratie nodig**:

1. Voer uw gebruikersnaam in (`alex@contoso.com`). De tenant wordt afgeleid uit het domein; de Microsoft-pagina wordt
   geopend met de naam al ingevuld.
2. Voer wachtwoord en MFA in op de Microsoft-pagina (in-app-browser op Android/iOS, systeembrowser op Windows).
3. De app meldt zich aan met de openbare Microsoft-client *Microsoft Graph Command Line Tools*
   (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) en de daarvoor geregistreerde omleidings-URI `http://localhost`: de app
   luistert op een willekeurige lokale poort en ontvangt daar het antwoord.
4. De onderstaande gedelegeerde machtigingen vereisen eenmalig **beheerderstoestemming** (*Toestemming geven namens uw
   organisatie* bij de eerste aanmelding van een beheerder, of *Enterprise-toepassingen → Microsoft Graph Command Line
   Tools → Machtigingen*).

### Optioneel: eigen app-registratie

Alleen nodig als uw organisatie de ingebouwde client blokkeert. Open **Eigen app-registratie (optioneel)** op de
aanmeldpagina en voer de tenant-id en app-id in; deze worden op dit apparaat onthouden. Configureer de registratie:

- **Verificatie → Een platform toevoegen → Mobiele en bureaublad-apps**. Voeg deze omleidings-URI’s toe:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Openbare clientstromen toestaan**: niet vereist.
- **API-machtigingen → Microsoft Graph → Gedelegeerd**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (alleen voor het opzoeken in **Apps**), `Device.Read.All`. Verleen beheerderstoestemming.
- De aangemelde gebruiker heeft een Intune-rol nodig die Windows Autopilot-apparaten mag beheren. Dezelfde rol en dezelfde
  machtiging (`DeviceManagementServiceConfig.ReadWrite.All`) worden gebruikt om de groepstags te lezen die de
  apparaatpagina aanbiedt in de keuzelijst **Groepstag** (de tags van alle Autopilot-apparaten van de tenant) en om
  **nieuwe apparaten in te schrijven** (de hardware-hash importeren met de Autopilot-apparaatimport).
- Om nieuwe apparaten aan groepen toe te voegen op het tabblad **Inschrijven** (groepen zoeken, leden toevoegen) heeft de aanmelding ook de gedelegeerde
  machtigingen `Group.Read.All` en `GroupMember.ReadWrite.All` nodig. Voeg ze toe aan de app-registratie, verleen
  beheerderstoestemming en schakel **Instellingen → Nieuwe apparaten aan groepen toevoegen** in. De schakelaar staat standaard uit, omdat ontbrekende
  toestemming de aanmelding via de browser blokkeert. De aangemelde gebruiker moet het lidmaatschap van de groepen mogen wijzigen
  (bijvoorbeeld als groepseigenaar of met een rol zoals *Groups Administrator*). Groepen met dynamisch lidmaatschap kunnen geen apparaten
  rechtstreeks opnemen en worden niet aangeboden.

De machtigingen en de Intune-rol hierboven gelden ook voor de ingebouwde client.

<a id="code"></a>

## Gebruikersaanmelding met code (MFA)

Gebruik dit wanneer het account meervoudige verificatie (MFA) vereist. Het is de eenvoudigste manier om u met
MFA aan te melden, omdat er **geen tenant-id, geen app-id en geen app-registratie** nodig zijn.

1. Kies **Instellingen → Verificatiemethode → Gebruikersaanmelding met code (MFA)** en voer uw gebruikersnaam in
   (`alex@contoso.com`). De tenant wordt bepaald op basis van het domein.
2. De app toont een korte code en de pagina van Microsoft (`microsoft.com/devicelogin`). Tik op **Aanmeldpagina
   openen**, of open de pagina op een ander apparaat (bijvoorbeeld uw telefoon).
3. Voer de code in, meld u aan en keur MFA goed. De app gaat vanzelf verder.

Opmerkingen:

- De app meldt zich aan met de openbare client *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`), zoals de oorspronkelijke Windows Autopilot Companion deed.
  De tenant moet deze app toestaan (*Enterprise-toepassingen → Microsoft Graph Command Line Tools*).
  Als de app niet beschikbaar is, meldt de app *“De aanmeldings-app is niet beschikbaar in deze tenant”*;
  gebruik dan de aanmelding via de browser met uw eigen app-registratie.
- Voorwaardelijke toegang kan de apparaatcodestroom blokkeren (voorwaarde *Verificatiestromen*). De app toont dan
  *“Een beleid voor Voorwaardelijke toegang heeft de aanmelding geblokkeerd”*; gebruik de aanmelding via de browser.
- De code is 15 minuten geldig. Met Annuleren sluit u het dialoogvenster en stopt het wachten.
- Er worden alleen HTTPS-pagina’s van Microsoft getoond of geopend. In de app wordt geen wachtwoord ingevoerd.
- Met **Referenties opslaan** wordt alleen de gebruikersnaam opgeslagen.

<a id="password"></a>

## Gebruikersnaam en wachtwoord

Alleen voor testtenants of serviceaccounts die zijn vrijgesteld van MFA. Microsoft raadt deze methode af.

**Als het account MFA vereist, gaat de app automatisch verder met de bovenstaande aanmelding met code**, zodat accounts met MFA
zich toch kunnen aanmelden.

**Er zijn geen app-registratie, tenant-id of app-id nodig.** De app doet wat de oorspronkelijke Windows Autopilot
Companion deed:

- De tenant wordt bepaald op basis van het domein van de gebruikersnaam (`alex@contoso.com` → `contoso.com`).
- De app meldt zich aan met de openbare client *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) en vraagt de machtigingen aan waarvoor toestemming is verleend
  (`https://graph.microsoft.com/.default`). Om een andere openbare client te gebruiken, bouwt u met
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. Nieuwe apparaten inschrijven in groepen werkt alleen als de bovenstaande groepsmachtigingen
  voor die client zijn toegestaan.
- De tenant moet die app toestaan (toestemming van gebruiker of beheerder voor de enterprise-app Microsoft Graph Command Line Tools) en
  de gebruiker heeft een Intune-rol nodig die Windows Autopilot-apparaten mag beheren.
- Het account mag geen MFA, passkey of beleid voor Voorwaardelijke toegang vereisen dat deze stroom blokkeert.
  Anders toont de app *“Dit account vereist meervoudige verificatie”* of
  *“Een beleid voor Voorwaardelijke toegang heeft de aanmelding geblokkeerd”*. Gebruik dan de aanmelding via de browser.
- Gastaccounts: gebruik de aanmelding via de browser, of meld u aan met de gebruikersnaam van de doeltenant.

<a id="enterprise"></a>

## Enterprise-app (clientgeheim)

De app handelt als de app-registratie zelf, zonder aangemelde gebruiker.

- **Certificaten en geheimen → Nieuw clientgeheim**. Voer de **waarde** van het geheim (niet de geheim-id) in de app in.
  Stel een korte geldigheidsduur in en roteer het geheim regelmatig.
- **API-machtigingen → Microsoft Graph → Toepassing**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (alleen voor het opzoeken in **Apps**),
  `Device.Read.All`, `User.Read.All` en, om nieuwe apparaten aan groepen toe te voegen, `Group.Read.All` en
  `GroupMember.ReadWrite.All`. Verleen beheerderstoestemming.
- Gebruik een eigen registratie met minimale rechten. Het geheim geeft toegang tot de hele tenant aan
  iedereen die het bezit.
- De app vraagt het bereik `https://graph.microsoft.com/.default` aan, dus precies de verleende toepassingsmachtigingen
  zijn van toepassing.

<a id="saving-credentials"></a>

## Referenties opslaan

Standaard wordt er niets geheims opgeslagen. Onder **Instellingen → Referenties** kunt u
**Referenties opslaan op dit apparaat** inschakelen:

- Gebruikersnaam, wachtwoord en clientgeheim worden na een geslaagde aanmelding naar de opslag van het besturingssysteem geschreven:
  Keychain (iOS), op Keystore gebaseerde versleuteling (Android), Credential Manager (Windows).
- Ze worden nooit opgeslagen in voorkeuren, logboeken of back-ups (Android-back-up is uitgeschakeld).
- Het uitschakelen van de optie, **Opgeslagen referenties verwijderen** en **Configuratie wissen** op de aanmeldpagina
  verwijderen ze. Tokens blijven altijd in het geheugen en worden verwijderd wanneer de app-sessie eindigt.
- Bij aanmelden via de browser wordt nooit een wachtwoord opgeslagen; Microsoft bewaart die sessie.

<a id="app-lock"></a>

### Opgeslagen referenties beschermen met de app-vergrendeling

Opgeslagen referenties worden versleuteld opgeslagen, maar ze zijn leesbaar voor iedereen die de app kan openen op een ontgrendeld apparaat.
Schakel voor gedeelde of mobiele apparaten **Instellingen → App-beveiliging → Ontgrendelen met biometrie** in:

- De app wordt pas geopend nadat het besturingssysteem de gebruiker heeft geverifieerd met vingerafdruk, gezicht of de pincode van het apparaat
  (BiometricPrompt op Android, Face ID / Touch ID op iOS, Windows Hello op Windows). De app ontvangt nooit
  biometrische gegevens.
- Na een koude start wordt de inhoud van de app, en daarmee de opgeslagen referenties, niet eens geladen vóór het ontgrendelen.
- De vergrendeling wordt opnieuw actief na de gekozen tijd op de achtergrond (direct, 1, 5 of 15 minuten). Aanmelden in de
  browser, de prompt voor cameratoestemming en de afbeeldingskiezer activeren de vergrendeling niet.
- Voor het in- of uitschakelen van de vergrendeling is een geslaagde controle nodig. **Kunt u niet ontgrendelen? App resetten** op het vergrendelscherm verwijdert
  opgeslagen referenties, opgeslagen id’s en de vergrendelinstelling in plaats van de vergrendeling te omzeilen.
- De vergrendelinstelling is een gewone app-voorkeur: ze beschermt tegen toevallige toegang, niet tegen een gerootte of
  gejailbreakte telefoon. Gebruik daarvoor apparaatbeheer (Intune-naleving, beleid voor de pincode van het apparaat).
- Tip voor Intune/MDM: een beleid voor pincode of biometrie van het apparaat is een vereiste. Zonder schermvergrendeling weigert de app
  de vergrendeling in te schakelen.

<a id="error-messages"></a>

## Foutmeldingen

| Melding | Typische oorzaak |
|---|---|
| Ongeldige gebruikersnaam of ongeldig wachtwoord | Onjuiste referenties (AADSTS50126) |
| Vereist meervoudige verificatie | MFA afgedwongen (AADSTS50076/50079): gebruik de aanmelding via de browser |
| Voorwaardelijke toegang heeft de aanmelding geblokkeerd | AADSTS53003 en gerelateerde codes |
| Beheerderstoestemming ontbreekt | AADSTS65001: verleen beheerderstoestemming |
| Clientgeheim is ongeldig / verlopen | AADSTS7000215 / 7000222: voer de waarde van het geheim in of maak een nieuw geheim aan |
| Toepassings-id niet gevonden in deze tenant | AADSTS700016: controleer de client-id en de tenant |
| Schakel "Openbare clientstromen toestaan" in | AADSTS7000218: de openbare client van de tenant staat gebruikersnaam en wachtwoord niet toe |
| Het apparaat kon niet aan de groep worden toegevoegd | De groep is dynamisch, of `GroupMember.ReadWrite.All` is niet verleend / niet aangevraagd (schakelaar in de instellingen), of de gebruiker mag deze groep niet wijzigen |
