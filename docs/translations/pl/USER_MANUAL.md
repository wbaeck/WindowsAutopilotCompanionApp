<a id="top"></a>

# Autopilot Companion – Instrukcja obsługi

| | |
|---|---|
| **Produkt** | Aplikacja Autopilot Companion (Android, iOS, Windows) |
| **Wersja** | 1.1.0 |
| **Języki** | 30 języków, zobacz [Język](#sec-9) oraz [tłumaczenia](../README.md) |
| **Oryginał angielski** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Wszystkie języki** | [README.md](../README.md) |

**Historia dokumentu**

| Wersja | Data | Autor | Zmiana |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Tłumaczenie angielskiej instrukcji w wersji 1.4.0. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Zaktualizowano pod kątem karty Rejestracja, angielska instrukcja w wersji 1.5.0. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Kolejka rejestracji: skanowanie kilku urządzeń, uruchamianie ich razem, stan każdego urządzenia, pomijanie oczekiwania, usuwanie urządzeń (sekcja 5.2, zrzuty ekranu 33–38); nowa karta Ostatnie z urządzeniami zarejestrowanymi w ciągu ostatnich 30 minut do 24 godzin lub własnej liczby godzin (sekcja 5.3, zrzuty ekranu 39–40); użytkownik demo Peter Parker (peter@contoso.com) i tag grupy Bern_DE. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Karta Ostatnie: dotknięcie urządzenia pokazuje jego tag grupy, przypisanego użytkownika i grupy (sekcja 5.3, zrzut ekranu 41); angielska instrukcja w wersji 1.7.0. |
| 1.9.0 | 2026-12-01 | Wolfgang Bäck                     | Skaner wirujących kodów QR: przegląd części, brakujące części, czas jednej rundy, zacznij od nowa, automatyczne przechwytywanie w systemie Windows (sekcja 5.2); angielska instrukcja w wersji 1.9.0. |
| 1.10.0 | 2026-12-02 | Wolfgang Bäck                     | Logowanie przez przeglądarkę wymaga tylko nazwy użytkownika; własna rejestracja aplikacji jest sekcją opcjonalną (sekcja 3.1); angielska instrukcja w wersji 1.11.0. |
Zrzuty ekranu przedstawiają interfejs w języku angielskim na telefonie, o ile nie zaznaczono inaczej. Są generowane z samej aplikacji
(`tool/generate_manual_screenshots.ps1`), więc odpowiadają bieżącej wersji.
Zrzuty ekranu pokazują interfejs w języku angielskim; nazwy przycisków i pól w tekście podano w języku polskim, tak jak w aplikacji.

---

<a id="contents"></a>

## Spis treści

1. [Co robi aplikacja](#sec-1)
2. [Instalacja](#sec-2)
3. [Logowanie](#sec-3)
4. [Ustawienia](#sec-4)
5. [Obszar roboczy](#sec-5)
6. [Skanowanie kodu](#sec-6)
7. [Konfiguracja urządzenia](#sec-7)
8. [Tryb demo](#sec-8)
9. [Język](#sec-9)
10. [Prywatność i bezpieczeństwo](#sec-10)
11. [Rozwiązywanie problemów](#sec-11)

---

<a id="sec-1"></a>

## 1. Co robi aplikacja

Autopilot Companion pomaga pracownikom IT przygotowywać urządzenia z systemem Windows podczas **wstępnej aprowizacji Windows Autopilot
(White Glove)**. Identyfikujesz urządzenie na podstawie kodu QR, kodu kreskowego lub numeru seryjnego, a następnie w Microsoft
Intune / Autopilot możesz:

- zmienić **planowaną nazwę urządzenia** (nazwę komputera),
- zmienić **tag grupy**,
- **przypisać lub usunąć użytkownika Autopilot**,
- wyświetlić stan urządzenia w **Intune i Entra ID** (tylko do odczytu).

Aplikacja nigdy nie uruchamia wdrożenia, ponownego zapieczętowania (reseal) ani ponownego uruchomienia, a zeskanowany kod sam niczego nie zmienia.
Każda zmiana wymaga Twojego potwierdzenia.

**Czego potrzebujesz**

- Konta służbowego Microsoft w dzierżawie, do której należą urządzenia, z rolą Intune umożliwiającą zarządzanie
  urządzeniami Windows Autopilot.
- Dla metody logowania przez aplikację firmową: identyfikatora dzierżawy oraz identyfikatora aplikacji (klienta)
  rejestracji aplikacji (zobacz [ENTRA_SETUP.md](ENTRA_SETUP.md)). Logowania użytkownika (przeglądarka, kod, hasło) nie
  wymagają żadnego z nich.

**Porównanie z dwiema aplikacjami, na których oparto to rozwiązanie**

Aplikacja jest następcą zarchiwizowanej przykładowej aplikacji Xamarin
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) od Microsoft i przejmuje
funkcje
[aplikacji towarzyszącej w Power Apps](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
z bloga Mike’s MDM Blog. Znak „–” oznacza, że funkcja nie jest opisana w tym źródle.

| Funkcja | Przykład Microsoft | Aplikacja Power Apps | Ta aplikacja |
|---|:---:|:---:|:---:|
| Logowanie do własnej dzierżawy | ✔ | ✔ | ✔ (4 metody, MFA) |
| Praca w innej dzierżawie (gość / partner) | ✔ (identyfikator dzierżawy) | – | ✔ |
| Wyszukiwanie urządzeń według numeru seryjnego | ✔ | ✔ | ✔ |
| Skanowanie kodu QR wstępnej aprowizacji | ✔ | ✔ | ✔ |
| Skanowanie kodu kreskowego z numerem seryjnym | – | ✔ | ✔ (także etykiet z nazwą urządzenia) |
| Zmiana tagu grupy | ✔ | ✔ | ✔ |
| Wybór tagu grupy z listy | – | ✔ | ✔ (lista rozwijana tagów używanych w Intune, nowe tagi z potwierdzeniem, [7.1](#sec-7-1)) |
| Zmiana planowanej nazwy urządzenia | ✔ | – | ✔ |
| Przypisanie, zmiana lub usunięcie użytkownika | ✔ | ✔ | ✔ |
| Wyświetlanie szczegółów urządzenia w Intune / Entra | – | ✔ | ✔ |
| Wyszukiwanie aplikacji Intune według identyfikatora (rozwiązywanie problemów z ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), także według nazwy |
| Rejestracja nowego urządzenia (skrót sprzętowy) z tagiem grupy, użytkownikiem i grupami | tylko skrypt `Get-WindowsAutopilotInfo -Online` | – | ✔ ([5.2](#sec-5-2)), za pomocą kodów QR, czeka do zakończenia |
| Android, iOS i Windows z jednej bazy kodu | Xamarin (już nieobsługiwany) | Power Apps | ✔ Flutter |
| Blokada aplikacji, 30 języków, demo offline | – | – | ✔ |

<a id="sec-2"></a>

## 2. Instalacja

| Platforma | Sposób |
|---|---|
| **Windows 10/11 (x64)** | Uruchom `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` lub rozpakuj `AutopilotCompanion-1.1.0-Windows-x64.zip` i uruchom `autopilot_companion.exe`. |
| **Android 7.0+** | Skopiuj `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` na telefon, otwórz plik i zezwól na „Instalowanie nieznanych aplikacji” dla swojego menedżera plików. Zezwól na dostęp do aparatu, gdy poprosi o to skaner. |
| **iOS** | Kompilowana w Xcode na komputerze Mac i dystrybuowana przez TestFlight lub App Store. |

Pliki znajdują się w folderze `dist` razem z plikiem `SHA256SUMS.txt`, który służy do weryfikacji pobranych plików.

<a id="sec-3"></a>

## 3. Logowanie

Strona logowania prosi o dane wybranej metody. Opcja **Wypróbuj demo offline** działa bez konta
Microsoft ([tryb demo](#sec-8)). Dwa przyciski w prawym górnym rogu przełączają
[język](#sec-9) i otwierają [ustawienia](#sec-4).

| 1. Przeglądarka (zalecane) | 2. Kod (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Nazwa użytkownika i hasło** | **4. Aplikacja firmowa** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

Wiersz **Uwierzytelnianie: …** pokazuje bieżącą metodę. Przycisk **Zmień** otwiera ustawienia.

Karta zaczyna się tytułem **Aplikacja towarzysząca dla Microsoft Intune Autopilot**. Na jej końcu sekcja **Oparte na** zawiera linki do
przykładowej aplikacji Microsoft i aplikacji towarzyszącej w Power Apps, na których oparto to rozwiązanie (otwierają się w przeglądarce). To jest
niezależna aplikacja firmy Carecon, niepowiązana z Microsoft.

<a id="sec-3-1"></a>

### 3.1 Logowanie użytkownika (przeglądarka) – zalecane

Obsługuje MFA i dostęp warunkowy. **Nie jest potrzebny ani identyfikator dzierżawy, ani identyfikator aplikacji.**

1. Wprowadź **Nazwa użytkownika (UPN)**, na przykład `alex@contoso.com`. Dzierżawa jest ustalana na podstawie jej
   domeny.
2. Dotknij **Zaloguj się przez Microsoft**. Strona Microsoft otwiera się w przeglądarce z wypełnioną nazwą; wprowadź
   hasło i zatwierdź MFA.
3. Przeglądarka wraca do aplikacji, która otwiera obszar roboczy.

Pierwsze logowanie w dzierżawie wymaga jednorazowej zgody administratora, zobacz [Konfiguracja Entra](ENTRA_SETUP.md).
Tylko jeśli Twoja organizacja blokuje wbudowanego klienta Microsoft: otwórz **Własna rejestracja aplikacji
(opcjonalnie)** i wprowadź **Identyfikator katalogu (dzierżawy)** oraz **Identyfikator aplikacji (klienta)** swojej
rejestracji aplikacji. Te identyfikatory są zapamiętywane na tym urządzeniu (nie są tajne); opcja **Wyczyść
konfigurację** je usuwa.

<a id="sec-3-2"></a>

### 3.2 Logowanie użytkownika za pomocą kodu (MFA)

Najprostszy sposób dla kont z MFA. **Identyfikator dzierżawy ani identyfikator aplikacji nie są potrzebne.**

1. W polu **Nazwa użytkownika (UPN)** wprowadź swoją nazwę użytkownika, na przykład `alex@contoso.com`, i dotknij **Zaloguj się za pomocą kodu**.
2. W oknie dialogowym zobaczysz krótki kod i stronę Microsoft.
3. Dotknij **Otwórz stronę logowania** lub otwórz stronę na innym urządzeniu, na przykład na telefonie. Wprowadź kod, zaloguj się i
   zatwierdź MFA. Opcja **Kopiuj kod** umieszcza kod w schowku.
4. Aplikacja zaloguje się sama, gdy tylko zakończysz logowanie. Przycisk **Anuluj** przerywa oczekiwanie. Kod jest ważny przez 15 minut.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>

### 3.3 Nazwa użytkownika i hasło

Dla dzierżaw testowych i kont bez MFA. **Identyfikator dzierżawy ani identyfikator aplikacji nie są potrzebne.**

1. Wypełnij pola **Nazwa użytkownika (UPN)** (`name@company.com`) i **Hasło**. Ikona oka pokazuje lub ukrywa hasło.
2. Dotknij **Zaloguj się przez Microsoft**.

**Jeśli konto wymaga MFA, aplikacja automatycznie przechodzi do logowania za pomocą kodu** i wyjaśnia dlaczego:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft odradza używanie haseł w aplikacjach. Dostęp warunkowy może blokować tę metodę; użyj wtedy logowania w przeglądarce.

<a id="sec-3-4"></a>

### 3.4 Aplikacja firmowa (wpis tajny klienta)

Aplikacja działa jako sama rejestracja aplikacji, bez zalogowanego użytkownika.

1. Wprowadź **identyfikator dzierżawy**, **identyfikator aplikacji (klienta)** i **wartość wpisu tajnego klienta** (nie identyfikator wpisu tajnego).
2. Dotknij **Połącz za pomocą aplikacji firmowej**.

Użyj dedykowanej rejestracji z najmniejszymi uprawnieniami i regularnie rotuj wpis tajny.

<a id="sec-3-5"></a>

### 3.5 Błędy wprowadzania

Brakujące lub błędne pola są oznaczane, zanim cokolwiek zostanie wysłane do Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Na komputerze stacjonarnym lub tablecie strona wyświetla dodatkowy panel obok formularza:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>

## 4. Ustawienia

Otwórz ustawienia za pomocą ikony koła zębatego na stronie logowania (lub przyciskiem **Zmień** w wierszu *Uwierzytelnianie*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Metoda uwierzytelniania** – wybierz jedną z czterech metod. Wybór jest zapisywany od razu i używany przez stronę
logowania. Niektóre metody wyświetlają wskazówkę, na przykład że Microsoft odradza używanie haseł. Przy logowaniu w przeglądarce
przełącznik **Dodaj nowe urządzenia do grup** żąda dodatkowo uprawnień `Group.Read.All` i
`GroupMember.ReadWrite.All` (wymaga zgody administratora; domyślnie wyłączony, aby istniejące logowania nadal działały).

**Poświadczenia**

- Opcja **Zapisz poświadczenia na tym urządzeniu** jest **domyślnie wyłączona**. Gdy jest włączona i logowanie się powiodło, aplikacja
  zapisuje Twoją nazwę użytkownika, hasło lub wpis tajny klienta w postaci zaszyfrowanej w systemowym magazynie kluczy (Keychain w systemie iOS,
  Keystore w systemie Android, Credential Manager w systemie Windows). Przy następnym uruchomieniu są wypełniane ponownie.
- Przy logowaniu za pomocą kodu zapisywana jest tylko nazwa użytkownika. Logowanie w przeglądarce nigdy nie zapisuje hasła.
- Opcja **Usuń zapisane poświadczenia** usuwa wszystko. Wyłączenie tej opcji również je usuwa.

**Język** – wybierz język aplikacji (zobacz [Język](#sec-9)).

<a id="sec-4-1"></a>

### 4.1 Ochrona aplikacji (odblokowanie biometryczne)

Możesz wymagać odcisku palca, skanu twarzy lub kodu PIN urządzenia przy każdym otwarciu aplikacji. Zapisane poświadczenia
pozostają wtedy zablokowane za tożsamością Twojego urządzenia, nawet jeśli ktoś inny trzyma odblokowany telefon lub komputer.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Otwórz **Ustawienia → Ochrona aplikacji** i włącz **Odblokowanie biometryczne**. System poprosi o jednokrotne potwierdzenie
   tożsamości. Wyłączenie blokady wymaga tego samego potwierdzenia.
2. Wybierz **Blokuj aplikację**: *Natychmiast po opuszczeniu aplikacji*, *Po 1 minucie* (domyślnie), *Po 5 minutach* lub
   *Po 15 minutach*. Aplikacja blokuje się ponownie, gdy wrócisz do niej po tym czasie.
3. Gdy blokada jest włączona, aplikacja uruchamia się z **ekranem blokady**. Monit systemowy pojawia się automatycznie; dotknij **Odblokuj**,
   aby wyświetlić go ponownie. Do czasu odblokowania nic z aplikacji, w tym zapisane poświadczenia, nie jest ładowane.
4. W systemach Android i iOS zawartość aplikacji jest ukrywana, gdy aplikacja działa w tle lub jest widoczna w przełączniku aplikacji.
   W systemie Windows aplikacja blokuje się, gdy jest zminimalizowana dłużej niż wybrany czas.

Uwagi:

- Blokada działa z **Face ID / Touch ID** (iOS), **odciskiem palca / twarzą / kodem PIN / wzorem** (Android) oraz
  **Windows Hello** (Windows). Kod PIN lub hasło urządzenia jest zawsze akceptowane jako metoda zapasowa, więc niedziałający czujnik nigdy
  Cię nie zablokuje. Jeśli na urządzeniu nie skonfigurowano blokady ekranu ani biometrii, przełącznik wyświetla komunikat.
- Aplikacja nigdy nie widzi ani nie przechowuje danych biometrycznych. Weryfikację wykonuje system operacyjny.
- Logowanie, monit o uprawnienie do aparatu i selektor obrazów nie uruchamiają blokady.
- Jeśli nie możesz już odblokować aplikacji (na przykład usunięto blokadę ekranu urządzenia), dotknij
  **Nie możesz odblokować? Zresetuj aplikację** na ekranie blokady. Po potwierdzeniu **usuwa** to zapisane poświadczenia, zapisane
  identyfikatory dzierżawy i aplikacji oraz ustawienie blokady. Nigdy ich nie otwiera. Język i metoda logowania zostają zachowane.
- Blokada chroni przed przypadkowym dostępem. Nie chroni przed urządzeniem z uprawnieniami root lub po jailbreaku.
- Wskazówka: gdy włączysz **Zapisz poświadczenia**, strona ustawień przypomina o włączeniu także blokady aplikacji.

<a id="sec-5"></a>

## 5. Obszar roboczy

Po zalogowaniu obszar roboczy pokazuje urządzenia Autopilot w Twojej dzierżawie.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Nagłówek**: menu języka, informacje o prywatności i **Zakończ sesję aplikacji** (ikona strzałki). Zakończenie sesji
  usuwa tokeny z pamięci. **Nie** wylogowuje Cię z systemu Windows ani z konta Microsoft w przeglądarce.
- **Skanuj kod urządzenia** uruchamia [skaner](#sec-6).
- **Urządzenia Autopilot**: dotknij urządzenia, aby [je skonfigurować](#sec-7). **Odśwież urządzenia** (okrągła
  strzałka) lub pociągnij listę w dół, aby ją odświeżyć. **Załaduj więcej urządzeń** ładuje następną stronę.
- **Szukaj numeru seryjnego**: wpisz fragment numeru seryjnego i naciśnij strzałkę lub Enter.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

Obszar roboczy ma pięć kart: **Obszar roboczy** (urządzenia), **Rejestracja** (nowe urządzenia, zobacz [5.2](#sec-5-2)),
**Ostatnie** (ostatnio zarejestrowane urządzenia, zobacz [5.3](#sec-5-3)), **Aplikacje** (wyszukiwanie aplikacji, zobacz poniżej) i **Połączenie**.

<a id="sec-5-1"></a>

### 5.1 Aplikacje: wyszukiwanie aplikacji Intune

Karta **Aplikacje** odpowiada na pytanie „jaka aplikacja kryje się za tym identyfikatorem?”. Dziennik Intune Management Extension oraz
rozwiązywanie problemów z Enrollment Status Page (ESP) wskazują aplikacje wyłącznie według identyfikatora, na przykład gdy instalacja aplikacji nie powiedzie się
podczas Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Wpisz lub wklej **identyfikator aplikacji** (GUID) albo fragment **nazwy aplikacji** lub wydawcy. Ikona schowka wkleja tekst
   i od razu wyszukuje. Jeśli wkleisz cały wiersz dziennika, używany jest pierwszy GUID w nim zawarty.
2. Dotknij strzałki lub naciśnij Enter. Identyfikator pokazuje jedną aplikację. Nazwa pokazuje do 50 pasujących aplikacji, posortowanych według nazwy.
3. Każdy wynik zawiera nazwę, wydawcę, typ (na przykład `win32LobApp`), informację, czy aplikacja jest przypisana, jej stan,
   identyfikator aplikacji (zaznacz tekst lub dotknij **Kopiuj identyfikator aplikacji**), daty oraz początek opisu.

Wyszukiwanie jest tylko do odczytu. Wymaga uprawnienia Intune do odczytu aplikacji
(`DeviceManagementApps.Read.All`, zobacz [ENTRA_SETUP.md](ENTRA_SETUP.md)). Tryb demo zawiera trzy fikcyjne aplikacje,
na przykład o identyfikatorze `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

Karta **Połączenie** pokazuje dzierżawę, konto oraz to, co aplikacja może, a czego nie może zrobić:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Na szerokim ekranie karty przechodzą do paska bocznego:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>

### 5.2 Rejestracja nowych urządzeń

Karta **Rejestracja** rejestruje zupełnie nowe urządzenie w Windows Autopilot, podobnie jak `Get-WindowsAutopilotInfo -Online`, ale
bez logowania się na nowym urządzeniu: urządzenie pokazuje swój skrót sprzętowy w postaci kodów QR, a aplikacja odczytuje je
aparatem, importuje urządzenie do Intune i czeka, aż wszystko zostanie zakończone.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

Karta zawiera instrukcję krok po kroku z poleceniami, które można skopiować:

1. **Otwórz okno poleceń na nowym urządzeniu.** Podczas konfiguracji systemu Windows (OOBE) naciśnij Shift+F10, a następnie wpisz
   `powershell`. Na działającym urządzeniu otwórz Windows PowerShell jako administrator.
2. **Zainstaluj skrypt.** Uruchom `Set-ExecutionPolicy Bypass -Scope Process -Force` oraz
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Wygeneruj skrót sprzętowy.** Uruchom
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   Skrypt odczytuje skrót i pokazuje go w oknie jako serię kodów QR. Parametry `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` i `-AddToGroup` są opcjonalne i są umieszczane w kodach QR; możesz je również wybrać w
   aplikacji. Parametr `-QRCode` jest nowy w skrypcie społecznościowym
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Do czasu opublikowania go w PowerShell Gallery pobierz
   skrypt `Community Version/get-windowsautopilotinfocommunity.ps1` z gałęzi `feature/qrcode-for-companion-app`
   repozytorium `wbaeck/WindowsAutopilotInfo` i uruchom go z pliku.
4. **Zeskanuj skrót sprzętowy.** Dotknij **Skanuj skrót sprzętowy** i skieruj aparat na kody. Skrót sprzętowy
   nie mieści się w jednym kodzie QR, więc okno pokazuje kolejne części jedna po drugiej. Kolejność nie ma znaczenia, a powtórzone
   kody są ignorowane; pasek postępu pokazuje, ile części już jest.
5. **Przypisz tag grupy, głównego użytkownika i grupy** (zobacz poniżej) i dotknij **Dodaj do kolejki**. Powtórz kroki od 3 do 5 dla każdego
   kolejnego urządzenia: **kolejka** zbiera wszystkie zeskanowane urządzenia.
6. **Uruchom kolejkę i poczekaj na zakończenie.** Wszystkie urządzenia z kolejki są importowane i rejestrowane jednocześnie.
   Kolejka pokazuje stan każdego urządzenia (zobacz poniżej). Możesz pominąć oczekiwanie lub opuścić stronę.
7. **Uruchom ponownie i kontynuuj z Autopilot.** Gdy kolejka pokaże **Gotowe** przy urządzeniu, uruchom to urządzenie ponownie
   (`Restart-Computer` / `shutdown /r /t 0`) i kontynuuj wdrożenie Autopilot.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Hash sprzętowy ma około 4000 znaków lub więcej, dlatego skrypt wyświetla w pętli do około jedenastu kodów QR jeden po drugim, każdy domyślnie przez 1 sekundę (`-QRDelay`). Trzymaj aparat skierowany na ekran, aż wszystkie części zostaną zebrane. Skaner pokazuje ponumerowany przegląd części (zebrane części robią się zielone), wymienia numery, których jeszcze brakuje, i podaje, ile trwa jedna runda (na przykład 11 kodów to około 11 sekund przy domyślnej szybkości). Możesz zacząć od dowolnego kodu, kolejność nie ma znaczenia. W systemie Windows aparat sam robi zdjęcia mniej więcej co sekundę; na telefonach krótka wibracja potwierdza każdą nową część. **Zacznij od nowa** usuwa zebrane części (dzieje się to też automatycznie, gdy zeskanujesz kody innego urządzenia).

Skaner ma te same dane wejściowe co w sekcji [Skanowanie kodu](#sec-6): aparat na żywo w systemach Android i iOS, zdjęcie w systemie
Windows, **Importuj obraz** oraz tekst z klawiatury lub wklejony. Dodatkowo **Importuj plik CSV** odczytuje plik, który zapisuje
`Get-WindowsAutopilotInfo -OutputFile` (z nagłówkiem lub bez, także kolumny **Group Tag** i **Assigned User**),
można też wkleić tekst CSV.

**Ustawienia nowego urządzenia**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Tag grupy**: lista rozwijana tagów używanych w Intune, dokładnie tak jak w [7.1](#sec-7-1). Tag grupy, który
  pochodzi z kodów QR i jest nowy dla dzierżawy, **nie** jest wybierany automatycznie: dotknij **Sprawdź nowy tag grupy** i
  potwierdź go.
- **Główny użytkownik**: **Wybierz użytkownika** przeszukuje dzierżawę. Użytkownik z kodów QR jest wyszukiwany według jego UPN.
- **Grupy**: **Dodaj grupę** wyszukuje grupy zabezpieczeń według nazwy. Urządzenie jest do nich dodawane po zarejestrowaniu.
  Grupy z członkostwem dynamicznym i grupy Microsoft 365 nie są oferowane, ponieważ nie mogą bezpośrednio przyjmować urządzeń.
- Planowana nazwa urządzenia z `-AssignedComputerName` jest wyświetlana i ustawiana po rejestracji.
- Nazwy z kodów QR, które nie istnieją w dzierżawie, są wymieniane i możesz wybrać ponownie.

Dotknij **Dodaj do kolejki**. Nic nie jest jeszcze wysyłane do Microsoft: urządzenie tylko czeka w kolejce. Komunikat potwierdza, że
urządzenie zostało dodane, a karta **Rejestracja** pokazuje kolejkę z liczbą urządzeń w każdym stanie. Numer seryjny może znajdować się
w kolejce tylko raz.

**Kolejka rejestracji**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Zeskanuj dowolną liczbę urządzeń i dodaj je do kolejki. **Otwórz kolejkę** pokazuje wszystkie urządzenia; **Uruchom wszystkie (n)** uruchamia
urządzenia, które czekają.

- **Rozpocznij**: okno dialogowe prosi o potwierdzenie (zrzut ekranu 35). Dopiero wtedy skróty sprzętowe są importowane do Windows
  Autopilot w dzierżawie. Urządzenia są przetwarzane **równolegle**, najwyżej dziesięć naraz; pozostałe czekają na wolne miejsce.
- **Stan każdego urządzenia**: każde urządzenie pokazuje swój stan – *W kolejce*, *W toku* z bieżącym krokiem
  („Krok 2 z 7: Importuj skrót sprzętowy” i pasek postępu), *Gotowe*, *Zarejestrowane*, *Wymaga uwagi*, *Niepowodzenie* lub
  *Zatrzymane*. Dotknij urządzenia, aby zobaczyć jego tag grupy, użytkownika, grupy oraz wszystkie siedem kroków wraz z ich stanem i problemami.
  Podsumowanie u góry zlicza urządzenia w poszczególnych stanach.
- **Pomijanie oczekiwania**: **Czekaj na profil wdrażania** (przełącznik) decyduje, czy urządzenie czeka, aż zostanie przypisany profil
  wdrażania. Po wyłączeniu urządzenie jest **Zarejestrowane**, gdy tylko zostanie zaimportowane, a Twoje wybory zostaną zastosowane.
  **Nie czekaj dłużej** (dla jednego urządzenia) i **Nie czekaj dłużej (wszystkie urządzenia)** kończą oczekiwanie na obiekt
  Entra lub na profil urządzeń, które właśnie czekają. Możesz też opuścić stronę kolejki i pracować dalej:
  rejestracje trwają w tle, dopóki aplikacja pozostaje otwarta.
- **Usuwanie**: ikona kosza (**Usuń z kolejki**) usuwa jedno urządzenie, **Usuń wszystkie** opróżnia kolejkę. Obie czynności wymagają potwierdzenia
  (zrzut ekranu 38). Trwająca rejestracja jest zatrzymywana po bieżącym żądaniu; urządzenie, które zostało już zaimportowane, pozostaje
  zarejestrowane w Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

Kroki urządzenia to: sprawdzenie, czy numer seryjny nie jest jeszcze zarejestrowany, import skrótu sprzętowego, oczekiwanie na
rejestrację w Autopilot, ustawienie tagu grupy i nazwy urządzenia, przypisanie użytkownika, dodanie urządzenia do grup i oczekiwanie na
profil wdrażania. Pierwsze trzy kroki muszą się powieść; jeśli urządzenie zawiedzie na którymś z nich, jest oznaczane jako **Niepowodzenie**,
a pozostałe urządzenia są przetwarzane dalej. Jeśli późniejszy krok zakończy się niepowodzeniem (na przykład grupa), problem jest pokazany
przy tym kroku, a urządzenie otrzymuje stan **Wymaga uwagi**.

Gdy wszystkie urządzenia są zakończone i każde jest **Gotowe** lub **Zarejestrowane**, kolejka pokazuje **Wszystkie urządzenia są gotowe**:
uruchom ponownie nowe urządzenia i kontynuuj z Autopilot. W przeciwnym razie pokazuje **Rejestracja zakończona z problemami**; otwórz urządzenia,
które wymagają uwagi, użyj **Otwórz stronę urządzenia**, aby poprawić resztę, a **Poczekaj ponownie na profil**, aby czekać ponownie
(profil może potrwać dłużej w przypadku grup dynamicznych). Import i przypisania to powolne procesy w Microsoft; czas kilku minut jest
normalny. Kolejka jest przechowywana tylko w pamięci: po zakończeniu sesji aplikacji jest znowu pusta, a skróty sprzętowe nigdy nie są
zapisywane na dysku.

Uprawnienia: import wymaga `DeviceManagementServiceConfig.ReadWrite.All`. Aby wyszukiwać grupy i dołączać do nich, logowanie w przeglądarce
wymaga dodatkowo `Group.Read.All` i `GroupMember.ReadWrite.All`; są one żądane dopiero po włączeniu
**Ustawienia → Dodaj nowe urządzenia do grup**, ponieważ wymagają zgody administratora (zobacz [ENTRA_SETUP.md](ENTRA_SETUP.md)).
Tryb demo ma przycisk **Użyj przykładowego skrótu sprzętowego (demo)**, który dodaje do kolejki fikcyjne urządzenie (użytkownik Peter Parker,
peter@contoso.com, tag grupy Bern_DE); naciśnij go kilka razy, aby dodać do kolejki kilka urządzeń.

<a id="sec-5-3"></a>

### 5.3 Ostatnio zarejestrowane urządzenia

Karta **Ostatnie** wyświetla urządzenia, które zarejestrowały się w Intune w danym okresie, od najnowszego. Pomaga sprawdzić, czy
urządzenia z partii rzeczywiście dotarły, na przykład po ich ponownym uruchomieniu dla Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Wybierz **30 min**, **1 godz.**, **4 godz.**, **12 godz.** lub **24 godz.**, albo **Własny**, wpisz liczbę całkowitą godzin (od 1 do 720) i
  dotknij **Pokaż**. **Odśwież** (okrągła strzałka) ładuje listę ponownie.
- Każde urządzenie pokazuje nazwę, numer seryjny, użytkownika, producenta, model, wersję systemu operacyjnego, czas rejestracji
  (na przykład „5 min temu”) oraz stan zgodności.
- Dotknij urządzenia, aby otworzyć jego **Szczegóły urządzenia** (zrzut ekranu 41): numer seryjny, sprzęt, system operacyjny i czas rejestracji z Intune, a z Autopilota **Tag grupy** i przypisanego użytkownika (podstawowego użytkownika Intune, jeśli Autopilot go nie ma), a także **Grupy**, do których należy urządzenie. Urządzenie niezarejestrowane w Autopilocie jest tak oznaczone. Odczyt grup wymaga uprawnienia Graph `Group.Read.All` (zobacz **Ustawienia → Dodaj nowe urządzenia do grup**); bez niego strona pokazuje wskazówkę i pozostałe szczegóły.

<a id="sec-6"></a>

## 6. Skanowanie kodu

Skaner odczytuje kody QR (na przykład kod wstępnej aprowizacji Autopilot), kody kreskowe (numer seryjny) i
etykiety z nazwą urządzenia.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Źródło | Sposób |
|---|---|
| **Aparat** | Dotknij **Uruchom aparat** i zezwól na dostęp do aparatu. W systemach Android i iOS kod jest wykrywany automatycznie. W systemie Windows dotknij **Zrób zdjęcie i zdekoduj**. Opcja **Zatrzymaj aparat** wyłącza aparat. |
| **Obraz** | Opcja **Importuj obraz** odczytuje plik PNG lub JPEG (do 20 MB). |
| **Skaner sprzętowy / klawiatura** | Skanery USB i Bluetooth wpisują dane w pole **Zawartość kodu** i zwykle kończą klawiszem Enter. Możesz też wpisać tekst i dotknąć **Użyj tekstu**. |

Obrazy są dekodowane na urządzeniu i nigdy nie są przesyłane. Aparat uruchamia się dopiero po dotknięciu przycisku.

**Po zeskanowaniu z obszaru roboczego** aplikacja pokazuje, co znalazła, i pyta przed rozpoczęciem wyszukiwania:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Dotknij **Znajdź urządzenie**. Kod z identyfikatorem Autopilot otwiera to urządzenie. Numer seryjny otwiera urządzenie o dokładnie
takim numerze seryjnym. Kod z innej dzierżawy jest odrzucany. Adresy internetowe w kodach nigdy nie są otwierane.

<a id="sec-7"></a>

## 7. Konfiguracja urządzenia

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Planowana nazwa urządzenia z systemem Windows** – nazwa nadawana urządzeniu podczas wdrożenia. Puste pole oznacza, że nazwę urządzenia
   nadaje profil wdrożenia. 1–15 liter, cyfr lub łączników, nie same cyfry. Ikona QR w polu odczytuje
   nazwę z etykiety.
2. **Tag grupy** – lista rozwijana. Zobacz [Tag grupy](#sec-7-1) poniżej.
3. Dotknij **Przejrzyj i zapisz zmiany**. Podsumowanie pokazuje stare i nowe wartości. Potwierdź przyciskiem **Potwierdź zmianę**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft stosuje zmiany Autopilot z opóźnieniem. Pola pozostają zablokowane; po krótkiej chwili dotknij **Odśwież stan z chmury**
   i sprawdź wartości. Jeśli w międzyczasie ktoś inny zmienił urządzenie, aplikacja zatrzymuje się i prosi o odświeżenie danych.

<a id="sec-7-1"></a>

### 7.1 Tag grupy

Tagu grupy się nie wpisuje. Pole **Tag grupy** jest listą rozwijaną z tagami grup, których urządzenia Autopilot
w Twojej dzierżawie już używają w Intune (ładowane po otwarciu strony, posortowane według nazwy). Lista zawiera także własny
tag urządzenia.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Wybierz tag** z listy. Można wybrać tylko tagi, które są już używane.
- **Wyczyść tag** za pomocą pierwszej pozycji, **Brak tagu grupy**.
- **Dodaj nowy tag** za pomocą **Dodaj nowy tag grupy**. Wprowadź nazwę (do 128 znaków, bez znaków sterujących)
  i dotknij **Dalej**. Następnie aplikacja wyświetla pytanie **Utworzyć nowy tag grupy?** i podaje nazwę tagu. Dopiero po potwierdzeniu przyciskiem
  **Utwórz tag** zostaje on wybrany. Do czasu zapisania jest wyświetlany jako *nazwa (nowy)*. Jeśli nazwa już istnieje (nawet w innej
  wielkości liter), wybierany jest istniejący tag i żadne pytanie nie jest zadawane.
- Nic nie jest jeszcze zapisywane. Zmiana, w tym nowy tag, jest stosowana dopiero po użyciu **Przejrzyj i zapisz zmiany** i jej potwierdzeniu.
- Podczas ładowania listy pole jest wyłączone. Jeśli nie można jej załadować, błąd jest wyświetlany wraz z przyciskiem **Odśwież tagi grup**;
  nadal możesz wyczyścić tag lub dodać nowy z potwierdzeniem.

Dokładnie sprawdź pisownię nowego tagu: od niego zależą dynamiczne grupy urządzeń i przypisania Autopilot.
To, kto może zmieniać które urządzenia, zależy od ról Intune i tagów zakresu przypisanych do Twojego konta, a nie od tej listy.

**Użytkownik Autopilot** – **Wybierz użytkownika** wyszukuje w dzierżawie według nazwy lub początku nazwy UPN (maksymalnie 25 trafień). **Usuń przypisanie**
usuwa użytkownika. Obie czynności wymagają potwierdzenia.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Tożsamość i bieżący stan zarządzania** pokazuje identyfikator Autopilot, numer seryjny (tylko do odczytu) oraz, jeśli są dostępne,
rekordy Intune i Entra ID. Podczas wstępnej aprowizacji mogą ich brakować, co jest normalne.

Zmiany tutaj nie zmieniają nazwy urządzenia z systemem Windows, które jest już zarządzane, ani nie zmieniają głównego użytkownika w usłudze Intune.

<a id="sec-8"></a>

## 8. Tryb demo

**Wypróbuj demo offline** otwiera obszar roboczy z dwoma fikcyjnymi urządzeniami. Nic nie jest wysyłane do Microsoft, a
zmiany pozostają w pamięci do czasu opuszczenia trybu demo. Używaj go do wypróbowania aplikacji, szkoleń lub przeglądu w sklepie z aplikacjami.
Ekrany demo zawierają baner **DEMO**.

<a id="sec-9"></a>

## 9. Język

Aplikacja używa języka urządzenia i obsługuje 30 języków: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română i ਪੰਜਾਬੀ.
W pozostałych językach wyświetlany jest język angielski. Język arabski, perski i urdu są zapisywane od prawej do lewej, a cały układ jest odbijany lustrzanie.
Zmień język za pomocą ikony tłumaczenia (lub w ustawieniach). Lista jest przewijana:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

Opcja **Domyślny systemowy** przywraca język urządzenia. Wybór jest zapamiętywany. W systemach Android 13+ i iOS można także
ustawić język dla poszczególnych aplikacji w ustawieniach systemu.

<a id="sec-10"></a>

## 10. Prywatność i bezpieczeństwo

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Obrazy są przetwarzane na urządzeniu i nigdy nie są przesyłane. Bez reklam, bez analityki.
- Dane urządzeń są wymieniane wyłącznie z Microsoft Graph w dzierżawie, do której się zalogowano. Skrót sprzętowy nowego
  urządzenia jest wysyłany do Microsoft Graph dopiero po uruchomieniu kolejki rejestracji.
- Tokeny i dane urządzeń pozostają w pamięci i są usuwane po zakończeniu sesji aplikacji.
- Tylko identyfikator dzierżawy, identyfikator aplikacji i język są przechowywane jawnym tekstem. Hasła i wpisy tajne klienta są zapisywane
  tylko po włączeniu opcji **Zapisz poświadczenia**, i to wyłącznie w systemowym magazynie kluczy.
- Opcjonalna **blokada aplikacji** ([4.1](#sec-4-1)) umożliwia systemowi operacyjnemu zweryfikowanie Cię za pomocą
  odcisku palca, twarzy lub kodu PIN urządzenia przed otwarciem aplikacji. Dane biometryczne nigdy nie trafiają do aplikacji.
- Logowanie korzysta ze stron Microsoft (przeglądarka lub kod). Strona kodu jest otwierana tylko dla adresów HTTPS Microsoft.
- **Prywatność** pokazuje informacje o prywatności w dowolnym momencie, wraz z licencjami open source.

<a id="sec-11"></a>

## 11. Rozwiązywanie problemów

| Komunikat | Co zrobić |
|---|---|
| Nieprawidłowa nazwa użytkownika lub hasło. | Sprawdź konto. Spróbuj logowania w przeglądarce lub za pomocą kodu. |
| To konto wymaga uwierzytelniania wieloskładnikowego… | Użyj **Logowanie użytkownika za pomocą kodu (MFA)** lub logowania w przeglądarce. |
| Zasady dostępu warunkowego zablokowały logowanie. | Twoja organizacja blokuje tę metodę. Użyj logowania w przeglądarce z własną rejestracją aplikacji. |
| Aplikacja logowania nie jest dostępna w tej dzierżawie. | Aplikacja Microsoft Graph Command Line Tools nie jest dozwolona w dzierżawie. Skontaktuj się z administratorem lub użyj logowania w przeglądarce. |
| Brak zgody na uprawnienia aplikacji. | Administrator musi udzielić zgody administratora. |
| Nie znaleziono dzierżawy. | Sprawdź domenę w nazwie użytkownika lub identyfikator dzierżawy. |
| Wprowadź nazwę użytkownika w formacie nazwa@firma.com… | Dzierżawa jest ustalana na podstawie domeny nazwy użytkownika. |
| Kod wygasł… / Logowanie zostało odrzucone. | Rozpocznij logowanie za pomocą kodu od nowa. |
| Wpis tajny klienta jest nieprawidłowy / wygasł. | Wprowadź **wartość** wpisu tajnego, a nie jego identyfikator, lub utwórz nowy wpis tajny. |
| HTTP 403: Brak uprawnień… | Konto nie ma roli Intune lub brakuje zgody administratora. |
| HTTP 404: Nie znaleziono urządzenia… | Błędny kod lub błędna dzierżawa. |
| HTTP 429: Microsoft ogranicza liczbę żądań… | Odczekaj podaną liczbę sekund i spróbuj ponownie. |
| Ten kod QR należy do innej dzierżawy. | Jesteś zalogowany do innej dzierżawy niż ta zapisana w kodzie QR. |
| Nie znaleziono czytelnego kodu QR ani kodu kreskowego. | Zbliż się, unikaj odblasków lub wpisz numer seryjny. |
| Aparat jest niedostępny. | Zezwól na dostęp do aparatu w ustawieniach systemu lub użyj **Importuj obraz** / wprowadzania ręcznego. |
| Nie można bezpiecznie zapisać ani odczytać poświadczeń na tym urządzeniu. | Magazyn kluczy urządzenia jest zablokowany lub niedostępny. Wyłącz **Zapisz poświadczenia** lub odblokuj urządzenie. |
| Na tym urządzeniu nie skonfigurowano odcisku palca, rozpoznawania twarzy ani blokady ekranu… | Skonfiguruj blokadę ekranu lub biometrię w ustawieniach urządzenia, a następnie ponownie włącz blokadę aplikacji. |
| Zbyt wiele nieudanych prób… | Poczekaj chwilę lub odblokuj urządzenie kodem PIN, a następnie ponownie dotknij **Odblokuj**. |
| Nie można zweryfikować tożsamości. | Dotknij **Odblokuj** i spróbuj ponownie. Jeśli czujnik nadal zawodzi, użyj kodu PIN urządzenia. |
| Wprowadź identyfikator aplikacji (GUID) lub co najmniej dwa znaki nazwy aplikacji. | Wyszukiwanie aplikacji wymaga pełnego identyfikatora GUID lub co najmniej dwóch znaków nazwy. |
| Nie znaleziono aplikacji / Nie znaleziono aplikacji Intune o tym identyfikatorze. | Sprawdź identyfikator i dzierżawę. Nazwy są wyszukiwane w nazwie aplikacji i u wydawcy. |
| HTTP 403 na karcie **Aplikacje**. | Konto lub rejestracja aplikacji nie ma uprawnienia `DeviceManagementApps.Read.All` albo roli Intune umożliwiającej odczyt aplikacji. |
| Nie można załadować tagów grup (błąd z przyciskiem **Odśwież tagi grup**). | Sprawdź połączenie i uprawnienie Intune, a następnie dotknij **Odśwież tagi grup**. Wyczyszczenie tagu lub dodanie nowego nadal działa. |
| Nie mogę już odblokować aplikacji. | Dotknij **Nie możesz odblokować? Zresetuj aplikację** na ekranie blokady (usuwa zapisane poświadczenia i identyfikatory). |
| To nie są dane skrótu sprzętowego z Get-WindowsAutopilotInfo. / Skrót sprzętowy jest niekompletny… | Tekst nie jest częścią kodu QR ani plikiem CSV ze skryptu. Zeskanuj kody QR pokazywane przez `-QRCode` lub zaimportuj plik CSV z `-OutputFile`. |
| Zeskanowane części do siebie nie pasują. | Kod został uszkodzony lub należy do innego urządzenia. Zeskanuj serię ponownie od początku. |
| Urządzenie o numerze seryjnym … jest już zarejestrowane w Autopilot. | Urządzenie już istnieje. Otwórz je na liście urządzeń zamiast rejestrować ponownie. |
| Urządzenie … już znajduje się w kolejce. | Każdy numer seryjny może znajdować się w kolejce tylko raz. Otwórz kolejkę, aby go zobaczyć, lub najpierw go usuń. |
| Wpisz liczbę całkowitą godzin od 1 do 720. | Własny okres na karcie **Ostatnie** musi mieścić się w przedziale od 1 do 720 godzin. |
| Microsoft odrzucił skrót sprzętowy… (kod …) | Microsoft odmówił importu, na przykład dlatego, że skrót należy do innej dzierżawy. Sprawdź kod w dokumentacji Microsoft. |
| Trwało to zbyt długo. Import może jeszcze zakończyć się w tle… | Microsoft działa wolno. Sprawdź listę urządzeń po kilku minutach. |
| Nie można dodać urządzenia do grupy… | Grupa jest dynamiczna, albo logowaniu brakuje `GroupMember.ReadWrite.All` (włącz **Dodaj nowe urządzenia do grup** w ustawieniach i zaloguj się ponownie), albo nie możesz zmieniać tej grupy. |
| Obiekt urządzenia Entra jeszcze nie istnieje… | Rejestracja nie jest jeszcze zakończona. Dodaj grupy później na stronie urządzenia lub w Entra. |

Jeśli problem nie ustąpi, zanotuj **Identyfikator żądania** wyświetlany przy błędach HTTP i przekaż go administratorowi.
Konfiguracja rejestracji aplikacji jest opisana w [ENTRA_SETUP.md](ENTRA_SETUP.md).
