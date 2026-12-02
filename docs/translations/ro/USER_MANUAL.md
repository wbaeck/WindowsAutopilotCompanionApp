<a id="top"></a>

# Autopilot Companion – Manual de utilizare

| | |
|---|---|
| **Produs** | Aplicația Autopilot Companion (Android, iOS, Windows) |
| **Versiune** | 1.1.0 |
| **Limbi** | 30 de limbi, consultați [Limbă](#sec-9) și [traducerile](../README.md) |
| **Original în engleză** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Toate limbile** | [README.md](../README.md) |

**Istoricul documentului**

| Versiune | Data | Autor | Modificare |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Traducerea manualului în limba engleză, versiunea 1.4.0. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Actualizat pentru fila Înrolare, versiunea 1.5.0 a manualului în limba engleză. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Coada de înrolare: scanarea mai multor dispozitive, pornirea lor împreună, starea fiecărui dispozitiv, omiterea așteptării, eliminarea dispozitivelor (secțiunea 5.2, capturile de ecran 33–38); filă nouă Recente cu dispozitivele înrolate în ultimele 30 de minute până la 24 de ore sau în numărul de ore ales (secțiunea 5.3, capturile de ecran 39–40); utilizatorul demo Peter Parker (peter@contoso.com) și eticheta de grup Bern_DE. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Fila Recente: atingeți un dispozitiv pentru a vedea eticheta de grup, utilizatorul atribuit și grupurile (secțiunea 5.3, captura de ecran 41); versiunea 1.7.0 a manualului în limba engleză. |
| 1.9.0 | 2026-12-01 | Wolfgang Bäck                     | Scaner pentru codurile QR rotative: prezentarea părților, părțile lipsă, durata unei runde, începeți din nou, captură automată pe Windows (secțiunea 5.2); versiunea 1.9.0 a manualului în limba engleză. |
| 1.10.0 | 2026-12-02 | Wolfgang Bäck                     | Conectarea prin browser necesită doar numele de utilizator; înregistrarea de aplicație proprie este o secțiune opțională (secțiunea 3.1); versiunea 1.11.0 a manualului în limba engleză. |
Capturile de ecran arată interfața pe un telefon, dacă nu se specifică altfel. Ele sunt generate chiar din aplicație
(`tool/generate_manual_screenshots.ps1`), deci corespund versiunii curente.

Capturile de ecran arată interfața în limba engleză; denumirile butoanelor și ale câmpurilor din text sunt date în limba română, ca în aplicație.

---

<a id="contents"></a>

## Cuprins

1. [Ce face aplicația](#sec-1)
2. [Instalare](#sec-2)
3. [Conectare](#sec-3)
4. [Setări](#sec-4)
5. [Spațiu de lucru](#sec-5)
6. [Scanarea unui cod](#sec-6)
7. [Configurarea unui dispozitiv](#sec-7)
8. [Mod demo](#sec-8)
9. [Limbă](#sec-9)
10. [Confidențialitate și securitate](#sec-10)
11. [Depanare](#sec-11)

---

<a id="sec-1"></a>

## 1. Ce face aplicația

Autopilot Companion îi ajută pe specialiștii IT să pregătească dispozitivele Windows în timpul **preaprovizionării
Windows Autopilot (White Glove)**. Identificați un dispozitiv după codul QR, codul de bare sau numărul de serie și apoi, în Microsoft
Intune / Autopilot:

- modificați **numele planificat al dispozitivului** (numele computerului),
- modificați **eticheta de grup**,
- **atribuiți sau eliminați utilizatorul Autopilot**,
- consultați starea **Intune și Entra ID** a dispozitivului, doar pentru citire.

Aplicația nu pornește niciodată o implementare, o resigilare sau o repornire, iar un cod scanat nu modifică nimic de la sine.
Fiecare modificare necesită confirmarea dvs.

**De ce aveți nevoie**

- Un cont de serviciu Microsoft în chiriașul care deține dispozitivele, cu un rol Intune care poate administra
  dispozitive Windows Autopilot.
- Pentru metoda de conectare cu aplicație enterprise: ID-ul chiriașului și ID-ul aplicației (client) al unei
  înregistrări de aplicație (consultați [ENTRA_SETUP.md](ENTRA_SETUP.md)). Conectările utilizatorului (browser, cod,
  parolă) nu necesită niciunul dintre ele.

**Comparație cu cele două aplicații pe care se bazează aceasta**

Aplicația este succesoarea aplicației exemplu Xamarin arhivate
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) de la Microsoft și preia
funcțiile
[aplicației Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
de la Mike’s MDM Blog. „–” înseamnă că funcția nu este descrisă în sursa respectivă.

| Funcție | Exemplul Microsoft | Power Apps companion | Această aplicație |
|---|:---:|:---:|:---:|
| Conectare la propriul chiriaș | ✔ | ✔ | ✔ (4 metode, MFA) |
| Lucru într-un alt chiriaș (invitat / partener) | ✔ (ID chiriaș) | – | ✔ |
| Căutarea dispozitivelor după numărul de serie | ✔ | ✔ | ✔ |
| Scanarea codului QR de preaprovizionare | ✔ | ✔ | ✔ |
| Scanarea unui cod de bare cu număr de serie | – | ✔ | ✔ (și etichete cu numele dispozitivului) |
| Modificarea etichetei de grup | ✔ | ✔ | ✔ |
| Alegerea etichetei de grup dintr-o listă | – | ✔ | ✔ (listă verticală cu etichetele utilizate în Intune, etichete noi cu confirmare, [7.1](#sec-7-1)) |
| Modificarea numelui planificat al dispozitivului | ✔ | – | ✔ |
| Atribuirea, modificarea sau eliminarea utilizatorului | ✔ | ✔ | ✔ |
| Afișarea detaliilor dispozitivului Intune / Entra | – | ✔ | ✔ |
| Căutarea unei aplicații Intune după ID (depanare ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), și după nume |
| Înrolarea unui dispozitiv nou (hash hardware) cu etichetă de grup, utilizator și grupuri | numai scriptul `Get-WindowsAutopilotInfo -Online` | – | ✔ ([5.2](#sec-5-2)), prin coduri QR, așteaptă până la finalizare |
| Android, iOS și Windows dintr-o singură bază de cod | Xamarin (nu mai este acceptat) | Power Apps | ✔ Flutter |
| Blocarea aplicației, 30 de limbi, demo offline | – | – | ✔ |

<a id="sec-2"></a>

## 2. Instalare

| Platformă | Cum |
|---|---|
| **Windows 10/11 (x64)** | Rulați `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` sau dezarhivați `AutopilotCompanion-1.1.0-Windows-x64.zip` și porniți `autopilot_companion.exe`. |
| **Android 7.0+** | Copiați `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` pe telefon, deschideți-l și permiteți „Instalare aplicații necunoscute” pentru managerul dvs. de fișiere. Permiteți camera când o solicită scanerul. |
| **iOS** | Compilat cu Xcode pe un Mac și distribuit prin TestFlight sau App Store. |

Fișierele se află în folderul `dist`, împreună cu `SHA256SUMS.txt` pentru verificarea descărcărilor.

<a id="sec-3"></a>

## 3. Conectare

Pagina de conectare solicită detaliile metodei selectate. **Explorare demo offline** funcționează fără un
cont Microsoft ([mod demo](#sec-8)). Cele două butoane din dreapta sus schimbă
[limba](#sec-9) și deschid [setările](#sec-4).

| 1. Browser (recomandat) | 2. Cod (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Nume de utilizator și parolă** | **4. Aplicație enterprise** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

Linia **Autentificare: …** afișează metoda curentă. **Modificare** deschide setările.

Cardul începe cu titlul **Aplicație Companion pentru Microsoft Intune Autopilot**. La final, **Bazat pe** conduce la
aplicația exemplu Microsoft și la aplicația Power Apps companion pe care se bazează această aplicație (se deschid în browser). Aceasta este o
aplicație independentă de la Carecon și nu este afiliată cu Microsoft.

<a id="sec-3-1"></a>

### 3.1 Conectare utilizator (browser) – recomandat

Acceptă MFA și Acces condiționat. **Nu sunt necesare ID de chiriaș și ID de aplicație.**

1. Introduceți **Nume de utilizator (UPN)**, de exemplu `alex@contoso.com`. Chiriașul este determinat din domeniul
   acestuia.
2. Atingeți **Conectare cu Microsoft**. Pagina Microsoft se deschide în browser cu numele dvs. completat; introduceți
   parola și aprobați MFA.
3. Browserul revine în aplicație, care deschide spațiul de lucru.

Prima conectare într-un chiriaș necesită o singură dată consimțământul administratorului, consultați
[Configurarea Entra](ENTRA_SETUP.md). Numai dacă organizația dvs. blochează clientul Microsoft încorporat: deschideți
**Înregistrare de aplicație proprie (opțional)** și introduceți **ID director (chiriaș)** și **ID aplicație (client)**
ale înregistrării dvs. de aplicație. Aceste ID-uri sunt reținute pe acest dispozitiv (nu sunt secrete); **Ștergere
configurație** le elimină.

<a id="sec-3-2"></a>

### 3.2 Conectare utilizator cu cod (MFA)

Cea mai simplă metodă pentru conturile cu MFA. **Nu este necesar ID-ul chiriașului și nici ID-ul aplicației.**

1. Introduceți **Nume de utilizator (UPN)**, de exemplu `alex@contoso.com`, și atingeți **Conectare cu cod**.
2. O fereastră de dialog afișează un cod scurt și pagina Microsoft.
3. Atingeți **Deschidere pagină de conectare** sau deschideți pagina pe un alt dispozitiv, de exemplu pe telefon. Introduceți codul, conectați-vă și
   aprobați MFA. **Copiere cod** plasează codul în clipboard.
4. Aplicația se conectează singură de îndată ce terminați. **Anulare** oprește așteptarea. Codul este valabil 15 minute.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>

### 3.3 Nume de utilizator și parolă

Pentru chiriașii de test și conturile fără MFA. **Nu este necesar ID-ul chiriașului și nici ID-ul aplicației.**

1. Introduceți **Nume de utilizator (UPN)** (`nume@companie.com`) și **Parolă**. Pictograma ochi afișează sau ascunde parola.
2. Atingeți **Conectare cu Microsoft**.

**Dacă contul necesită MFA, aplicația continuă automat cu conectarea prin cod** și explică motivul:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft descurajează utilizarea parolelor în aplicații. Accesul condiționat poate bloca această metodă; utilizați atunci conectarea prin browser.

<a id="sec-3-4"></a>

### 3.4 Aplicație enterprise (secret client)

Aplicația acționează ca însăși înregistrarea de aplicație, fără un utilizator conectat.

1. Introduceți **ID-ul chiriașului**, **ID-ul aplicației (client)** și **valoarea secretului client** (nu ID-ul secretului).
2. Atingeți **Conectare cu aplicație enterprise**.

Utilizați o înregistrare dedicată, cu privilegii minime, și rotiți secretul în mod regulat.

<a id="sec-3-5"></a>

### 3.5 Erori de introducere

Câmpurile lipsă sau greșite sunt marcate înainte ca ceva să fie trimis la Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Pe un desktop sau pe o tabletă, pagina afișează un panou suplimentar lângă formular:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>

## 4. Setări

Deschideți setările cu pictograma roată dințată din pagina de conectare (sau **Modificare** în linia *Autentificare*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Metodă de autentificare** – selectați una dintre cele patru metode. Alegerea este salvată imediat și utilizată de
pagina de conectare. Unele metode afișează un indiciu, de exemplu că Microsoft descurajează utilizarea parolelor. Cu conectarea prin browser,
comutatorul **Adăugare dispozitive noi în grupuri** solicită suplimentar permisiunile `Group.Read.All` și
`GroupMember.ReadWrite.All` (necesită consimțământul administratorului; dezactivat implicit, astfel încât conectările existente să continue să funcționeze).

**Credențiale**

- **Salvare credențiale pe acest dispozitiv** este **dezactivată implicit**. Când este activată și o conectare a reușit, aplicația
  stochează numele de utilizator, parola sau secretul client criptat în depozitul de chei al sistemului (Keychain pe iOS,
  Keystore pe Android, Credential Manager pe Windows). Ele sunt completate din nou la următoarea pornire.
- La conectarea prin cod se stochează numai numele de utilizator. Conectarea prin browser nu stochează niciodată o parolă.
- **Ștergere credențiale salvate** elimină totul. Dezactivarea opțiunii le șterge, de asemenea.

**Limbă** – alegeți limba aplicației (consultați [Limbă](#sec-9)).

<a id="sec-4-1"></a>

### 4.1 Protecția aplicației (deblocare biometrică)

Puteți solicita o amprentă, o scanare facială sau PIN-ul dispozitivului de fiecare dată când se deschide aplicația. Astfel, credențialele salvate
rămân blocate în spatele identității dvs. de pe dispozitiv, chiar dacă altcineva ține telefonul sau PC-ul deblocat.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Deschideți **Setări → Protecția aplicației** și activați **Deblocare cu biometrie**. Sistemul vă solicită să vă confirmați
   identitatea o singură dată. Dezactivarea blocării necesită aceeași confirmare.
2. Alegeți **Blocare aplicație**: *Imediat la părăsirea aplicației*, *După 1 minut* (implicit), *După 5 minute* sau
   *După 15 minute*. Aplicația se blochează din nou când reveniți după acest interval.
3. Când blocarea este activată, aplicația pornește cu **ecranul de blocare**. Solicitarea sistemului apare singură; atingeți **Deblocare**
   pentru a o afișa din nou. Nimic din aplicație, inclusiv credențialele salvate, nu este încărcat înainte de deblocare.
4. Pe Android și iOS, conținutul aplicației este ascuns cât timp aplicația este în fundal sau în comutatorul de aplicații.
   Pe Windows, aplicația se blochează când este minimizată mai mult decât intervalul ales.

Note:

- Blocarea funcționează cu **Face ID / Touch ID** (iOS), **amprentă / față / PIN / model** (Android) și
  **Windows Hello** (Windows). PIN-ul sau parola dispozitivului este întotdeauna acceptat ca alternativă, astfel că un senzor defect nu
  vă va bloca niciodată accesul. Dacă dispozitivul nu are blocare a ecranului sau biometrie configurată, comutatorul afișează în schimb un mesaj.
- Aplicația nu vede și nu stochează niciodată date biometrice. Verificarea este efectuată de sistemul de operare.
- Conectarea, solicitarea permisiunii pentru cameră și selectorul de imagini nu declanșează blocarea.
- Dacă nu mai puteți debloca aplicația (de exemplu, blocarea ecranului dispozitivului a fost eliminată), atingeți
  **Nu puteți debloca? Resetați aplicația** pe ecranul de blocare. După o confirmare, aceasta **șterge** credențialele salvate, ID-urile
  salvate ale chiriașului și aplicației și setarea de blocare. Nu le deschide niciodată. Limba și metoda de conectare sunt păstrate.
- Blocarea protejează împotriva accesului ocazional. Nu protejează împotriva unui dispozitiv cu root sau jailbreak.
- Sfat: când activați **Salvare credențiale**, pagina de setări vă amintește să activați și blocarea aplicației.

<a id="sec-5"></a>

## 5. Spațiu de lucru

După conectare, spațiul de lucru afișează dispozitivele Autopilot ale chiriașului dvs.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Antet**: meniul de limbă, notificarea de confidențialitate și **Încheiere sesiune aplicație** (pictograma cu săgeată). Încheierea sesiunii
  șterge jetoanele din memorie. **Nu** vă deconectează de la Windows sau de la contul dvs. Microsoft din browser.
- **Scanare cod dispozitiv** pornește [scanerul](#sec-6).
- **Dispozitive Autopilot**: atingeți un dispozitiv pentru a-l [configura](#sec-7). **Reîncărcare dispozitive** (săgeată
  circulară) sau trageți lista în jos pentru a o actualiza. **Încărcare mai multe dispozitive** încarcă pagina următoare.
- **Căutare număr de serie**: tastați o parte din numărul de serie și apăsați săgeata sau Enter.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

Spațiul de lucru are cinci file: **Spațiu de lucru** (dispozitive), **Înrolare** (dispozitive noi, consultați [5.2](#sec-5-2)),
**Recente** (dispozitive înrolate recent, consultați [5.3](#sec-5-3)), **Aplicații** (căutare aplicații, consultați mai jos) și **Conexiune**.

<a id="sec-5-1"></a>

### 5.1 Aplicații: căutarea unei aplicații Intune

Fila **Aplicații** răspunde la întrebarea „ce aplicație se află în spatele acestui ID?”. Jurnalul Intune Management Extension și
depanarea Enrollment Status Page (ESP) denumesc aplicațiile numai după ID, de exemplu atunci când o aplicație nu reușește să se instaleze
în timpul Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Tastați sau lipiți un **ID de aplicație** (GUID) sau o parte din **numele aplicației** ori al editorului. Pictograma clipboard lipește textul
   și efectuează căutarea imediat. Dacă lipiți o linie întreagă de jurnal, se utilizează primul GUID din ea.
2. Atingeți săgeata sau apăsați Enter. Un ID afișează acea aplicație. Un nume afișează până la 50 de aplicații potrivite, sortate după nume.
3. Fiecare rezultat afișează numele, editorul, tipul (de exemplu `win32LobApp`), dacă este atribuită, starea, ID-ul
   aplicației (selectați textul sau atingeți **Copiere ID aplicație**), datele și începutul descrierii.

Căutarea este doar pentru citire. Necesită permisiunea Intune de citire a aplicațiilor
(`DeviceManagementApps.Read.All`, consultați [ENTRA_SETUP.md](ENTRA_SETUP.md)). Modul demo conține trei aplicații fictive,
de exemplu cu ID-ul `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

Fila **Conexiune** afișează chiriașul, contul și ce poate și ce nu poate face aplicația:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Pe un ecran lat, filele se mută într-o bară laterală:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>

### 5.2 Înrolarea dispozitivelor noi

Fila **Înrolare** înregistrează un dispozitiv complet nou în Windows Autopilot, ca `Get-WindowsAutopilotInfo -Online`, dar
fără conectare pe dispozitivul nou: dispozitivul afișează hash-ul hardware sub formă de coduri QR, iar aplicația le citește cu
camera, importă dispozitivul în Intune și așteaptă până când totul este gata.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

Fila conține instrucțiunile pas cu pas, cu comenzi care pot fi copiate:

1. **Deschideți o fereastră de comandă pe dispozitivul nou.** În timpul configurării Windows (OOBE) apăsați Shift+F10, apoi tastați
   `powershell`. Pe un dispozitiv deja pornit, deschideți Windows PowerShell ca administrator.
2. **Instalați scriptul.** Rulați `Set-ExecutionPolicy Bypass -Scope Process -Force` și
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Generați hash-ul hardware.** Rulați
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   Scriptul citește hash-ul și îl afișează ca o serie de coduri QR într-o fereastră. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` și `-AddToGroup` sunt opționale și sunt incluse în codurile QR; le puteți alege și în
   aplicație. Parametrul `-QRCode` este nou în scriptul comunității
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Până când este publicat în PowerShell Gallery, descărcați
   scriptul `Community Version/get-windowsautopilotinfocommunity.ps1` din ramura `feature/qrcode-for-companion-app`
   a `wbaeck/WindowsAutopilotInfo` și rulați-l din fișier.
4. **Scanați hash-ul hardware.** Atingeți **Scanare hash hardware** și îndreptați camera spre coduri. Un hash hardware
   nu încape într-un singur cod QR, deci fereastra afișează părțile una după alta. Ordinea nu contează, iar codurile
   repetate sunt ignorate; o bară de progres arată câte părți au fost citite.
5. **Atribuiți eticheta de grup, utilizatorul principal și grupurile** (consultați mai jos) și atingeți **Adăugare în coadă**. Repetați pașii 3–5 pentru fiecare
   dispozitiv suplimentar: **coada** colectează toate dispozitivele scanate.
6. **Porniți coada și așteptați finalizarea.** Toate dispozitivele din coadă sunt importate și înrolate în același timp.
   Coada afișează starea fiecărui dispozitiv (consultați mai jos). Puteți omite așteptarea sau părăsi pagina.
7. **Reporniți și continuați cu Autopilot.** Când coada indică **Gata** pentru un dispozitiv, reporniți dispozitivul respectiv
   (`Restart-Computer` / `shutdown /r /t 0`) și continuați cu implementarea Autopilot.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Un hash hardware are aproximativ 4.000 de caractere sau mai mult, așa că scriptul afișează în buclă până la aproximativ unsprezece coduri QR, unul după altul, fiecare timp de 1 secundă în mod implicit (`-QRDelay`). Țineți camera îndreptată spre ecran până când sunt colectate toate părțile. Scanerul afișează o prezentare numerotată a părților (părțile colectate devin verzi), listează numerele care mai lipsesc și indică cât durează o rundă (de exemplu, 11 coduri durează aproximativ 11 secunde la viteza implicită). Puteți începe de la orice cod, ordinea nu contează. Pe Windows, camera face singură poze aproximativ în fiecare secundă; pe telefoane, o vibrație scurtă confirmă fiecare parte nouă. **Începeți din nou** uită părțile colectate (acest lucru se întâmplă automat și atunci când scanați codurile altui dispozitiv).

Scanerul are aceleași intrări ca în [Scanarea unui cod](#sec-6): cameră live pe Android și iOS, captură statică pe
Windows, **Import imagine**, precum și text introdus de la tastatură sau lipit. În plus, **Import fișier CSV** citește fișierul pe care
`Get-WindowsAutopilotInfo -OutputFile` îl scrie (cu sau fără antet, inclusiv coloanele **Group Tag** și **Assigned User**),
și puteți lipi textul CSV.

**Setările dispozitivului nou**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Etichetă de grup**: lista verticală cu etichetele utilizate în Intune, exact ca în [7.1](#sec-7-1). O etichetă de grup care a
  venit cu codurile QR și este nouă pentru chiriaș **nu** este selectată automat: atingeți **Verificare etichetă nouă** și
  confirmați-o.
- **Utilizator principal**: **Selectare utilizator** caută în chiriaș. Un utilizator din codurile QR este căutat după UPN-ul său.
- **Grupuri**: **Adăugare grup** caută grupuri de securitate după nume. Dispozitivul este adăugat în ele după ce este înregistrat.
  Grupurile cu membri dinamici și grupurile Microsoft 365 nu sunt oferite, deoarece nu pot primi dispozitive direct.
- Numele planificat al dispozitivului din `-AssignedComputerName` este afișat și setat după înregistrare.
- Numele din codurile QR care nu există în chiriaș sunt listate și puteți alege din nou.

Atingeți **Adăugare în coadă**. Încă nu se trimite nimic la Microsoft: dispozitivul doar așteaptă în coadă. Un mesaj confirmă că
dispozitivul a fost adăugat, iar fila **Înrolare** afișează coada cu numărul de dispozitive pe stare. Un număr de serie poate fi
în coadă o singură dată.

**Coada de înrolare**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Scanați câte dispozitive doriți și adăugați-le în coadă. **Deschidere coadă** afișează toate dispozitivele; **Pornire toate (n)** pornește
dispozitivele care așteaptă.

- **Pornire**: o casetă de dialog cere confirmarea (captura de ecran 35). Abia apoi hash-urile hardware sunt importate în Windows
  Autopilot al chiriașului. Dispozitivele sunt procesate **în paralel**, cel mult zece în același timp; celelalte așteaptă un loc liber.
- **Starea fiecărui dispozitiv**: fiecare dispozitiv își afișează starea – *În coadă*, *În curs* cu pasul curent
  („Pasul 2 din 7: Importul hash-ului hardware” și o bară de progres), *Gata*, *Înregistrat*, *Necesită atenție*, *Eșuat* sau
  *Oprit*. Atingeți un dispozitiv pentru a vedea eticheta de grup, utilizatorul, grupurile și toți cei șapte pași cu starea și problemele lor.
  Un rezumat din partea de sus numără dispozitivele pe stare.
- **Omiterea așteptării**: **Așteptarea profilului de implementare** (comutator) stabilește dacă un dispozitiv așteaptă până când profilul de
  implementare este atribuit. Dezactivat, un dispozitiv este **Înregistrat** imediat ce este importat și alegerile dvs.
  sunt aplicate. **Nu mai aștepta** (per dispozitiv) și **Nu mai aștepta (toate dispozitivele)** încheie așteptarea obiectului
  Entra sau a profilului pentru dispozitivele care așteaptă chiar acum. Puteți și să părăsiți pagina cozii și să lucrați mai departe:
  înrolările continuă în fundal cât timp aplicația rămâne deschisă.
- **Eliminare**: pictograma coș (**Eliminare din coadă**) elimină un dispozitiv, **Eliminare toate** golește coada. Ambele cer confirmare
  (captura de ecran 38). O înrolare în curs este oprită după cererea curentă; un dispozitiv deja importat rămâne
  înregistrat în Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

Pașii unui dispozitiv sunt: verificarea că numărul de serie nu este încă înregistrat, importul hash-ului hardware, așteptarea
înregistrării Autopilot, setarea etichetei de grup și a numelui dispozitivului, atribuirea utilizatorului, adăugarea dispozitivului în grupuri și așteptarea
profilului de implementare. Primii trei pași trebuie să reușească; dacă un dispozitiv eșuează la ei, este marcat **Eșuat**, iar celelalte
dispozitive merg mai departe. Dacă un pas ulterior eșuează (de exemplu un grup), problema este afișată la acel pas, iar dispozitivul se încheie ca
**Necesită atenție**.

Când toate dispozitivele sunt finalizate și fiecare este **Gata** sau **Înregistrat**, coada indică **Toate dispozitivele sunt gata**: reporniți
dispozitivele noi și continuați cu Autopilot. Altfel indică **Înrolare finalizată cu probleme**; deschideți dispozitivele
care necesită atenție, folosiți **Deschidere pagină dispozitiv** pentru a corecta restul și **Așteptare profil din nou** pentru a aștepta din nou
(profilul poate dura mai mult pentru grupurile dinamice). Importul și atribuirile sunt procese lente la Microsoft;
durate de câteva minute sunt normale. Coada este păstrată numai în memorie: este din nou goală după ce încheiați sesiunea aplicației,
iar hash-urile hardware nu sunt niciodată scrise pe disc.

Permisiuni: importul necesită `DeviceManagementServiceConfig.ReadWrite.All`. Pentru a căuta grupuri și a adăuga dispozitive în ele, conectarea prin browser
necesită suplimentar `Group.Read.All` și `GroupMember.ReadWrite.All`; acestea sunt solicitate numai când activați
**Setări → Adăugare dispozitive noi în grupuri**, deoarece necesită consimțământul administratorului (consultați [ENTRA_SETUP.md](ENTRA_SETUP.md)).
Modul demo are un buton **Folosiți un hash hardware exemplu (demo)** care adaugă în coadă un dispozitiv fictiv (utilizatorul Peter Parker,
peter@contoso.com, eticheta de grup Bern_DE); apăsați-l de mai multe ori pentru a pune în coadă mai multe dispozitive.

<a id="sec-5-3"></a>

### 5.3 Dispozitive înrolate recent

Fila **Recente** listează dispozitivele care s-au înrolat în Intune într-o perioadă, cel mai nou primul. Ajută la verificarea faptului că
dispozitivele unui lot au ajuns cu adevărat, de exemplu după ce le-ați repornit pentru Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Alegeți **30 min**, **1 h**, **4 h**, **12 h** sau **24 h**, ori **Personalizat**, introduceți un număr întreg de ore (de la 1 la 720) și
  atingeți **Afișare**. **Reîmprospătare** (săgeată circulară) încarcă lista din nou.
- Fiecare dispozitiv afișează numele, numărul de serie, utilizatorul, producătorul, modelul, versiunea sistemului de operare, momentul înrolării
  (de exemplu „acum 5 min”) și starea de conformitate.
- Atingeți un dispozitiv pentru a deschide **Detalii dispozitiv** (captura de ecran 41): numărul de serie, hardware-ul, sistemul de operare și momentul înrolării din Intune și, din Autopilot, **Eticheta de grup** și utilizatorul atribuit (utilizatorul principal din Intune, dacă Autopilot nu are unul), plus **Grupurile** din care face parte dispozitivul. Un dispozitiv care nu este înregistrat în Autopilot indică acest lucru. Citirea grupurilor necesită permisiunea Graph `Group.Read.All` (consultați **Setări → Adăugare dispozitive noi în grupuri**); fără ea, pagina afișează un indiciu și restul detaliilor.

<a id="sec-6"></a>

## 6. Scanarea unui cod

Scanerul citește coduri QR (de exemplu codul de preaprovizionare Autopilot), coduri de bare (număr de serie) și
etichete cu numele dispozitivului.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Sursă | Cum |
|---|---|
| **Cameră** | Atingeți **Pornire cameră** și permiteți camera. Pe Android și iOS codul este detectat automat. Pe Windows atingeți **Captură și decodare**. **Oprire cameră** o oprește. |
| **Imagine** | **Import imagine** citește o imagine PNG sau JPEG (până la 20 MB). |
| **Scaner hardware / tastatură** | Scanerele USB și Bluetooth tastează în **Conținut cod** și se încheie de obicei cu Enter. De asemenea, puteți tasta textul și atinge **Utilizare text**. |

Imaginile sunt decodate pe dispozitiv și nu sunt niciodată încărcate. Camera pornește numai după ce atingeți butonul.

**După o scanare din spațiul de lucru**, aplicația afișează ce a găsit și întreabă înainte de a căuta:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Atingeți **Căutare dispozitiv**. Un cod cu un ID Autopilot deschide acel dispozitiv. Un număr de serie deschide dispozitivul cu exact
acel număr de serie. Un cod al unui alt chiriaș este respins. Adresele web din coduri nu sunt niciodată deschise.

<a id="sec-7"></a>

## 7. Configurarea unui dispozitiv

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Nume planificat al dispozitivului Windows** – numele atribuit dispozitivului în timpul implementării. Gol înseamnă că profilul de
   implementare denumește dispozitivul. 1–15 litere, cifre sau cratime, nu numai cifre. Pictograma QR din câmp citește
   numele de pe o etichetă.
2. **Etichetă de grup** – o listă verticală. Consultați [Eticheta de grup](#sec-7-1) mai jos.
3. Atingeți **Verificare și salvare modificări**. Un rezumat afișează valorile vechi și noi. Confirmați cu **Confirmare modificare**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft aplică modificările Autopilot cu întârziere. Câmpurile rămân blocate; atingeți **Reîncărcare stare cloud** după o
   scurtă așteptare și verificați valorile. Dacă altcineva a modificat între timp dispozitivul, aplicația se oprește și vă solicită să reîncărcați.

<a id="sec-7-1"></a>

### 7.1 Eticheta de grup

Eticheta de grup nu se tastează. Câmpul **Etichetă de grup** este o listă verticală cu etichetele de grup pe care dispozitivele Autopilot
din chiriașul dvs. le utilizează deja în Intune (încărcate la deschiderea paginii, sortate după nume). Lista afișează și eticheta
proprie a dispozitivului.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Selectați o etichetă** din listă. Pot fi selectate numai etichetele care sunt deja utilizate.
- **Eliminați eticheta** cu prima intrare, **Fără etichetă de grup**.
- **Adăugați o etichetă nouă** cu **Adăugare etichetă de grup nouă**. Introduceți numele (până la 128 de caractere, fără caractere de control)
  și atingeți **Continuare**. Aplicația întreabă apoi **Creați o etichetă de grup nouă?** și indică eticheta. Abia după ce confirmați cu
  **Creare etichetă** este selectată. Apare ca *nume (nouă)* până când este salvată. Dacă numele există deja (chiar și cu alte
  majuscule sau minuscule), este selectată eticheta existentă și nu se adresează nicio întrebare.
- Nu se scrie încă nimic. Modificarea, inclusiv o etichetă nouă, se aplică numai cu **Verificare și salvare modificări** și confirmarea acesteia.
- Cât timp lista se încarcă, câmpul este dezactivat. Dacă nu poate fi încărcată, eroarea este afișată cu **Reîncărcare etichete de grup**;
  puteți totuși să eliminați eticheta sau să adăugați una nouă, cu confirmare.

Verificați cu atenție ortografia unei etichete noi: grupurile dinamice de dispozitive și atribuirile Autopilot depind de ea.
Ce dispozitive poate modifica fiecare utilizator este stabilit de rolurile Intune și de etichetele de domeniu ale contului dvs., nu de această listă.

**Utilizator Autopilot** – **Selectare utilizator** caută în chiriaș după nume sau prefix UPN (cel mult 25 de rezultate). **Eliminare atribuire**
șterge utilizatorul. Ambele solicită confirmare.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Identitate și starea curentă de administrare** afișează ID-ul Autopilot, numărul de serie (doar citire) și, când sunt disponibile,
înregistrările Intune și Entra ID. Acestea pot lipsi în timpul preaprovizionării, ceea ce este normal.

Modificările de aici nu redenumesc un dispozitiv Windows deja administrat și nu schimbă utilizatorul principal din Intune.

<a id="sec-8"></a>

## 8. Mod demo

**Explorare demo offline** deschide spațiul de lucru cu două dispozitive fictive. Nimic nu este trimis la Microsoft, iar
modificările rămân în memorie până părăsiți modul demo. Utilizați-l pentru a încerca aplicația, pentru instruire sau pentru verificarea în magazin.
Ecranele demo afișează un banner **DEMO**.

<a id="sec-9"></a>

## 9. Limbă

Aplicația urmează limba dispozitivului și acceptă 30 de limbi: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română și ਪੰਜਾਬੀ.
Celelalte limbi afișează engleza. Araba, persana și urdu se scriu de la dreapta la stânga, iar întreaga machetă este oglindită.
Schimbați limba cu pictograma de traducere (sau în setări). Lista poate fi derulată:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Implicit sistem** revine la limba dispozitivului. Alegerea este reținută. Pe Android 13+ și iOS puteți, de asemenea, să
setați limba pentru fiecare aplicație în setările sistemului.

<a id="sec-10"></a>

## 10. Confidențialitate și securitate

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Imaginile sunt procesate pe dispozitiv și nu sunt niciodată încărcate. Fără reclame, fără analiză.
- Datele dispozitivelor sunt schimbate numai cu Microsoft Graph în chiriașul în care v-ați conectat. Hash-ul hardware al unui dispozitiv
  nou este trimis la Microsoft Graph numai după ce porniți coada de înrolare.
- Jetoanele și datele dispozitivelor rămân în memorie și sunt eliminate la încheierea sesiunii aplicației.
- Numai ID-ul chiriașului, ID-ul aplicației și limba sunt stocate în text clar. Parolele și secretele client sunt stocate
  numai dacă activați **Salvare credențiale**, și atunci numai în depozitul de chei al sistemului de operare.
- **Blocarea aplicației** opțională ([4.1](#sec-4-1)) permite sistemului de operare să vă verifice prin
  amprentă, față sau PIN-ul dispozitivului înainte de deschiderea aplicației. Datele biometrice nu ajung niciodată la aplicație.
- Conectarea utilizează paginile Microsoft (browser sau cod). Pagina de cod se deschide numai pentru adrese HTTPS Microsoft.
- **Confidențialitate** afișează oricând notificarea, împreună cu licențele open source.

<a id="sec-11"></a>

## 11. Depanare

| Mesaj | Ce trebuie făcut |
|---|---|
| Nume de utilizator sau parolă nevalide. | Verificați contul. Încercați conectarea prin browser sau prin cod. |
| Acest cont necesită autentificare multifactor… | Utilizați **Conectare utilizator cu cod (MFA)** sau conectarea prin browser. |
| O politică de Acces condiționat a blocat conectarea. | Organizația dvs. blochează această metodă. Utilizați conectarea prin browser cu înregistrarea dvs. de aplicație. |
| Aplicația de conectare nu este disponibilă în acest chiriaș. | Aplicația Microsoft Graph Command Line Tools nu este permisă în chiriaș. Solicitați ajutor administratorului sau utilizați conectarea prin browser. |
| Lipsește consimțământul pentru permisiunile aplicației. | Un administrator trebuie să acorde consimțământul administratorului. |
| Chiriașul nu a fost găsit. | Verificați domeniul din numele de utilizator sau ID-ul chiriașului. |
| Introduceți numele de utilizator în forma nume@companie.com… | Chiriașul este determinat din domeniul numelui de utilizator. |
| Codul a expirat… / Conectarea a fost refuzată. | Reîncepeți conectarea prin cod. |
| Secretul client este nevalid / a expirat. | Introduceți **valoarea** secretului, nu ID-ul secretului, sau creați un secret nou. |
| HTTP 403: Permisiune lipsă… | Contul nu are un rol Intune sau lipsește consimțământul administratorului. |
| HTTP 404: Dispozitivul nu a fost găsit… | Cod greșit sau chiriaș greșit. |
| HTTP 429: Microsoft limitează cererile… | Așteptați numărul de secunde afișat și reîncercați. |
| Acest cod QR aparține unui alt chiriaș. | Sunteți conectat la un alt chiriaș decât cel din codul QR. |
| Nu s-a găsit niciun cod QR sau cod de bare lizibil. | Apropiați-vă, evitați reflexiile sau tastați numărul de serie. |
| Camera nu este disponibilă. | Permiteți camera în setările sistemului sau utilizați **Import imagine** / introducerea manuală. |
| Credențialele nu au putut fi salvate sau citite în siguranță pe acest dispozitiv. | Depozitul de chei al dispozitivului este blocat sau indisponibil. Dezactivați **Salvare credențiale** sau deblocați dispozitivul. |
| Pe acest dispozitiv nu este configurată nicio amprentă, față sau blocare a ecranului… | Configurați o blocare a ecranului sau biometria în setările dispozitivului, apoi activați din nou blocarea aplicației. |
| Prea multe încercări eșuate… | Așteptați puțin sau deblocați dispozitivul cu PIN-ul, apoi atingeți din nou **Deblocare**. |
| Identitatea nu a putut fi verificată. | Atingeți **Deblocare** și încercați din nou. Utilizați PIN-ul dispozitivului dacă senzorul continuă să eșueze. |
| Introduceți un ID de aplicație (GUID) sau cel puțin două caractere din numele aplicației. | Căutarea de aplicații necesită un GUID complet sau cel puțin două caractere din nume. |
| Nu s-a găsit nicio aplicație / Nu s-a găsit nicio aplicație Intune cu acest ID. | Verificați ID-ul și chiriașul. Numele sunt căutate în numele aplicației și în editor. |
| HTTP 403 în fila **Aplicații**. | Contului sau înregistrării aplicației îi lipsește `DeviceManagementApps.Read.All` sau un rol Intune care poate citi aplicații. |
| Etichetele de grup nu au putut fi încărcate (eroare cu **Reîncărcare etichete de grup**). | Verificați conexiunea și permisiunea Intune, apoi atingeți **Reîncărcare etichete de grup**. Eliminarea etichetei sau adăugarea uneia noi funcționează în continuare. |
| Nu mai pot debloca aplicația. | Atingeți **Nu puteți debloca? Resetați aplicația** pe ecranul de blocare (șterge credențialele și ID-urile salvate). |
| Acestea nu sunt date de hash hardware din Get-WindowsAutopilotInfo. / Hash-ul hardware este incomplet… | Textul nu este o parte de cod QR sau un CSV al scriptului. Scanați codurile QR afișate de `-QRCode` sau importați CSV-ul din `-OutputFile`. |
| Părțile scanate nu se potrivesc. | Un cod a fost deteriorat sau aparține altui dispozitiv. Scanați seria din nou de la început. |
| Un dispozitiv cu numărul de serie … este deja înregistrat în Autopilot. | Dispozitivul există deja. Deschideți-l în lista de dispozitive în loc să îl înrolați din nou. |
| Dispozitivul … este deja în coadă. | Fiecare număr de serie poate fi în coadă o singură dată. Deschideți coada pentru a-l vedea sau eliminați-l mai întâi. |
| Introduceți un număr întreg de ore între 1 și 720. | Perioada personalizată a filei **Recente** trebuie să fie între 1 și 720 de ore. |
| Microsoft a respins hash-ul hardware… (cod …) | Microsoft a refuzat importul, de exemplu pentru că hash-ul aparține altui chiriaș. Verificați codul în documentația Microsoft. |
| A durat prea mult. Importul poate fi totuși finalizat… | Microsoft este lent. Verificați lista de dispozitive după câteva minute. |
| Dispozitivul nu a putut fi adăugat în grup… | Grupul este dinamic, sau conectarea nu are `GroupMember.ReadWrite.All` (activați **Adăugare dispozitive noi în grupuri** în setări și conectați-vă din nou), sau nu aveți dreptul de a modifica acest grup. |
| Obiectul de dispozitiv Entra nu există încă… | Înregistrarea nu este finalizată. Adăugați grupurile mai târziu, pe pagina dispozitivului sau în Entra. |

Dacă o problemă persistă, notați **ID cerere** afișat împreună cu erorile HTTP și transmiteți-l administratorului dvs.
Configurarea înregistrării aplicației este descrisă în [ENTRA_SETUP.md](ENTRA_SETUP.md).
