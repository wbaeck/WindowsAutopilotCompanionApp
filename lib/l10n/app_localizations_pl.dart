// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get cancel => 'Anuluj';

  @override
  String get tryAgain => 'Spróbuj ponownie';

  @override
  String get languageTooltip => 'Język';

  @override
  String get languageSystem => 'Domyślny systemowy';

  @override
  String get demoWorkspaceName => 'Obszar roboczy demo';

  @override
  String get noticeDismiss => 'Zamknij';

  @override
  String get brandLogoLabel => 'Logo Autopilot Companion';

  @override
  String get privacyButton => 'Prywatność';

  @override
  String get privacyTitle => 'Prywatność i dane aplikacji';

  @override
  String get privacyBody =>
      'Aparat jest używany wyłącznie w skanerze. Obrazy są przetwarzane na urządzeniu i nigdy nie są przesyłane do Carecon ani Microsoft. Zdjęcia z aparatu w systemie Windows są usuwane z tymczasowego folderu aplikacji po zdekodowaniu.\n\nIdentyfikatory urządzeń, nazwy urządzeń i przypisania użytkowników są wymieniane bezpośrednio z Microsoft Graph w wybranej dzierżawie na potrzeby żądanego zadania zarządzania. Aplikacja nie zawiera reklam ani telemetrii analitycznej.\n\nIdentyfikator dzierżawy i identyfikator klienta publicznego są przechowywane lokalnie. Tokeny dostępu i dane urządzeń pozostają wyłącznie w pamięci. Opcja \"Zakończ sesję aplikacji\" usuwa je, ale nie wylogowuje z systemu Windows ani z konta Microsoft w przeglądarce.\n\nTylko jeśli włączysz opcję \"Zapisz poświadczenia\" w ustawieniach, Twoja nazwa użytkownika, hasło lub wpis tajny klienta zostaną zapisane w postaci zaszyfrowanej w magazynie kluczy tego urządzenia. Możesz je usunąć w ustawieniach w dowolnym momencie.\n\nJeśli włączysz blokadę aplikacji w ustawieniach, aplikacja otworzy się dopiero po zweryfikowaniu Twojej tożsamości przez system operacyjny za pomocą odcisku palca, twarzy lub kodu PIN urządzenia. Aplikacja nigdy nie otrzymuje ani nie przechowuje danych biometrycznych.\n\nAplikacja nie tworzy kont użytkowników. Konta służbowe są zarządzane i usuwane przez Twoją organizację. Microsoft może rejestrować zdarzenia logowania i zarządzania zgodnie z zasadami Twojej dzierżawy.';

  @override
  String get privacyLicenses => 'Licencje open source';

  @override
  String get privacyClose => 'Rozumiem';

  @override
  String get loginHeroChip => 'WSTĘPNA APROWIZACJA NA NOWO';

  @override
  String get loginHeroTitle => 'Zeskanuj.\nSkonfiguruj.\nWdróż.';

  @override
  String get loginHeroSubtitle =>
      'Od kodu QR white glove do właściwej konfiguracji urządzenia. Jeden przejrzysty proces dla Twojego zespołu IT.';

  @override
  String get chipQrBarcode => 'QR i kod kreskowy';

  @override
  String get loginTitle => 'Twoja dzierżawa.\nTwój obszar roboczy.';

  @override
  String get loginIntro =>
      'Zaloguj się kontem służbowym Microsoft. Bezpiecznie w przeglądarce systemowej, z obsługą MFA.';

  @override
  String get tenantIdLabel => 'Identyfikator katalogu (dzierżawy)';

  @override
  String get clientIdLabel => 'Identyfikator aplikacji (klienta)';

  @override
  String get clientSecretNote =>
      'Wymaga rejestracji aplikacji publicznej. Nigdy nie wprowadzaj wpisu tajnego klienta. Aplikacja otrzymuje tylko uprawnienia delegowane.';

  @override
  String get signingIn => 'Trwa logowanie …';

  @override
  String get signInButton => 'Zaloguj się przez Microsoft';

  @override
  String get exploreDemo => 'Wypróbuj demo offline';

  @override
  String get clearConfig => 'Wyczyść konfigurację';

  @override
  String get accountFallback => 'Konto Microsoft';

  @override
  String get navWorkspace => 'Obszar roboczy';

  @override
  String get navConnection => 'Połączenie';

  @override
  String get endSessionTooltip =>
      'Zakończ sesję aplikacji (nie wylogowuje z systemu Windows)';

  @override
  String get demoBanner =>
      'DEMO • Wyłącznie dane fikcyjne. Brak połączenia z Microsoft. Zmiany pozostają w pamięci do czasu opuszczenia tego demonstracyjnego obszaru roboczego.';

  @override
  String get metricDevicesLoaded => 'Załadowane urządzenia';

  @override
  String get metricLoadedMore => 'Załadowano • dostępne kolejne';

  @override
  String get metricOnDevice => 'Przetwarzane na urządzeniu';

  @override
  String get metricOffline => 'Offline';

  @override
  String get metricDelegated => 'Dostęp delegowany';

  @override
  String get devicesTitle => 'Urządzenia Autopilot';

  @override
  String get reloadDevices => 'Odśwież urządzenia';

  @override
  String get searchSerialHint => 'Szukaj numeru seryjnego';

  @override
  String get emptyDevicesTitle => 'Nie znaleziono urządzeń';

  @override
  String get emptyDevicesError => 'Nie można załadować urządzeń';

  @override
  String get emptyDevicesBody =>
      'Wyszukaj według numeru seryjnego lub zeskanuj kod QR wstępnej aprowizacji (White Glove).';

  @override
  String get noGroupTag => 'Brak tagu grupy';

  @override
  String get loadMoreDevices => 'Załaduj więcej urządzeń';

  @override
  String get heroKicker => 'GOTOWE NA KOLEJNEGO KLIENTA';

  @override
  String get heroHeadline => 'Jedno skanowanie.\nWszystko na swoim miejscu.';

  @override
  String get heroBody =>
      'Zidentyfikuj urządzenie, sprawdź przypisanie, dostosuj konfigurację.\nTwój proces wstępnej aprowizacji bez zbędnych kroków.';

  @override
  String get scanDeviceCode => 'Skanuj kod urządzenia';

  @override
  String get connectionTitle => 'Połączenie i przejrzystość';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Dzierżawa: $tenant\nKonto: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot jest źródłem planowanej nazwy urządzenia, tagu grupy i użytkownika Autopilot. Entra ID i Intune są odczytywane oddzielnie. Zmiany wprowadzone tutaj nie zmieniają nazw urządzeń z systemem Windows, które są już zarządzane, ani nie zmieniają głównego użytkownika w usłudze Intune.\n\nW fazie wstępnej aprowizacji rekordy Entra i Intune mogą jeszcze nie istnieć. Aplikacja nigdy nie uruchamia wdrożenia, ponownego zapieczętowania (reseal) ani ponownego uruchomienia.';

  @override
  String get showPrivacyNotice => 'Pokaż informacje o prywatności';

  @override
  String get findDeviceTitle => 'Znajdź urządzenie na podstawie kodu';

  @override
  String get findDeviceIntro =>
      'Kod nie powoduje żadnych zmian. Wyszukiwanie w aktualnie zalogowanej dzierżawie:';

  @override
  String findAutopilotId(Object id) {
    return 'Identyfikator Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Numer seryjny: $serial';
  }

  @override
  String get notIncluded => 'Nie uwzględniono';

  @override
  String findTenant(Object tenant) {
    return 'Dzierżawa: $tenant';
  }

  @override
  String get findDeviceAction => 'Znajdź urządzenie';

  @override
  String get configureDevice => 'Konfiguruj urządzenie';

  @override
  String get reloadState => 'Odśwież stan';

  @override
  String get demoDeviceBanner =>
      'DEMO • Żadne rzeczywiste urządzenia nie są zmieniane.';

  @override
  String get newClient => 'Nowy klient';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'Odrzucić wersję roboczą?';

  @override
  String get reloadDiscardBody =>
      'Odświeżenie spowoduje odrzucenie niezapisanych danych.';

  @override
  String get leaveDiscardBody =>
      'Niezapisane dane zostaną odrzucone po opuszczeniu ekranu.';

  @override
  String get confirmDemo => 'Zastosuj w demo';

  @override
  String get confirmChange => 'Potwierdź zmianę';

  @override
  String get reloadedDemo =>
      'Dane ponownie odczytano z wersji demo. Zmiany w chmurze mogą być widoczne z opóźnieniem. Sprawdź wartości docelowe.';

  @override
  String get reloadedCloud =>
      'Dane ponownie odczytano z Microsoft. Zmiany w chmurze mogą być widoczne z opóźnieniem. Sprawdź wartości docelowe.';

  @override
  String get saveConfirmTitle => 'Zmienić konfigurację Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Urządzenie: $serial\nIdentyfikator Autopilot: $id\n\nPlanowana nazwa: $oldName → $newName\nTag grupy: $oldTag → $newTag\n\nTa czynność zmienia konfigurację Autopilot, a nie bieżącą nazwę urządzenia z systemem Windows, które jest już zarządzane. Przypisania profilów i grup mogą ulec zmianie z powodu nowego tagu grupy.';
  }

  @override
  String get saveDoneDemo =>
      'Zastosowano zmianę demo. Odśwież, aby zobaczyć aktualny stan.';

  @override
  String get saveDoneCloud =>
      'Microsoft zaakceptował żądanie zmiany (HTTP 204). Nie oznacza to jeszcze, że wdrożenie i profile ją uwzględniły. Odśwież po krótkiej chwili.';

  @override
  String get assignRemoveTitle => 'Usunąć przypisanie Autopilot?';

  @override
  String get assignTitle => 'Przypisać użytkownika Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Urządzenie: $serial\n\nObecnie: $current\nNowy: $next\n\nTa czynność zmienia tylko użytkownika Autopilot, a nie głównego użytkownika w usłudze Intune ani właściciela urządzenia w Entra.';
  }

  @override
  String get notAssignedShort => 'Nieprzypisane';

  @override
  String get noAssignmentShort => 'Brak przypisania';

  @override
  String get assignDoneDemo =>
      'Żądanie przypisania zapisano w wersji demo. Odśwież i sprawdź stan.';

  @override
  String get assignDoneCloud =>
      'Żądanie przypisania zostało zaakceptowane przez Microsoft. Odśwież i sprawdź stan.';

  @override
  String get scanNameTitle => 'Skanuj nazwę urządzenia';

  @override
  String get useScannedNameTitle => 'Użyć zeskanowanej nazwy?';

  @override
  String useScannedNameBody(Object name) {
    return 'Nowa wersja robocza: $name\n\nJeszcze bez zmian w chmurze.';
  }

  @override
  String get autopilotConfigTitle => 'Konfiguracja Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Wartości docelowe dla wdrożenia. Numer seryjny i identyfikator sprzętu pozostają bez zmian.';

  @override
  String get plannedNameLabel =>
      'Planowana nazwa urządzenia z systemem Windows';

  @override
  String get plannedNameHelper =>
      'Puste = nazwa nadawana przez profil wdrożenia';

  @override
  String get scanNameTooltip =>
      'Odczytaj nazwę urządzenia z kodu QR / kodu kreskowego';

  @override
  String get groupTagLabel => 'Tag grupy';

  @override
  String get reviewSave => 'Przejrzyj i zapisz zmiany';

  @override
  String get reloadCloudState => 'Odśwież stan z chmury';

  @override
  String get autopilotUserTitle => 'Użytkownik Autopilot';

  @override
  String get noDisplayName => 'Nie przypisano nazwy wyświetlanej';

  @override
  String get noUserAssigned => 'Nie przypisano użytkownika';

  @override
  String get selectUser => 'Wybierz użytkownika';

  @override
  String get removeAssignment => 'Usuń przypisanie';

  @override
  String get identityTitle => 'Tożsamość i bieżący stan zarządzania';

  @override
  String get labelAutopilotId => 'Identyfikator Autopilot';

  @override
  String get labelSerialReadOnly => 'Numer seryjny (tylko do odczytu)';

  @override
  String get labelEnrollmentState => 'Stan rejestracji';

  @override
  String contextNotLoaded(Object error) {
    return 'Dane Intune/Entra nie zostały w pełni załadowane: $error';
  }

  @override
  String get noIntuneRecord =>
      'Brak jeszcze rekordu Intune lub połączony rekord został usunięty. Może to być normalne podczas wstępnej aprowizacji.';

  @override
  String get labelCurrentName => 'Bieżąca nazwa';

  @override
  String get labelOs => 'System operacyjny';

  @override
  String get labelCompliance => 'Zgodność';

  @override
  String get labelLastSync => 'Ostatnia synchronizacja';

  @override
  String get labelIntuneUser => 'Użytkownik Intune';

  @override
  String get noEntraIdentity =>
      'Nie znaleziono jeszcze tożsamości urządzenia w Entra.';

  @override
  String get labelDisplayName => 'Nazwa wyświetlana';

  @override
  String get labelDeviceId => 'Identyfikator urządzenia';

  @override
  String get labelJoinType => 'Typ dołączenia';

  @override
  String get labelEnabled => 'Włączone';

  @override
  String get pickerTitle => 'Wyszukaj użytkowników w dzierżawie';

  @override
  String get pickerLabel => 'Nazwa lub UPN (początek)';

  @override
  String get pickerLimit =>
      'Maksymalnie 25 wyników. W razie potrzeby zawęź wyszukiwanie.';

  @override
  String get pickerSearch => 'Szukaj';

  @override
  String get scanCodeTitle => 'Skanuj kod';

  @override
  String get scanNotice =>
      'Aparat uruchamia się dopiero po udzieleniu zgody. Kody QR i kody kreskowe są dekodowane na tym urządzeniu. Żadne zdjęcia nie są przesyłane i żadne zmiany nie są stosowane automatycznie.';

  @override
  String get startCamera => 'Uruchom aparat';

  @override
  String get captureDecode => 'Zrób zdjęcie i zdekoduj';

  @override
  String get stopCamera => 'Zatrzymaj aparat';

  @override
  String get importImage => 'Importuj obraz';

  @override
  String get manualTitle => 'Skaner sprzętowy lub wprowadzanie ręczne';

  @override
  String get manualHint =>
      'Skanery USB i Bluetooth wpisują dane w to pole i zwykle kończą klawiszem Enter.';

  @override
  String get codeContentLabel => 'Zawartość kodu';

  @override
  String get codeContentHint =>
      'Numer seryjny, nazwa urządzenia lub tekst kodu QR';

  @override
  String get useText => 'Użyj tekstu';

  @override
  String get cameraPreview => 'Podgląd z aparatu';

  @override
  String get cameraOff => 'Aparat jest wyłączony';

  @override
  String get imageTypeLabel => 'Obraz kodu';

  @override
  String get statusUnauthorized => 'Sesja wygasła. Zaloguj się ponownie.';

  @override
  String get statusForbidden =>
      'Brak uprawnień. Sprawdź zgodę administratora, rolę Intune i licencję.';

  @override
  String get statusNotFound =>
      'Nie znaleziono urządzenia. Sprawdź kod i aktywną dzierżawę.';

  @override
  String get statusConflict => 'Konflikt z inną zmianą. Odśwież urządzenie.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft ogranicza liczbę żądań. Spróbuj ponownie za $seconds s.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft ogranicza liczbę żądań. Spróbuj ponownie za kilka sekund.';

  @override
  String get statusRejected =>
      'Microsoft Graph odrzucił żądanie. Przed ponowną próbą zmian odśwież dane.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' Identyfikator żądania: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Wprowadź prawidłowy identyfikator GUID.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 znaków: litery, cyfry, łącznik; nie same cyfry.';

  @override
  String get msgGroupTagTooLong => 'Tag grupy: maksymalnie 128 znaków.';

  @override
  String get msgNoControlCharacters => 'Znaki sterujące są niedozwolone.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Znaki sterujące są niedozwolone.';

  @override
  String get msgScanEmpty => 'Wprowadź lub zeskanuj kod.';

  @override
  String get msgScanTooLarge => 'Kod jest za duży (maks. 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Wprowadź co najmniej dwa znaki.';

  @override
  String get msgSearchTooShort =>
      'Aby wyszukać, wprowadź co najmniej dwa znaki.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Kod jest pusty lub za duży (maks. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Wieloblokowe kody QR nie są obsługiwane. Zeskanuj zamiast tego numer seryjny.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Nieprawidłowe pole w kodzie urządzenia: $field.';
  }

  @override
  String get msgZtdIdInvalid =>
      'Identyfikator ZtdId w kodzie QR nie jest prawidłowym identyfikatorem GUID.';

  @override
  String get msgTenantIdInvalid =>
      'Identyfikator TenantId w kodzie QR nie jest prawidłowym identyfikatorem GUID.';

  @override
  String get msgCodeWithoutIdentifier =>
      'W kodzie QR nie znaleziono pola ZtdId, SerialNumber ani DeviceName.';

  @override
  String get msgTextCodeInvalid =>
      'Kod tekstowy jest za długi lub zawiera znaki sterujące.';

  @override
  String get msgUrlRejected =>
      'Adresy internetowe nie są kodami urządzeń i nigdy nie są otwierane.';

  @override
  String get msgJsonInvalid => 'Kod QR nie zawiera prawidłowego formatu JSON.';

  @override
  String get msgJsonObjectRequired =>
      'Kod urządzenia musi zawierać obiekt JSON.';

  @override
  String get msgTenantMismatch =>
      'Ten kod QR należy do innej dzierżawy. Nie wysłano żadnego żądania.';

  @override
  String get msgNameOnlyCode =>
      'Kod zawiera tylko nazwę urządzenia. Zeskanuj numer seryjny lub kod wstępnej aprowizacji.';

  @override
  String get msgNoNameInCode =>
      'Ten kod nie zawiera nazwy urządzenia. Zeskanuj etykietę z nazwą.';

  @override
  String get msgGuidsRequired =>
      'Identyfikator dzierżawy i identyfikator klienta muszą być prawidłowymi identyfikatorami GUID.';

  @override
  String get msgInvalidCallback => 'Nieprawidłowy adres zwrotny logowania.';

  @override
  String get msgBrowserNotOpened =>
      'Nie można otworzyć przeglądarki systemowej.';

  @override
  String get msgSignInExpired => 'Logowanie wygasło.';

  @override
  String get msgSignInUnmatched => 'Nie można dopasować odpowiedzi logowania.';

  @override
  String msgSignInRejected(Object error) {
    return 'Logowanie Microsoft zostało odrzucone: $error. Sprawdź dzierżawę, uprawnienia i dostęp warunkowy.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft nie zwrócił kodu autoryzacji.';

  @override
  String get msgSignInDiscarded => 'To logowanie zostało odrzucone.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Logowanie anulowano lub wystąpił błąd przeglądarki ($code).';
  }

  @override
  String get msgSignInNoNetwork =>
      'Brak połączenia sieciowego na potrzeby logowania.';

  @override
  String get msgSignInUnreachable => 'Logowanie Microsoft jest niedostępne.';

  @override
  String get msgSignInTimeout => 'Upłynął limit czasu logowania Microsoft.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Żądanie tokenu nie powiodło się (HTTP $status). Zaloguj się ponownie i sprawdź zgodę administratora.';
  }

  @override
  String get msgTokenInvalid => 'Nieprawidłowa odpowiedź tokenu z Microsoft.';

  @override
  String get msgTokenIncomplete => 'Niekompletna odpowiedź tokenu z Microsoft.';

  @override
  String get msgSessionExpired => 'Sesja wygasła. Zaloguj się ponownie.';

  @override
  String get msgSessionEnded => 'Sesja aplikacji została już zakończona.';

  @override
  String get msgRenewNoNetwork => 'Brak połączenia, aby odnowić logowanie.';

  @override
  String get msgRenewUnreachable =>
      'Usługa logowania jest niedostępna. Spróbuj ponownie.';

  @override
  String get msgRenewTimeout => 'Upłynął limit czasu odnawiania sesji.';

  @override
  String get msgSignInResponseInvalid =>
      'Odpowiedź logowania była nieprawidłowa. Spróbuj ponownie.';

  @override
  String get msgConfigLoadFailed =>
      'Nie można załadować zapisanej konfiguracji. Wprowadź identyfikatory ponownie.';

  @override
  String get msgConfigSaveFailed => 'Nie można zapisać konfiguracji.';

  @override
  String get msgConfigDeleteFailed =>
      'Nie można usunąć zapisanej konfiguracji.';

  @override
  String get msgUntrustedEndpoint =>
      'Zablokowano niezaufany adres kontynuacji Graph.';

  @override
  String get msgInvalidDeviceId =>
      'Nieprawidłowy identyfikator urządzenia. Nie wysłano żadnego żądania.';

  @override
  String get msgGraphNoNetwork =>
      'Brak połączenia sieciowego. Zmiany nie zostały potwierdzone; odśwież dane przed ponowną próbą.';

  @override
  String get msgGraphUnreachable =>
      'Graph jest niedostępny. Odśwież dane przed ponownym zapisem.';

  @override
  String get msgGraphTimeout =>
      'Przekroczono limit czasu. Serwer mógł już zastosować zmiany. Odśwież dane.';

  @override
  String get msgGraphUnreadable => 'Nie można odczytać odpowiedzi Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Nieoczekiwany format danych z Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Nie znaleziono urządzenia demo.';

  @override
  String get msgConfigChanged =>
      'Konfiguracja została w międzyczasie zmieniona. Odśwież dane i ponownie sprawdź swoją wersję roboczą.';

  @override
  String get msgAssignmentChanged =>
      'Przypisanie użytkownika zostało w międzyczasie zmienione. Odśwież dane.';

  @override
  String get msgNoUsersFound => 'Nie znaleziono użytkowników.';

  @override
  String get msgImageFormat => 'Użyj obrazu PNG lub JPEG.';

  @override
  String get msgImageTooLarge =>
      'Nieprawidłowy lub za duży obraz (maks. 25 megapikseli).';

  @override
  String get msgImageCorrupt =>
      'Plik obrazu jest uszkodzony lub nieobsługiwany.';

  @override
  String get msgImageUnreadable => 'Nie można odczytać obrazu.';

  @override
  String get msgNoCodeFound =>
      'Nie znaleziono czytelnego kodu QR ani kodu kreskowego. Zbliż się, unikaj odblasków i spróbuj ponownie.';

  @override
  String get msgCameraNotFound =>
      'Nie znaleziono aparatu. Użyj importu obrazu.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Aparat jest niedostępny ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'Obraz jest za duży. Maksymalnie 20 MB.';

  @override
  String get msgImageFileUnopenable => 'Nie można otworzyć pliku obrazu.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Wybór obrazu jest niedostępny ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Wykonanie zdjęcia nie powiodło się ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Nie można przetworzyć tymczasowego zdjęcia.';

  @override
  String get msgCaptureDeleteFailed =>
      'Nie można usunąć tymczasowego zdjęcia. Sprawdź pamięć podręczną aplikacji.';

  @override
  String get msgFieldRequired => 'To pole jest wymagane.';

  @override
  String get msgInvalidCredentials =>
      'Nieprawidłowa nazwa użytkownika lub hasło.';

  @override
  String get msgMfaRequired =>
      'To konto wymaga uwierzytelniania wieloskładnikowego. Użyj zamiast tego opcji \"Logowanie użytkownika (przeglądarka)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Zasady dostępu warunkowego zablokowały logowanie. Użyj opcji \"Logowanie użytkownika (przeglądarka)\" lub skontaktuj się z administratorem.';

  @override
  String get msgConsentRequired =>
      'Brak zgody na uprawnienia aplikacji. Poproś administratora o udzielenie zgody administratora.';

  @override
  String get msgClientSecretInvalid =>
      'Wpis tajny klienta jest nieprawidłowy. Wprowadź wartość wpisu tajnego, a nie jego identyfikator.';

  @override
  String get msgClientSecretExpired =>
      'Wpis tajny klienta wygasł. Utwórz nowy wpis tajny w rejestracji aplikacji.';

  @override
  String get msgAppNotFound =>
      'Aplikacja logowania nie jest dostępna w tej dzierżawie. Poproś administratora o jej zezwolenie lub użyj logowania w przeglądarce z własną rejestracją aplikacji.';

  @override
  String get msgTenantNotFound =>
      'Nie znaleziono dzierżawy. Sprawdź identyfikator dzierżawy lub domenę w nazwie użytkownika.';

  @override
  String get msgUsernameInvalid =>
      'Wprowadź nazwę użytkownika w formacie nazwa@firma.com, aby można było znaleźć dzierżawę.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Aby używać nazwy użytkownika i hasła, włącz opcję \"Zezwalaj na publiczne przepływy klienta\" w rejestracji aplikacji.';

  @override
  String get msgCredentialStoreFailed =>
      'Nie można bezpiecznie zapisać ani odczytać poświadczeń na tym urządzeniu.';

  @override
  String get settingsTitle => 'Ustawienia';

  @override
  String get settingsTooltip => 'Ustawienia';

  @override
  String get authSectionTitle => 'Metoda uwierzytelniania';

  @override
  String get authInteractiveTitle => 'Logowanie użytkownika (przeglądarka)';

  @override
  String get authInteractiveBody =>
      'Zaloguj się kontem służbowym Microsoft w przeglądarce systemowej. Obsługuje MFA i dostęp warunkowy. Zalecane.';

  @override
  String get authPasswordTitle => 'Nazwa użytkownika i hasło';

  @override
  String get authPasswordBody =>
      'Zaloguj się nazwą użytkownika i hasłem bezpośrednio w aplikacji. Identyfikator dzierżawy ani identyfikator aplikacji nie są potrzebne: dzierżawa jest ustalana na podstawie nazwy użytkownika.';

  @override
  String get authPasswordWarning =>
      'Microsoft odradza ten przepływ. Jeśli konto wymaga MFA, aplikacja automatycznie przechodzi do logowania za pomocą kodu. Zasady dostępu warunkowego lub Twoja organizacja mogą nadal go blokować, a aplikacja Microsoft Intune PowerShell musi być dozwolona. Jeśli to możliwe, używaj logowania w przeglądarce.';

  @override
  String get authDeviceCodeTitle =>
      'Logowanie użytkownika za pomocą kodu (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Zaloguj się kontem służbowym Microsoft na dowolnym urządzeniu, w tym z uwierzytelnianiem wieloskładnikowym (MFA). Identyfikator dzierżawy ani identyfikator aplikacji nie są potrzebne: dzierżawa jest ustalana na podstawie nazwy użytkownika.';

  @override
  String get authDeviceCodeShort => 'Logowanie kodem (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Wprowadź swoją nazwę użytkownika. Otrzymasz krótki kod i zalogujesz się na stronie Microsoft, w tym z uwierzytelnianiem wieloskładnikowym. Hasło nigdy nie jest wprowadzane w tej aplikacji.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Używa publicznego klienta Microsoft Intune PowerShell. MFA jest obsługiwane. Niektóre organizacje blokują tę metodę logowania za pomocą dostępu warunkowego.';

  @override
  String get signInDeviceCode => 'Zaloguj się za pomocą kodu';

  @override
  String get deviceCodeDialogTitle => 'Logowanie za pomocą kodu';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Otwórz $url na dowolnym urządzeniu i wprowadź ten kod. Następnie zaloguj się i w razie potrzeby potwierdź uwierzytelnianie wieloskładnikowe.';
  }

  @override
  String get deviceCodeMfaNote =>
      'To konto wymaga uwierzytelniania wieloskładnikowego, dlatego logowanie jest kontynuowane za pomocą kodu.';

  @override
  String get deviceCodeOpen => 'Otwórz stronę logowania';

  @override
  String get deviceCodeCopy => 'Kopiuj kod';

  @override
  String get deviceCodeCopied => 'Skopiowano kod.';

  @override
  String get deviceCodeWaiting => 'Oczekiwanie na zakończenie logowania …';

  @override
  String get deviceCodeCodeLabel => 'Kod logowania';

  @override
  String get msgDeviceCodeExpired =>
      'Kod wygasł przed zakończeniem logowania. Spróbuj ponownie.';

  @override
  String get msgDeviceCodeDeclined => 'Logowanie zostało odrzucone.';

  @override
  String get authEnterpriseTitle => 'Aplikacja firmowa (wpis tajny klienta)';

  @override
  String get authEnterpriseBody =>
      'Połącz jako sama aplikacja za pomocą rejestracji aplikacji i wpisu tajnego klienta. Używa uprawnień aplikacji bez zalogowanego użytkownika.';

  @override
  String get authEnterpriseWarning =>
      'Wpis tajny klienta zapewnia dostęp w całym zakresie aplikacji. Użyj dedykowanej rejestracji aplikacji z najmniejszymi uprawnieniami, regularnie rotuj wpis tajny i udziel zgody administratora na uprawnienia aplikacji.';

  @override
  String get credentialsSectionTitle => 'Poświadczenia';

  @override
  String get saveCredentialsTitle => 'Zapisz poświadczenia na tym urządzeniu';

  @override
  String get saveCredentialsBody =>
      'Zapisuje nazwę użytkownika, hasło lub wpis tajny klienta w postaci zaszyfrowanej w systemowym magazynie kluczy, aby nie trzeba było wpisywać ich ponownie. Domyślnie wyłączone.';

  @override
  String get savedCredentialsPresent =>
      'Poświadczenia są zapisane na tym urządzeniu.';

  @override
  String get savedCredentialsNone => 'Nie zapisano żadnych poświadczeń.';

  @override
  String get deleteCredentials => 'Usuń zapisane poświadczenia';

  @override
  String get credentialsDeleted => 'Zapisane poświadczenia zostały usunięte.';

  @override
  String get languageSectionTitle => 'Język';

  @override
  String authMethodLabel(Object method) {
    return 'Uwierzytelnianie: $method';
  }

  @override
  String get changeAuth => 'Zmień';

  @override
  String get authInteractiveShort => 'Logowanie użytkownika';

  @override
  String get authPasswordShort => 'Nazwa użytkownika i hasło';

  @override
  String get authEnterpriseShort => 'Aplikacja firmowa';

  @override
  String get usernameLabel => 'Nazwa użytkownika (UPN)';

  @override
  String get passwordLabel => 'Hasło';

  @override
  String get clientSecretLabel => 'Wartość wpisu tajnego klienta';

  @override
  String get showSecret => 'Pokaż';

  @override
  String get hideSecret => 'Ukryj';

  @override
  String get loginIntroPassword =>
      'Zaloguj się kontem służbowym Microsoft. Dzierżawa jest ustalana na podstawie nazwy użytkownika. Hasło jest wysyłane bezpośrednio do Microsoft i jest zapisywane tylko wtedy, gdy włączysz zapisywanie w ustawieniach.';

  @override
  String get loginIntroEnterprise =>
      'Połącz się za pomocą rejestracji aplikacji firmowej. Wpis tajny klienta jest wysyłany bezpośrednio do Microsoft i jest zapisywany tylko wtedy, gdy włączysz zapisywanie w ustawieniach.';

  @override
  String get clientSecretNotePassword =>
      'Używa publicznego klienta Microsoft Intune PowerShell, tak jak oryginalna aplikacja Windows Autopilot Companion. Bez MFA. Aplikacja otrzymuje tylko uprawnienia delegowane.';

  @override
  String get clientSecretNoteEnterprise =>
      'Wymaga rejestracji aplikacji z uprawnieniami aplikacji i zgodą administratora. Aplikacja działa bez zalogowanego użytkownika.';

  @override
  String get signInEnterprise => 'Połącz za pomocą aplikacji firmowej';

  @override
  String enterpriseUser(Object clientId) {
    return 'Aplikacja firmowa $clientId';
  }

  @override
  String get rememberNote =>
      'Poświadczenia są bezpiecznie zapisywane po pomyślnym zalogowaniu (zobacz Ustawienia).';

  @override
  String get msgBiometricUnsupported =>
      'To urządzenie nie ma odcisku palca, rozpoznawania twarzy ani blokady ekranu, z których aplikacja mogłaby korzystać.';

  @override
  String get msgBiometricNotEnrolled =>
      'Na tym urządzeniu nie skonfigurowano odcisku palca, rozpoznawania twarzy ani blokady ekranu. Najpierw skonfiguruj je w ustawieniach urządzenia.';

  @override
  String get msgBiometricFailed =>
      'Nie można zweryfikować tożsamości. Spróbuj ponownie.';

  @override
  String get msgBiometricLockedOut =>
      'Zbyt wiele nieudanych prób. Poczekaj chwilę lub odblokuj urządzenie kodem PIN, a następnie spróbuj ponownie.';

  @override
  String get appProtectionSectionTitle => 'Ochrona aplikacji';

  @override
  String get appLockTitle => 'Odblokowanie biometryczne';

  @override
  String get appLockBody =>
      'Do otwarcia aplikacji wymagany jest odcisk palca, rozpoznawanie twarzy lub kod PIN urządzenia. Zapisane poświadczenia pozostają zablokowane do czasu odblokowania aplikacji.';

  @override
  String get appLockEnableReason =>
      'Potwierdź swoją tożsamość, aby włączyć blokadę aplikacji';

  @override
  String get appLockDisableReason =>
      'Potwierdź swoją tożsamość, aby wyłączyć blokadę aplikacji';

  @override
  String get appLockEnabledNote => 'Blokada aplikacji jest włączona.';

  @override
  String get appLockDisabledNote => 'Blokada aplikacji jest wyłączona.';

  @override
  String get appLockTimeoutTitle => 'Blokuj aplikację';

  @override
  String get lockTimeoutImmediately => 'Natychmiast po opuszczeniu aplikacji';

  @override
  String get lockTimeoutOneMinute => 'Po 1 minucie';

  @override
  String get lockTimeoutFiveMinutes => 'Po 5 minutach';

  @override
  String get lockTimeoutFifteenMinutes => 'Po 15 minutach';

  @override
  String get saveCredentialsLockHint =>
      'Wskazówka: włącz blokadę aplikacji w sekcji \"Ochrona aplikacji\", aby zapisanych poświadczeń można było używać dopiero po odblokowaniu aplikacji.';

  @override
  String get lockTitle => 'Aplikacja jest zablokowana';

  @override
  String get lockBody =>
      'Zweryfikuj swoją tożsamość, aby otworzyć aplikację i zapisane poświadczenia.';

  @override
  String get lockUnlockButton => 'Odblokuj';

  @override
  String get lockUnlockReason => 'Odblokuj aplikację Autopilot Companion';

  @override
  String get lockResetLink => 'Nie możesz odblokować? Zresetuj aplikację';

  @override
  String get lockResetTitle => 'Zresetować aplikację?';

  @override
  String get lockResetBody =>
      'Spowoduje to usunięcie zapisanych poświadczeń oraz zapisanych identyfikatorów dzierżawy i aplikacji oraz wyłączenie blokady aplikacji. Język i metoda logowania zostaną zachowane.';

  @override
  String get lockResetConfirm => 'Usuń dane i zresetuj';

  @override
  String get loginAppTitle =>
      'Aplikacja towarzysząca dla Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Znajdź urządzenia Windows Autopilot za pomocą kodu QR lub kodu kreskowego i przygotuj je do wstępnej aprowizacji (white glove): nazwa urządzenia, tag grupy i przypisany użytkownik.';

  @override
  String get loginRefsTitle => 'Oparte na';

  @override
  String get loginRefsIntro =>
      'Następca przykładowej aplikacji Xamarin od Microsoft, rozszerzony o pomysły z wersji Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (przykładowa aplikacja Microsoft, zarchiwizowana)';

  @override
  String get loginRefMike =>
      'Autopilot Companion Power App (blog Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Niezależna aplikacja firmy Carecon. Nie jest powiązana z Microsoft, przez niego popierana ani sponsorowana. Microsoft, Intune, Windows i Entra są znakami towarowymi grupy firm Microsoft.';

  @override
  String get openInBrowser => 'Otwórz w przeglądarce';

  @override
  String get navApps => 'Aplikacje';

  @override
  String get appsTitle => 'Wyszukiwanie aplikacji Intune';

  @override
  String get appsIntro =>
      'Wprowadź identyfikator aplikacji z dziennika Intune Management Extension lub fragment nazwy aplikacji. Pokaże to, jaka aplikacja kryje się za identyfikatorem, na przykład gdy zawodzi Enrollment Status Page (ESP).';

  @override
  String get appsSearchHint => 'Identyfikator lub nazwa aplikacji';

  @override
  String get appsSearchAction => 'Szukaj aplikacji';

  @override
  String get appsPaste => 'Wklej ze schowka';

  @override
  String appsResultCount(Object count) {
    return 'Wyniki: $count';
  }

  @override
  String get appsEmptyTitle => 'Nie znaleziono aplikacji';

  @override
  String get appsEmptyBody =>
      'Sprawdź identyfikator lub nazwę. Konto musi mieć uprawnienie do odczytu aplikacji Intune.';

  @override
  String get appsIdLabel => 'Identyfikator aplikacji';

  @override
  String get appsCopyId => 'Kopiuj identyfikator aplikacji';

  @override
  String get appsIdCopied => 'Skopiowano identyfikator aplikacji.';

  @override
  String get appsAssigned => 'Przypisano';

  @override
  String get appsNotAssigned => 'Nieprzypisane';

  @override
  String appsPublisher(Object publisher) {
    return 'Wydawca: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Utworzono: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Zmieniono: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Wprowadź identyfikator aplikacji (GUID) lub co najmniej dwa znaki nazwy aplikacji.';

  @override
  String get msgIntuneAppNotFound =>
      'Nie znaleziono aplikacji Intune o tym identyfikatorze.';

  @override
  String get msgInvalidAppId =>
      'Nieprawidłowy identyfikator aplikacji. Nie wysłano żadnego żądania.';

  @override
  String get groupTagsLoading => 'Ładowanie tagów grup z Intune …';

  @override
  String get groupTagsReload => 'Odśwież tagi grup';

  @override
  String get groupTagHelper =>
      'Można wybrać tylko tagi grup, które są już używane w Intune. Nowy tag wymaga Twojego potwierdzenia.';

  @override
  String get groupTagAddNew => 'Dodaj nowy tag grupy …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (nowy)';
  }

  @override
  String get groupTagNewTitle => 'Nowy tag grupy';

  @override
  String get groupTagNewLabel => 'Nazwa nowego tagu grupy';

  @override
  String get groupTagNewContinue => 'Dalej';

  @override
  String get groupTagConfirmTitle => 'Utworzyć nowy tag grupy?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '„$tag” nie jest jeszcze używany przez żadne urządzenie Autopilot w tej dzierżawie. Zostanie utworzony po zapisaniu zmian. Sprawdź pisownię, ponieważ grupy dynamiczne i przypisania Autopilot zależą od tagu.';
  }

  @override
  String get groupTagConfirmAction => 'Utwórz tag';
}
