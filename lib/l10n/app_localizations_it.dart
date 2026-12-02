// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get cancel => 'Annulla';

  @override
  String get tryAgain => 'Riprova';

  @override
  String get languageTooltip => 'Lingua';

  @override
  String get languageSystem => 'Predefinita di sistema';

  @override
  String get demoWorkspaceName => 'Workspace demo';

  @override
  String get noticeDismiss => 'Chiudi';

  @override
  String get brandLogoLabel => 'Logo di Autopilot Companion';

  @override
  String get privacyButton => 'Privacy';

  @override
  String get privacyTitle => 'Privacy e dati dell’app';

  @override
  String get privacyBody =>
      'La fotocamera viene utilizzata solo all’interno dello scanner. Le immagini vengono elaborate sul dispositivo e non vengono mai caricate su Carecon o Microsoft. Le acquisizioni della fotocamera di Windows vengono eliminate dalla cartella temporanea dell’app dopo la decodifica.\n\nGli identificatori dei dispositivi, i nomi dei dispositivi e le assegnazioni utente vengono scambiati direttamente con Microsoft Graph nel tenant selezionato per l’attività di gestione richiesta. Non sono presenti pubblicità né telemetria di analisi.\n\nL’ID tenant e l’ID client pubblico vengono memorizzati localmente. I token di accesso e i dati dei dispositivi rimangono esclusivamente in memoria. “Termina sessione app” li elimina, ma non la disconnette da Windows né dal Suo account Microsoft nel browser.\n\nSolo se attiva \"Salva credenziali\" in Impostazioni, il Suo nome utente, la password o il segreto client vengono memorizzati in forma crittografata nel portachiavi o nell’archivio chiavi di questo dispositivo. Può eliminarli in qualsiasi momento in Impostazioni.\n\nSe attiva il blocco dell’app in Impostazioni, l’app si apre solo dopo che il Suo sistema operativo l’ha verificata tramite impronta digitale, volto o PIN del dispositivo. L’app non riceve né memorizza mai dati biometrici.\n\nL’app non crea account utente. Gli account aziendali sono gestiti ed eliminati dalla Sua organizzazione. Microsoft può registrare gli eventi di accesso e di gestione in base ai criteri del Suo tenant.';

  @override
  String get privacyLicenses => 'Licenze open source';

  @override
  String get privacyClose => 'Ho capito';

  @override
  String get loginHeroChip => 'PRE-PROVISIONING, RIPENSATO';

  @override
  String get loginHeroTitle => 'Scansioni.\nConfiguri.\nDistribuisca.';

  @override
  String get loginHeroSubtitle =>
      'Dal codice QR White Glove alla configurazione corretta del dispositivo. Un unico flusso di lavoro chiaro per il Suo team IT.';

  @override
  String get chipQrBarcode => 'QR e codici a barre';

  @override
  String get loginTitle => 'Il Suo tenant.\nIl Suo workspace.';

  @override
  String get loginIntro =>
      'Acceda con il Suo account aziendale Microsoft. In modo sicuro nel browser di sistema, con supporto MFA.';

  @override
  String get tenantIdLabel => 'ID directory (tenant)';

  @override
  String get clientIdLabel => 'ID applicazione (client)';

  @override
  String get clientSecretNote =>
      'Nessuna registrazione app necessaria: l’app utilizza il client pubblico Microsoft Graph Command Line Tools di Microsoft. La sua password e la MFA vengono inserite solo nella pagina Microsoft. Non inserisca mai un client secret.';

  @override
  String get signingIn => 'Accesso in corso…';

  @override
  String get signInButton => 'Accedi con Microsoft';

  @override
  String get exploreDemo => 'Esplora la demo offline';

  @override
  String get clearConfig => 'Cancella configurazione';

  @override
  String get accountFallback => 'Account Microsoft';

  @override
  String get navWorkspace => 'Workspace';

  @override
  String get navConnection => 'Connessione';

  @override
  String get endSessionTooltip =>
      'Termina sessione app (non disconnette da Windows)';

  @override
  String get demoBanner =>
      'DEMO • Solo dati fittizi. Nessuna connessione a Microsoft. Le modifiche restano in memoria finché non lascia questo workspace demo.';

  @override
  String get metricDevicesLoaded => 'Dispositivi caricati';

  @override
  String get metricLoadedMore => 'Caricati • altri disponibili';

  @override
  String get metricOnDevice => 'Elaborato sul dispositivo';

  @override
  String get metricOffline => 'Offline';

  @override
  String get metricDelegated => 'Accesso delegato';

  @override
  String get devicesTitle => 'Dispositivi Autopilot';

  @override
  String get reloadDevices => 'Ricarica dispositivi';

  @override
  String get searchSerialHint => 'Cerca numero di serie';

  @override
  String get emptyDevicesTitle => 'Nessun dispositivo trovato';

  @override
  String get emptyDevicesError => 'Impossibile caricare i dispositivi';

  @override
  String get emptyDevicesBody =>
      'Cerchi per numero di serie oppure scansioni il codice QR di pre-provisioning (White Glove).';

  @override
  String get noGroupTag => 'Nessun tag di gruppo';

  @override
  String get loadMoreDevices => 'Carica altri dispositivi';

  @override
  String get heroKicker => 'PRONTI PER IL PROSSIMO CLIENT';

  @override
  String get heroHeadline => 'Una scansione.\nTutto al posto giusto.';

  @override
  String get heroBody =>
      'Identifichi il dispositivo, verifichi l’assegnazione, modifichi la configurazione.\nIl Suo flusso di pre-provisioning senza deviazioni.';

  @override
  String get scanDeviceCode => 'Scansiona codice dispositivo';

  @override
  String get connectionTitle => 'Connessione e trasparenza';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Tenant: $tenant\nAccount: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot è la fonte del nome dispositivo pianificato, del tag di gruppo e dell’utente Autopilot. Entra ID e Intune vengono letti separatamente. Le modifiche effettuate qui non rinominano i dispositivi Windows già gestiti e non modificano l’utente principale di Intune.\n\nDurante la fase di pre-provisioning i record di Entra e Intune potrebbero non essere ancora presenti. L’app non avvia mai una distribuzione, un reseal o un riavvio.';

  @override
  String get showPrivacyNotice => 'Mostra informativa sulla privacy';

  @override
  String get findDeviceTitle => 'Trova dispositivo dal codice';

  @override
  String get findDeviceIntro =>
      'Il codice non apporta alcuna modifica. Cerchi nel tenant attualmente connesso:';

  @override
  String findAutopilotId(Object id) {
    return 'ID Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Numero di serie: $serial';
  }

  @override
  String get notIncluded => 'Non incluso';

  @override
  String findTenant(Object tenant) {
    return 'Tenant: $tenant';
  }

  @override
  String get findDeviceAction => 'Trova dispositivo';

  @override
  String get configureDevice => 'Configura dispositivo';

  @override
  String get reloadState => 'Ricarica stato';

  @override
  String get demoDeviceBanner =>
      'DEMO • Nessun dispositivo reale viene modificato.';

  @override
  String get newClient => 'Nuovo client';

  @override
  String serialShort(Object serial) {
    return 'N. di serie $serial';
  }

  @override
  String get discardDraftTitle => 'Scartare la bozza?';

  @override
  String get reloadDiscardBody =>
      'Il ricaricamento scarta i dati inseriti non salvati.';

  @override
  String get leaveDiscardBody =>
      'I dati inseriti non salvati vengono scartati all’uscita.';

  @override
  String get confirmDemo => 'Applica nella demo';

  @override
  String get confirmChange => 'Conferma modifica';

  @override
  String get reloadedDemo =>
      'Dati riletti dalla demo. Le modifiche nel cloud potrebbero diventare visibili con un certo ritardo. Verifichi i valori di destinazione.';

  @override
  String get reloadedCloud =>
      'Dati riletti da Microsoft. Le modifiche nel cloud potrebbero diventare visibili con un certo ritardo. Verifichi i valori di destinazione.';

  @override
  String get saveConfirmTitle => 'Modificare la configurazione di Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Dispositivo: $serial\nID Autopilot: $id\n\nNome pianificato: $oldName → $newName\nTag di gruppo: $oldTag → $newTag\n\nQuesta operazione modifica la configurazione di Autopilot, non il nome corrente di un dispositivo Windows già gestito. I profili e le assegnazioni ai gruppi possono cambiare a causa di un nuovo tag di gruppo.';
  }

  @override
  String get saveDoneDemo =>
      'Modifica demo applicata. Ricarichi per vedere lo stato corrente.';

  @override
  String get saveDoneCloud =>
      'Microsoft ha accettato la richiesta di modifica (HTTP 204). Ciò non conferma ancora che la distribuzione e i profili l’abbiano recepita. Ricarichi dopo una breve attesa.';

  @override
  String get assignRemoveTitle => 'Rimuovere l’assegnazione Autopilot?';

  @override
  String get assignTitle => 'Assegnare l’utente Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Dispositivo: $serial\n\nAttuale: $current\nNuovo: $next\n\nQuesta azione modifica solo l’utente Autopilot, non l’utente principale di Intune né il proprietario del dispositivo Entra.';
  }

  @override
  String get notAssignedShort => 'Non assegnato';

  @override
  String get noAssignmentShort => 'Nessuna assegnazione';

  @override
  String get assignDoneDemo =>
      'Richiesta di assegnazione memorizzata nella demo. Ricarichi e verifichi lo stato.';

  @override
  String get assignDoneCloud =>
      'Richiesta di assegnazione accettata da Microsoft. Ricarichi e verifichi lo stato.';

  @override
  String get scanNameTitle => 'Scansiona nome dispositivo';

  @override
  String get useScannedNameTitle => 'Usare il nome scansionato?';

  @override
  String useScannedNameBody(Object name) {
    return 'Nuova bozza: $name\n\nNessuna modifica nel cloud per ora.';
  }

  @override
  String get autopilotConfigTitle => 'Configurazione Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Valori di destinazione per la distribuzione. Il numero di serie e l’ID hardware restano invariati.';

  @override
  String get plannedNameLabel => 'Nome dispositivo Windows pianificato';

  @override
  String get plannedNameHelper =>
      'Vuoto = denominazione tramite il profilo di distribuzione';

  @override
  String get scanNameTooltip =>
      'Leggi il nome del dispositivo da codice QR / codice a barre';

  @override
  String get groupTagLabel => 'Tag di gruppo';

  @override
  String get reviewSave => 'Verifica e salva le modifiche';

  @override
  String get reloadCloudState => 'Ricarica stato cloud';

  @override
  String get autopilotUserTitle => 'Utente Autopilot';

  @override
  String get noDisplayName => 'Nessun nome visualizzato assegnato';

  @override
  String get noUserAssigned => 'Nessun utente assegnato';

  @override
  String get selectUser => 'Seleziona utente';

  @override
  String get removeAssignment => 'Rimuovi assegnazione';

  @override
  String get identityTitle => 'Identità e stato di gestione corrente';

  @override
  String get labelAutopilotId => 'ID Autopilot';

  @override
  String get labelSerialReadOnly => 'Numero di serie (sola lettura)';

  @override
  String get labelEnrollmentState => 'Stato di registrazione';

  @override
  String contextNotLoaded(Object error) {
    return 'Dati di Intune/Entra non caricati completamente: $error';
  }

  @override
  String get noIntuneRecord =>
      'Nessun record Intune presente, oppure il record collegato è stato eliminato. Durante il pre-provisioning può essere normale.';

  @override
  String get labelCurrentName => 'Nome corrente';

  @override
  String get labelOs => 'Sistema operativo';

  @override
  String get labelCompliance => 'Conformità';

  @override
  String get labelLastSync => 'Ultima sincronizzazione';

  @override
  String get labelIntuneUser => 'Utente Intune';

  @override
  String get noEntraIdentity =>
      'Nessuna identità del dispositivo Entra trovata finora.';

  @override
  String get labelDisplayName => 'Nome visualizzato';

  @override
  String get labelDeviceId => 'ID dispositivo';

  @override
  String get labelJoinType => 'Tipo di join';

  @override
  String get labelEnabled => 'Abilitato';

  @override
  String get pickerTitle => 'Cerca utenti nel tenant';

  @override
  String get pickerLabel => 'Nome o UPN (prefisso)';

  @override
  String get pickerLimit =>
      'Al massimo 25 risultati. Se necessario, affini la ricerca.';

  @override
  String get pickerSearch => 'Cerca';

  @override
  String get scanCodeTitle => 'Scansiona codice';

  @override
  String get scanNotice =>
      'La fotocamera si avvia solo dopo la Sua autorizzazione. I codici QR e i codici a barre vengono decodificati su questo dispositivo. Nessuna foto viene caricata e nessuna modifica viene applicata automaticamente.';

  @override
  String get startCamera => 'Avvia fotocamera';

  @override
  String get captureDecode => 'Acquisisci e decodifica';

  @override
  String get stopCamera => 'Arresta fotocamera';

  @override
  String get importImage => 'Importa immagine';

  @override
  String get manualTitle => 'Scanner hardware o inserimento manuale';

  @override
  String get manualHint =>
      'Gli scanner USB e Bluetooth scrivono in questo campo e di solito terminano con Invio.';

  @override
  String get codeContentLabel => 'Contenuto del codice';

  @override
  String get codeContentHint =>
      'Numero di serie, nome dispositivo o testo del QR';

  @override
  String get useText => 'Usa testo';

  @override
  String get cameraPreview => 'Anteprima fotocamera';

  @override
  String get cameraOff => 'La fotocamera è spenta';

  @override
  String get imageTypeLabel => 'Immagine del codice';

  @override
  String get statusUnauthorized => 'Sessione scaduta. Acceda di nuovo.';

  @override
  String get statusForbidden =>
      'Autorizzazione mancante. Verifichi il consenso dell’amministratore, il ruolo Intune e la licenza.';

  @override
  String get statusNotFound =>
      'Dispositivo non trovato. Verifichi il codice e il tenant attivo.';

  @override
  String get statusConflict =>
      'Conflitto con un’altra modifica. Ricarichi il dispositivo.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft sta limitando le richieste. Riprovi tra $seconds secondi.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft sta limitando le richieste. Riprovi tra qualche secondo.';

  @override
  String get statusRejected =>
      'Microsoft Graph ha rifiutato la richiesta. Ricarichi prima di riprovare le modifiche.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' ID richiesta: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Inserisca un GUID valido.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 caratteri: lettere, cifre, trattino; non solo cifre.';

  @override
  String get msgGroupTagTooLong => 'Tag di gruppo: massimo 128 caratteri.';

  @override
  String get msgNoControlCharacters =>
      'Nessun carattere di controllo consentito.';

  @override
  String get msgControlCharactersNotAllowed =>
      'I caratteri di controllo non sono consentiti.';

  @override
  String get msgScanEmpty => 'Inserisca o scansioni un codice.';

  @override
  String get msgScanTooLarge => 'Il codice è troppo grande (max. 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Inserisca almeno due caratteri.';

  @override
  String get msgSearchTooShort => 'Inserisca almeno due caratteri per cercare.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Il codice è vuoto o troppo grande (max. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'I codici QR multiblocco non sono supportati. Scansioni invece il numero di serie.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Campo non valido nel codice del dispositivo: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId nel codice QR non è un GUID valido.';

  @override
  String get msgTenantIdInvalid =>
      'TenantId nel codice QR non è un GUID valido.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Nel codice QR non sono stati trovati ZtdId, SerialNumber o DeviceName.';

  @override
  String get msgTextCodeInvalid =>
      'Il codice di testo è troppo lungo o contiene caratteri di controllo.';

  @override
  String get msgUrlRejected =>
      'Gli indirizzi web non sono codici dispositivo e non vengono mai aperti.';

  @override
  String get msgJsonInvalid => 'Il codice QR non contiene un JSON valido.';

  @override
  String get msgJsonObjectRequired =>
      'Un codice dispositivo deve contenere un oggetto JSON.';

  @override
  String get msgTenantMismatch =>
      'Questo codice QR appartiene a un altro tenant. Nessuna richiesta è stata inviata.';

  @override
  String get msgNameOnlyCode =>
      'Il codice contiene solo un nome dispositivo. Scansioni un numero di serie o un codice di pre-provisioning.';

  @override
  String get msgNoNameInCode =>
      'Nessun nome dispositivo in questo codice. Scansioni un’etichetta con il nome.';

  @override
  String get msgGuidsRequired =>
      'L’ID tenant e l’ID client devono essere GUID validi.';

  @override
  String get msgInvalidCallback =>
      'Indirizzo di callback dell’accesso non valido.';

  @override
  String get msgBrowserNotOpened => 'Impossibile aprire il browser di sistema.';

  @override
  String get msgSignInExpired => 'L’accesso è scaduto.';

  @override
  String get msgSignInUnmatched =>
      'Impossibile associare la risposta di accesso.';

  @override
  String msgSignInRejected(Object error) {
    return 'Accesso Microsoft rifiutato: $error. Verifichi tenant, autorizzazioni e Conditional Access.';
  }

  @override
  String get msgNoAuthCode =>
      'Microsoft non ha restituito alcun codice di autorizzazione.';

  @override
  String get msgSignInDiscarded => 'Questo accesso è stato scartato.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Accesso annullato o errore del browser ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'Nessuna connessione di rete per l’accesso.';

  @override
  String get msgSignInUnreachable => 'L’accesso Microsoft non è raggiungibile.';

  @override
  String get msgSignInTimeout => 'Timeout dell’accesso Microsoft.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Richiesta del token non riuscita (HTTP $status). Acceda di nuovo e verifichi il consenso dell’amministratore.';
  }

  @override
  String get msgTokenInvalid => 'Risposta del token di Microsoft non valida.';

  @override
  String get msgTokenIncomplete =>
      'Risposta del token di Microsoft incompleta.';

  @override
  String get msgSessionExpired => 'La sessione è scaduta. Acceda di nuovo.';

  @override
  String get msgSessionEnded => 'La sessione dell’app è già terminata.';

  @override
  String get msgRenewNoNetwork =>
      'Nessuna connessione per rinnovare l’accesso.';

  @override
  String get msgRenewUnreachable =>
      'Servizio di accesso non raggiungibile. Riprovi.';

  @override
  String get msgRenewTimeout => 'Timeout durante il rinnovo della sessione.';

  @override
  String get msgSignInResponseInvalid =>
      'La risposta di accesso non era valida. Riprovi.';

  @override
  String get msgConfigLoadFailed =>
      'Impossibile caricare la configurazione salvata. Inserisca di nuovo gli ID.';

  @override
  String get msgConfigSaveFailed => 'Impossibile salvare la configurazione.';

  @override
  String get msgConfigDeleteFailed =>
      'Impossibile eliminare la configurazione salvata.';

  @override
  String get msgUntrustedEndpoint =>
      'Indirizzo di continuazione di Graph non attendibile bloccato.';

  @override
  String get msgInvalidDeviceId =>
      'ID dispositivo non valido. Nessuna richiesta è stata inviata.';

  @override
  String get msgGraphNoNetwork =>
      'Nessuna connessione di rete. Le modifiche non sono confermate; ricarichi prima di riprovare.';

  @override
  String get msgGraphUnreachable =>
      'Graph non è raggiungibile. Ricarichi prima di salvare di nuovo.';

  @override
  String get msgGraphTimeout =>
      'Timeout. Il server potrebbe aver già applicato le modifiche. Ricarichi.';

  @override
  String get msgGraphUnreadable => 'Impossibile leggere la risposta di Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Formato dei dati imprevisto da Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Dispositivo demo non trovato.';

  @override
  String get msgConfigChanged =>
      'La configurazione è stata modificata nel frattempo. Ricarichi e verifichi di nuovo la Sua bozza.';

  @override
  String get msgAssignmentChanged =>
      'L’assegnazione utente è stata modificata nel frattempo. Ricarichi.';

  @override
  String get msgNoUsersFound => 'Nessun utente trovato.';

  @override
  String get msgImageFormat => 'Utilizzi un’immagine PNG o JPEG.';

  @override
  String get msgImageTooLarge =>
      'Immagine non valida o troppo grande (max. 25 megapixel).';

  @override
  String get msgImageCorrupt =>
      'Il file immagine è danneggiato o non supportato.';

  @override
  String get msgImageUnreadable => 'Impossibile leggere l’immagine.';

  @override
  String get msgNoCodeFound =>
      'Nessun codice QR o codice a barre leggibile trovato. Si avvicini, eviti i riflessi e riprovi.';

  @override
  String get msgCameraNotFound =>
      'Nessuna fotocamera trovata. Utilizzi invece l’importazione di un’immagine.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Fotocamera non disponibile ($code).';
  }

  @override
  String get msgImageFileTooLarge =>
      'L’immagine è troppo grande. Massimo 20 MB.';

  @override
  String get msgImageFileUnopenable => 'Impossibile aprire il file immagine.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Selezione dell’immagine non disponibile ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Acquisizione non riuscita ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Impossibile elaborare l’acquisizione temporanea.';

  @override
  String get msgCaptureDeleteFailed =>
      'Impossibile eliminare l’acquisizione temporanea. Verifichi la cache dell’app.';

  @override
  String get msgFieldRequired => 'Questo campo è obbligatorio.';

  @override
  String get msgInvalidCredentials => 'Nome utente o password non validi.';

  @override
  String get msgMfaRequired =>
      'Questo account richiede l’autenticazione a più fattori. Utilizzi invece \"Accesso utente (browser)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Un criterio di Conditional Access ha bloccato l’accesso. Utilizzi \"Accesso utente (browser)\" oppure si rivolga al Suo amministratore.';

  @override
  String get msgConsentRequired =>
      'Manca il consenso per le autorizzazioni dell’applicazione. Chieda al Suo amministratore di concedere il consenso dell’amministratore.';

  @override
  String get msgClientSecretInvalid =>
      'Il segreto client non è valido. Inserisca il valore del segreto, non l’ID del segreto.';

  @override
  String get msgClientSecretExpired =>
      'Il segreto client è scaduto. Crei un nuovo segreto nella registrazione dell’app.';

  @override
  String get msgAppNotFound =>
      'L’app di accesso non è disponibile in questo tenant. Chieda al Suo amministratore di consentirla oppure utilizzi l’accesso tramite browser con una registrazione app propria.';

  @override
  String get msgTenantNotFound =>
      'Il tenant non è stato trovato. Verifichi l’ID tenant o il dominio del nome utente.';

  @override
  String get msgUsernameInvalid =>
      'Inserisca il nome utente nel formato name@company.com in modo che il tenant possa essere trovato.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Abiliti \"Consenti flussi client pubblico\" nella registrazione dell’app per utilizzare nome utente e password.';

  @override
  String get msgCredentialStoreFailed =>
      'Non è stato possibile salvare o leggere le credenziali in modo sicuro su questo dispositivo.';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get settingsTooltip => 'Impostazioni';

  @override
  String get authSectionTitle => 'Metodo di autenticazione';

  @override
  String get authInteractiveTitle => 'Accesso utente (browser)';

  @override
  String get authInteractiveBody =>
      'Acceda con il Suo account aziendale Microsoft nel browser di sistema. Supporta MFA e Conditional Access. Consigliato.';

  @override
  String get authPasswordTitle => 'Nome utente e password';

  @override
  String get authPasswordBody =>
      'Acceda con nome utente e password direttamente nell’app. Non sono necessari né l’ID tenant né l’ID app: il tenant viene individuato dal Suo nome utente.';

  @override
  String get authPasswordWarning =>
      'Microsoft sconsiglia questo flusso. Se l’account richiede MFA, l’app prosegue automaticamente con un accesso tramite codice. I criteri di Conditional Access o la Sua organizzazione possono comunque bloccarlo e l’app Microsoft Graph Command Line Tools deve essere consentita. Utilizzi l’accesso tramite browser ogni volta che è possibile.';

  @override
  String get authDeviceCodeTitle => 'Accesso utente con codice (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Acceda con il Suo account aziendale Microsoft su qualsiasi dispositivo, inclusa l’autenticazione a più fattori (MFA). Non sono necessari né l’ID tenant né l’ID app: il tenant viene individuato dal Suo nome utente.';

  @override
  String get authDeviceCodeShort => 'Accesso con codice (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Inserisca il Suo nome utente. Riceverà un codice breve e accederà sulla pagina Microsoft, inclusa l’autenticazione a più fattori. La Sua password non viene mai inserita in questa app.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Utilizza il client pubblico Microsoft Graph Command Line Tools. MFA è supportata. Alcune organizzazioni bloccano questo metodo di accesso con Conditional Access.';

  @override
  String get signInDeviceCode => 'Accedi con codice';

  @override
  String get deviceCodeDialogTitle => 'Accesso con un codice';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Apra $url su qualsiasi dispositivo e inserisca questo codice. Poi acceda e, se richiesto, confermi l’autenticazione a più fattori.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Questo account richiede l’autenticazione a più fattori, quindi l’accesso prosegue con un codice.';

  @override
  String get deviceCodeOpen => 'Apri pagina di accesso';

  @override
  String get deviceCodeCopy => 'Copia codice';

  @override
  String get deviceCodeCopied => 'Codice copiato.';

  @override
  String get deviceCodeWaiting => 'In attesa del completamento dell’accesso…';

  @override
  String get deviceCodeCodeLabel => 'Codice di accesso';

  @override
  String get msgDeviceCodeExpired =>
      'Il codice è scaduto prima del completamento dell’accesso. Riprovi.';

  @override
  String get msgDeviceCodeDeclined => 'L’accesso è stato rifiutato.';

  @override
  String get authEnterpriseTitle => 'App aziendale (segreto client)';

  @override
  String get authEnterpriseBody =>
      'Si connetta come l’app stessa con una registrazione dell’app e un segreto client. Utilizza le autorizzazioni dell’applicazione senza un utente connesso.';

  @override
  String get authEnterpriseWarning =>
      'Il segreto client concede l’accesso a livello di app. Utilizzi una registrazione dell’app dedicata con privilegi minimi, ruoti regolarmente il segreto e conceda il consenso dell’amministratore per le autorizzazioni dell’applicazione.';

  @override
  String get credentialsSectionTitle => 'Credenziali';

  @override
  String get saveCredentialsTitle => 'Salva credenziali su questo dispositivo';

  @override
  String get saveCredentialsBody =>
      'Memorizza nome utente, password o segreto client in forma crittografata nel portachiavi o nell’archivio chiavi del sistema, così non deve digitarli di nuovo. Disattivato per impostazione predefinita.';

  @override
  String get savedCredentialsPresent =>
      'Le credenziali sono salvate su questo dispositivo.';

  @override
  String get savedCredentialsNone => 'Nessuna credenziale salvata.';

  @override
  String get deleteCredentials => 'Elimina credenziali salvate';

  @override
  String get credentialsDeleted =>
      'Le credenziali salvate sono state eliminate.';

  @override
  String get languageSectionTitle => 'Lingua';

  @override
  String authMethodLabel(Object method) {
    return 'Autenticazione: $method';
  }

  @override
  String get changeAuth => 'Modifica';

  @override
  String get authInteractiveShort => 'Accesso utente';

  @override
  String get authPasswordShort => 'Nome utente e password';

  @override
  String get authEnterpriseShort => 'App aziendale';

  @override
  String get usernameLabel => 'Nome utente (UPN)';

  @override
  String get passwordLabel => 'Password';

  @override
  String get clientSecretLabel => 'Valore del segreto client';

  @override
  String get showSecret => 'Mostra';

  @override
  String get hideSecret => 'Nascondi';

  @override
  String get loginIntroPassword =>
      'Acceda con il Suo account aziendale Microsoft. Il tenant viene individuato dal Suo nome utente. La password viene inviata direttamente a Microsoft e viene memorizzata solo se attiva il salvataggio in Impostazioni.';

  @override
  String get loginIntroEnterprise =>
      'Si connetta con la registrazione della Sua app aziendale. Il segreto client viene inviato direttamente a Microsoft e viene memorizzato solo se attiva il salvataggio in Impostazioni.';

  @override
  String get clientSecretNotePassword =>
      'Utilizza il client pubblico Microsoft Graph Command Line Tools di Microsoft, nessuna registrazione app necessaria. Nessuna MFA. L’app riceve solo autorizzazioni delegate.';

  @override
  String get clientSecretNoteEnterprise =>
      'Richiede una registrazione dell’app con autorizzazioni dell’applicazione e consenso dell’amministratore. L’app agisce senza un utente connesso.';

  @override
  String get signInEnterprise => 'Connetti con app aziendale';

  @override
  String enterpriseUser(Object clientId) {
    return 'App aziendale $clientId';
  }

  @override
  String get rememberNote =>
      'Le credenziali vengono salvate in modo sicuro dopo un accesso riuscito   (vedere Impostazioni).';

  @override
  String get msgBiometricUnsupported =>
      'Questo dispositivo non dispone di impronta digitale, riconoscimento del volto o blocco schermo utilizzabili dall’app.';

  @override
  String get msgBiometricNotEnrolled =>
      'Sul dispositivo non è configurata alcuna impronta digitale, alcun riconoscimento del volto né alcun blocco schermo. Lo configuri prima nelle impostazioni del dispositivo.';

  @override
  String get msgBiometricFailed =>
      'Non è stato possibile verificare l’identità. Riprovi.';

  @override
  String get msgBiometricLockedOut =>
      'Troppi tentativi non riusciti. Attenda un momento oppure sblocchi il dispositivo con il PIN, quindi riprovi.';

  @override
  String get appProtectionSectionTitle => 'Protezione dell’app';

  @override
  String get appLockTitle => 'Sblocco con dati biometrici';

  @override
  String get appLockBody =>
      'Per aprire l’app sono necessari impronta digitale, volto o PIN del dispositivo. Le credenziali salvate restano bloccate finché non sblocca l’app.';

  @override
  String get appLockEnableReason =>
      'Confermi la Sua identità per attivare il blocco dell’app';

  @override
  String get appLockDisableReason =>
      'Confermi la Sua identità per disattivare il blocco dell’app';

  @override
  String get appLockEnabledNote => 'Il blocco dell’app è attivo.';

  @override
  String get appLockDisabledNote => 'Il blocco dell’app è disattivato.';

  @override
  String get appLockTimeoutTitle => 'Blocca l’app';

  @override
  String get lockTimeoutImmediately => 'Subito all’uscita dall’app';

  @override
  String get lockTimeoutOneMinute => 'Dopo 1 minuto';

  @override
  String get lockTimeoutFiveMinutes => 'Dopo 5 minuti';

  @override
  String get lockTimeoutFifteenMinutes => 'Dopo 15 minuti';

  @override
  String get saveCredentialsLockHint =>
      'Suggerimento: attivi il blocco dell’app in “Protezione dell’app” in modo che le credenziali salvate possano essere utilizzate solo dopo aver sbloccato l’app.';

  @override
  String get lockTitle => 'L’app è bloccata';

  @override
  String get lockBody =>
      'Verifichi la Sua identità per aprire l’app e le credenziali salvate.';

  @override
  String get lockUnlockButton => 'Sblocca';

  @override
  String get lockUnlockReason => 'Sblocca Autopilot Companion App';

  @override
  String get lockResetLink => 'Impossibile sbloccare? Reimposti l’app';

  @override
  String get lockResetTitle => 'Reimpostare l’app?';

  @override
  String get lockResetBody =>
      'Verranno eliminati le credenziali salvate e gli ID tenant e app salvati, e il blocco dell’app verrà disattivato. Lingua e metodo di accesso vengono mantenuti.';

  @override
  String get lockResetConfirm => 'Elimina dati e reimposta';

  @override
  String get loginAppTitle => 'App companion per Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Trovi i dispositivi Windows Autopilot con un codice QR o un codice a barre e li prepari per il pre-provisioning (White Glove): nome del dispositivo, tag di gruppo e utente assegnato.';

  @override
  String get loginRefsTitle => 'Basata su';

  @override
  String get loginRefsIntro =>
      'Successore dell’app di esempio Xamarin di Microsoft, ampliato con idee tratte dalla versione Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (app di esempio Microsoft, archiviata)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'App indipendente di Carecon. Non affiliata a Microsoft, né approvata o sponsorizzata da Microsoft. Microsoft, Intune, Windows ed Entra sono marchi del gruppo di società Microsoft.';

  @override
  String get openInBrowser => 'Apri nel browser';

  @override
  String get navApps => 'App';

  @override
  String get appsTitle => 'Ricerca app Intune';

  @override
  String get appsIntro =>
      'Inserisca l’ID di un’app dal log di Intune Management Extension oppure una parte del nome dell’app. Così vedrà quale app si cela dietro un ID, ad esempio quando l’Enrollment Status Page (ESP) non riesce.';

  @override
  String get appsSearchHint => 'ID o nome dell’app';

  @override
  String get appsSearchAction => 'Cerca app';

  @override
  String get appsPaste => 'Incolla dagli appunti';

  @override
  String appsResultCount(Object count) {
    return 'Risultati: $count';
  }

  @override
  String get appsEmptyTitle => 'Nessuna app trovata';

  @override
  String get appsEmptyBody =>
      'Verifichi l’ID o il nome. L’account deve disporre dell’autorizzazione per leggere le app Intune.';

  @override
  String get appsIdLabel => 'ID app';

  @override
  String get appsCopyId => 'Copia ID app';

  @override
  String get appsIdCopied => 'ID app copiato.';

  @override
  String get appsAssigned => 'Assegnata';

  @override
  String get appsNotAssigned => 'Non assegnata';

  @override
  String appsPublisher(Object publisher) {
    return 'Editore: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Creata il: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Modificata il: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Inserisca un ID app (GUID) oppure almeno due caratteri del nome dell’app.';

  @override
  String get msgIntuneAppNotFound =>
      'Non è stata trovata alcuna app Intune con questo ID.';

  @override
  String get msgInvalidAppId =>
      'ID app non valido. Nessuna richiesta è stata inviata.';

  @override
  String get groupTagsLoading =>
      'Caricamento dei tag di gruppo da Intune in corso …';

  @override
  String get groupTagsReload => 'Ricarica tag di gruppo';

  @override
  String get groupTagHelper =>
      'È possibile selezionare solo tag di gruppo già utilizzati in Intune. Un nuovo tag richiede la Sua conferma.';

  @override
  String get groupTagAddNew => 'Aggiungi nuovo tag …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (nuovo)';
  }

  @override
  String get groupTagNewTitle => 'Nuovo tag di gruppo';

  @override
  String get groupTagNewLabel => 'Nome del nuovo tag di gruppo';

  @override
  String get groupTagNewContinue => 'Continua';

  @override
  String get groupTagConfirmTitle => 'Creare un nuovo tag di gruppo?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '«$tag» non è ancora utilizzato da alcun dispositivo Autopilot in questo tenant. Viene creato quando salva le modifiche. Controlli l’ortografia, perché i gruppi dinamici e le assegnazioni Autopilot dipendono dal tag.';
  }

  @override
  String get groupTagConfirmAction => 'Crea tag';

  @override
  String get navEnroll => 'Registra';

  @override
  String get enrollTitle => 'Registra nuovi dispositivi';

  @override
  String get enrollIntro =>
      'Registri un dispositivo nuovo in Windows Autopilot con il relativo hash hardware, come con Get-WindowsAutopilotInfo -Online, e attenda che tutto sia pronto.';

  @override
  String get enrollGuideTitle => 'Passo dopo passo';

  @override
  String get enrollStep1Title =>
      'Aprire una finestra di comando sul nuovo dispositivo';

  @override
  String get enrollStep1Body =>
      'Durante la configurazione di Windows (OOBE) prema Shift+F10, poi digiti powershell e prema Invio. Su un dispositivo già in esecuzione, apra Windows PowerShell come amministratore.';

  @override
  String get enrollStep2Title => 'Installare lo script';

  @override
  String get enrollStep2Body =>
      'Esegua questo comando. Installa la versione della community di Get-WindowsAutopilotInfo, che può mostrare l’hash hardware come codici QR.';

  @override
  String get enrollStep3Title => 'Generare l’hash hardware';

  @override
  String get enrollStep3Body =>
      'Esegua lo script con -QRCode. Legge l’hash hardware e lo mostra come serie di codici QR sullo schermo del nuovo dispositivo. Tag di gruppo, utente principale, nome del dispositivo e gruppi sono parametri facoltativi; può sceglierli anche nell’app.';

  @override
  String get enrollStep4Title => 'Scansionare l’hash hardware';

  @override
  String get enrollStep4Body =>
      'Tocchi «Scansiona hash hardware» e inquadri i codici QR con la fotocamera. L’ordine non è importante. Può anche importare il file CSV di Get-WindowsAutopilotInfo o incollarne il testo.';

  @override
  String get enrollStep5Title =>
      'Assegnare tag di gruppo, utente principale e gruppi';

  @override
  String get enrollStep5Body =>
      'Controlli cosa hanno trasmesso i codici QR e scelga il tag di gruppo, l’utente principale e i gruppi del nuovo dispositivo. Poi aggiunga il dispositivo alla coda. Ripeta i passaggi da 3 a 5 per ogni altro dispositivo.';

  @override
  String get enrollStep6Title => 'Avviare la coda e attendere il completamento';

  @override
  String get enrollStep6Body =>
      'Avvii la coda. L’app importa tutti i dispositivi contemporaneamente, attende che siano registrati e applica le Sue scelte. La coda mostra lo stato di ogni dispositivo. Può saltare l’attesa o lasciare la pagina; le registrazioni proseguono finché l’app resta aperta. Di solito servono pochi minuti.';

  @override
  String get enrollStep7Title => 'Riavviare e proseguire con Autopilot';

  @override
  String get enrollStep7Body =>
      'Quando la coda indica che un dispositivo è pronto, riavvii quel dispositivo e prosegua con la distribuzione di Autopilot.';

  @override
  String get enrollCopy => 'Copia';

  @override
  String get enrollCopied => 'Copiato negli appunti.';

  @override
  String get enrollScanButton => 'Scansiona hash hardware';

  @override
  String get enrollDemoSample => 'Usa un hash hardware di esempio (demo)';

  @override
  String get hashScanTitle => 'Scansiona hash hardware';

  @override
  String get hashScanNotice =>
      'Inquadri con la fotocamera i codici QR sul nuovo dispositivo. Ogni codice è una parte dell’hash hardware. L’ordine non è importante e i codici ripetuti vengono ignorati.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Parte $received di $total';
  }

  @override
  String get hashWaitingFirst => 'In attesa del primo codice …';

  @override
  String get hashImportCsv => 'Importa file CSV';

  @override
  String get hashCsvTypeLabel => 'File CSV o di testo';

  @override
  String get hashManualHint =>
      'Oppure incolli il testo CSV di Get-WindowsAutopilotInfo o il testo di un codice.';

  @override
  String get hashManualLabel => 'Dati dell’hash hardware';

  @override
  String get enrollNewDeviceTitle => 'Nuovo dispositivo';

  @override
  String get enrollSerialLabel => 'Numero di serie';

  @override
  String enrollHashLength(Object length) {
    return 'Hash hardware: $length caratteri';
  }

  @override
  String get enrollSettingsIntro =>
      'Scelga cosa riceve il dispositivo. Tutto è facoltativo. I valori dei codici QR sono già compilati.';

  @override
  String enrollPlannedName(Object name) {
    return 'Nome pianificato del dispositivo: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'Il tag di gruppo «$tag» dei codici QR non è ancora utilizzato in questo tenant.';
  }

  @override
  String get enrollTagFromCodeAction => 'Controlla nuovo tag di gruppo';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Non trovato in questo tenant, scelga di nuovo: $items';
  }

  @override
  String get enrollUserTitle => 'Utente principale';

  @override
  String get enrollUserNone => 'Nessun utente principale';

  @override
  String get enrollGroupsTitle => 'Gruppi';

  @override
  String get enrollGroupsHelp =>
      'Il dispositivo viene aggiunto a questi gruppi di sicurezza dopo la registrazione. I gruppi con appartenenza dinamica non vengono proposti.';

  @override
  String get enrollNoGroups => 'Nessun gruppo selezionato';

  @override
  String get enrollAddGroup => 'Aggiungi gruppo';

  @override
  String get enrollRemoveGroup => 'Rimuovi gruppo';

  @override
  String get groupPickerTitle => 'Cerca gruppi nel tenant';

  @override
  String get groupPickerLabel => 'Nome del gruppo (prefisso)';

  @override
  String get groupPickerLimit =>
      'Al massimo 25 risultati. Se necessario, affini la ricerca.';

  @override
  String get enrollStart => 'Aggiungi alla coda';

  @override
  String get enrollConfirmTitle => 'Avviare la registrazione?';

  @override
  String get enrollConfirmAction => 'Avvia';

  @override
  String get enrollStepCheck =>
      'Verifica che il dispositivo non sia già registrato';

  @override
  String get enrollStepImport => 'Importa l’hash hardware';

  @override
  String get enrollStepRegister => 'Attendi la registrazione Autopilot';

  @override
  String get enrollStepGroupTag => 'Imposta tag di gruppo e nome pianificato';

  @override
  String get enrollStepUser => 'Assegna l’utente principale';

  @override
  String get enrollStepGroups => 'Aggiungi il dispositivo ai gruppi';

  @override
  String get enrollStepProfile => 'Attendi il profilo di distribuzione';

  @override
  String get enrollStatusWaiting => 'In attesa';

  @override
  String get enrollStatusRunning => 'In corso';

  @override
  String get enrollStatusDone => 'Completato';

  @override
  String get enrollStatusFailed => 'Non riuscito';

  @override
  String get enrollStatusSkipped => 'Saltato';

  @override
  String get enrollSkipWait => 'Non attendere oltre';

  @override
  String get enrollIncompleteTitle => 'Registrazione terminata con problemi';

  @override
  String get enrollIncompleteBody =>
      'Apra i dispositivi che richiedono attenzione e controlli i passaggi contrassegnati come non riusciti. Il dispositivo potrebbe comunque essere registrato; può completare il resto nella pagina del dispositivo.';

  @override
  String get enrollOpenDevice => 'Apri pagina dispositivo';

  @override
  String get enrollWaitAgain => 'Attendi di nuovo il profilo';

  @override
  String get msgHashFormatInvalid =>
      'Questi non sono dati dell’hash hardware di Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'Il numero di serie nei dati dell’hash hardware manca o non è valido.';

  @override
  String get msgHashDataInvalid =>
      'L’hash hardware è incompleto o non è un dato Base64 valido.';

  @override
  String get msgHashPartInvalid =>
      'Questo codice QR non è una parte valida di un hash hardware.';

  @override
  String get msgHashPartsMismatch =>
      'Le parti scansionate non corrispondono. Scansioni di nuovo la serie dall’inizio.';

  @override
  String get msgNoGroupsFound => 'Nessun gruppo trovato.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'Un dispositivo con numero di serie $serial è già registrato in Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft ha rifiutato l’hash hardware: $error (codice $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'L’operazione ha richiesto troppo tempo. L’importazione potrebbe comunque concludersi in background; controlli l’elenco dei dispositivi più tardi.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'Impossibile aggiungere il dispositivo al gruppo «$group». I gruppi dinamici non accettano membri direttamente.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'L’oggetto dispositivo Entra non esiste ancora, quindi non è stato possibile assegnare alcun gruppo. Aggiunga i gruppi più tardi.';

  @override
  String get groupAccessTitle => 'Aggiungi nuovi dispositivi ai gruppi';

  @override
  String get groupAccessBody =>
      'L’accesso tramite browser richiede anche le autorizzazioni Group.Read.All e GroupMember.ReadWrite.All. Necessitano del consenso dell’amministratore; senza di esso l’accesso viene bloccato. Gli altri metodi di accesso utilizzano le autorizzazioni della registrazione dell’app.';

  @override
  String get navRecent => 'Recenti';

  @override
  String get enrollQueueTitle => 'Coda di registrazione';

  @override
  String get enrollQueueIntro =>
      'Scansioni più dispositivi e li aggiunga alla coda, poi li avvii tutti insieme. I dispositivi vengono registrati in parallelo e qui vede lo stato di ciascuno.';

  @override
  String get enrollQueueEmpty =>
      'La coda è vuota. Scansioni un dispositivo e lo aggiunga alla coda.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial è stato aggiunto alla coda.';
  }

  @override
  String get enrollQueueOpen => 'Apri coda';

  @override
  String get enrollQueueStartAll => 'Avvia tutti';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Dispositivi da avviare: $count.\n\nGli hash hardware vengono importati in Windows Autopilot di questo tenant e i dispositivi vengono registrati in parallelo (al massimo $parallel contemporaneamente). L’app deve restare aperta finché le registrazioni non sono terminate.';
  }

  @override
  String get enrollWaitProfileTitle => 'Attendi il profilo di distribuzione';

  @override
  String get enrollWaitProfileHelp =>
      'Se disattivato, un dispositivo è concluso non appena è registrato e le Sue scelte sono applicate, senza attendere il profilo di distribuzione. Vale per le registrazioni avviate successivamente.';

  @override
  String get enrollSkipWaitAll => 'Non attendere oltre (tutti i dispositivi)';

  @override
  String get enrollQueueRemove => 'Rimuovi dalla coda';

  @override
  String get enrollQueueRemoveTitle =>
      'Rimuovere questo dispositivo dalla coda?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial viene rimosso dalla coda. Una registrazione in corso viene interrotta. Un dispositivo già importato resta registrato in Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'Rimuovi';

  @override
  String get enrollQueueClear => 'Rimuovi tutti';

  @override
  String get enrollQueueClearTitle =>
      'Rimuovere tutti i dispositivi dalla coda?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Dispositivi in coda: $count. Le registrazioni in corso vengono interrotte. I dispositivi già importati restano registrati in Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'Tutti i dispositivi sono pronti';

  @override
  String get enrollQueueReadyBody =>
      'Riavvii ora i nuovi dispositivi (in PowerShell: Restart-Computer, nella finestra di comando: shutdown /r /t 0) e prosegua con la distribuzione di Autopilot.';

  @override
  String get enrollBackgroundNote =>
      'Può lasciare questa pagina. Le registrazioni proseguono finché l’app resta aperta.';

  @override
  String get enrollStateQueued => 'In coda';

  @override
  String get enrollStateRunning => 'In corso';

  @override
  String get enrollStateReady => 'Pronto';

  @override
  String get enrollStateRegistered => 'Registrato';

  @override
  String get enrollStateAttention => 'Richiede attenzione';

  @override
  String get enrollStateFailed => 'Non riuscito';

  @override
  String get enrollStateStopped => 'Interrotto';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Passaggio $step di $total: $name';
  }

  @override
  String get enrollHintReady =>
      'Riavvii il dispositivo (PowerShell: Restart-Computer) e prosegua con Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Registrato e configurato. Il profilo di distribuzione non è stato atteso.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'Il dispositivo $serial è già in coda.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'Inserisca un numero intero di ore da 1 a 720.';

  @override
  String get recentTitle => 'Dispositivi registrati di recente';

  @override
  String get recentIntro =>
      'Dispositivi registrati in Intune nel periodo scelto, i più recenti per primi.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours h';
  }

  @override
  String get recentCustom => 'Personalizzato';

  @override
  String get recentCustomLabel => 'Ore (1–720)';

  @override
  String get recentCustomApply => 'Mostra';

  @override
  String get recentRefresh => 'Aggiorna';

  @override
  String recentSummary(Object period, Object count) {
    return 'Registrati nel periodo selezionato ($period): $count';
  }

  @override
  String get recentEmpty => 'Nessun dispositivo registrato in questo periodo.';

  @override
  String recentTruncated(Object count) {
    return 'Sono stati letti solo $count dispositivi. Scelga un periodo più breve per vederli tutti.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes min fa';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours h fa';
  }

  @override
  String get recentComplianceOk => 'Conforme';

  @override
  String get recentComplianceNot => 'Non conforme';

  @override
  String get recentComplianceUnknown => 'Conformità sconosciuta';

  @override
  String get recentDetailsTitle => 'Dettagli del dispositivo';

  @override
  String get recentHardwareLabel => 'Hardware';

  @override
  String get recentSystemLabel => 'Sistema operativo';

  @override
  String get recentEnrolledLabel => 'Registrato';

  @override
  String get recentNoAutopilot =>
      'Questo dispositivo non è registrato in Windows Autopilot, quindi non ha alcun tag di gruppo né un utente assegnato da Autopilot.';

  @override
  String get recentGroupsFailed =>
      'Non è stato possibile leggere i gruppi. Probabilmente manca l’autorizzazione Group.Read.All (vedere Impostazioni → Aggiungi nuovi dispositivi ai gruppi).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'I codici cambiano da soli, ogni secondo per impostazione predefinita. Un ciclo di $total codici dura circa $seconds secondi a quella velocità. Tenga la fotocamera puntata sullo schermo finché tutte le parti non sono state raccolte.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Mancano ancora: $parts';
  }

  @override
  String get hashStartOver => 'Ricomincia';

  @override
  String get hashAutoScan =>
      'Scansione automatica: tenga ferma la fotocamera davanti allo schermo. Circa ogni secondo viene controllata un’immagine.';

  @override
  String get ownAppRegistration => 'Registrazione app propria (facoltativa)';

  @override
  String get ownAppRegistrationHint =>
      'Necessaria solo se la sua organizzazione blocca il client Microsoft. Lasci vuoto per utilizzare il client integrato.';
}
