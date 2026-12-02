// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get cancel => 'Anulare';

  @override
  String get tryAgain => 'Încercați din nou';

  @override
  String get languageTooltip => 'Limbă';

  @override
  String get languageSystem => 'Implicit sistem';

  @override
  String get demoWorkspaceName => 'Spațiu de lucru demo';

  @override
  String get noticeDismiss => 'Închidere';

  @override
  String get brandLogoLabel => 'Sigla Autopilot Companion';

  @override
  String get privacyButton => 'Confidențialitate';

  @override
  String get privacyTitle => 'Confidențialitate și date aplicație';

  @override
  String get privacyBody =>
      'Camera este utilizată numai în scaner. Imaginile sunt procesate pe dispozitiv și nu sunt niciodată încărcate la Carecon sau Microsoft. Capturile camerei Windows sunt șterse din folderul temporar al aplicației după decodare.\n\nIdentificatorii dispozitivelor, numele dispozitivelor și atribuirile de utilizatori sunt schimbate direct cu Microsoft Graph în chiriașul selectat, pentru sarcina de administrare solicitată. Nu există reclame și nici telemetrie de analiză.\n\nID-ul chiriașului și ID-ul clientului public sunt stocate local. Jetoanele de acces și datele dispozitivelor rămân numai în memorie. „Încheiere sesiune aplicație” le șterge, dar nu vă deconectează de la Windows și nici de la contul dvs. Microsoft din browser.\n\nNumai dacă activați „Salvare credențiale” în Setări, numele de utilizator, parola sau secretul client sunt stocate criptat în keychain sau keystore-ul acestui dispozitiv. Le puteți șterge oricând în Setări.\n\nDacă activați blocarea aplicației în Setări, aplicația se deschide numai după ce sistemul de operare v-a verificat prin amprentă, față sau PIN-ul dispozitivului. Aplicația nu primește și nu stochează niciodată date biometrice.\n\nAplicația nu creează conturi de utilizator. Conturile de serviciu sunt administrate și șterse de organizația dvs. Microsoft poate înregistra evenimente de conectare și de administrare conform politicilor chiriașului dvs.';

  @override
  String get privacyLicenses => 'Licențe open source';

  @override
  String get privacyClose => 'Am înțeles';

  @override
  String get loginHeroChip => 'PREAPROVIZIONARE, REGÂNDITĂ';

  @override
  String get loginHeroTitle => 'Scanați.\nConfigurați.\nImplementați.';

  @override
  String get loginHeroSubtitle =>
      'De la codul QR white glove până la configurarea corectă a dispozitivului. Un flux de lucru clar pentru echipa dvs. IT.';

  @override
  String get chipQrBarcode => 'QR și cod de bare';

  @override
  String get loginTitle => 'Chiriașul dvs.\nSpațiul dvs. de lucru.';

  @override
  String get loginIntro =>
      'Conectați-vă cu contul dvs. de serviciu Microsoft. În siguranță, în browserul sistemului, cu suport MFA.';

  @override
  String get tenantIdLabel => 'ID director (chiriaș)';

  @override
  String get clientIdLabel => 'ID aplicație (client)';

  @override
  String get clientSecretNote =>
      'Nu este necesară nicio înregistrare de aplicație: aplicația utilizează clientul public Microsoft Graph Command Line Tools de la Microsoft. Parola și MFA se introduc doar pe pagina Microsoft. Nu introduceți niciodată un secret client.';

  @override
  String get signingIn => 'Se conectează …';

  @override
  String get signInButton => 'Conectare cu Microsoft';

  @override
  String get exploreDemo => 'Explorare demo offline';

  @override
  String get clearConfig => 'Ștergere configurație';

  @override
  String get accountFallback => 'Cont Microsoft';

  @override
  String get navWorkspace => 'Spațiu de lucru';

  @override
  String get navConnection => 'Conexiune';

  @override
  String get endSessionTooltip =>
      'Încheiere sesiune aplicație (nu vă deconectează de la Windows)';

  @override
  String get demoBanner =>
      'DEMO • Numai date fictive. Fără conexiune la Microsoft. Modificările rămân în memorie până părăsiți acest spațiu de lucru demo.';

  @override
  String get metricDevicesLoaded => 'Dispozitive încărcate';

  @override
  String get metricLoadedMore => 'Încărcate • mai multe disponibile';

  @override
  String get metricOnDevice => 'Procesat pe dispozitiv';

  @override
  String get metricOffline => 'Offline';

  @override
  String get metricDelegated => 'Acces delegat';

  @override
  String get devicesTitle => 'Dispozitive Autopilot';

  @override
  String get reloadDevices => 'Reîncărcare dispozitive';

  @override
  String get searchSerialHint => 'Căutare număr de serie';

  @override
  String get emptyDevicesTitle => 'Nu s-au găsit dispozitive';

  @override
  String get emptyDevicesError => 'Dispozitivele nu au putut fi încărcate';

  @override
  String get emptyDevicesBody =>
      'Căutați după numărul de serie sau scanați codul QR de preaprovizionare (White Glove).';

  @override
  String get noGroupTag => 'Fără etichetă de grup';

  @override
  String get loadMoreDevices => 'Încărcare mai multe dispozitive';

  @override
  String get heroKicker => 'GATA PENTRU URMĂTORUL CLIENT';

  @override
  String get heroHeadline => 'O singură scanare.\nTotul la locul potrivit.';

  @override
  String get heroBody =>
      'Identificați dispozitivul, verificați atribuirea, ajustați configurația.\nFluxul dvs. de preaprovizionare, fără ocolișuri.';

  @override
  String get scanDeviceCode => 'Scanare cod dispozitiv';

  @override
  String get connectionTitle => 'Conexiune și transparență';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Chiriaș: $tenant\nCont: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot este sursa numelui planificat al dispozitivului, a etichetei de grup și a utilizatorului Autopilot. Entra ID și Intune sunt citite separat. Modificările făcute aici nu redenumesc dispozitivele Windows deja administrate și nu schimbă utilizatorul principal din Intune.\n\nÎn faza de preaprovizionare, înregistrările Entra și Intune pot lipsi încă. Aplicația nu pornește niciodată o implementare, o resigilare sau o repornire.';

  @override
  String get showPrivacyNotice => 'Afișare notificare de confidențialitate';

  @override
  String get findDeviceTitle => 'Căutare dispozitiv după cod';

  @override
  String get findDeviceIntro =>
      'Codul nu efectuează nicio modificare. Căutați în chiriașul conectat în prezent:';

  @override
  String findAutopilotId(Object id) {
    return 'ID Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Număr de serie: $serial';
  }

  @override
  String get notIncluded => 'Neinclus';

  @override
  String findTenant(Object tenant) {
    return 'Chiriaș: $tenant';
  }

  @override
  String get findDeviceAction => 'Căutare dispozitiv';

  @override
  String get configureDevice => 'Configurare dispozitiv';

  @override
  String get reloadState => 'Reîncărcare stare';

  @override
  String get demoDeviceBanner => 'DEMO • Nu se modifică dispozitive reale.';

  @override
  String get newClient => 'Client nou';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'Renunțați la ciornă?';

  @override
  String get reloadDiscardBody =>
      'Reîncărcarea renunță la datele introduse și nesalvate.';

  @override
  String get leaveDiscardBody =>
      'Datele introduse și nesalvate se pierd la părăsire.';

  @override
  String get confirmDemo => 'Aplicare în demo';

  @override
  String get confirmChange => 'Confirmare modificare';

  @override
  String get reloadedDemo =>
      'Datele au fost recitite din demo. Modificările din cloud pot deveni vizibile cu întârziere. Verificați valorile țintă.';

  @override
  String get reloadedCloud =>
      'Datele au fost recitite de la Microsoft. Modificările din cloud pot deveni vizibile cu întârziere. Verificați valorile țintă.';

  @override
  String get saveConfirmTitle => 'Modificați configurația Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Dispozitiv: $serial\nID Autopilot: $id\n\nNume planificat: $oldName → $newName\nEtichetă de grup: $oldTag → $newTag\n\nAceasta modifică configurația Autopilot, nu numele curent al unui dispozitiv Windows deja administrat. Profilurile și atribuirile de grup se pot schimba din cauza unei noi etichete de grup.';
  }

  @override
  String get saveDoneDemo =>
      'Modificarea demo a fost aplicată. Reîncărcați pentru a vedea starea curentă.';

  @override
  String get saveDoneCloud =>
      'Microsoft a acceptat cererea de modificare (HTTP 204). Aceasta nu confirmă încă faptul că implementarea și profilurile au preluat-o. Reîncărcați după o scurtă așteptare.';

  @override
  String get assignRemoveTitle => 'Eliminați atribuirea Autopilot?';

  @override
  String get assignTitle => 'Atribuiți utilizator Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Dispozitiv: $serial\n\nCurent: $current\nNou: $next\n\nAceastă acțiune modifică numai utilizatorul Autopilot, nu utilizatorul principal din Intune și nici proprietarul dispozitivului din Entra.';
  }

  @override
  String get notAssignedShort => 'Neatribuit';

  @override
  String get noAssignmentShort => 'Fără atribuire';

  @override
  String get assignDoneDemo =>
      'Cererea de atribuire a fost stocată în demo. Reîncărcați și verificați starea.';

  @override
  String get assignDoneCloud =>
      'Cererea de atribuire a fost acceptată de Microsoft. Reîncărcați și verificați starea.';

  @override
  String get scanNameTitle => 'Scanare nume dispozitiv';

  @override
  String get useScannedNameTitle => 'Utilizați numele scanat?';

  @override
  String useScannedNameBody(Object name) {
    return 'Ciornă nouă: $name\n\nÎncă nicio modificare în cloud.';
  }

  @override
  String get autopilotConfigTitle => 'Configurație Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Valori țintă pentru implementare. Numărul de serie și ID-ul hardware rămân neschimbate.';

  @override
  String get plannedNameLabel => 'Nume planificat al dispozitivului Windows';

  @override
  String get plannedNameHelper =>
      'Gol = denumire conform profilului de implementare';

  @override
  String get scanNameTooltip =>
      'Citire nume dispozitiv din cod QR / cod de bare';

  @override
  String get groupTagLabel => 'Etichetă de grup';

  @override
  String get reviewSave => 'Verificare și salvare modificări';

  @override
  String get reloadCloudState => 'Reîncărcare stare cloud';

  @override
  String get autopilotUserTitle => 'Utilizator Autopilot';

  @override
  String get noDisplayName => 'Niciun nume afișat atribuit';

  @override
  String get noUserAssigned => 'Niciun utilizator atribuit';

  @override
  String get selectUser => 'Selectare utilizator';

  @override
  String get removeAssignment => 'Eliminare atribuire';

  @override
  String get identityTitle => 'Identitate și starea curentă de administrare';

  @override
  String get labelAutopilotId => 'ID Autopilot';

  @override
  String get labelSerialReadOnly => 'Număr de serie (doar citire)';

  @override
  String get labelEnrollmentState => 'Stare înrolare';

  @override
  String contextNotLoaded(Object error) {
    return 'Datele Intune/Entra nu sunt complet încărcate: $error';
  }

  @override
  String get noIntuneRecord =>
      'Încă nu există nicio înregistrare Intune sau înregistrarea asociată a fost ștearsă. Acest lucru poate fi normal în timpul preaprovizionării.';

  @override
  String get labelCurrentName => 'Nume curent';

  @override
  String get labelOs => 'Sistem de operare';

  @override
  String get labelCompliance => 'Conformitate';

  @override
  String get labelLastSync => 'Ultima sincronizare';

  @override
  String get labelIntuneUser => 'Utilizator Intune';

  @override
  String get noEntraIdentity =>
      'Încă nu s-a găsit nicio identitate de dispozitiv Entra.';

  @override
  String get labelDisplayName => 'Nume afișat';

  @override
  String get labelDeviceId => 'ID dispozitiv';

  @override
  String get labelJoinType => 'Tip de asociere';

  @override
  String get labelEnabled => 'Activat';

  @override
  String get pickerTitle => 'Căutare utilizatori în chiriaș';

  @override
  String get pickerLabel => 'Nume sau UPN (prefix)';

  @override
  String get pickerLimit =>
      'Cel mult 25 de rezultate. Rafinați căutarea dacă este necesar.';

  @override
  String get pickerSearch => 'Căutare';

  @override
  String get scanCodeTitle => 'Scanare cod';

  @override
  String get scanNotice =>
      'Camera pornește numai după ce o permiteți. Codurile QR și codurile de bare sunt decodate pe acest dispozitiv. Nu se încarcă fotografii și nu se aplică automat nicio modificare.';

  @override
  String get startCamera => 'Pornire cameră';

  @override
  String get captureDecode => 'Captură și decodare';

  @override
  String get stopCamera => 'Oprire cameră';

  @override
  String get importImage => 'Import imagine';

  @override
  String get manualTitle => 'Scaner hardware sau introducere manuală';

  @override
  String get manualHint =>
      'Scanerele USB și Bluetooth tastează în acest câmp și se încheie de obicei cu Enter.';

  @override
  String get codeContentLabel => 'Conținut cod';

  @override
  String get codeContentHint => 'Număr de serie, nume dispozitiv sau text QR';

  @override
  String get useText => 'Utilizare text';

  @override
  String get cameraPreview => 'Previzualizare cameră';

  @override
  String get cameraOff => 'Camera este oprită';

  @override
  String get imageTypeLabel => 'Imagine cod';

  @override
  String get statusUnauthorized => 'Sesiunea a expirat. Conectați-vă din nou.';

  @override
  String get statusForbidden =>
      'Permisiune lipsă. Verificați consimțământul administratorului, rolul Intune și licența.';

  @override
  String get statusNotFound =>
      'Dispozitivul nu a fost găsit. Verificați codul și chiriașul activ.';

  @override
  String get statusConflict =>
      'Conflict cu o altă modificare. Reîncărcați dispozitivul.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft limitează cererile. Reîncercați după $seconds secunde.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft limitează cererile. Reîncercați după câteva secunde.';

  @override
  String get statusRejected =>
      'Microsoft Graph a respins cererea. Reîncărcați înainte de a reîncerca modificările.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' ID cerere: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Introduceți un GUID valid.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 caractere: litere, cifre, cratimă; nu numai cifre.';

  @override
  String get msgGroupTagTooLong =>
      'Etichetă de grup: maximum 128 de caractere.';

  @override
  String get msgNoControlCharacters =>
      'Caracterele de control nu sunt permise.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Caracterele de control nu sunt permise.';

  @override
  String get msgScanEmpty => 'Introduceți sau scanați un cod.';

  @override
  String get msgScanTooLarge => 'Codul este prea mare (max. 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Introduceți cel puțin două caractere.';

  @override
  String get msgSearchTooShort =>
      'Introduceți cel puțin două caractere pentru căutare.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Codul este gol sau prea mare (max. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Codurile QR cu mai multe blocuri nu sunt acceptate. Scanați în schimb numărul de serie.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Câmp nevalid în codul dispozitivului: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId din codul QR nu este un GUID valid.';

  @override
  String get msgTenantIdInvalid =>
      'TenantId din codul QR nu este un GUID valid.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Nu s-a găsit ZtdId, SerialNumber sau DeviceName în codul QR.';

  @override
  String get msgTextCodeInvalid =>
      'Codul text este prea lung sau conține caractere de control.';

  @override
  String get msgUrlRejected =>
      'Adresele web nu sunt coduri de dispozitiv și nu sunt niciodată deschise.';

  @override
  String get msgJsonInvalid => 'Codul QR nu conține JSON valid.';

  @override
  String get msgJsonObjectRequired =>
      'Un cod de dispozitiv trebuie să conțină un obiect JSON.';

  @override
  String get msgTenantMismatch =>
      'Acest cod QR aparține unui alt chiriaș. Nu a fost trimisă nicio cerere.';

  @override
  String get msgNameOnlyCode =>
      'Codul conține numai un nume de dispozitiv. Scanați un număr de serie sau un cod de preaprovizionare.';

  @override
  String get msgNoNameInCode =>
      'Acest cod nu conține niciun nume de dispozitiv. Scanați o etichetă cu nume.';

  @override
  String get msgGuidsRequired =>
      'ID-ul chiriașului și ID-ul clientului trebuie să fie GUID-uri valide.';

  @override
  String get msgInvalidCallback =>
      'Adresă de apel invers pentru conectare nevalidă.';

  @override
  String get msgBrowserNotOpened =>
      'Browserul sistemului nu a putut fi deschis.';

  @override
  String get msgSignInExpired => 'Conectarea a expirat.';

  @override
  String get msgSignInUnmatched =>
      'Răspunsul de conectare nu a putut fi asociat.';

  @override
  String msgSignInRejected(Object error) {
    return 'Conectarea Microsoft a fost respinsă: $error. Verificați chiriașul, permisiunile și Accesul condiționat.';
  }

  @override
  String get msgNoAuthCode =>
      'Microsoft nu a returnat niciun cod de autorizare.';

  @override
  String get msgSignInDiscarded => 'Această conectare a fost abandonată.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Conectare anulată sau eroare de browser ($code).';
  }

  @override
  String get msgSignInNoNetwork =>
      'Nu există conexiune la rețea pentru conectare.';

  @override
  String get msgSignInUnreachable => 'Conectarea Microsoft nu este accesibilă.';

  @override
  String get msgSignInTimeout =>
      'Conectarea Microsoft a depășit timpul de așteptare.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Cererea de jeton a eșuat (HTTP $status). Conectați-vă din nou și verificați consimțământul administratorului.';
  }

  @override
  String get msgTokenInvalid => 'Răspuns de jeton nevalid de la Microsoft.';

  @override
  String get msgTokenIncomplete =>
      'Răspuns de jeton incomplet de la Microsoft.';

  @override
  String get msgSessionExpired => 'Sesiunea a expirat. Conectați-vă din nou.';

  @override
  String get msgSessionEnded => 'Sesiunea aplicației s-a încheiat deja.';

  @override
  String get msgRenewNoNetwork =>
      'Nu există conexiune pentru reînnoirea conectării.';

  @override
  String get msgRenewUnreachable =>
      'Serviciul de conectare nu este accesibil. Încercați din nou.';

  @override
  String get msgRenewTimeout =>
      'Reînnoirea sesiunii a depășit timpul de așteptare.';

  @override
  String get msgSignInResponseInvalid =>
      'Răspunsul de conectare a fost nevalid. Încercați din nou.';

  @override
  String get msgConfigLoadFailed =>
      'Configurația salvată nu a putut fi încărcată. Introduceți din nou ID-urile.';

  @override
  String get msgConfigSaveFailed => 'Configurația nu a putut fi salvată.';

  @override
  String get msgConfigDeleteFailed =>
      'Configurația salvată nu a putut fi ștearsă.';

  @override
  String get msgUntrustedEndpoint =>
      'Adresă de continuare Graph nesigură, blocată.';

  @override
  String get msgInvalidDeviceId =>
      'ID de dispozitiv nevalid. Nu a fost trimisă nicio cerere.';

  @override
  String get msgGraphNoNetwork =>
      'Nu există conexiune la rețea. Modificările nu sunt confirmate; reîncărcați înainte de a reîncerca.';

  @override
  String get msgGraphUnreachable =>
      'Graph nu este accesibil. Reîncărcați înainte de a salva din nou.';

  @override
  String get msgGraphTimeout =>
      'Timp de așteptare depășit. Este posibil ca serverul să fi aplicat deja modificările. Reîncărcați.';

  @override
  String get msgGraphUnreadable => 'Răspunsul Graph nu a putut fi citit.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Format de date neașteptat de la Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Dispozitivul demo nu a fost găsit.';

  @override
  String get msgConfigChanged =>
      'Configurația a fost modificată între timp. Reîncărcați și verificați din nou ciorna.';

  @override
  String get msgAssignmentChanged =>
      'Atribuirea utilizatorului a fost modificată între timp. Reîncărcați.';

  @override
  String get msgNoUsersFound => 'Nu s-au găsit utilizatori.';

  @override
  String get msgImageFormat => 'Utilizați o imagine PNG sau JPEG.';

  @override
  String get msgImageTooLarge =>
      'Imagine nevalidă sau prea mare (max. 25 de megapixeli).';

  @override
  String get msgImageCorrupt =>
      'Fișierul imagine este corupt sau nu este acceptat.';

  @override
  String get msgImageUnreadable => 'Imaginea nu a putut fi citită.';

  @override
  String get msgNoCodeFound =>
      'Nu s-a găsit niciun cod QR sau cod de bare lizibil. Apropiați-vă, evitați reflexiile și încercați din nou.';

  @override
  String get msgCameraNotFound =>
      'Nu s-a găsit nicio cameră. Utilizați în schimb importul de imagine.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Camera nu este disponibilă ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'Imaginea este prea mare. Maximum 20 MB.';

  @override
  String get msgImageFileUnopenable =>
      'Fișierul imagine nu a putut fi deschis.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Selectarea imaginii nu este disponibilă ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Captura a eșuat ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Captura temporară nu a putut fi procesată.';

  @override
  String get msgCaptureDeleteFailed =>
      'Captura temporară nu a putut fi ștearsă. Verificați memoria cache a aplicației.';

  @override
  String get msgFieldRequired => 'Acest câmp este obligatoriu.';

  @override
  String get msgInvalidCredentials => 'Nume de utilizator sau parolă nevalide.';

  @override
  String get msgMfaRequired =>
      'Acest cont necesită autentificare multifactor. Utilizați în schimb „Conectare utilizator (browser)”.';

  @override
  String get msgConditionalAccessBlocked =>
      'O politică de Acces condiționat a blocat conectarea. Utilizați „Conectare utilizator (browser)” sau solicitați ajutor administratorului.';

  @override
  String get msgConsentRequired =>
      'Lipsește consimțământul pentru permisiunile aplicației. Solicitați administratorului să acorde consimțământul administratorului.';

  @override
  String get msgClientSecretInvalid =>
      'Secretul client este nevalid. Introduceți valoarea secretului, nu ID-ul secretului.';

  @override
  String get msgClientSecretExpired =>
      'Secretul client a expirat. Creați un secret nou în înregistrarea aplicației.';

  @override
  String get msgAppNotFound =>
      'Aplicația de conectare nu este disponibilă în acest chiriaș. Solicitați administratorului să o permită sau utilizați conectarea prin browser cu propria înregistrare de aplicație.';

  @override
  String get msgTenantNotFound =>
      'Chiriașul nu a fost găsit. Verificați ID-ul chiriașului sau domeniul din numele de utilizator.';

  @override
  String get msgUsernameInvalid =>
      'Introduceți numele de utilizator în forma nume@companie.com pentru ca chiriașul să poată fi găsit.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Activați „Permitere fluxuri de client public” în înregistrarea aplicației pentru a utiliza numele de utilizator și parola.';

  @override
  String get msgCredentialStoreFailed =>
      'Credențialele nu au putut fi salvate sau citite în siguranță pe acest dispozitiv.';

  @override
  String get settingsTitle => 'Setări';

  @override
  String get settingsTooltip => 'Setări';

  @override
  String get authSectionTitle => 'Metodă de autentificare';

  @override
  String get authInteractiveTitle => 'Conectare utilizator (browser)';

  @override
  String get authInteractiveBody =>
      'Conectați-vă cu contul dvs. de serviciu Microsoft în browserul sistemului. Acceptă MFA și Acces condiționat. Recomandat.';

  @override
  String get authPasswordTitle => 'Nume de utilizator și parolă';

  @override
  String get authPasswordBody =>
      'Conectați-vă direct în aplicație cu numele de utilizator și parola. Nu este necesar ID-ul chiriașului sau ID-ul aplicației: chiriașul este determinat din numele dvs. de utilizator.';

  @override
  String get authPasswordWarning =>
      'Microsoft descurajează acest flux. Dacă are nevoie de MFA, contul continuă automat cu o conectare prin cod. Politicile de Acces condiționat sau organizația dvs. o pot totuși bloca, iar aplicația Microsoft Graph Command Line Tools trebuie să fie permisă. Utilizați conectarea prin browser ori de câte ori este posibil.';

  @override
  String get authDeviceCodeTitle => 'Conectare utilizator cu cod (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Conectați-vă cu contul dvs. de serviciu Microsoft pe orice dispozitiv, inclusiv cu autentificare multifactor (MFA). Nu este necesar ID-ul chiriașului sau ID-ul aplicației: chiriașul este determinat din numele dvs. de utilizator.';

  @override
  String get authDeviceCodeShort => 'Conectare cu cod (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Introduceți numele de utilizator. Primiți un cod scurt și vă conectați pe pagina Microsoft, inclusiv cu autentificare multifactor. Parola dvs. nu este introdusă niciodată în această aplicație.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Utilizează clientul public Microsoft Graph Command Line Tools. MFA este acceptat. Unele organizații blochează această metodă de conectare prin Acces condiționat.';

  @override
  String get signInDeviceCode => 'Conectare cu cod';

  @override
  String get deviceCodeDialogTitle => 'Conectare cu un cod';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Deschideți $url pe orice dispozitiv și introduceți acest cod. Apoi conectați-vă și confirmați autentificarea multifactor, dacă vi se solicită.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Acest cont necesită autentificare multifactor, astfel că procesul de conectare continuă cu un cod.';

  @override
  String get deviceCodeOpen => 'Deschidere pagină de conectare';

  @override
  String get deviceCodeCopy => 'Copiere cod';

  @override
  String get deviceCodeCopied => 'Cod copiat.';

  @override
  String get deviceCodeWaiting => 'Se așteaptă finalizarea conectării …';

  @override
  String get deviceCodeCodeLabel => 'Cod de conectare';

  @override
  String get msgDeviceCodeExpired =>
      'Codul a expirat înainte de finalizarea conectării. Încercați din nou.';

  @override
  String get msgDeviceCodeDeclined => 'Conectarea a fost refuzată.';

  @override
  String get authEnterpriseTitle => 'Aplicație enterprise (secret client)';

  @override
  String get authEnterpriseBody =>
      'Conectare ca aplicație propriu-zisă, cu o înregistrare de aplicație și un secret client. Utilizează permisiuni de aplicație, fără un utilizator conectat.';

  @override
  String get authEnterpriseWarning =>
      'Secretul client oferă acces la nivel de aplicație. Utilizați o înregistrare de aplicație dedicată, cu privilegii minime, rotiți secretul în mod regulat și acordați consimțământul administratorului pentru permisiunile de aplicație.';

  @override
  String get credentialsSectionTitle => 'Credențiale';

  @override
  String get saveCredentialsTitle => 'Salvare credențiale pe acest dispozitiv';

  @override
  String get saveCredentialsBody =>
      'Stochează numele de utilizator, parola sau secretul client criptat în keychain sau keystore-ul sistemului, astfel încât să nu trebuiască să le introduceți din nou. Dezactivat implicit.';

  @override
  String get savedCredentialsPresent =>
      'Credențialele sunt salvate pe acest dispozitiv.';

  @override
  String get savedCredentialsNone => 'Nu sunt salvate credențiale.';

  @override
  String get deleteCredentials => 'Ștergere credențiale salvate';

  @override
  String get credentialsDeleted => 'Credențialele salvate au fost șterse.';

  @override
  String get languageSectionTitle => 'Limbă';

  @override
  String authMethodLabel(Object method) {
    return 'Autentificare: $method';
  }

  @override
  String get changeAuth => 'Modificare';

  @override
  String get authInteractiveShort => 'Conectare utilizator';

  @override
  String get authPasswordShort => 'Nume de utilizator și parolă';

  @override
  String get authEnterpriseShort => 'Aplicație enterprise';

  @override
  String get usernameLabel => 'Nume de utilizator (UPN)';

  @override
  String get passwordLabel => 'Parolă';

  @override
  String get clientSecretLabel => 'Valoare secret client';

  @override
  String get showSecret => 'Afișare';

  @override
  String get hideSecret => 'Ascundere';

  @override
  String get loginIntroPassword =>
      'Conectați-vă cu contul dvs. de serviciu Microsoft. Chiriașul este determinat din numele dvs. de utilizator. Parola este trimisă direct la Microsoft și este stocată numai dacă activați salvarea în Setări.';

  @override
  String get loginIntroEnterprise =>
      'Conectați-vă cu înregistrarea aplicației dvs. enterprise. Secretul client este trimis direct la Microsoft și este stocat numai dacă activați salvarea în Setări.';

  @override
  String get clientSecretNotePassword =>
      'Utilizează clientul public Microsoft Graph Command Line Tools de la Microsoft, nu este necesară nicio înregistrare de aplicație. Fără MFA. Aplicația primește doar permisiuni delegate.';

  @override
  String get clientSecretNoteEnterprise =>
      'Necesită o înregistrare de aplicație cu permisiuni de aplicație și consimțământul administratorului. Aplicația acționează fără un utilizator conectat.';

  @override
  String get signInEnterprise => 'Conectare cu aplicație enterprise';

  @override
  String enterpriseUser(Object clientId) {
    return 'Aplicație enterprise $clientId';
  }

  @override
  String get rememberNote =>
      'Credențialele sunt salvate în siguranță după o conectare reușită (consultați Setări).';

  @override
  String get msgBiometricUnsupported =>
      'Acest dispozitiv nu are amprentă, față sau blocare a ecranului pe care aplicația să le poată utiliza.';

  @override
  String get msgBiometricNotEnrolled =>
      'Pe acest dispozitiv nu este configurată nicio amprentă, față sau blocare a ecranului. Configurați mai întâi una în setările dispozitivului.';

  @override
  String get msgBiometricFailed =>
      'Identitatea nu a putut fi verificată. Încercați din nou.';

  @override
  String get msgBiometricLockedOut =>
      'Prea multe încercări eșuate. Așteptați puțin sau deblocați dispozitivul cu PIN-ul, apoi încercați din nou.';

  @override
  String get appProtectionSectionTitle => 'Protecția aplicației';

  @override
  String get appLockTitle => 'Deblocare cu biometrie';

  @override
  String get appLockBody =>
      'Pentru a deschide aplicația sunt necesare amprenta, fața sau PIN-ul dispozitivului. Credențialele salvate rămân blocate până când deblocați aplicația.';

  @override
  String get appLockEnableReason =>
      'Confirmați-vă identitatea pentru a activa blocarea aplicației';

  @override
  String get appLockDisableReason =>
      'Confirmați-vă identitatea pentru a dezactiva blocarea aplicației';

  @override
  String get appLockEnabledNote => 'Blocarea aplicației este activată.';

  @override
  String get appLockDisabledNote => 'Blocarea aplicației este dezactivată.';

  @override
  String get appLockTimeoutTitle => 'Blocare aplicație';

  @override
  String get lockTimeoutImmediately => 'Imediat la părăsirea aplicației';

  @override
  String get lockTimeoutOneMinute => 'După 1 minut';

  @override
  String get lockTimeoutFiveMinutes => 'După 5 minute';

  @override
  String get lockTimeoutFifteenMinutes => 'După 15 minute';

  @override
  String get saveCredentialsLockHint =>
      'Sfat: activați blocarea aplicației la „Protecția aplicației”, astfel încât credențialele salvate să poată fi utilizate numai după deblocarea aplicației.';

  @override
  String get lockTitle => 'Aplicația este blocată';

  @override
  String get lockBody =>
      'Verificați-vă identitatea pentru a deschide aplicația și credențialele salvate.';

  @override
  String get lockUnlockButton => 'Deblocare';

  @override
  String get lockUnlockReason => 'Deblocare aplicație Autopilot Companion';

  @override
  String get lockResetLink => 'Nu puteți debloca? Resetați aplicația';

  @override
  String get lockResetTitle => 'Resetați aplicația?';

  @override
  String get lockResetBody =>
      'Aceasta șterge credențialele salvate, precum și ID-urile salvate ale chiriașului și aplicației, și dezactivează blocarea aplicației. Limba și metoda de conectare sunt păstrate.';

  @override
  String get lockResetConfirm => 'Ștergere date și resetare';

  @override
  String get loginAppTitle =>
      'Aplicație Companion pentru Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Găsiți dispozitive Windows Autopilot cu un cod QR sau un cod de bare și pregătiți-le pentru preaprovizionare (white glove): nume dispozitiv, etichetă de grup și utilizator atribuit.';

  @override
  String get loginRefsTitle => 'Bazat pe';

  @override
  String get loginRefsIntro =>
      'Succesorul aplicației exemplu Xamarin de la Microsoft, extins cu idei din versiunea Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (aplicație exemplu Microsoft, arhivată)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Aplicație independentă de la Carecon. Nu este afiliată, aprobată sau sponsorizată de Microsoft. Microsoft, Intune, Windows și Entra sunt mărci comerciale ale grupului de companii Microsoft.';

  @override
  String get openInBrowser => 'Deschidere în browser';

  @override
  String get navApps => 'Aplicații';

  @override
  String get appsTitle => 'Căutare aplicații Intune';

  @override
  String get appsIntro =>
      'Introduceți un ID de aplicație din jurnalul Intune Management Extension sau o parte din numele aplicației. Astfel aflați ce aplicație se află în spatele unui ID, de exemplu atunci când Enrollment Status Page (ESP) eșuează.';

  @override
  String get appsSearchHint => 'ID sau nume aplicație';

  @override
  String get appsSearchAction => 'Căutare aplicații';

  @override
  String get appsPaste => 'Lipire din clipboard';

  @override
  String appsResultCount(Object count) {
    return 'Rezultate: $count';
  }

  @override
  String get appsEmptyTitle => 'Nu s-a găsit nicio aplicație';

  @override
  String get appsEmptyBody =>
      'Verificați ID-ul sau numele. Contul trebuie să aibă permisiunea de a citi aplicațiile Intune.';

  @override
  String get appsIdLabel => 'ID aplicație';

  @override
  String get appsCopyId => 'Copiere ID aplicație';

  @override
  String get appsIdCopied => 'ID aplicație copiat.';

  @override
  String get appsAssigned => 'Atribuită';

  @override
  String get appsNotAssigned => 'Neatribuită';

  @override
  String appsPublisher(Object publisher) {
    return 'Editor: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Creată: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Modificată: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Introduceți un ID de aplicație (GUID) sau cel puțin două caractere din numele aplicației.';

  @override
  String get msgIntuneAppNotFound =>
      'Nu s-a găsit nicio aplicație Intune cu acest ID.';

  @override
  String get msgInvalidAppId =>
      'ID de aplicație nevalid. Nu a fost trimisă nicio cerere.';

  @override
  String get groupTagsLoading => 'Se încarcă etichetele de grup din Intune …';

  @override
  String get groupTagsReload => 'Reîncărcare etichete de grup';

  @override
  String get groupTagHelper =>
      'Pot fi selectate numai etichetele de grup deja utilizate în Intune. O etichetă nouă necesită confirmarea dvs.';

  @override
  String get groupTagAddNew => 'Adăugare etichetă de grup nouă …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (nouă)';
  }

  @override
  String get groupTagNewTitle => 'Etichetă de grup nouă';

  @override
  String get groupTagNewLabel => 'Numele noii etichete de grup';

  @override
  String get groupTagNewContinue => 'Continuare';

  @override
  String get groupTagConfirmTitle => 'Creați o etichetă de grup nouă?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '„$tag” nu este încă utilizată de niciun dispozitiv Autopilot din acest chiriaș. Va fi creată la salvarea modificărilor. Verificați ortografia, deoarece grupurile dinamice și atribuirile Autopilot depind de etichetă.';
  }

  @override
  String get groupTagConfirmAction => 'Creare etichetă';

  @override
  String get navEnroll => 'Înrolare';

  @override
  String get enrollTitle => 'Înrolați dispozitive noi';

  @override
  String get enrollIntro =>
      'Înregistrați un dispozitiv nou în Windows Autopilot cu hash-ul hardware, ca în Get-WindowsAutopilotInfo -Online, și așteptați până când totul este gata.';

  @override
  String get enrollGuideTitle => 'Pas cu pas';

  @override
  String get enrollStep1Title =>
      'Deschideți o fereastră de comandă pe dispozitivul nou';

  @override
  String get enrollStep1Body =>
      'În timpul configurării Windows (OOBE) apăsați Shift+F10, apoi tastați powershell și apăsați Enter. Pe un dispozitiv deja pornit, deschideți Windows PowerShell ca administrator.';

  @override
  String get enrollStep2Title => 'Instalați scriptul';

  @override
  String get enrollStep2Body =>
      'Rulați această comandă. Ea instalează versiunea comunității a scriptului Get-WindowsAutopilotInfo, care poate afișa hash-ul hardware sub formă de coduri QR.';

  @override
  String get enrollStep3Title => 'Generați hash-ul hardware';

  @override
  String get enrollStep3Body =>
      'Rulați scriptul cu -QRCode. Acesta citește hash-ul hardware și îl afișează ca o serie de coduri QR pe ecranul dispozitivului nou. Eticheta de grup, utilizatorul principal, numele dispozitivului și grupurile sunt parametri opționali; le puteți alege și în aplicație.';

  @override
  String get enrollStep4Title => 'Scanați hash-ul hardware';

  @override
  String get enrollStep4Body =>
      'Atingeți „Scanare hash hardware” și îndreptați camera spre codurile QR. Ordinea nu contează. Puteți importa și fișierul CSV din Get-WindowsAutopilotInfo sau puteți lipi textul acestuia.';

  @override
  String get enrollStep5Title =>
      'Atribuiți eticheta de grup, utilizatorul principal și grupurile';

  @override
  String get enrollStep5Body =>
      'Verificați ce au furnizat codurile QR și alegeți eticheta de grup, utilizatorul principal și grupurile dispozitivului nou. Apoi adăugați dispozitivul în coadă. Repetați pașii 3–5 pentru fiecare dispozitiv suplimentar.';

  @override
  String get enrollStep6Title => 'Porniți coada și așteptați finalizarea';

  @override
  String get enrollStep6Body =>
      'Porniți coada. Aplicația importă toate dispozitivele în același timp, așteaptă până când sunt înregistrate și aplică alegerile dumneavoastră. Coada afișează starea fiecărui dispozitiv. Puteți omite așteptarea sau părăsi pagina; înrolările continuă cât timp aplicația rămâne deschisă. De obicei durează câteva minute.';

  @override
  String get enrollStep7Title => 'Reporniți și continuați cu Autopilot';

  @override
  String get enrollStep7Body =>
      'Când coada indică faptul că un dispozitiv este gata, reporniți-l și continuați cu implementarea Autopilot.';

  @override
  String get enrollCopy => 'Copiere';

  @override
  String get enrollCopied => 'Copiat în clipboard.';

  @override
  String get enrollScanButton => 'Scanare hash hardware';

  @override
  String get enrollDemoSample => 'Folosiți un hash hardware exemplu (demo)';

  @override
  String get hashScanTitle => 'Scanare hash hardware';

  @override
  String get hashScanNotice =>
      'Îndreptați camera spre codurile QR de pe dispozitivul nou. Fiecare cod este o parte a hash-ului hardware. Ordinea nu contează, iar codurile repetate sunt ignorate.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Partea $received din $total';
  }

  @override
  String get hashWaitingFirst => 'Se așteaptă primul cod …';

  @override
  String get hashImportCsv => 'Import fișier CSV';

  @override
  String get hashCsvTypeLabel => 'Fișier CSV sau text';

  @override
  String get hashManualHint =>
      'Sau lipiți textul CSV din Get-WindowsAutopilotInfo ori textul unui cod.';

  @override
  String get hashManualLabel => 'Date hash hardware';

  @override
  String get enrollNewDeviceTitle => 'Dispozitiv nou';

  @override
  String get enrollSerialLabel => 'Număr de serie';

  @override
  String enrollHashLength(Object length) {
    return 'Hash hardware: $length caractere';
  }

  @override
  String get enrollSettingsIntro =>
      'Alegeți ce primește dispozitivul. Toate acestea sunt opționale. Valorile din codurile QR sunt deja completate.';

  @override
  String enrollPlannedName(Object name) {
    return 'Nume planificat al dispozitivului: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'Eticheta de grup „$tag” din codurile QR nu este încă utilizată în acest chiriaș.';
  }

  @override
  String get enrollTagFromCodeAction => 'Verificare etichetă nouă';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Negăsite în acest chiriaș, alegeți din nou: $items';
  }

  @override
  String get enrollUserTitle => 'Utilizator principal';

  @override
  String get enrollUserNone => 'Fără utilizator principal';

  @override
  String get enrollGroupsTitle => 'Grupuri';

  @override
  String get enrollGroupsHelp =>
      'Dispozitivul este adăugat la aceste grupuri de securitate după înregistrare. Grupurile cu membri dinamici nu sunt oferite.';

  @override
  String get enrollNoGroups => 'Niciun grup selectat';

  @override
  String get enrollAddGroup => 'Adăugare grup';

  @override
  String get enrollRemoveGroup => 'Eliminare grup';

  @override
  String get groupPickerTitle => 'Căutare grupuri în chiriaș';

  @override
  String get groupPickerLabel => 'Nume grup (prefix)';

  @override
  String get groupPickerLimit =>
      'Cel mult 25 de rezultate. Rafinați căutarea dacă este nevoie.';

  @override
  String get enrollStart => 'Adăugare în coadă';

  @override
  String get enrollConfirmTitle => 'Porniți înrolarea?';

  @override
  String get enrollConfirmAction => 'Pornire';

  @override
  String get enrollStepCheck =>
      'Verificarea că dispozitivul nu este încă înregistrat';

  @override
  String get enrollStepImport => 'Importul hash-ului hardware';

  @override
  String get enrollStepRegister => 'Așteptarea înregistrării Autopilot';

  @override
  String get enrollStepGroupTag =>
      'Setarea etichetei de grup și a numelui planificat';

  @override
  String get enrollStepUser => 'Atribuirea utilizatorului principal';

  @override
  String get enrollStepGroups => 'Adăugarea dispozitivului în grupuri';

  @override
  String get enrollStepProfile => 'Așteptarea profilului de implementare';

  @override
  String get enrollStatusWaiting => 'În așteptare';

  @override
  String get enrollStatusRunning => 'În curs';

  @override
  String get enrollStatusDone => 'Gata';

  @override
  String get enrollStatusFailed => 'Eșuat';

  @override
  String get enrollStatusSkipped => 'Omis';

  @override
  String get enrollSkipWait => 'Nu mai aștepta';

  @override
  String get enrollIncompleteTitle => 'Înrolare finalizată cu probleme';

  @override
  String get enrollIncompleteBody =>
      'Deschideți dispozitivele care necesită atenție și verificați pașii marcați ca eșuați. Un dispozitiv poate fi totuși înregistrat; restul îl puteți finaliza pe pagina dispozitivului.';

  @override
  String get enrollOpenDevice => 'Deschidere pagină dispozitiv';

  @override
  String get enrollWaitAgain => 'Așteptare profil din nou';

  @override
  String get msgHashFormatInvalid =>
      'Acestea nu sunt date de hash hardware din Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'Numărul de serie din datele hash hardware lipsește sau este nevalid.';

  @override
  String get msgHashDataInvalid =>
      'Hash-ul hardware este incomplet sau nu sunt date Base64 valide.';

  @override
  String get msgHashPartInvalid =>
      'Acest cod QR nu este o parte validă a unui hash hardware.';

  @override
  String get msgHashPartsMismatch =>
      'Părțile scanate nu se potrivesc. Scanați seria din nou de la început.';

  @override
  String get msgNoGroupsFound => 'Nu s-au găsit grupuri.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'Un dispozitiv cu numărul de serie $serial este deja înregistrat în Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft a respins hash-ul hardware: $error (cod $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'A durat prea mult. Importul poate fi totuși finalizat în fundal; verificați lista de dispozitive mai târziu.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'Dispozitivul nu a putut fi adăugat în grupul „$group”. Grupurile dinamice nu pot primi membri direct.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Obiectul de dispozitiv Entra nu există încă, deci nu a putut fi atribuit niciun grup.   Adăugați grupurile mai târziu.';

  @override
  String get groupAccessTitle => 'Adăugare dispozitive noi în grupuri';

  @override
  String get groupAccessBody =>
      'Autentificarea prin browser solicită suplimentar permisiunile Group.Read.All și GroupMember.ReadWrite.All. Acestea necesită consimțământul administratorului; fără el, autentificarea este blocată. Celelalte metode de autentificare folosesc permisiunile înregistrării aplicației.';

  @override
  String get navRecent => 'Recente';

  @override
  String get enrollQueueTitle => 'Coada de înrolare';

  @override
  String get enrollQueueIntro =>
      'Scanați mai multe dispozitive și adăugați-le în coadă, apoi porniți-le pe toate deodată. Dispozitivele sunt înrolate în paralel, iar aici vedeți starea fiecărui dispozitiv.';

  @override
  String get enrollQueueEmpty =>
      'Coada este goală. Scanați un dispozitiv și adăugați-l în coadă.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial a fost adăugat în coadă.';
  }

  @override
  String get enrollQueueOpen => 'Deschidere coadă';

  @override
  String get enrollQueueStartAll => 'Pornire toate';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Dispozitive de pornit: $count.\n\nHash-urile hardware sunt importate în Windows Autopilot al acestui tenant, iar dispozitivele sunt înrolate în paralel (cel mult $parallel în același timp). Aplicația trebuie să rămână deschisă până la finalizarea înrolărilor.';
  }

  @override
  String get enrollWaitProfileTitle => 'Așteptarea profilului de implementare';

  @override
  String get enrollWaitProfileHelp =>
      'Când este dezactivat, un dispozitiv este considerat finalizat imediat ce este înregistrat și alegerile dumneavoastră sunt aplicate, fără a aștepta profilul de implementare. Se aplică înrolărilor care pornesc ulterior.';

  @override
  String get enrollSkipWaitAll => 'Nu mai aștepta (toate dispozitivele)';

  @override
  String get enrollQueueRemove => 'Eliminare din coadă';

  @override
  String get enrollQueueRemoveTitle => 'Eliminați acest dispozitiv din coadă?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial este eliminat din coadă. O înrolare în curs este oprită. Un dispozitiv deja importat rămâne înregistrat în Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'Eliminare';

  @override
  String get enrollQueueClear => 'Eliminare toate';

  @override
  String get enrollQueueClearTitle =>
      'Eliminați toate dispozitivele din coadă?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Dispozitive în coadă: $count. Înrolările în curs sunt oprite. Dispozitivele deja importate rămân înregistrate în Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'Toate dispozitivele sunt gata';

  @override
  String get enrollQueueReadyBody =>
      'Reporniți acum dispozitivele noi (în PowerShell: Restart-Computer, în fereastra de comandă: shutdown /r /t 0) și continuați cu implementarea Autopilot.';

  @override
  String get enrollBackgroundNote =>
      'Puteți părăsi această pagină. Înrolările continuă cât timp aplicația rămâne deschisă.';

  @override
  String get enrollStateQueued => 'În coadă';

  @override
  String get enrollStateRunning => 'În curs';

  @override
  String get enrollStateReady => 'Gata';

  @override
  String get enrollStateRegistered => 'Înregistrat';

  @override
  String get enrollStateAttention => 'Necesită atenție';

  @override
  String get enrollStateFailed => 'Eșuat';

  @override
  String get enrollStateStopped => 'Oprit';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Pasul $step din $total: $name';
  }

  @override
  String get enrollHintReady =>
      'Reporniți dispozitivul (PowerShell: Restart-Computer) și continuați cu Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Înregistrat și configurat. Profilul de implementare nu a fost așteptat.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'Dispozitivul $serial este deja în coadă.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'Introduceți un număr întreg de ore între 1 și 720.';

  @override
  String get recentTitle => 'Dispozitive înrolate recent';

  @override
  String get recentIntro =>
      'Dispozitive înrolate în Intune în perioada aleasă, cele mai noi primele.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours h';
  }

  @override
  String get recentCustom => 'Personalizat';

  @override
  String get recentCustomLabel => 'Ore (1–720)';

  @override
  String get recentCustomApply => 'Afișare';

  @override
  String get recentRefresh => 'Reîmprospătare';

  @override
  String recentSummary(Object period, Object count) {
    return 'Înrolate în ultimele $period: $count';
  }

  @override
  String get recentEmpty =>
      'Niciun dispozitiv nu s-a înrolat în această perioadă.';

  @override
  String recentTruncated(Object count) {
    return 'Au fost citite doar $count dispozitive. Alegeți o perioadă mai scurtă pentru a vedea toate dispozitivele.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return 'acum $minutes min';
  }

  @override
  String recentAgoHours(Object hours) {
    return 'acum $hours h';
  }

  @override
  String get recentComplianceOk => 'Conform';

  @override
  String get recentComplianceNot => 'Neconform';

  @override
  String get recentComplianceUnknown => 'Conformitate necunoscută';

  @override
  String get recentDetailsTitle => 'Detalii dispozitiv';

  @override
  String get recentHardwareLabel => 'Hardware';

  @override
  String get recentSystemLabel => 'Sistem de operare';

  @override
  String get recentEnrolledLabel => 'Înrolat';

  @override
  String get recentNoAutopilot =>
      'Acest dispozitiv nu este înregistrat în Windows Autopilot, deci nu are etichetă de grup și nici utilizator atribuit din Autopilot.';

  @override
  String get recentGroupsFailed =>
      'Grupurile nu au putut fi citite. Probabil lipsește permisiunea Group.Read.All (consultați Setări → Adăugare dispozitive noi în grupuri).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'Codurile se schimbă singure, implicit în fiecare secundă. O rundă de $total coduri durează aproximativ $seconds secunde la această viteză. Țineți camera îndreptată spre ecran până când toate părțile sunt colectate.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Încă lipsesc: $parts';
  }

  @override
  String get hashStartOver => 'Începeți din nou';

  @override
  String get hashAutoScan =>
      'Scanare automată: țineți camera nemișcată în fața ecranului. O imagine este verificată aproximativ în fiecare secundă.';

  @override
  String get ownAppRegistration =>
      'Înregistrare de aplicație proprie (opțional)';

  @override
  String get ownAppRegistrationHint =>
      'Necesar doar dacă organizația dvs. blochează clientul Microsoft. Lăsați gol pentru a utiliza clientul integrat.';
}
