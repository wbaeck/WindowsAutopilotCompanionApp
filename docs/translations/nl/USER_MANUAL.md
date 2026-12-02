<a id="top"></a>

# Autopilot Companion – Gebruikershandleiding

| | |
|---|---|
| **Product** | Autopilot Companion App (Android, iOS, Windows) |
| **Versie** | 1.1.0 |
| **Talen** | 30 talen, zie [Taal](#sec-9) en de [vertalingen](../README.md) |
| **Engelse originele versie** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Alle talen** | [README.md](../README.md) |

**Documentgeschiedenis**

| Versie | Datum | Auteur | Wijziging |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Vertaling van de Engelse handleiding, versie 1.4.0. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Bijgewerkt voor het tabblad Inschrijven, Engelse handleiding versie 1.5.0. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Inschrijvingswachtrij: meerdere apparaten scannen, samen starten, status per apparaat, het wachten overslaan, apparaten verwijderen (paragraaf 5.2, schermafbeeldingen 33–38); nieuw tabblad Recent met de apparaten die in de afgelopen 30 minuten tot 24 uur of een aangepast aantal uren zijn ingeschreven (paragraaf 5.3, schermafbeeldingen 39–40); demogebruiker Peter Parker (peter@contoso.com) en groepstag Bern_DE. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Tabblad Recent: tik op een apparaat om de groepstag, de toegewezen gebruiker en de groepen te zien (paragraaf 5.3, schermafbeelding 41); Engelse handleiding versie 1.7.0. |
| 1.9.0 | 2026-12-01 | Wolfgang Bäck                     | Scanner voor de roterende QR-codes: overzicht van de delen, ontbrekende delen, duur van een ronde, opnieuw beginnen, automatische opname op Windows (paragraaf 5.2); Engelse handleiding versie 1.9.0. |
| 1.10.0 | 2026-12-02 | Wolfgang Bäck                     | Aanmelden via de browser vereist alleen de gebruikersnaam; eigen app-registratie is een optionele sectie (paragraaf 3.1); Engelse handleiding versie 1.11.0. |
De schermafbeeldingen tonen standaard de Engelstalige interface op een telefoon, tenzij anders vermeld. Ze worden gegenereerd door de app zelf
(`tool/generate_manual_screenshots.ps1`), zodat ze overeenkomen met de actuele versie.

De schermafbeeldingen tonen de Engelstalige interface; de namen van knoppen en velden in de tekst zijn in het Nederlands weergegeven, zoals in de app.

---

<a id="contents"></a>

## Inhoud

1. [Wat de app doet](#sec-1)
2. [Installeren](#sec-2)
3. [Aanmelden](#sec-3)
4. [Instellingen](#sec-4)
5. [Werkruimte](#sec-5)
6. [Een code scannen](#sec-6)
7. [Een apparaat configureren](#sec-7)
8. [Demomodus](#sec-8)
9. [Taal](#sec-9)
10. [Privacy en beveiliging](#sec-10)
11. [Probleemoplossing](#sec-11)

---

<a id="sec-1"></a>

## 1. Wat de app doet

Autopilot Companion helpt IT-medewerkers bij het voorbereiden van Windows-apparaten tijdens **Windows Autopilot pre-provisioning
(White Glove)**. U identificeert een apparaat aan de hand van de QR-code, barcode of het serienummer en kunt vervolgens in Microsoft
Intune / Autopilot:

- de **geplande apparaatnaam** (computernaam) wijzigen,
- de **groepstag** wijzigen,
- de **Autopilot-gebruiker toewijzen of verwijderen**,
- de alleen-lezenstatus van het apparaat in **Intune en Entra ID** bekijken.

De app start nooit een implementatie, reseal of herstart, en een gescande code wijzigt nooit zelf iets.
Elke wijziging vereist uw bevestiging.

**U hebt nodig**

- Een werkaccount van Microsoft in de tenant die eigenaar is van de apparaten, met een Intune-rol die
  Windows Autopilot-apparaten mag beheren.
- Voor de aanmeldmethode via de enterprise-app: de tenant-id en de toepassings-id (client-id) van een app-registratie
  (zie [ENTRA_SETUP.md](ENTRA_SETUP.md)). De gebruikersaanmeldingen (browser, code, wachtwoord) hebben geen van beide
  nodig.

**Vergeleken met de twee apps waarop deze app voortbouwt**

De app is de opvolger van de gearchiveerde Xamarin-voorbeeld-app
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) van Microsoft en neemt de
functies over van de
[Power Apps-companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
van Mike’s MDM Blog. “–” betekent dat de functie in die bron niet wordt beschreven.

| Functie | Voorbeeld van Microsoft | Power Apps-companion | Deze app |
|---|:---:|:---:|:---:|
| Aanmelden bij uw eigen tenant | ✔ | ✔ | ✔ (4 methoden, MFA) |
| Werken in een andere tenant (gast / partner) | ✔ (tenant-id) | – | ✔ |
| Apparaten zoeken op serienummer | ✔ | ✔ | ✔ |
| De pre-provisioning-QR-code scannen | ✔ | ✔ | ✔ |
| Een barcode met serienummer scannen | – | ✔ | ✔ (ook labels met apparaatnaam) |
| De groepstag wijzigen | ✔ | ✔ | ✔ |
| De groepstag kiezen uit een lijst | – | ✔ | ✔ (keuzelijst met de in Intune gebruikte tags, nieuwe tags met bevestiging, [7.1](#sec-7-1)) |
| De geplande apparaatnaam wijzigen | ✔ | – | ✔ |
| De gebruiker toewijzen, wijzigen of verwijderen | ✔ | ✔ | ✔ |
| Intune-/Entra-apparaatgegevens weergeven | – | ✔ | ✔ |
| Een Intune-app opzoeken via id (ESP-probleemoplossing) | – | ✔ | ✔ ([5.1](#sec-5-1)), ook op naam |
| Een nieuw apparaat inschrijven (hardware-hash) met groepstag, gebruiker en groepen | alleen het script `Get-WindowsAutopilotInfo -Online` | – | ✔ ([5.2](#sec-5-2)), via QR-codes, wacht tot alles klaar is |
| Android, iOS en Windows vanuit één codebasis | Xamarin (niet langer ondersteund) | Power Apps | ✔ Flutter |
| App-vergrendeling, 30 talen, offlinedemo | – | – | ✔ |

<a id="sec-2"></a>

## 2. Installeren

| Platform | Hoe |
|---|---|
| **Windows 10/11 (x64)** | Voer `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` uit, of pak `AutopilotCompanion-1.1.0-Windows-x64.zip` uit en start `autopilot_companion.exe`. |
| **Android 7.0+** | Kopieer `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` naar de telefoon, open het bestand en sta “Onbekende apps installeren” toe voor uw bestandsbeheer. Sta de camera toe wanneer de scanner daarom vraagt. |
| **iOS** | Gebouwd met Xcode op een Mac en gedistribueerd via TestFlight of de App Store. |

De bestanden staan in de map `dist`, samen met `SHA256SUMS.txt` om de downloads te verifiëren.

<a id="sec-3"></a>

## 3. Aanmelden

De aanmeldpagina vraagt om de gegevens van de geselecteerde methode. **Offlinedemo verkennen** werkt zonder
Microsoft-account ([demomodus](#sec-8)). Met de twee knoppen rechtsboven wijzigt u de
[taal](#sec-9) en opent u de [instellingen](#sec-4).

| 1. Browser (aanbevolen) | 2. Code (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Gebruikersnaam en wachtwoord** | **4. Enterprise-app** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

De regel **Verificatie: …** toont de huidige methode. **Wijzigen** opent de instellingen.

De kaart begint met de titel **Companion-app voor Microsoft Intune Autopilot**. Aan het einde linkt **Gebaseerd op** naar de
voorbeeld-app van Microsoft en naar de Power Apps-companion waarop deze app voortbouwt (ze openen in de browser). Dit is een
onafhankelijke app van Carecon en is niet verbonden met Microsoft.

<a id="sec-3-1"></a>

### 3.1 Gebruikersaanmelding (browser) – aanbevolen

Ondersteunt MFA en Voorwaardelijke toegang. **Er zijn geen tenant-id en geen app-id nodig.**

1. Voer uw **Gebruikersnaam (UPN)** in, bijvoorbeeld `alex@contoso.com`. De tenant wordt afgeleid uit het domein.
2. Tik op **Aanmelden met Microsoft**. De Microsoft-pagina wordt in de browser geopend met uw naam al ingevuld; voer uw
   wachtwoord in en keur MFA goed.
3. De browser keert terug naar de app, die de werkruimte opent.

De eerste aanmelding in een tenant vereist eenmalig beheerderstoestemming, zie [Entra-configuratie](ENTRA_SETUP.md).
Alleen als uw organisatie de ingebouwde Microsoft-client blokkeert: open **Eigen app-registratie (optioneel)** en voer
de **Map-id (tenant-id)** en de **Toepassings-id (client-id)** van uw app-registratie in. Deze id’s worden op dit
apparaat onthouden (ze zijn niet geheim); **Configuratie wissen** verwijdert ze.

<a id="sec-3-2"></a>

### 3.2 Gebruikersaanmelding met code (MFA)

De eenvoudigste manier voor accounts met MFA. **Er zijn geen tenant-id en geen app-id nodig.**

1. Voer uw **Gebruikersnaam (UPN)** in, bijvoorbeeld `alex@contoso.com`, en tik op **Aanmelden met code**.
2. Een dialoogvenster toont een korte code en de pagina van Microsoft.
3. Tik op **Aanmeldpagina openen**, of open de pagina op een ander apparaat, bijvoorbeeld uw telefoon. Voer de code in, meld u aan en
   keur MFA goed. Met **Code kopiëren** zet u de code op het klembord.
4. De app meldt zich vanzelf aan zodra u klaar bent. **Annuleren** stopt het wachten. De code is 15 minuten geldig.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>

### 3.3 Gebruikersnaam en wachtwoord

Voor testtenants en accounts zonder MFA. **Er zijn geen tenant-id en geen app-id nodig.**

1. Voer **Gebruikersnaam (UPN)** (`naam@bedrijf.com`) en **Wachtwoord** in. Het oogpictogram toont of verbergt het wachtwoord.
2. Tik op **Aanmelden met Microsoft**.

**Als het account MFA vereist, gaat de app automatisch verder met aanmelden via een code** en legt uit waarom:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft raadt wachtwoorden in apps af. Voorwaardelijke toegang kan deze methode blokkeren; gebruik dan de aanmelding via de browser.

<a id="sec-3-4"></a>

### 3.4 Enterprise-app (clientgeheim)

De app handelt als de app-registratie zelf, zonder aangemelde gebruiker.

1. Voer de **Map-id (tenant-id)**, de **Toepassings-id (client-id)** en de **Waarde van clientgeheim** in (niet de geheim-id).
2. Tik op **Verbinden met enterprise-app**.

Gebruik een eigen registratie met minimale rechten en roteer het geheim regelmatig.

<a id="sec-3-5"></a>

### 3.5 Invoerfouten

Ontbrekende of onjuiste velden worden gemarkeerd voordat er iets naar Microsoft wordt verzonden.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Op een desktop of tablet toont de pagina naast het formulier een extra paneel:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>

## 4. Instellingen

Open de instellingen met het tandwielpictogram op de aanmeldpagina (of **Wijzigen** in de regel *Verificatie*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Verificatiemethode** – selecteer een van de vier methoden. De keuze wordt direct opgeslagen en door de
aanmeldpagina gebruikt. Sommige methoden tonen een hint, bijvoorbeeld dat Microsoft wachtwoorden afraadt. Bij de aanmelding via de browser
vraagt de schakelaar **Nieuwe apparaten aan groepen toevoegen** ook de machtigingen `Group.Read.All` en
`GroupMember.ReadWrite.All` aan (beheerderstoestemming nodig; standaard uitgeschakeld, zodat bestaande aanmeldingen blijven werken).

**Referenties**

- **Referenties opslaan op dit apparaat** is **standaard uitgeschakeld**. Als de optie is ingeschakeld en een aanmelding is geslaagd,
  slaat de app uw gebruikersnaam, wachtwoord of clientgeheim versleuteld op in de sleutelopslag van het systeem (Keychain op iOS,
  Keystore op Android, Credential Manager op Windows). Ze worden bij de volgende start opnieuw ingevuld.
- Bij aanmelden met code wordt alleen de gebruikersnaam opgeslagen. Bij aanmelden via de browser wordt nooit een wachtwoord opgeslagen.
- **Opgeslagen referenties verwijderen** verwijdert alles. Ook het uitschakelen van de optie verwijdert ze.

**Taal** – kies de taal van de app (zie [Taal](#sec-9)).

<a id="sec-4-1"></a>

### 4.1 App-beveiliging (biometrisch ontgrendelen)

U kunt elke keer dat de app wordt geopend een vingerafdruk, gezichtsscan of de pincode van het apparaat verplicht stellen. Opgeslagen referenties
blijven dan vergrendeld achter uw apparaatidentiteit, ook als iemand anders de ontgrendelde telefoon of pc vasthoudt.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Open **Instellingen → App-beveiliging** en schakel **Ontgrendelen met biometrie** in. Het systeem vraagt u eenmalig om uw
   identiteit te bevestigen. Voor het **uitschakelen** van de vergrendeling is dezelfde bevestiging nodig.
2. Kies **App vergrendelen**: *Direct bij het verlaten van de app*, *Na 1 minuut* (standaard), *Na 5 minuten* of
   *Na 15 minuten*. De app wordt opnieuw vergrendeld wanneer u na deze tijd terugkeert.
3. Als de vergrendeling is ingeschakeld, start de app met het **vergrendelscherm**. De systeemprompt verschijnt vanzelf; tik op **Ontgrendelen**
   om de prompt opnieuw te tonen. Er wordt niets van de app, inclusief opgeslagen referenties, geladen voordat u ontgrendelt.
4. Op Android en iOS is de inhoud van de app verborgen terwijl de app op de achtergrond staat of in de app-schakelaar.
   Op Windows wordt de app vergrendeld wanneer deze langer dan de gekozen tijd is geminimaliseerd.

Opmerkingen:

- De vergrendeling werkt met **Face ID / Touch ID** (iOS), **vingerafdruk / gezicht / pincode / patroon** (Android) en
  **Windows Hello** (Windows). De pincode of het wachtwoord van het apparaat wordt altijd als terugvaloptie geaccepteerd, zodat een defecte sensor u nooit
  buitensluit. Als er op het apparaat geen schermvergrendeling of biometrie is ingesteld, toont de schakelaar in plaats daarvan een melding.
- De app ziet of bewaart nooit biometrische gegevens. Het besturingssysteem voert de controle uit.
- Aanmelden, de prompt voor cameratoestemming en de afbeeldingskiezer activeren de vergrendeling niet.
- Als u de app niet meer kunt ontgrendelen (bijvoorbeeld omdat de schermvergrendeling van het apparaat is verwijderd), tikt u op
  **Kunt u niet ontgrendelen? App resetten** op het vergrendelscherm. Na een bevestiging **verwijdert** dit de opgeslagen referenties, de opgeslagen
  tenant- en app-id’s en de vergrendelinstelling. Het opent ze nooit. Taal en aanmeldmethode blijven behouden.
- De vergrendeling beschermt tegen toevallige toegang. Ze beschermt niet tegen een gerootte of gejailbreakte telefoon.
- Tip: wanneer u **Referenties opslaan** inschakelt, herinnert de instellingenpagina u eraan om ook de app-vergrendeling in te schakelen.

<a id="sec-5"></a>

## 5. Werkruimte

Na het aanmelden toont de werkruimte de Autopilot-apparaten van uw tenant.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Koptekst**: taalmenu, privacyverklaring en **App-sessie beëindigen** (het pijlpictogram). Het beëindigen van de sessie
  verwijdert de tokens uit het geheugen. U wordt hiermee **niet** afgemeld bij Windows of bij uw Microsoft-account in de browser.
- **Apparaatcode scannen** start de [scanner](#sec-6).
- **Autopilot-apparaten**: tik op een apparaat om het te [configureren](#sec-7). Met **Apparaten opnieuw laden** (cirkelvormige
  pijl) of door de lijst omlaag te trekken vernieuwt u de lijst. **Meer apparaten laden** laadt de volgende pagina.
- **Zoeken op serienummer**: typ een deel van het serienummer en druk op de pijl of op Enter.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

De werkruimte heeft vijf tabbladen: **Werkruimte** (apparaten), **Inschrijven** (nieuwe apparaten, zie [5.2](#sec-5-2)),
**Recent** (recent ingeschreven apparaten, zie [5.3](#sec-5-3)), **Apps** (apps opzoeken, zie hieronder) en **Verbinding**.

<a id="sec-5-1"></a>

### 5.1 Apps: een Intune-app opzoeken

Het tabblad **Apps** beantwoordt de vraag “welke app zit achter deze id?”. Het logboek van de Intune Management Extension en de
probleemoplossing voor de Enrollment Status Page (ESP) noemen apps alleen bij hun id, bijvoorbeeld wanneer een app tijdens
Autopilot niet kan worden geïnstalleerd.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Typ of plak een **app-id** (GUID) of een deel van de **app-naam** of uitgever. Het klembordpictogram plakt de tekst
   en zoekt direct. Als u een hele logregel plakt, wordt de eerste GUID daarin gebruikt.
2. Tik op de pijl of druk op Enter. Een id toont die ene app. Een naam toont maximaal 50 overeenkomende apps, gesorteerd op naam.
3. Elk resultaat toont de naam, uitgever, het type (bijvoorbeeld `win32LobApp`), of de app is toegewezen, de status, de
   app-id (selecteer de tekst of tik op **App-id kopiëren**), de datums en het begin van de beschrijving.

Het opzoeken is alleen-lezen. Hiervoor is de Intune-machtiging voor het lezen van apps nodig
(`DeviceManagementApps.Read.All`, zie [ENTRA_SETUP.md](ENTRA_SETUP.md)). De demomodus bevat drie fictieve apps,
bijvoorbeeld de id `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

Het tabblad **Verbinding** toont de tenant, het account en wat de app wel en niet kan doen:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Op een breed scherm verplaatsen de tabbladen zich naar een zijbalk:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>

### 5.2 Nieuwe apparaten inschrijven

Het tabblad **Inschrijven** registreert een gloednieuw apparaat in Windows Autopilot, zoals `Get-WindowsAutopilotInfo -Online`, maar
zonder dat u zich op het nieuwe apparaat hoeft aan te melden: het apparaat toont zijn hardware-hash als QR-codes, en de app leest die
met de camera, importeert het apparaat in Intune en wacht tot alles klaar is.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

Het tabblad bevat de stapsgewijze instructies, met commando’s die u kunt kopiëren:

1. **Open een opdrachtvenster op het nieuwe apparaat.** Druk tijdens de Windows-installatie (OOBE) op Shift+F10 en typ vervolgens
   `powershell`. Open op een apparaat dat al in gebruik is Windows PowerShell als beheerder.
2. **Installeer het script.** Voer `Set-ExecutionPolicy Bypass -Scope Process -Force` en
   `Install-Script -Name get-windowsautopilotinfocommunity -Force` uit.
3. **Genereer de hardware-hash.** Voer
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"` uit.
   Het script leest de hash en toont die als een reeks QR-codes in een venster. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` en `-AddToGroup` zijn optioneel en worden in de QR-codes opgenomen; u kunt ze ook in
   de app kiezen. De parameter `-QRCode` is nieuw in het communityscript
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Zolang het nog niet in de PowerShell Gallery is gepubliceerd, downloadt u
   het script `Community Version/get-windowsautopilotinfocommunity.ps1` uit de branch `feature/qrcode-for-companion-app`
   van `wbaeck/WindowsAutopilotInfo` en voert u het uit het bestand uit.
4. **Scan de hardware-hash.** Tik op **Hardware-hash scannen** en richt de camera op de codes. Een hardware-hash
   past niet in één QR-code, dus het venster toont de delen na elkaar. De volgorde maakt niet uit en herhaalde
   codes worden genegeerd; een voortgangsbalk toont hoeveel delen er zijn.
5. **Wijs groepstag, primaire gebruiker en groepen toe** (zie hieronder) en tik op **Aan wachtrij toevoegen**. Herhaal
   stap 3 tot en met 5 voor elk volgend apparaat: de **wachtrij** verzamelt alle gescande apparaten.
6. **Start de wachtrij en wacht tot alles klaar is.** Alle apparaten in de wachtrij worden tegelijk geïmporteerd en
   ingeschreven. De wachtrij toont de status van elk apparaat (zie hieronder). U kunt het wachten overslaan of de pagina verlaten.
7. **Herstart en ga verder met Autopilot.** Wanneer de wachtrij bij een apparaat **Klaar** meldt, herstart u dat apparaat
   (`Restart-Computer` / `shutdown /r /t 0`) en gaat u verder met de Autopilot-implementatie.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Een hardwarehash is ongeveer 4.000 tekens of meer, daarom toont het script maximaal ongeveer elf QR-codes na elkaar, elk standaard 1 seconde (`-QRDelay`), in een lus. Houd de camera op het scherm gericht tot alle delen zijn verzameld. De scanner toont een genummerd overzicht van de delen (verzamelde delen worden groen), noemt de nummers die nog ontbreken en geeft aan hoe lang één ronde duurt (bijvoorbeeld 11 codes duren ongeveer 11 seconden op de standaardsnelheid). U kunt bij elke code beginnen; de volgorde maakt niet uit. Op Windows maakt de camera ongeveer elke seconde zelf een opname; op telefoons bevestigt een korte trilling elk nieuw deel. **Opnieuw beginnen** vergeet de verzamelde delen (dit gebeurt ook automatisch wanneer u de codes van een ander apparaat scant).

De scanner heeft dezelfde invoermogelijkheden als bij [Een code scannen](#sec-6): live camera op Android en iOS, een opname
op Windows, **Afbeelding importeren** en tekst via het toetsenbord of geplakte tekst. Daarnaast leest **CSV-bestand importeren** het bestand dat
`Get-WindowsAutopilotInfo -OutputFile` schrijft (met of zonder koptekst, ook de kolommen **Group Tag** en **Assigned User**),
en u kunt de CSV-tekst plakken.

**Instellingen van het nieuwe apparaat**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Groepstag**: de keuzelijst met de tags die in Intune worden gebruikt, precies zoals in [7.1](#sec-7-1). Een groepstag die
  met de QR-codes is meegekomen en nieuw is voor de tenant, wordt **niet** automatisch geselecteerd: tik op **Nieuwe groepstag controleren** en
  bevestig de tag.
- **Primaire gebruiker**: met **Gebruiker selecteren** doorzoekt u de tenant. Een gebruiker uit de QR-codes wordt opgezocht via zijn of haar UPN.
- **Groepen**: met **Groep toevoegen** zoekt u beveiligingsgroepen op naam. Het apparaat wordt eraan toegevoegd zodra het is geregistreerd.
  Groepen met dynamisch lidmaatschap en Microsoft 365-groepen worden niet aangeboden, omdat ze geen apparaten rechtstreeks kunnen opnemen.
- De geplande apparaatnaam uit `-AssignedComputerName` wordt getoond en na de registratie ingesteld.
- Namen uit de QR-codes die niet in de tenant bestaan, worden vermeld en u kunt opnieuw kiezen.

Tik op **Aan wachtrij toevoegen**. Er wordt nog niets naar Microsoft gestuurd: het apparaat wacht alleen in de wachtrij.
Een melding bevestigt dat het apparaat is toegevoegd en het tabblad **Inschrijven** toont de wachtrij met het aantal apparaten
per status. Een serienummer kan maar één keer in de wachtrij staan.

**De inschrijvingswachtrij**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Scan zoveel apparaten als u wilt en voeg ze toe aan de wachtrij. **Wachtrij openen** toont alle apparaten; **Alles starten (n)** start
de apparaten die wachten.

- **Starten**: een dialoogvenster vraagt om bevestiging (schermafbeelding 35). Pas daarna worden de hardware-hashes in
  Windows Autopilot van de tenant geïmporteerd. De apparaten worden **parallel** verwerkt, maximaal tien tegelijk; de andere
  wachten op een vrije plek.
- **Status per apparaat**: elk apparaat toont zijn status – *In de wachtrij*, *Bezig* met de huidige stap
  (“Stap 2 van 7: De hardware-hash importeren” en een voortgangsbalk), *Klaar*, *Geregistreerd*, *Aandacht nodig*, *Mislukt* of
  *Gestopt*. Tik op een apparaat om de groepstag, gebruiker, groepen en alle zeven stappen met hun status en problemen te zien.
  Een samenvatting bovenaan telt de apparaten per status.
- **Het wachten overslaan**: **Wachten op het implementatieprofiel** (schakelaar) bepaalt of een apparaat wacht tot het
  implementatieprofiel is toegewezen. Uitgeschakeld is een apparaat **Geregistreerd** zodra het is geïmporteerd en uw keuzes
  zijn toegepast. **Niet langer wachten** (per apparaat) en **Niet langer wachten (alle apparaten)** beëindigen het wachten op
  het Entra-object of het profiel van apparaten die op dat moment wachten. U kunt de wachtrijpagina ook verlaten en
  verder werken: de inschrijvingen gaan op de achtergrond door zolang de app geopend blijft.
- **Verwijderen**: het prullenbakpictogram verwijdert één apparaat, **Alles verwijderen** maakt de wachtrij leeg. Beide vragen
  om bevestiging (schermafbeelding 38). Een lopende inschrijving wordt na de huidige aanvraag gestopt; een apparaat dat al is
  geïmporteerd blijft geregistreerd in Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

De stappen van een apparaat zijn: controleren of het serienummer nog niet is geregistreerd, de hardware-hash importeren, wachten op de
Autopilot-registratie, groepstag en apparaatnaam instellen, de gebruiker toewijzen, het apparaat aan de groepen toevoegen en wachten op het
implementatieprofiel. De eerste drie stappen moeten slagen; als een apparaat daar mislukt, wordt het als **Mislukt** gemarkeerd en
gaan de andere apparaten door. Als een latere stap mislukt (bijvoorbeeld een groep), wordt het probleem bij die stap getoond en eindigt
het apparaat als **Aandacht nodig**.

Wanneer alle apparaten klaar zijn en elk apparaat **Klaar** of **Geregistreerd** is, meldt de wachtrij **Alle apparaten zijn klaar**: herstart
de nieuwe apparaten en ga verder met Autopilot. Anders meldt ze **Inschrijving met problemen voltooid**; open de apparaten
die aandacht nodig hebben, corrigeer de rest met **Apparaatpagina openen** en wacht opnieuw met **Opnieuw op het profiel wachten**
(het profiel kan bij dynamische groepen langer duren). De import en de toewijzingen zijn trage processen
bij Microsoft; wachttijden van enkele minuten zijn normaal. De wachtrij wordt alleen in het geheugen bewaard: ze is weer leeg
nadat u de app-sessie beëindigt, en hardware-hashes worden nooit naar schijf geschreven.

Machtigingen: importeren vereist `DeviceManagementServiceConfig.ReadWrite.All`. Om groepen te zoeken en eraan toe te voegen, heeft de aanmelding via de browser
daarnaast `Group.Read.All` en `GroupMember.ReadWrite.All` nodig; die worden alleen aangevraagd wanneer u
**Instellingen → Nieuwe apparaten aan groepen toevoegen** inschakelt, omdat ze beheerderstoestemming vereisen (zie [ENTRA_SETUP.md](ENTRA_SETUP.md)).
De demomodus heeft een knop **Voorbeeld-hardware-hash gebruiken (demo)** die een fictief apparaat (gebruiker Peter Parker,
peter@contoso.com, groepstag Bern_DE) aan de wachtrij toevoegt; druk er meerdere keren op om meerdere apparaten in de wachtrij te zetten.

<a id="sec-5-3"></a>

### 5.3 Recent ingeschreven apparaten

Het tabblad **Recent** toont de apparaten die zich in een bepaalde periode bij Intune hebben ingeschreven, nieuwste eerst. Het helpt
om te controleren of de apparaten van een batch echt zijn aangekomen, bijvoorbeeld nadat u ze voor Autopilot hebt herstart.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Kies **30 min**, **1 u**, **4 u**, **12 u** of **24 u**, of **Aangepast**, typ een geheel aantal uren (1 tot 720) en
  tik op **Tonen**. **Vernieuwen** (cirkelvormige pijl) laadt de lijst opnieuw.
- Elk apparaat toont zijn naam, serienummer, gebruiker, fabrikant, model, versie van het besturingssysteem, het tijdstip van de
  inschrijving (bijvoorbeeld “5 min geleden”) en of het apparaat **Voldoet aan beleid** of **Voldoet niet aan beleid**. Een samenvatting
  bovenaan telt de apparaten in de periode. Zijn het er te veel, dan wordt maar een deel gelezen en stelt de app een kortere periode voor.
- Tik op een apparaat om de **Apparaatgegevens** te openen (schermafbeelding 41): serienummer, hardware, besturingssysteem en inschrijvingstijdstip uit Intune, en uit Autopilot de **Groepstag** en de toegewezen gebruiker (de primaire Intune-gebruiker als Autopilot er geen heeft), plus de **Groepen** waarvan het apparaat lid is. Een apparaat dat niet in Autopilot is geregistreerd, vermeldt dat. Voor het lezen van de groepen is de Graph-machtiging `Group.Read.All` nodig (zie **Instellingen → Nieuwe apparaten aan groepen toevoegen**); zonder die machtiging toont de pagina een melding en de overige gegevens.

<a id="sec-6"></a>

## 6. Een code scannen

De scanner leest QR-codes (bijvoorbeeld de Autopilot pre-provisioning-code), barcodes (serienummer) en
labels met apparaatnamen.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Bron | Hoe |
|---|---|
| **Camera** | Tik op **Camera starten** en sta de camera toe. Op Android en iOS wordt de code automatisch herkend. Op Windows tikt u op **Vastleggen en decoderen**. **Camera stoppen** schakelt de camera uit. |
| **Afbeelding** | **Afbeelding importeren** leest een PNG of JPEG (tot 20 MB). |
| **Hardwarescanner / toetsenbord** | USB- en Bluetooth-scanners typen in **Code-inhoud** en sluiten meestal af met Enter. U kunt de tekst ook zelf typen en op **Tekst gebruiken** tikken. |

Afbeeldingen worden op het apparaat gedecodeerd en nooit geüpload. De camera start pas nadat u op de knop tikt.

**Na een scan vanuit de werkruimte** toont de app wat deze heeft gevonden en vraagt om bevestiging voordat er wordt gezocht:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Tik op **Apparaat zoeken**. Een code met een Autopilot-id opent dat apparaat. Een serienummer opent het apparaat met precies
dat serienummer. Een code van een andere tenant wordt geweigerd. Webadressen in codes worden nooit geopend.

<a id="sec-7"></a>

## 7. Een apparaat configureren

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Geplande Windows-apparaatnaam** – de naam die het apparaat tijdens de implementatie krijgt. Leeg betekent dat het implementatieprofiel
   het apparaat een naam geeft. 1–15 letters, cijfers of koppeltekens, niet alleen cijfers. Het QR-pictogram in het veld leest de
   naam van een label.
2. **Groepstag** – een keuzelijst. Zie [Groepstag](#sec-7-1) hieronder.
3. Tik op **Wijzigingen controleren en opslaan**. Een overzicht toont oude en nieuwe waarden. Bevestig met **Wijziging bevestigen**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft past Autopilot-wijzigingen met vertraging toe. De velden blijven vergrendeld; tik na een korte wachttijd op **Cloudstatus opnieuw laden**
   en controleer de waarden. Als iemand anders het apparaat intussen heeft gewijzigd, stopt de app en vraagt u om opnieuw te laden.

<a id="sec-7-1"></a>

### 7.1 Groepstag

De groepstag wordt niet getypt. Het veld **Groepstag** is een keuzelijst met de groepstags die Autopilot-apparaten
van uw tenant al in Intune gebruiken (geladen wanneer de pagina wordt geopend, gesorteerd op naam). De lijst toont ook de eigen
tag van het apparaat.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Selecteer een tag** in de lijst. Alleen tags die al in gebruik zijn, kunnen worden geselecteerd.
- **Wis de tag** met het eerste item, **Geen groepstag**.
- **Voeg een nieuwe tag toe** met **Nieuwe groepstag toevoegen**. Voer de naam in (maximaal 128 tekens, geen besturingstekens)
  en tik op **Doorgaan**. De app vraagt vervolgens **Nieuwe groepstag maken?** en noemt de tag. Pas nadat u bevestigt met
  **Tag maken** wordt de tag geselecteerd. Deze verschijnt als *naam (nieuw)* totdat hij is opgeslagen. Als de naam al bestaat (ook met een andere
  hoofdletter- of kleine letterschrijfwijze), wordt de bestaande tag geselecteerd en wordt er geen vraag gesteld.
- Er wordt nog niets geschreven. De wijziging, inclusief een nieuwe tag, wordt pas toegepast met **Wijzigingen controleren en opslaan** en de bijbehorende bevestiging.
- Terwijl de lijst wordt geladen, is het veld uitgeschakeld. Als de lijst niet kan worden geladen, wordt de fout getoond met **Groepstags opnieuw laden**;
  u kunt de tag nog steeds wissen of met bevestiging een nieuwe toevoegen.

Controleer de spelling van een nieuwe tag zorgvuldig: dynamische apparaatgroepen en Autopilot-toewijzingen zijn ervan afhankelijk.
Wie welke apparaten mag wijzigen, wordt bepaald door de Intune-rollen en scopetags van uw account, niet door deze lijst.

**Autopilot-gebruiker** – **Gebruiker selecteren** zoekt in de tenant op naam of het begin van de UPN (maximaal 25 resultaten). **Toewijzing verwijderen**
wist de gebruiker. Beide vragen om bevestiging.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Identiteit en huidige beheerstatus** toont de Autopilot-id, het serienummer (alleen-lezen) en, indien beschikbaar,
de records in Intune en Entra ID. Deze kunnen tijdens pre-provisioning ontbreken, wat normaal is.

Wijzigingen hier hernoemen een reeds beheerd Windows-apparaat niet en wijzigen de primaire gebruiker in Intune niet.

<a id="sec-8"></a>

## 8. Demomodus

**Offlinedemo verkennen** opent de werkruimte met twee fictieve apparaten. Er wordt niets naar Microsoft verzonden en
wijzigingen blijven in het geheugen totdat u de demo verlaat. Gebruik de demo om de app uit te proberen, voor training of voor een beoordeling door de store.
Demoschermen hebben een **DEMO**-banner.

<a id="sec-9"></a>

## 9. Taal

De app volgt de taal van het apparaat en ondersteunt 30 talen: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română en ਪੰਜਾਬੀ.
Andere talen tonen Engels. Arabisch, Perzisch en Urdu worden van rechts naar links geschreven en de hele lay-out wordt gespiegeld.
Wijzig de taal met het vertaalpictogram (of in de instellingen). De lijst scrolt:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Systeemstandaard** keert terug naar de taal van het apparaat. De keuze wordt onthouden. Op Android 13+ en iOS kunt u de taal ook
per app instellen in de systeeminstellingen.

<a id="sec-10"></a>

## 10. Privacy en beveiliging

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Afbeeldingen worden op het apparaat verwerkt en nooit geüpload. Geen advertenties, geen analyses.
- Apparaatgegevens worden alleen uitgewisseld met Microsoft Graph in de tenant waarbij u bent aangemeld. De hardware-hash van een nieuw
  apparaat wordt pas naar Microsoft Graph gestuurd nadat u de inschrijvingswachtrij start.
- Tokens en apparaatgegevens blijven in het geheugen en worden verwijderd wanneer de app-sessie eindigt.
- Alleen de tenant-id, de app-id en de taal worden als leesbare tekst opgeslagen. Wachtwoorden en clientgeheimen worden
  alleen opgeslagen als u **Referenties opslaan** inschakelt, en dan alleen in de sleutelopslag van het besturingssysteem.
- Met de optionele **app-vergrendeling** ([4.1](#sec-4-1)) verifieert het besturingssysteem u met
  vingerafdruk, gezicht of de pincode van het apparaat voordat de app wordt geopend. Biometrische gegevens bereiken de app nooit.
- Aanmelden gebeurt via de pagina’s van Microsoft (browser of code). De codepagina wordt alleen geopend voor HTTPS-adressen van Microsoft.
- **Privacy** toont de verklaring op elk moment, met de opensourcelicenties.

<a id="sec-11"></a>

## 11. Probleemoplossing

| Melding | Wat te doen |
|---|---|
| Ongeldige gebruikersnaam of ongeldig wachtwoord. | Controleer het account. Probeer de aanmelding via de browser of met een code. |
| Dit account vereist meervoudige verificatie… | Gebruik **Gebruikersaanmelding met code (MFA)** of de aanmelding via de browser. |
| Een beleid voor Voorwaardelijke toegang heeft de aanmelding geblokkeerd. | Uw organisatie blokkeert deze methode. Gebruik de aanmelding via de browser met uw app-registratie. |
| De aanmeldings-app is niet beschikbaar in deze tenant. | De app Microsoft Graph Command Line Tools is in de tenant niet toegestaan. Neem contact op met uw beheerder of gebruik de aanmelding via de browser. |
| Toestemming voor de app-machtigingen ontbreekt. | Een beheerder moet beheerderstoestemming verlenen. |
| De tenant is niet gevonden. | Controleer het domein van de gebruikersnaam of de tenant-id. |
| Voer de gebruikersnaam in als naam@bedrijf.com… | De tenant wordt bepaald op basis van het domein van de gebruikersnaam. |
| De code is verlopen… / De aanmelding is geweigerd. | Start de aanmelding met code opnieuw. |
| Het clientgeheim is ongeldig / is verlopen. | Voer de **waarde** van het geheim in, niet de geheim-id, of maak een nieuw geheim aan. |
| HTTP 403: Machtiging ontbreekt… | Het account mist een Intune-rol, of de beheerderstoestemming ontbreekt. |
| HTTP 404: Apparaat niet gevonden… | Verkeerde code of verkeerde tenant. |
| HTTP 429: Microsoft beperkt de aanvragen… | Wacht het getoonde aantal seconden en probeer het opnieuw. |
| Deze QR-code hoort bij een andere tenant. | U bent aangemeld bij een andere tenant dan die in de QR-code. |
| Geen leesbare QR-code of barcode gevonden. | Ga dichterbij staan, vermijd reflecties of typ het serienummer. |
| Camera niet beschikbaar. | Sta de camera toe in de systeeminstellingen of gebruik **Afbeelding importeren** / handmatige invoer. |
| Referenties konden niet veilig worden opgeslagen of gelezen op dit apparaat. | De sleutelopslag van het apparaat is vergrendeld of niet beschikbaar. Schakel **Referenties opslaan** uit of ontgrendel het apparaat. |
| Op dit apparaat is geen vingerafdruk, gezichtsherkenning of schermvergrendeling ingesteld… | Stel in de apparaatinstellingen een schermvergrendeling of biometrie in en schakel daarna de app-vergrendeling opnieuw in. |
| Te veel mislukte pogingen… | Wacht even of ontgrendel het apparaat met de pincode en tik daarna opnieuw op **Ontgrendelen**. |
| De identiteit kon niet worden geverifieerd. | Tik op **Ontgrendelen** en probeer het opnieuw. Gebruik de pincode van het apparaat als de sensor blijft falen. |
| Voer een app-id (GUID) of minimaal twee tekens van de app-naam in. | Voor het opzoeken van apps is een volledige GUID of minimaal twee tekens van de naam nodig. |
| Geen app gevonden / Er is geen Intune-app met deze id gevonden. | Controleer de id en de tenant. Namen worden doorzocht in de app-naam en de uitgever. |
| HTTP 403 op het tabblad **Apps**. | Het account of de app-registratie mist `DeviceManagementApps.Read.All` of een Intune-rol die apps mag lezen. |
| Groepstags konden niet worden geladen (fout met **Groepstags opnieuw laden**). | Controleer de verbinding en de Intune-machtiging en tik daarna op **Groepstags opnieuw laden**. Het wissen van de tag of het toevoegen van een nieuwe tag werkt nog steeds. |
| Ik kan de app niet meer ontgrendelen. | Tik op het vergrendelscherm op **Kunt u niet ontgrendelen? App resetten** (verwijdert opgeslagen referenties en id’s). |
| Dit zijn geen hardware-hashgegevens van Get-WindowsAutopilotInfo. / De hardware-hash is onvolledig… | De tekst is geen QR-deel of CSV van het script. Scan de QR-codes die `-QRCode` toont of importeer de CSV van `-OutputFile`. |
| De gescande delen passen niet bij elkaar. | Een code was beschadigd of hoort bij een ander apparaat. Scan de reeks opnieuw vanaf het begin. |
| Een apparaat met serienummer … is al geregistreerd in Autopilot. | Het apparaat bestaat al. Open het in de apparatenlijst in plaats van het opnieuw in te schrijven. |
| Het apparaat … staat al in de wachtrij. | Elk serienummer kan maar één keer in de wachtrij staan. Open de wachtrij om het te zien, of verwijder het eerst. |
| Voer een geheel aantal uren in van 1 tot 720. | De aangepaste periode van het tabblad **Recent** moet tussen 1 en 720 uur liggen. |
| Microsoft heeft de hardware-hash geweigerd… (code …) | Microsoft heeft de import geweigerd, bijvoorbeeld omdat de hash bij een andere tenant hoort. Zoek de code op in de Microsoft-documentatie. |
| Dit duurde te lang. De import kan nog op de achtergrond voltooid worden… | Microsoft is traag. Controleer de apparatenlijst na enkele minuten. |
| Het apparaat kon niet aan de groep … worden toegevoegd… | De groep is dynamisch, of de aanmelding mist `GroupMember.ReadWrite.All` (schakel **Nieuwe apparaten aan groepen toevoegen** in de instellingen in en meld u opnieuw aan), of u mag deze groep niet wijzigen. |
| Het Entra-apparaatobject bestaat nog niet… | De registratie is nog niet voltooid. Voeg de groepen later toe op de apparaatpagina of in Entra. |

Als een probleem blijft bestaan, noteer dan de **Aanvraag-id** die bij HTTP-fouten wordt getoond en geef deze aan uw beheerder.
De inrichting van de app-registratie wordt beschreven in [ENTRA_SETUP.md](ENTRA_SETUP.md).
