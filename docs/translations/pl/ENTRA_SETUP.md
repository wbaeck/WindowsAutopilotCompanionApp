<a id="top"></a>

# Konfiguracja Microsoft Entra dla Autopilot Companion

Oryginał angielski: [ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Historia dokumentu**

| Wersja | Data | Autor | Zmiana |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Wersja początkowa: metody logowania, uprawnienia, zapisane poświadczenia. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Blokada aplikacji, uprawnienie do wyszukiwania aplikacji Intune, uwaga o uprawnieniu dla tagu grupy. Przetłumaczono na 30 języków (`translations/`). |
| 1.1.1 | 2026-11-30 | Wolfgang Bäck                     | Tłumaczenie angielskiego przewodnika w wersji 1.1.0. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Zaktualizowano pod kątem angielskiego przewodnika w wersji 1.2.0 (rejestracja nowych urządzeń, uprawnienia dla grup). |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | Zaktualizowano pod kątem angielskiego przewodnika w wersji 1.4.0 (logowanie przez przeglądarkę wymaga tylko nazwy użytkownika; własna rejestracja aplikacji opcjonalna). |

Aplikacja może połączyć się z dzierżawą na cztery sposoby. Wybierz metodę w **Ustawienia → Metoda uwierzytelniania**.
Logowania użytkownika (przeglądarka, kod, hasło) korzystają z wbudowanego klienta publicznego i nie wymagają żadnych
identyfikatorów, tylko nazwy użytkownika. Aplikacja firmowa zawsze używa Twojej własnej rejestracji aplikacji; logowanie
przez przeglądarkę może jej opcjonalnie używać.

| Metoda | Przepływ | Wymagane identyfikatory | Uprawnienia | Wymaga wpisu tajnego | MFA / dostęp warunkowy |
|---|---|---|---|---|---|
| **Logowanie użytkownika (przeglądarka)** – zalecane | Kod autoryzacji + PKCE | Brak (nazwa użytkownika); własna rejestracja aplikacji opcjonalna | Delegowane | Nie | Obsługiwane |
| **Logowanie użytkownika za pomocą kodu (MFA)** | Kod urządzenia | Brak (nazwa użytkownika) | Delegowane | Nie | **Obsługiwane** |
| **Nazwa użytkownika i hasło** | Hasło właściciela zasobu (ROPC) | Brak (nazwa użytkownika) | Delegowane | Nie | Przechodzi do logowania za pomocą kodu, gdy wymagane jest MFA |
| **Aplikacja firmowa (wpis tajny klienta)** | Poświadczenia klienta | Dzierżawa + identyfikator aplikacji | Aplikacji | Tak | nie dotyczy (brak użytkownika) |

<a id="common-steps"></a>

## Kroki wspólne (własna rejestracja aplikacji)

Tylko dla aplikacji firmowej lub dla logowania przez przeglądarkę, gdy Twoja organizacja blokuje wbudowanego klienta.

1. Centrum administracyjne Entra → **Rejestracje aplikacji** → **Nowa rejestracja** (jedna dzierżawa).
2. Skopiuj **Identyfikator katalogu (dzierżawy)** i **Identyfikator aplikacji (klienta)** na stronę logowania
   (logowanie przez przeglądarkę: **Własna rejestracja aplikacji (opcjonalnie)**).

<a id="browser"></a>

## Logowanie użytkownika (przeglądarka)

Zalecane. Obsługuje MFA, klucze dostępu (passkeys) i dostęp warunkowy. **Nie jest potrzebny identyfikator dzierżawy,
identyfikator aplikacji ani rejestracja aplikacji**:

1. Wprowadź swoją nazwę użytkownika (`alex@contoso.com`). Dzierżawa jest ustalana na podstawie jej domeny; strona
   Microsoft otwiera się z już wypełnioną nazwą.
2. Wprowadź hasło i MFA na stronie Microsoft (przeglądarka w aplikacji na Android/iOS, przeglądarka systemowa w systemie
   Windows).
3. Aplikacja loguje się za pomocą publicznego klienta Microsoft *Microsoft Graph Command Line Tools*
   (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) i jego zarejestrowanego identyfikatora URI przekierowania
   `http://localhost`: aplikacja nasłuchuje na losowym porcie lokalnym i tam odbiera odpowiedź.
4. Poniższe uprawnienia delegowane wymagają jednorazowej **zgody administratora** (*Wyraź zgodę w imieniu organizacji*
   przy pierwszym logowaniu administratora lub *Aplikacje przedsiębiorstwa → Microsoft Graph Command Line Tools →
   Uprawnienia*).

### Opcjonalnie: własna rejestracja aplikacji

Potrzebna tylko wtedy, gdy Twoja organizacja blokuje wbudowanego klienta. Otwórz **Własna rejestracja aplikacji
(opcjonalnie)** na stronie logowania i wprowadź identyfikator dzierżawy i identyfikator aplikacji; są one zapamiętywane
na tym urządzeniu. Skonfiguruj rejestrację:

- **Uwierzytelnianie → Dodaj platformę → Aplikacje mobilne i klasyczne**. Dodaj te identyfikatory URI przekierowania:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Zezwalaj na publiczne przepływy klienta**: nie jest wymagane.
- **Uprawnienia interfejsu API → Microsoft Graph → Delegowane**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (tylko dla wyszukiwania na karcie **Aplikacje**), `Device.Read.All`. Udziel zgody administratora.
- Zalogowany użytkownik potrzebuje roli Intune umożliwiającej zarządzanie urządzeniami Windows Autopilot. Ta sama rola i to samo
  uprawnienie (`DeviceManagementServiceConfig.ReadWrite.All`) służą do odczytu tagów grup, które
  strona urządzenia oferuje na liście rozwijanej **Tag grupy** (tagi wszystkich urządzeń Autopilot w dzierżawie) oraz do
  **rejestracji nowych urządzeń** (import skrótu sprzętowego za pomocą importu urządzeń Autopilot).
- Aby dodawać nowe urządzenia do grup na karcie **Rejestracja** (wyszukiwanie grup, dodawanie członków), logowanie wymaga także delegowanych
  uprawnień `Group.Read.All` i `GroupMember.ReadWrite.All`. Dodaj je do rejestracji aplikacji, udziel zgody
  administratora i włącz **Ustawienia → Dodaj nowe urządzenia do grup**. Przełącznik jest domyślnie wyłączony, ponieważ brak
  zgody blokuje logowanie w przeglądarce. Zalogowany użytkownik musi mieć prawo zmieniać członkostwo w grupach
  (na przykład właściciel grupy lub rola, taka jak *Groups Administrator*). Grupy z członkostwem dynamicznym nie mogą bezpośrednio przyjmować urządzeń
  i nie są oferowane.

Powyższe uprawnienia i rola Intune dotyczą również wbudowanego klienta.

<a id="code-mfa"></a>

## Logowanie użytkownika za pomocą kodu (MFA)

Użyj tej metody, gdy konto wymaga uwierzytelniania wieloskładnikowego (MFA). To najprostszy sposób logowania
z MFA, ponieważ **nie wymaga identyfikatora dzierżawy, identyfikatora aplikacji ani rejestracji aplikacji**.

1. Wybierz **Ustawienia → Metoda uwierzytelniania → Logowanie użytkownika za pomocą kodu (MFA)** i wprowadź swoją nazwę użytkownika
   (`alex@contoso.com`). Dzierżawa jest ustalana na podstawie jej domeny.
2. Aplikacja pokazuje krótki kod i stronę Microsoft (`microsoft.com/devicelogin`). Dotknij **Otwórz stronę
   logowania** lub otwórz stronę na dowolnym innym urządzeniu (na przykład na telefonie).
3. Wprowadź kod, zaloguj się i zatwierdź MFA. Aplikacja kontynuuje samodzielnie.

Uwagi:

- Aplikacja loguje się za pomocą publicznego klienta *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`), tak jak robiła to oryginalna aplikacja Windows Autopilot Companion.
  Dzierżawa musi zezwalać na tę aplikację (*Aplikacje przedsiębiorstwa → Microsoft Graph Command Line Tools*).
  Jeśli nie jest dostępna, aplikacja zgłasza *„Aplikacja logowania nie jest dostępna w tej dzierżawie”*;
  użyj wtedy logowania w przeglądarce z własną rejestracją aplikacji.
- Dostęp warunkowy może blokować przepływ kodu urządzenia (warunek *Przepływy uwierzytelniania*). Aplikacja wyświetla wtedy
  *„Zasady dostępu warunkowego zablokowały logowanie”*; użyj logowania w przeglądarce.
- Kod jest ważny przez 15 minut. Przycisk Anuluj zamyka okno dialogowe i przerywa oczekiwanie.
- Wyświetlane lub otwierane są wyłącznie strony HTTPS Microsoft. W aplikacji nie wprowadza się hasła.
- Przy włączonej opcji **Zapisz poświadczenia** zapisywana jest tylko nazwa użytkownika.

<a id="password"></a>

## Nazwa użytkownika i hasło

Tylko dla dzierżaw testowych lub kont usługowych wyłączonych z MFA. Microsoft odradza ten przepływ.

**Jeśli konto wymaga MFA, aplikacja automatycznie przechodzi do powyższego logowania za pomocą kodu**, dzięki czemu konta z MFA
nadal mogą się logować.

**Nie jest potrzebna rejestracja aplikacji, identyfikator dzierżawy ani identyfikator aplikacji.** Aplikacja robi to samo, co oryginalna aplikacja Windows Autopilot
Companion:

- Dzierżawa jest ustalana na podstawie domeny nazwy użytkownika (`alex@contoso.com` → `contoso.com`).
- Aplikacja loguje się za pomocą publicznego klienta *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) i żąda uprawnień, na które udzielono dla niego zgody
  (`https://graph.microsoft.com/.default`). Aby użyć innego klienta publicznego, skompiluj aplikację z opcją
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. Rejestracja nowych urządzeń w grupach działa tylko wtedy, gdy powyższe uprawnienia dla grup
  mają zgodę dla tego klienta.
- Dzierżawa musi zezwalać na tę aplikację (zgoda użytkownika lub administratora dla aplikacji przedsiębiorstwa Microsoft Graph Command Line Tools), a
  użytkownik potrzebuje roli Intune umożliwiającej zarządzanie urządzeniami Windows Autopilot.
- Konto nie może wymagać MFA, klucza dostępu (passkey) ani zasad dostępu warunkowego blokujących ten przepływ.
  W przeciwnym razie aplikacja wyświetla *„To konto wymaga uwierzytelniania wieloskładnikowego”* lub
  *„Zasady dostępu warunkowego zablokowały logowanie”*. Użyj wtedy logowania w przeglądarce.
- Konta gości: użyj logowania w przeglądarce lub zaloguj się nazwą użytkownika z docelowej dzierżawy.

<a id="enterprise"></a>

## Aplikacja firmowa (wpis tajny klienta)

Aplikacja działa jako sama rejestracja aplikacji, bez zalogowanego użytkownika.

- **Certyfikaty i wpisy tajne → Nowy wpis tajny klienta**. W aplikacji wprowadź **wartość** wpisu tajnego (nie jego identyfikator).
  Ustaw krótki okres ważności i regularnie go rotuj.
- **Uprawnienia interfejsu API → Microsoft Graph → Aplikacji**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (tylko dla wyszukiwania na karcie **Aplikacje**),
  `Device.Read.All`, `User.Read.All` oraz, do dodawania nowych urządzeń do grup, `Group.Read.All` i
  `GroupMember.ReadWrite.All`. Udziel zgody administratora.
- Użyj dedykowanej rejestracji z najmniejszymi uprawnieniami. Wpis tajny zapewnia dostęp do całej dzierżawy
  każdemu, kto go posiada.
- Aplikacja żąda zakresu `https://graph.microsoft.com/.default`, więc obowiązują dokładnie te uprawnienia aplikacji,
  którym udzielono zgody.

<a id="saving"></a>

## Zapisywanie poświadczeń

Domyślnie nic poufnego nie jest zapisywane. W **Ustawienia → Poświadczenia** możesz włączyć
**Zapisz poświadczenia na tym urządzeniu**:

- Nazwa użytkownika, hasło i wpis tajny klienta są zapisywane w magazynie systemu operacyjnego po pomyślnym
  zalogowaniu: Keychain (iOS), szyfrowanie oparte na Keystore (Android), Credential Manager (Windows).
- Nigdy nie są zapisywane w preferencjach, dziennikach ani kopiach zapasowych (kopia zapasowa systemu Android jest wyłączona).
- Wyłączenie opcji, **Usuń zapisane poświadczenia** oraz **Wyczyść konfigurację** na stronie logowania
  usuwają je. Tokeny zawsze pozostają w pamięci i są usuwane po zakończeniu sesji aplikacji.
- Logowanie w przeglądarce nigdy nie zapisuje hasła; sesję przechowuje Microsoft.

<a id="app-lock"></a>

### Ochrona zapisanych poświadczeń za pomocą blokady aplikacji

Zapisane poświadczenia są przechowywane w postaci zaszyfrowanej, ale może je odczytać każdy, kto może otworzyć aplikację na odblokowanym urządzeniu.
Na urządzeniach współdzielonych lub mobilnych włącz **Ustawienia → Ochrona aplikacji → Odblokowanie biometryczne**:

- Aplikacja otwiera się dopiero po zweryfikowaniu użytkownika przez system operacyjny za pomocą odcisku palca, twarzy lub kodu PIN urządzenia
  (BiometricPrompt w systemie Android, Face ID / Touch ID w systemie iOS, Windows Hello w systemie Windows). Aplikacja nigdy nie otrzymuje
  danych biometrycznych.
- Po zimnym uruchomieniu zawartość aplikacji, a wraz z nią zapisane poświadczenia, nie jest nawet ładowana przed odblokowaniem.
- Blokada włącza się ponownie po wybranym czasie w tle (natychmiast, po 1, 5 lub 15 minutach). Logowanie w
  przeglądarce, monit o uprawnienie do aparatu i selektor obrazów jej nie uruchamiają.
- Włączenie lub wyłączenie blokady wymaga pomyślnej weryfikacji. **Nie możesz odblokować? Zresetuj aplikację** na ekranie blokady usuwa
  zapisane poświadczenia, zapisane identyfikatory i ustawienie blokady zamiast omijać blokadę.
- Ustawienie blokady jest zwykłą preferencją aplikacji: chroni przed przypadkowym dostępem, a nie przed urządzeniem z uprawnieniami root lub po
  jailbreaku. Do tego celu użyj zarządzania urządzeniami (zgodność w Intune, zasady kodu PIN urządzenia).
- Wskazówka dla Intune/MDM: warunkiem wstępnym jest zasada kodu PIN lub biometrii urządzenia. Bez blokady ekranu aplikacja odmawia
  włączenia blokady.

<a id="errors"></a>

## Komunikaty o błędach

| Komunikat | Typowa przyczyna |
|---|---|
| Nieprawidłowa nazwa użytkownika lub hasło | Błędne poświadczenia (AADSTS50126) |
| Wymagane uwierzytelnianie wieloskładnikowe | Wymuszone MFA (AADSTS50076/50079): użyj logowania w przeglądarce |
| Dostęp warunkowy zablokował logowanie | AADSTS53003 i powiązane |
| Brak zgody administratora | AADSTS65001: udziel zgody administratora |
| Wpis tajny klienta jest nieprawidłowy / wygasł | AADSTS7000215 / 7000222: wprowadź wartość wpisu tajnego lub utwórz nowy |
| Nie znaleziono identyfikatora aplikacji w tej dzierżawie | AADSTS700016: sprawdź identyfikator klienta i dzierżawę |
| Włącz „Zezwalaj na publiczne przepływy klienta” | AADSTS7000218: publiczny klient dzierżawy nie zezwala na nazwę użytkownika i hasło |
| Nie można dodać urządzenia do grupy | Grupa jest dynamiczna, albo `GroupMember.ReadWrite.All` nie ma zgody / nie jest żądane (przełącznik w ustawieniach), albo użytkownik nie może zmieniać tej grupy |
