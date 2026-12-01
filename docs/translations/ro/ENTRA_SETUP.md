<a id="top"></a>

# Configurarea Microsoft Entra pentru Autopilot Companion

Original în engleză: [ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Istoricul documentului**

| Versiune | Data | Autor | Modificare |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Versiunea inițială: metode de conectare, permisiuni, credențiale salvate. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Blocarea aplicației, permisiunea pentru căutarea aplicațiilor Intune, notă despre permisiunea pentru eticheta de grup. Tradus în 30 de limbi (`translations/`). |
| 1.1.1 | 2026-11-30 | Wolfgang Bäck                     | Traducerea ghidului în limba engleză, versiunea 1.1.0. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Actualizat pentru ghidul în limba engleză, versiunea 1.2.0 (înrolarea dispozitivelor noi, permisiuni pentru grupuri). |
Aplicația se poate conecta la un chiriaș în patru moduri. Alegeți metoda în **Setări → Metodă de autentificare**.
Metodele prin browser și cu aplicație enterprise utilizează propria dvs. înregistrare de aplicație; metodele prin cod și prin parolă utilizează
clientul public încorporat și nu necesită ID-uri.

| Metodă | Flux | ID-uri necesare | Permisiuni | Necesită un secret | MFA / Acces condiționat |
|---|---|---|---|---|---|
| **Conectare utilizator (browser)** – recomandat | Authorization code + PKCE | Chiriaș + ID aplicație | Delegate | Nu | Acceptat |
| **Conectare utilizator cu cod (MFA)** | Cod de dispozitiv | Niciunul (nume de utilizator) | Delegate | Nu | **Acceptat** |
| **Nume de utilizator și parolă** | Parola proprietarului resursei (ROPC) | Niciunul (nume de utilizator) | Delegate | Nu | Continuă ca conectare prin cod când este necesar MFA |
| **Aplicație enterprise (secret client)** | Credențiale client | Chiriaș + ID aplicație | Aplicație | Da | n/a (fără utilizator) |

<a id="common-steps"></a>

## Pașii comuni

1. Centrul de administrare Entra → **Înregistrări aplicații** → **Înregistrare nouă** (un singur chiriaș).
2. Copiați **ID director (chiriaș)** și **ID aplicație (client)** în pagina de conectare.

<a id="browser"></a>

## Conectare utilizator (browser)

- **Autentificare → Adăugare platformă → Aplicații pentru dispozitive mobile și desktop**. Adăugați acești URI de redirecționare:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Permitere fluxuri de client public**: nu este necesar.
- **Permisiuni API → Microsoft Graph → Delegate**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (numai pentru căutarea din **Aplicații**), `Device.Read.All`. Acordați consimțământul administratorului.
- Utilizatorul conectat are nevoie de un rol Intune care poate administra dispozitive Windows Autopilot. Același rol și aceeași
  permisiune (`DeviceManagementServiceConfig.ReadWrite.All`) sunt utilizate pentru a citi etichetele de grup pe care
  pagina dispozitivului le oferă în lista verticală **Etichetă de grup** (etichetele tuturor dispozitivelor Autopilot ale chiriașului) și pentru
  **înrolarea dispozitivelor noi** (importul hash-ului hardware cu importul de dispozitive Autopilot).
- Pentru a adăuga dispozitive noi în grupuri în fila **Înrolare** (căutarea grupurilor, adăugarea membrilor), conectarea necesită suplimentar
  permisiunile delegate `Group.Read.All` și `GroupMember.ReadWrite.All`. Adăugați-le la înregistrarea aplicației, acordați consimțământul
  administratorului și activați **Setări → Adăugare dispozitive noi în grupuri**. Comutatorul este dezactivat implicit, deoarece lipsa
  consimțământului blochează conectarea prin browser. Utilizatorul conectat trebuie să aibă dreptul de a modifica membrii grupurilor
  (de exemplu proprietar al grupului sau un rol precum *Administrator de grupuri*). Grupurile cu membri dinamici nu pot primi dispozitive
  direct și nu sunt oferite.

<a id="code"></a>

## Conectare utilizator cu cod (MFA)

Utilizați această metodă când contul necesită autentificare multifactor (MFA). Este cea mai simplă metodă de conectare
cu MFA, deoarece nu necesită **niciun ID de chiriaș, niciun ID de aplicație și nicio înregistrare de aplicație**.

1. Alegeți **Setări → Metodă de autentificare → Conectare utilizator cu cod (MFA)** și introduceți numele de utilizator
   (`alex@contoso.com`). Chiriașul este determinat din domeniul acestuia.
2. Aplicația afișează un cod scurt și pagina Microsoft (`microsoft.com/devicelogin`). Atingeți **Deschidere pagină de
   conectare** sau deschideți pagina pe orice alt dispozitiv (de exemplu pe telefon).
3. Introduceți codul, conectați-vă și aprobați MFA. Aplicația continuă singură.

Note:

- Aplicația se conectează cu clientul public *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`), ca aplicația originală Windows Autopilot Companion.
  Chiriașul trebuie să permită această aplicație (*Aplicații enterprise → Microsoft Intune PowerShell*).
  Dacă nu este disponibilă, aplicația raportează *„Aplicația de conectare nu este disponibilă în acest chiriaș”*;
  utilizați atunci conectarea prin browser cu propria înregistrare de aplicație.
- Accesul condiționat poate bloca fluxul de cod de dispozitiv (condiția *Fluxuri de autentificare*). Aplicația afișează atunci
  *„O politică de Acces condiționat a blocat conectarea”*; utilizați conectarea prin browser.
- Codul este valabil 15 minute. Anulare închide dialogul și oprește așteptarea.
- Se afișează sau se deschid numai pagini HTTPS Microsoft. În aplicație nu se introduce nicio parolă.
- Cu **Salvare credențiale** se stochează numai numele de utilizator.

<a id="password"></a>

## Nume de utilizator și parolă

Numai pentru chiriași de test sau conturi de serviciu exceptate de la MFA. Microsoft descurajează acest flux.

**Dacă contul necesită MFA, aplicația continuă automat cu conectarea prin cod de mai sus**, astfel încât conturile
cu MFA se pot conecta în continuare.

**Nu este necesară nicio înregistrare de aplicație, niciun ID de chiriaș și niciun ID de aplicație.** Aplicația face ce făcea aplicația originală Windows Autopilot
Companion:

- Chiriașul este determinat din domeniul numelui de utilizator (`alex@contoso.com` → `contoso.com`).
- Aplicația se conectează cu clientul public *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`) și solicită permisiunile pentru care există consimțământ
  (`https://graph.microsoft.com/.default`). Pentru a utiliza un alt client public, compilați cu
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. Înrolarea dispozitivelor noi în grupuri funcționează numai dacă permisiunile pentru grupuri
    de mai sus au consimțământ pentru acel client.
- Chiriașul trebuie să permită acea aplicație (consimțământ al utilizatorului sau al administratorului pentru aplicația enterprise Intune PowerShell), iar
  utilizatorul are nevoie de un rol Intune care poate administra dispozitive Windows Autopilot.
- Contul nu trebuie să necesite MFA, o cheie de acces (passkey) sau o politică de Acces condiționat care blochează acest flux.
  În caz contrar, aplicația afișează *„Acest cont necesită autentificare multifactor”* sau
  *„O politică de Acces condiționat a blocat conectarea”*. Utilizați atunci conectarea prin browser.
- Conturi de invitat: utilizați conectarea prin browser sau conectați-vă cu numele de utilizator din chiriașul țintă.

<a id="enterprise"></a>

## Aplicație enterprise (secret client)

Aplicația acționează ca însăși înregistrarea de aplicație, fără un utilizator conectat.

- **Certificate și secrete → Secret client nou**. Introduceți în aplicație **valoarea** secretului (nu ID-ul secretului).
  Setați o expirare scurtă și rotiți-l în mod regulat.
- **Permisiuni API → Microsoft Graph → Aplicație**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (numai pentru căutarea din **Aplicații**),
  `Device.Read.All`, `User.Read.All` și, pentru adăugarea dispozitivelor noi în grupuri, `Group.Read.All` și
  `GroupMember.ReadWrite.All`. Acordați consimțământul administratorului.
- Utilizați o înregistrare dedicată, cu privilegii minime. Secretul oferă acces la nivel de chiriaș
  oricui îl deține.
- Aplicația solicită domeniul `https://graph.microsoft.com/.default`, astfel încât se aplică exact permisiunile
  de aplicație acordate.

<a id="saving"></a>

## Salvarea credențialelor

Implicit nu se stochează nimic secret. În **Setări → Credențiale** puteți activa
**Salvare credențiale pe acest dispozitiv**:

- Numele de utilizator, parola și secretul client sunt scrise în depozitul sistemului de operare după o
  conectare reușită: Keychain (iOS), criptare bazată pe Keystore (Android), Credential Manager (Windows).
- Nu sunt stocate niciodată în preferințe, jurnale sau copii de rezervă (copia de rezervă Android este dezactivată).
- Dezactivarea opțiunii, **Ștergere credențiale salvate** și **Ștergere configurație** din pagina de conectare
  le șterg. Jetoanele rămân întotdeauna în memorie și sunt eliminate la încheierea sesiunii aplicației.
- Conectarea prin browser nu stochează niciodată o parolă; Microsoft păstrează acea sesiune.

<a id="saving-lock"></a>

### Protejați credențialele salvate cu blocarea aplicației

Credențialele salvate sunt stocate criptat, dar pot fi citite de oricine poate deschide aplicația pe un dispozitiv deblocat.
Pentru dispozitive partajate sau mobile activați **Setări → Protecția aplicației → Deblocare cu biometrie**:

- Aplicația se deschide numai după ce sistemul de operare a verificat utilizatorul prin amprentă, față sau PIN-ul dispozitivului
  (BiometricPrompt pe Android, Face ID / Touch ID pe iOS, Windows Hello pe Windows). Aplicația nu primește niciodată
  date biometrice.
- După o pornire la rece, conținutul aplicației și, odată cu el, credențialele salvate nici măcar nu sunt încărcate înainte de deblocare.
- Blocarea se activează din nou după intervalul ales în fundal (imediat, 1, 5 sau 15 minute). Conectarea în
  browser, solicitarea permisiunii pentru cameră și selectorul de imagini nu o declanșează.
- Activarea sau dezactivarea blocării necesită o verificare reușită. **Nu puteți debloca? Resetați aplicația** pe ecranul de blocare șterge
  credențialele salvate, ID-urile salvate și setarea de blocare, în loc să ocolească blocarea.
- Setarea de blocare este o preferință obișnuită a aplicației: protejează împotriva accesului ocazional, nu împotriva unui dispozitiv cu root sau
  jailbreak. Pentru aceasta utilizați administrarea dispozitivelor (conformitate Intune, politică de PIN pentru dispozitiv).
- Sfat Intune/MDM: o politică de PIN sau biometrie pentru dispozitiv este o condiție prealabilă. Fără blocare a ecranului, aplicația refuză să
  activeze blocarea.

<a id="errors"></a>

## Mesaje de eroare

| Mesaj | Cauză tipică |
|---|---|
| Nume de utilizator sau parolă nevalide | Credențiale greșite (AADSTS50126) |
| Necesită autentificare multifactor | MFA impus (AADSTS50076/50079): utilizați conectarea prin browser |
| Accesul condiționat a blocat conectarea | AADSTS53003 și erori conexe |
| Lipsește consimțământul administratorului | AADSTS65001: acordați consimțământul administratorului |
| Secretul client este nevalid / a expirat | AADSTS7000215 / 7000222: introduceți valoarea secretului sau creați unul nou |
| ID-ul aplicației nu a fost găsit în acest chiriaș | AADSTS700016: verificați ID-ul clientului și chiriașul |
| Activați „Permitere fluxuri de client public” | AADSTS7000218: clientul public al chiriașului nu permite nume de utilizator și parolă |
| Dispozitivul nu a putut fi adăugat în grup | Grupul este dinamic, sau `GroupMember.ReadWrite.All` nu este acordată / nu este solicitată (comutatorul din setări), sau utilizatorul nu are dreptul de a modifica grupul |