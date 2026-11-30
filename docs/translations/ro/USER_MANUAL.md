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
| 1.0.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Traducerea manualului în limba engleză, versiunea 1.4.0. |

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
- Pentru metodele de conectare prin browser și cu aplicație enterprise: ID-ul chiriașului și ID-ul aplicației (client) al unei
  înregistrări de aplicație (consultați [ENTRA_SETUP.md](ENTRA_SETUP.md)). Celelalte metode nu necesită niciunul dintre ele.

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
| Android, iOS și Windows dintr-o singură bază de cod | Xamarin (nu mai este acceptat) | Power Apps | ✔ Flutter |
| Blocarea aplicației, 30 de limbi, demo offline | – | – | ✔ |

<a id="sec-2"></a>

## 2. Instalare

| Platformă | Cum |
|---|---|
| **Windows 10/11 (x64)** | Rulați `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` sau dezarhivați `AutopilotCompanion-1.1.0-Windows-x64.zip` și porniți `autopilot_companion.exe`. |
| **Android 7.0+** | Copiați `AutopilotCompanion-1.1.0-Android-debug.apk` pe telefon, deschideți-l și permiteți „Instalare aplicații necunoscute” pentru managerul dvs. de fișiere. Permiteți camera când o solicită scanerul. |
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

Acceptă MFA și Acces condiționat.

1. Introduceți **ID director (chiriaș)** și **ID aplicație (client)** ale înregistrării dvs. de aplicație.
2. Atingeți **Conectare cu Microsoft**. Se deschide browserul sistemului; conectați-vă și aprobați MFA.
3. Browserul revine în aplicație, care deschide spațiul de lucru.

Cele două ID-uri sunt reținute pe acest dispozitiv (nu sunt secrete). **Ștergere configurație** le elimină.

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
pagina de conectare. Unele metode afișează un indiciu, de exemplu că Microsoft descurajează utilizarea parolelor.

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

Spațiul de lucru are trei file: **Spațiu de lucru** (dispozitive), **Aplicații** (căutare aplicații, consultați mai jos) și **Conexiune**.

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
- Datele dispozitivelor sunt schimbate numai cu Microsoft Graph în chiriașul în care v-ați conectat.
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
| Aplicația de conectare nu este disponibilă în acest chiriaș. | Aplicația Microsoft Intune PowerShell nu este permisă în chiriaș. Solicitați ajutor administratorului sau utilizați conectarea prin browser. |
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

Dacă o problemă persistă, notați **ID cerere** afișat împreună cu erorile HTTP și transmiteți-l administratorului dvs.
Configurarea înregistrării aplicației este descrisă în [ENTRA_SETUP.md](ENTRA_SETUP.md).
