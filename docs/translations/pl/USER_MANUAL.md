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
| 1.0.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Tłumaczenie angielskiej instrukcji w wersji 1.4.0. |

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
- Dla metod logowania przez przeglądarkę i aplikację firmową: identyfikatora dzierżawy oraz identyfikatora aplikacji (klienta) rejestracji
  aplikacji (zobacz [ENTRA_SETUP.md](ENTRA_SETUP.md)). Pozostałe metody nie wymagają żadnego z nich.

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
| Android, iOS i Windows z jednej bazy kodu | Xamarin (już nieobsługiwany) | Power Apps | ✔ Flutter |
| Blokada aplikacji, 30 języków, demo offline | – | – | ✔ |

<a id="sec-2"></a>

## 2. Instalacja

| Platforma | Sposób |
|---|---|
| **Windows 10/11 (x64)** | Uruchom `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` lub rozpakuj `AutopilotCompanion-1.1.0-Windows-x64.zip` i uruchom `autopilot_companion.exe`. |
| **Android 7.0+** | Skopiuj `AutopilotCompanion-1.1.0-Android-debug.apk` na telefon, otwórz plik i zezwól na „Instalowanie nieznanych aplikacji” dla swojego menedżera plików. Zezwól na dostęp do aparatu, gdy poprosi o to skaner. |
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

Obsługuje MFA i dostęp warunkowy.

1. Wprowadź **Identyfikator katalogu (dzierżawy)** i **Identyfikator aplikacji (klienta)** swojej rejestracji aplikacji.
2. Dotknij **Zaloguj się przez Microsoft**. Otworzy się przeglądarka systemowa; zaloguj się i zatwierdź MFA.
3. Przeglądarka wraca do aplikacji, która otwiera obszar roboczy.

Oba identyfikatory są zapamiętywane na tym urządzeniu (nie są tajne). Opcja **Wyczyść konfigurację** je usuwa.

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
logowania. Niektóre metody wyświetlają wskazówkę, na przykład że Microsoft odradza używanie haseł.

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

Obszar roboczy ma trzy karty: **Obszar roboczy** (urządzenia), **Aplikacje** (wyszukiwanie aplikacji, zobacz poniżej) i **Połączenie**.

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
- Dane urządzeń są wymieniane wyłącznie z Microsoft Graph w dzierżawie, do której się zalogowano.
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
| Aplikacja logowania nie jest dostępna w tej dzierżawie. | Aplikacja Microsoft Intune PowerShell nie jest dozwolona w dzierżawie. Skontaktuj się z administratorem lub użyj logowania w przeglądarce. |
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

Jeśli problem nie ustąpi, zanotuj **Identyfikator żądania** wyświetlany przy błędach HTTP i przekaż go administratorowi.
Konfiguracja rejestracji aplikacji jest opisana w [ENTRA_SETUP.md](ENTRA_SETUP.md).
