// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get cancel => 'Abbrechen';

  @override
  String get tryAgain => 'Erneut versuchen';

  @override
  String get languageTooltip => 'Sprache';

  @override
  String get languageSystem => 'Systemstandard';

  @override
  String get demoWorkspaceName => 'Demo-Arbeitsbereich';

  @override
  String get noticeDismiss => 'Schließen';

  @override
  String get brandLogoLabel => 'Autopilot-Companion-Logo';

  @override
  String get privacyButton => 'Datenschutz';

  @override
  String get privacyTitle => 'Datenschutz & App-Daten';

  @override
  String get privacyBody =>
      'Die Kamera wird nur innerhalb des Scanners verwendet. Bilder werden auf dem Gerät verarbeitet und weder an Carecon noch an Microsoft hochgeladen. Windows-Kameraaufnahmen werden nach dem Dekodieren aus dem temporären App-Ordner gelöscht.\n\nGeräte-IDs, Gerätenamen und Benutzerzuweisungen werden für die angeforderte Verwaltungsaufgabe direkt mit Microsoft Graph im ausgewählten Mandanten ausgetauscht. Es gibt keine Werbung und keine Analyse-Telemetrie.\n\nDie Mandanten-ID und die öffentliche Client-ID werden lokal gespeichert. Zugriffstoken und Gerätedaten bleiben ausschließlich im Arbeitsspeicher. \"App-Sitzung beenden\" löscht sie, meldet Sie aber weder von Windows noch von Ihrem Microsoft-Konto im Browser ab.\n\nNur wenn Sie in den Einstellungen \"Anmeldedaten speichern\" aktivieren, werden Ihr Benutzername, Kennwort oder Clientgeheimnis verschlüsselt im Schlüsselbund bzw. Keystore dieses Geräts gespeichert. Sie können sie jederzeit in den Einstellungen löschen.\n\nWenn Sie in den Einstellungen die App-Sperre aktivieren, wird die App erst geöffnet, nachdem Ihr Betriebssystem Sie per Fingerabdruck, Gesichtserkennung oder Geräte-PIN bestätigt hat. Die App erhält oder speichert keine biometrischen Daten.\n\nDie App legt keine Benutzerkonten an. Geschäftskonten werden von Ihrer Organisation verwaltet und gelöscht. Microsoft kann Anmelde- und Verwaltungsereignisse gemäß den Richtlinien Ihres Mandanten protokollieren.';

  @override
  String get privacyLicenses => 'Open-Source-Lizenzen';

  @override
  String get privacyClose => 'Verstanden';

  @override
  String get loginHeroChip => 'PRE-PROVISIONING, NEU GEDACHT';

  @override
  String get loginHeroTitle => 'Scannen.\nKonfigurieren.\nBereitstellen.';

  @override
  String get loginHeroSubtitle =>
      'Vom White-Glove-QR-Code bis zur richtigen Gerätekonfiguration. Ein klarer Workflow für Ihr IT-Team.';

  @override
  String get chipQrBarcode => 'QR & Barcode';

  @override
  String get loginTitle => 'Ihr Mandant.\nIhr Arbeitsbereich.';

  @override
  String get loginIntro =>
      'Melden Sie sich mit Ihrem Microsoft-Geschäftskonto an. Sicher im Systembrowser, mit MFA-Unterstützung.';

  @override
  String get tenantIdLabel => 'Verzeichnis-ID (Mandant)';

  @override
  String get clientIdLabel => 'Anwendungs-ID (Client)';

  @override
  String get clientSecretNote =>
      'Keine App-Registrierung nötig: Die App verwendet den öffentlichen Client Microsoft Graph Command Line Tools von Microsoft. Ihr Kennwort und MFA geben Sie nur auf der Microsoft-Seite ein. Geben Sie niemals einen geheimen Clientschlüssel ein.';

  @override
  String get signingIn => 'Anmeldung läuft …';

  @override
  String get signInButton => 'Mit Microsoft anmelden';

  @override
  String get exploreDemo => 'Offline-Demo erkunden';

  @override
  String get clearConfig => 'Konfiguration löschen';

  @override
  String get accountFallback => 'Microsoft-Konto';

  @override
  String get navWorkspace => 'Arbeitsbereich';

  @override
  String get navConnection => 'Verbindung';

  @override
  String get endSessionTooltip =>
      'App-Sitzung beenden (meldet nicht von Windows ab)';

  @override
  String get demoBanner =>
      'DEMO • Nur fiktive Daten. Keine Verbindung zu Microsoft. Änderungen bleiben im Arbeitsspeicher, bis Sie diesen Demo-Arbeitsbereich verlassen.';

  @override
  String get metricDevicesLoaded => 'Geladene Geräte';

  @override
  String get metricLoadedMore => 'Geladen • weitere verfügbar';

  @override
  String get metricOnDevice => 'Auf dem Gerät verarbeitet';

  @override
  String get metricOffline => 'Offline';

  @override
  String get metricDelegated => 'Delegierter Zugriff';

  @override
  String get devicesTitle => 'Autopilot-Geräte';

  @override
  String get reloadDevices => 'Geräte neu laden';

  @override
  String get searchSerialHint => 'Seriennummer suchen';

  @override
  String get emptyDevicesTitle => 'Keine Geräte gefunden';

  @override
  String get emptyDevicesError => 'Geräte konnten nicht geladen werden';

  @override
  String get emptyDevicesBody =>
      'Suchen Sie nach Seriennummer oder scannen Sie den Pre-Provisioning-QR-Code (White Glove).';

  @override
  String get noGroupTag => 'Kein Gruppentag';

  @override
  String get loadMoreDevices => 'Weitere Geräte laden';

  @override
  String get heroKicker => 'BEREIT FÜR DEN NÄCHSTEN CLIENT';

  @override
  String get heroHeadline => 'Ein Scan.\nAlles am richtigen Ort.';

  @override
  String get heroBody =>
      'Gerät identifizieren, Zuweisung prüfen, Konfiguration anpassen.\nIhr Pre-Provisioning-Workflow ohne Umwege.';

  @override
  String get scanDeviceCode => 'Gerätecode scannen';

  @override
  String get connectionTitle => 'Verbindung & Transparenz';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Mandant: $tenant\nKonto: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot ist die Quelle für den geplanten Gerätenamen, das Gruppentag und den Autopilot-Benutzer. Entra ID und Intune werden separat gelesen. Änderungen hier benennen bereits verwaltete Windows-Geräte nicht um und ändern nicht den primären Intune-Benutzer.\n\nWährend des Pre-Provisionings können Entra- und Intune-Einträge noch fehlen. Die App startet niemals eine Bereitstellung, ein Reseal oder einen Neustart.';

  @override
  String get showPrivacyNotice => 'Datenschutzhinweis anzeigen';

  @override
  String get findDeviceTitle => 'Gerät anhand des Codes finden';

  @override
  String get findDeviceIntro =>
      'Der Code führt keine Änderungen durch. Suche im aktuell angemeldeten Mandanten:';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot-ID: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Seriennummer: $serial';
  }

  @override
  String get notIncluded => 'Nicht enthalten';

  @override
  String findTenant(Object tenant) {
    return 'Mandant: $tenant';
  }

  @override
  String get findDeviceAction => 'Gerät suchen';

  @override
  String get configureDevice => 'Gerät konfigurieren';

  @override
  String get reloadState => 'Status neu laden';

  @override
  String get demoDeviceBanner =>
      'DEMO • Es werden keine echten Geräte geändert.';

  @override
  String get newClient => 'Neuer Client';

  @override
  String serialShort(Object serial) {
    return 'SN $serial';
  }

  @override
  String get discardDraftTitle => 'Entwurf verwerfen?';

  @override
  String get reloadDiscardBody =>
      'Beim Neuladen gehen Ihre nicht gespeicherten Eingaben verloren.';

  @override
  String get leaveDiscardBody =>
      'Nicht gespeicherte Eingaben gehen beim Verlassen verloren.';

  @override
  String get confirmDemo => 'In Demo anwenden';

  @override
  String get confirmChange => 'Änderung bestätigen';

  @override
  String get reloadedDemo =>
      'Daten wurden erneut aus der Demo gelesen. Änderungen in der Cloud werden unter Umständen verzögert sichtbar. Bitte prüfen Sie die Zielwerte.';

  @override
  String get reloadedCloud =>
      'Daten wurden erneut von Microsoft gelesen. Änderungen in der Cloud werden unter Umständen verzögert sichtbar. Bitte prüfen Sie die Zielwerte.';

  @override
  String get saveConfirmTitle => 'Autopilot-Konfiguration ändern?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Gerät: $serial\nAutopilot-ID: $id\n\nGeplanter Name: $oldName → $newName\nGruppentag: $oldTag → $newTag\n\nDies ändert die Autopilot-Konfiguration, nicht den aktuellen Namen eines bereits verwalteten Windows-Geräts. Durch ein neues Gruppentag können sich Profil- und Gruppenzuweisungen ändern.';
  }

  @override
  String get saveDoneDemo =>
      'Demo-Änderung angewendet. Laden Sie neu, um den aktuellen Status zu sehen.';

  @override
  String get saveDoneCloud =>
      'Microsoft hat die Änderungsanfrage angenommen (HTTP 204). Das bestätigt noch nicht, dass Bereitstellung und Profile sie übernommen haben. Bitte laden Sie nach kurzer Wartezeit neu.';

  @override
  String get assignRemoveTitle => 'Autopilot-Zuweisung entfernen?';

  @override
  String get assignTitle => 'Autopilot-Benutzer zuweisen?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Gerät: $serial\n\nAktuell: $current\nNeu: $next\n\nDiese Aktion ändert nur den Autopilot-Benutzer, nicht den primären Intune-Benutzer und nicht den Besitzer des Entra-Geräts.';
  }

  @override
  String get notAssignedShort => 'Nicht zugewiesen';

  @override
  String get noAssignmentShort => 'Keine Zuweisung';

  @override
  String get assignDoneDemo =>
      'Zuweisungsanfrage in der Demo gespeichert. Bitte laden Sie neu und prüfen Sie den Status.';

  @override
  String get assignDoneCloud =>
      'Zuweisungsanfrage von Microsoft angenommen. Bitte laden Sie neu und prüfen Sie den Status.';

  @override
  String get scanNameTitle => 'Gerätenamen scannen';

  @override
  String get useScannedNameTitle => 'Gescannten Namen verwenden?';

  @override
  String useScannedNameBody(Object name) {
    return 'Neuer Entwurf: $name\n\nNoch keine Änderung in der Cloud.';
  }

  @override
  String get autopilotConfigTitle => 'Autopilot-Konfiguration';

  @override
  String get autopilotConfigIntro =>
      'Zielwerte für die Bereitstellung. Seriennummer und Hardware-ID bleiben unverändert.';

  @override
  String get plannedNameLabel => 'Geplanter Windows-Gerätename';

  @override
  String get plannedNameHelper =>
      'Leer = Benennung durch das Bereitstellungsprofil';

  @override
  String get scanNameTooltip => 'Gerätenamen aus QR-Code / Barcode lesen';

  @override
  String get groupTagLabel => 'Gruppentag';

  @override
  String get reviewSave => 'Änderungen prüfen & speichern';

  @override
  String get reloadCloudState => 'Cloud-Status neu laden';

  @override
  String get autopilotUserTitle => 'Autopilot-Benutzer';

  @override
  String get noDisplayName => 'Kein Anzeigename zugewiesen';

  @override
  String get noUserAssigned => 'Kein Benutzer zugewiesen';

  @override
  String get selectUser => 'Benutzer auswählen';

  @override
  String get removeAssignment => 'Zuweisung entfernen';

  @override
  String get identityTitle => 'Identität & aktueller Verwaltungsstatus';

  @override
  String get labelAutopilotId => 'Autopilot-ID';

  @override
  String get labelSerialReadOnly => 'Seriennummer (schreibgeschützt)';

  @override
  String get labelEnrollmentState => 'Registrierungsstatus';

  @override
  String contextNotLoaded(Object error) {
    return 'Intune-/Entra-Daten nicht vollständig geladen: $error';
  }

  @override
  String get noIntuneRecord =>
      'Noch kein Intune-Eintrag vorhanden, oder der verknüpfte Eintrag wurde gelöscht. Das kann während des Pre-Provisionings normal sein.';

  @override
  String get labelCurrentName => 'Aktueller Name';

  @override
  String get labelOs => 'Betriebssystem';

  @override
  String get labelCompliance => 'Compliance';

  @override
  String get labelLastSync => 'Letzte Synchronisierung';

  @override
  String get labelIntuneUser => 'Intune-Benutzer';

  @override
  String get noEntraIdentity => 'Noch keine Entra-Geräteidentität gefunden.';

  @override
  String get labelDisplayName => 'Anzeigename';

  @override
  String get labelDeviceId => 'Geräte-ID';

  @override
  String get labelJoinType => 'Beitrittstyp';

  @override
  String get labelEnabled => 'Aktiviert';

  @override
  String get pickerTitle => 'Benutzer im Mandanten suchen';

  @override
  String get pickerLabel => 'Name oder UPN (Präfix)';

  @override
  String get pickerLimit =>
      'Höchstens 25 Ergebnisse. Verfeinern Sie die Suche bei Bedarf.';

  @override
  String get pickerSearch => 'Suchen';

  @override
  String get scanCodeTitle => 'Code scannen';

  @override
  String get scanNotice =>
      'Die Kamera startet erst, nachdem Sie dies erlaubt haben. QR-Codes und Barcodes werden auf diesem Gerät dekodiert. Es werden keine Fotos hochgeladen und keine Änderungen automatisch angewendet.';

  @override
  String get startCamera => 'Kamera starten';

  @override
  String get captureDecode => 'Aufnehmen & dekodieren';

  @override
  String get stopCamera => 'Kamera stoppen';

  @override
  String get importImage => 'Bild importieren';

  @override
  String get manualTitle => 'Hardware-Scanner oder manuelle Eingabe';

  @override
  String get manualHint =>
      'USB- und Bluetooth-Scanner schreiben in dieses Feld und schließen meist mit der Eingabetaste ab.';

  @override
  String get codeContentLabel => 'Codeinhalt';

  @override
  String get codeContentHint => 'Seriennummer, Gerätename oder QR-Text';

  @override
  String get useText => 'Text verwenden';

  @override
  String get cameraPreview => 'Kameravorschau';

  @override
  String get cameraOff => 'Kamera ist aus';

  @override
  String get imageTypeLabel => 'Codebild';

  @override
  String get statusUnauthorized =>
      'Sitzung abgelaufen. Bitte melden Sie sich erneut an.';

  @override
  String get statusForbidden =>
      'Berechtigung fehlt. Prüfen Sie Administratoreinwilligung, Intune-Rolle und Lizenz.';

  @override
  String get statusNotFound =>
      'Gerät nicht gefunden. Prüfen Sie den Code und den aktiven Mandanten.';

  @override
  String get statusConflict =>
      'Konflikt mit einer anderen Änderung. Laden Sie das Gerät neu.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft drosselt Anfragen. Versuchen Sie es in $seconds Sekunden erneut.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft drosselt Anfragen. Versuchen Sie es in einigen Sekunden erneut.';

  @override
  String get statusRejected =>
      'Microsoft Graph hat die Anfrage abgelehnt. Laden Sie neu, bevor Sie Änderungen erneut versuchen.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' Anfrage-ID: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Bitte geben Sie eine gültige GUID ein.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 Zeichen: Buchstaben, Ziffern, Bindestrich; nicht nur Ziffern.';

  @override
  String get msgGroupTagTooLong => 'Gruppentag: maximal 128 Zeichen.';

  @override
  String get msgNoControlCharacters => 'Keine Steuerzeichen zulässig.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Steuerzeichen sind nicht zulässig.';

  @override
  String get msgScanEmpty =>
      'Bitte geben Sie einen Code ein oder scannen Sie ihn.';

  @override
  String get msgScanTooLarge => 'Der Code ist zu groß (max. 16 KB).';

  @override
  String get msgPickerQueryTooShort =>
      'Bitte geben Sie mindestens zwei Zeichen ein.';

  @override
  String get msgSearchTooShort =>
      'Geben Sie zum Suchen mindestens zwei Zeichen ein.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Der Code ist leer oder zu groß (max. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'QR-Codes mit mehreren Blöcken werden nicht unterstützt. Scannen Sie stattdessen die Seriennummer.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Ungültiges Feld im Gerätecode: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'Die ZtdId im QR-Code ist keine gültige GUID.';

  @override
  String get msgTenantIdInvalid =>
      'Die TenantId im QR-Code ist keine gültige GUID.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Im QR-Code wurden weder ZtdId, SerialNumber noch DeviceName gefunden.';

  @override
  String get msgTextCodeInvalid =>
      'Der Textcode ist zu lang oder enthält Steuerzeichen.';

  @override
  String get msgUrlRejected =>
      'Webadressen sind keine Gerätecodes und werden nie geöffnet.';

  @override
  String get msgJsonInvalid => 'Der QR-Code enthält kein gültiges JSON.';

  @override
  String get msgJsonObjectRequired =>
      'Ein Gerätecode muss ein JSON-Objekt enthalten.';

  @override
  String get msgTenantMismatch =>
      'Dieser QR-Code gehört zu einem anderen Mandanten. Es wurde keine Anfrage gesendet.';

  @override
  String get msgNameOnlyCode =>
      'Der Code enthält nur einen Gerätenamen. Bitte scannen Sie eine Seriennummer oder einen Pre-Provisioning-Code.';

  @override
  String get msgNoNameInCode =>
      'Dieser Code enthält keinen Gerätenamen. Bitte scannen Sie ein Namensetikett.';

  @override
  String get msgGuidsRequired =>
      'Mandanten-ID und Client-ID müssen gültige GUIDs sein.';

  @override
  String get msgInvalidCallback =>
      'Ungültige Callback-Adresse für die Anmeldung.';

  @override
  String get msgBrowserNotOpened =>
      'Der Systembrowser konnte nicht geöffnet werden.';

  @override
  String get msgSignInExpired => 'Die Anmeldung ist abgelaufen.';

  @override
  String get msgSignInUnmatched =>
      'Die Anmeldeantwort konnte nicht zugeordnet werden.';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft-Anmeldung abgelehnt: $error. Prüfen Sie Mandant, Berechtigungen und Conditional Access.';
  }

  @override
  String get msgNoAuthCode =>
      'Microsoft hat keinen Autorisierungscode zurückgegeben.';

  @override
  String get msgSignInDiscarded => 'Diese Anmeldung wurde verworfen.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Anmeldung abgebrochen oder Browserfehler ($code).';
  }

  @override
  String get msgSignInNoNetwork =>
      'Keine Netzwerkverbindung für die Anmeldung.';

  @override
  String get msgSignInUnreachable =>
      'Die Microsoft-Anmeldung ist nicht erreichbar.';

  @override
  String get msgSignInTimeout =>
      'Zeitüberschreitung bei der Microsoft-Anmeldung.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Tokenanforderung fehlgeschlagen (HTTP $status). Melden Sie sich erneut an und prüfen Sie die Administratoreinwilligung.';
  }

  @override
  String get msgTokenInvalid => 'Ungültige Tokenantwort von Microsoft.';

  @override
  String get msgTokenIncomplete => 'Unvollständige Tokenantwort von Microsoft.';

  @override
  String get msgSessionExpired =>
      'Die Sitzung ist abgelaufen. Bitte melden Sie sich erneut an.';

  @override
  String get msgSessionEnded => 'Die App-Sitzung wurde bereits beendet.';

  @override
  String get msgRenewNoNetwork =>
      'Keine Verbindung zum Erneuern der Anmeldung.';

  @override
  String get msgRenewUnreachable =>
      'Anmeldedienst nicht erreichbar. Versuchen Sie es erneut.';

  @override
  String get msgRenewTimeout => 'Zeitüberschreitung beim Erneuern der Sitzung.';

  @override
  String get msgSignInResponseInvalid =>
      'Die Anmeldeantwort war ungültig. Versuchen Sie es erneut.';

  @override
  String get msgConfigLoadFailed =>
      'Die gespeicherte Konfiguration konnte nicht geladen werden. Geben Sie die IDs erneut ein.';

  @override
  String get msgConfigSaveFailed =>
      'Die Konfiguration konnte nicht gespeichert werden.';

  @override
  String get msgConfigDeleteFailed =>
      'Die gespeicherte Konfiguration konnte nicht gelöscht werden.';

  @override
  String get msgUntrustedEndpoint =>
      'Nicht vertrauenswürdige Graph-Fortsetzungsadresse blockiert.';

  @override
  String get msgInvalidDeviceId =>
      'Ungültige Geräte-ID. Es wurde keine Anfrage gesendet.';

  @override
  String get msgGraphNoNetwork =>
      'Keine Netzwerkverbindung. Änderungen sind nicht bestätigt; laden Sie neu, bevor Sie es erneut versuchen.';

  @override
  String get msgGraphUnreachable =>
      'Graph ist nicht erreichbar. Laden Sie neu, bevor Sie erneut speichern.';

  @override
  String get msgGraphTimeout =>
      'Zeitüberschreitung. Der Server hat Änderungen möglicherweise bereits übernommen. Bitte laden Sie neu.';

  @override
  String get msgGraphUnreadable =>
      'Die Graph-Antwort konnte nicht gelesen werden.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Unerwartetes Datenformat von Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Demo-Gerät nicht gefunden.';

  @override
  String get msgConfigChanged =>
      'Die Konfiguration wurde zwischenzeitlich geändert. Bitte laden Sie neu und prüfen Sie Ihren Entwurf erneut.';

  @override
  String get msgAssignmentChanged =>
      'Die Benutzerzuweisung wurde zwischenzeitlich geändert. Bitte laden Sie neu.';

  @override
  String get msgNoUsersFound => 'Keine Benutzer gefunden.';

  @override
  String get msgImageFormat => 'Bitte verwenden Sie ein PNG- oder JPEG-Bild.';

  @override
  String get msgImageTooLarge =>
      'Ungültiges oder zu großes Bild (max. 25 Megapixel).';

  @override
  String get msgImageCorrupt =>
      'Die Bilddatei ist beschädigt oder wird nicht unterstützt.';

  @override
  String get msgImageUnreadable => 'Das Bild konnte nicht gelesen werden.';

  @override
  String get msgNoCodeFound =>
      'Kein lesbarer QR-Code oder Barcode gefunden. Gehen Sie näher heran, vermeiden Sie Spiegelungen und versuchen Sie es erneut.';

  @override
  String get msgCameraNotFound =>
      'Keine Kamera gefunden. Verwenden Sie stattdessen den Bildimport.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Kamera nicht verfügbar ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'Das Bild ist zu groß. Maximal 20 MB.';

  @override
  String get msgImageFileUnopenable =>
      'Die Bilddatei konnte nicht geöffnet werden.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Bildauswahl nicht verfügbar ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Aufnahme fehlgeschlagen ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Die temporäre Aufnahme konnte nicht verarbeitet werden.';

  @override
  String get msgCaptureDeleteFailed =>
      'Die temporäre Aufnahme konnte nicht gelöscht werden.   Prüfen Sie den App-Cache.';

  @override
  String get msgFieldRequired => 'Dieses Feld ist erforderlich.';

  @override
  String get msgInvalidCredentials =>
      'Ungültiger Benutzername oder ungültiges Kennwort.';

  @override
  String get msgMfaRequired =>
      'Dieses Konto erfordert Multi-Faktor-Authentifizierung (MFA). Verwenden Sie stattdessen \"Benutzeranmeldung (Browser)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Eine Conditional Access-Richtlinie hat die Anmeldung blockiert. Verwenden Sie \"Benutzeranmeldung (Browser)\" oder wenden Sie sich an Ihren Administrator.';

  @override
  String get msgConsentRequired =>
      'Die Zustimmung für die App-Berechtigungen fehlt. Bitten Sie Ihren Administrator, die Administratorzustimmung zu erteilen.';

  @override
  String get msgClientSecretInvalid =>
      'Das Clientgeheimnis ist ungültig. Geben Sie den Wert des Geheimnisses ein, nicht die Geheimnis-ID.';

  @override
  String get msgClientSecretExpired =>
      'Das Clientgeheimnis ist abgelaufen. Erstellen Sie in der App-Registrierung ein neues Geheimnis.';

  @override
  String get msgAppNotFound =>
      'Die Anmelde-App ist in diesem Mandanten nicht verfügbar. Bitten Sie Ihren Administrator, sie zuzulassen, oder verwenden Sie die Browser-Anmeldung mit Ihrer eigenen App-Registrierung.';

  @override
  String get msgTenantNotFound =>
      'Der Mandant wurde nicht gefunden. Prüfen Sie die Mandanten-ID oder die Domäne des Benutzernamens.';

  @override
  String get msgUsernameInvalid =>
      'Geben Sie den Benutzernamen im Format name@company.com ein, damit der Mandant gefunden werden kann.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Aktivieren Sie in der App-Registrierung \"Öffentliche Clientflows zulassen\", um Benutzername und Kennwort zu verwenden.';

  @override
  String get msgCredentialStoreFailed =>
      'Die Anmeldedaten konnten auf diesem Gerät nicht sicher gespeichert oder gelesen werden.';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get settingsTooltip => 'Einstellungen';

  @override
  String get authSectionTitle => 'Authentifizierungsmethode';

  @override
  String get authInteractiveTitle => 'Benutzeranmeldung (Browser)';

  @override
  String get authInteractiveBody =>
      'Melden Sie sich mit Ihrem Microsoft-Geschäftskonto im Systembrowser an. Unterstützt MFA und Conditional Access. Empfohlen.';

  @override
  String get authPasswordTitle => 'Benutzername & Kennwort';

  @override
  String get authPasswordBody =>
      'Direkt in der App mit Benutzername und Kennwort anmelden. Mandanten-ID und App-ID sind nicht erforderlich: Der Mandant wird anhand Ihres Benutzernamens ermittelt.';

  @override
  String get authPasswordWarning =>
      'Microsoft rät von diesem Verfahren ab. Erfordert das Konto MFA, wird die Anmeldung automatisch mit einem Code fortgesetzt. Conditional Access-Richtlinien oder Ihre Organisation können sie dennoch blockieren, und die App Microsoft Graph Command Line Tools muss zugelassen sein. Verwenden Sie nach Möglichkeit die Browser-Anmeldung.';

  @override
  String get authDeviceCodeTitle => 'Benutzeranmeldung mit Code (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Melden Sie sich mit Ihrem Microsoft-Geschäftskonto auf einem beliebigen Gerät an, einschließlich Multi-Faktor-Authentifizierung (MFA). Mandanten-ID und App-ID sind nicht erforderlich: Der Mandant wird anhand Ihres Benutzernamens ermittelt.';

  @override
  String get authDeviceCodeShort => 'Anmeldung mit Code (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Geben Sie Ihren Benutzernamen ein. Sie erhalten einen kurzen Code und melden sich auf der Microsoft-Seite an, einschließlich Multi-Faktor-Authentifizierung. Ihr Kennwort wird nie in dieser App eingegeben.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Verwendet den öffentlichen Client Microsoft Graph Command Line Tools. MFA wird unterstützt. Einige Organisationen blockieren diese Anmeldemethode mit Conditional Access.';

  @override
  String get signInDeviceCode => 'Mit Code anmelden';

  @override
  String get deviceCodeDialogTitle => 'Mit einem Code anmelden';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Öffnen Sie $url auf einem beliebigen Gerät und geben Sie diesen Code ein. Melden Sie sich anschließend an und bestätigen Sie bei Aufforderung die Multi-Faktor-Authentifizierung.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Dieses Konto erfordert Multi-Faktor-Authentifizierung, daher wird die Anmeldung mit einem Code fortgesetzt.';

  @override
  String get deviceCodeOpen => 'Anmeldeseite öffnen';

  @override
  String get deviceCodeCopy => 'Code kopieren';

  @override
  String get deviceCodeCopied => 'Code kopiert.';

  @override
  String get deviceCodeWaiting => 'Warten auf den Abschluss der Anmeldung …';

  @override
  String get deviceCodeCodeLabel => 'Anmeldecode';

  @override
  String get msgDeviceCodeExpired =>
      'Der Code ist abgelaufen, bevor die Anmeldung abgeschlossen wurde. Versuchen Sie es erneut.';

  @override
  String get msgDeviceCodeDeclined => 'Die Anmeldung wurde abgelehnt.';

  @override
  String get authEnterpriseTitle => 'Unternehmens-App (Clientgeheimnis)';

  @override
  String get authEnterpriseBody =>
      'Verbindung als App selbst mit einer App-Registrierung und einem Clientgeheimnis. Verwendet Anwendungsberechtigungen ohne angemeldeten Benutzer.';

  @override
  String get authEnterpriseWarning =>
      'Das Clientgeheimnis gewährt app-weiten Zugriff. Verwenden Sie eine eigene App-Registrierung mit minimalen Berechtigungen, erneuern Sie das Geheimnis regelmäßig und erteilen Sie die Administratorzustimmung für die Anwendungsberechtigungen.';

  @override
  String get credentialsSectionTitle => 'Anmeldedaten';

  @override
  String get saveCredentialsTitle => 'Anmeldedaten auf diesem Gerät speichern';

  @override
  String get saveCredentialsBody =>
      'Speichert Benutzername, Kennwort oder Clientgeheimnis verschlüsselt im Schlüsselbund bzw. Keystore des Systems, damit Sie sie nicht erneut eingeben müssen. Standardmäßig deaktiviert.';

  @override
  String get savedCredentialsPresent =>
      'Auf diesem Gerät sind Anmeldedaten gespeichert.';

  @override
  String get savedCredentialsNone => 'Es sind keine Anmeldedaten gespeichert.';

  @override
  String get deleteCredentials => 'Gespeicherte Anmeldedaten löschen';

  @override
  String get credentialsDeleted =>
      'Die gespeicherten Anmeldedaten wurden gelöscht.';

  @override
  String get languageSectionTitle => 'Sprache';

  @override
  String authMethodLabel(Object method) {
    return 'Authentifizierung: $method';
  }

  @override
  String get changeAuth => 'Ändern';

  @override
  String get authInteractiveShort => 'Benutzeranmeldung';

  @override
  String get authPasswordShort => 'Benutzername & Kennwort';

  @override
  String get authEnterpriseShort => 'Unternehmens-App';

  @override
  String get usernameLabel => 'Benutzername (UPN)';

  @override
  String get passwordLabel => 'Kennwort';

  @override
  String get clientSecretLabel => 'Wert des Clientgeheimnisses';

  @override
  String get showSecret => 'Anzeigen';

  @override
  String get hideSecret => 'Ausblenden';

  @override
  String get loginIntroPassword =>
      'Melden Sie sich mit Ihrem Microsoft-Geschäftskonto an. Der Mandant wird anhand Ihres Benutzernamens ermittelt. Das Kennwort wird direkt an Microsoft gesendet und nur gespeichert, wenn Sie das Speichern in den Einstellungen aktivieren.';

  @override
  String get loginIntroEnterprise =>
      'Verbinden Sie sich mit Ihrer Registrierung der Unternehmens-App. Das Clientgeheimnis wird direkt an Microsoft gesendet und nur gespeichert, wenn Sie das Speichern in den Einstellungen aktivieren.';

  @override
  String get clientSecretNotePassword =>
      'Verwendet den öffentlichen Client Microsoft Graph Command Line Tools von Microsoft, keine App-Registrierung nötig. Kein MFA. Die App erhält nur delegierte Berechtigungen.';

  @override
  String get clientSecretNoteEnterprise =>
      'Erfordert eine App-Registrierung mit Anwendungsberechtigungen und Administratorzustimmung. Die App handelt ohne angemeldeten Benutzer.';

  @override
  String get signInEnterprise => 'Mit Unternehmens-App verbinden';

  @override
  String enterpriseUser(Object clientId) {
    return 'Unternehmens-App $clientId';
  }

  @override
  String get rememberNote =>
      'Die Anmeldedaten werden nach erfolgreicher Anmeldung sicher gespeichert (siehe Einstellungen).';

  @override
  String get msgBiometricUnsupported =>
      'Dieses Gerät hat keinen Fingerabdruck, keine Gesichtserkennung und keine Bildschirmsperre, die die App verwenden kann.';

  @override
  String get msgBiometricNotEnrolled =>
      'Auf diesem Gerät ist kein Fingerabdruck, keine Gesichtserkennung und keine Bildschirmsperre eingerichtet. Richten Sie zuerst eine Methode in den Geräteeinstellungen ein.';

  @override
  String get msgBiometricFailed =>
      'Die Identität konnte nicht bestätigt werden. Bitte versuchen Sie es erneut.';

  @override
  String get msgBiometricLockedOut =>
      'Zu viele fehlgeschlagene Versuche. Warten Sie einen Moment oder entsperren Sie das Gerät mit seiner PIN und versuchen Sie es dann erneut.';

  @override
  String get appProtectionSectionTitle => 'App-Schutz';

  @override
  String get appLockTitle => 'Mit Biometrie entsperren';

  @override
  String get appLockBody =>
      'Zum Öffnen der App sind Fingerabdruck, Gesichtserkennung oder die Geräte-PIN erforderlich. Gespeicherte Anmeldedaten bleiben gesperrt, bis Sie die App entsperren.';

  @override
  String get appLockEnableReason =>
      'Bestätigen Sie Ihre Identität, um die App-Sperre zu aktivieren';

  @override
  String get appLockDisableReason =>
      'Bestätigen Sie Ihre Identität, um die App-Sperre zu deaktivieren';

  @override
  String get appLockEnabledNote => 'Die App-Sperre ist aktiviert.';

  @override
  String get appLockDisabledNote => 'Die App-Sperre ist deaktiviert.';

  @override
  String get appLockTimeoutTitle => 'App sperren';

  @override
  String get lockTimeoutImmediately => 'Sofort beim Verlassen der App';

  @override
  String get lockTimeoutOneMinute => 'Nach 1 Minute';

  @override
  String get lockTimeoutFiveMinutes => 'Nach 5 Minuten';

  @override
  String get lockTimeoutFifteenMinutes => 'Nach 15 Minuten';

  @override
  String get saveCredentialsLockHint =>
      'Tipp: Aktivieren Sie die App-Sperre unter \"App-Schutz\", damit gespeicherte Anmeldedaten erst nach dem Entsperren der App verwendet werden können.';

  @override
  String get lockTitle => 'Die App ist gesperrt';

  @override
  String get lockBody =>
      'Bestätigen Sie Ihre Identität, um die App und Ihre gespeicherten Anmeldedaten zu öffnen.';

  @override
  String get lockUnlockButton => 'Entsperren';

  @override
  String get lockUnlockReason => 'Autopilot Companion App entsperren';

  @override
  String get lockResetLink => 'Entsperren nicht möglich? App zurücksetzen';

  @override
  String get lockResetTitle => 'App zurücksetzen?';

  @override
  String get lockResetBody =>
      'Dadurch werden gespeicherte Anmeldedaten sowie die gespeicherten Mandanten- und App-IDs gelöscht und die App-Sperre wird deaktiviert. Sprache und Anmeldemethode bleiben erhalten.';

  @override
  String get lockResetConfirm => 'Daten löschen und zurücksetzen';

  @override
  String get loginAppTitle => 'Companion-App für Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Finden Sie Windows Autopilot-Geräte per QR-Code oder Barcode und bereiten Sie sie für das Pre-Provisioning (White Glove) vor: Gerätename, Gruppentag und zugewiesener Benutzer.';

  @override
  String get loginRefsTitle => 'Basiert auf';

  @override
  String get loginRefsIntro =>
      'Nachfolger der Xamarin-Beispiel-App von Microsoft, erweitert um Ideen aus der Power Apps-Version.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (Microsoft-Beispiel-App, archiviert)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Unabhängige App von Carecon. Nicht mit Microsoft verbunden und weder von Microsoft unterstützt noch gesponsert. Microsoft, Intune, Windows und Entra sind Marken der Microsoft-Unternehmensgruppe.';

  @override
  String get openInBrowser => 'Im Browser öffnen';

  @override
  String get navApps => 'Apps';

  @override
  String get appsTitle => 'Intune-App-Suche';

  @override
  String get appsIntro =>
      'Geben Sie eine App-ID aus dem Protokoll der Intune Management Extension oder einen Teil des App-Namens ein. So sehen Sie, welche App sich hinter einer ID verbirgt, zum Beispiel wenn die Enrollment Status Page (ESP) fehlschlägt.';

  @override
  String get appsSearchHint => 'App-ID oder App-Name';

  @override
  String get appsSearchAction => 'Apps suchen';

  @override
  String get appsPaste => 'Aus der Zwischenablage einfügen';

  @override
  String appsResultCount(Object count) {
    return 'Ergebnisse: $count';
  }

  @override
  String get appsEmptyTitle => 'Keine App gefunden';

  @override
  String get appsEmptyBody =>
      'Prüfen Sie die ID oder den Namen. Das Konto benötigt die Berechtigung, Intune-Apps zu lesen.';

  @override
  String get appsIdLabel => 'App-ID';

  @override
  String get appsCopyId => 'App-ID kopieren';

  @override
  String get appsIdCopied => 'App-ID kopiert.';

  @override
  String get appsAssigned => 'Zugewiesen';

  @override
  String get appsNotAssigned => 'Nicht zugewiesen';

  @override
  String appsPublisher(Object publisher) {
    return 'Herausgeber: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Erstellt: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Geändert: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Geben Sie eine App-ID (GUID) oder mindestens zwei Zeichen des App-Namens ein.';

  @override
  String get msgIntuneAppNotFound =>
      'Es wurde keine Intune-App mit dieser ID gefunden.';

  @override
  String get msgInvalidAppId =>
      'Ungültige App-ID. Es wurde keine Anfrage gesendet.';

  @override
  String get groupTagsLoading => 'Gruppentags werden aus Intune geladen …';

  @override
  String get groupTagsReload => 'Gruppentags neu laden';

  @override
  String get groupTagHelper =>
      'Es können nur Gruppentags ausgewählt werden, die in Intune bereits verwendet werden. Ein neuer Tag muss von Ihnen bestätigt werden.';

  @override
  String get groupTagAddNew => 'Neuer Gruppentag …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (neu)';
  }

  @override
  String get groupTagNewTitle => 'Neuer Gruppentag';

  @override
  String get groupTagNewLabel => 'Name des neuen Gruppentags';

  @override
  String get groupTagNewContinue => 'Weiter';

  @override
  String get groupTagConfirmTitle => 'Neuen Gruppentag erstellen?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '„$tag“ wird in diesem Mandanten noch von keinem Autopilot-Gerät verwendet. Er wird erstellt, wenn Sie die Änderungen speichern. Prüfen Sie die Schreibweise, da dynamische Gruppen und Autopilot-Zuweisungen vom Tag abhängen.';
  }

  @override
  String get groupTagConfirmAction => 'Tag erstellen';

  @override
  String get navEnroll => 'Registrieren';

  @override
  String get enrollTitle => 'Neue Geräte registrieren';

  @override
  String get enrollIntro =>
      'Registrieren Sie ein brandneues Gerät mit seinem Hardware-Hash in Windows Autopilot, wie mit Get-WindowsAutopilotInfo -Online, und warten Sie, bis alles bereit ist.';

  @override
  String get enrollGuideTitle => 'Schritt für Schritt';

  @override
  String get enrollStep1Title =>
      'Eingabeaufforderung auf dem neuen Gerät öffnen';

  @override
  String get enrollStep1Body =>
      'Drücken Sie während der Windows-Einrichtung (OOBE) Shift+F10, geben Sie dann powershell ein und drücken Sie die Eingabetaste. Öffnen Sie auf einem Gerät, das bereits läuft, Windows PowerShell als Administrator.';

  @override
  String get enrollStep2Title => 'Skript installieren';

  @override
  String get enrollStep2Body =>
      'Führen Sie diesen Befehl aus. Er installiert die Community-Version von Get-WindowsAutopilotInfo, die den Hardware-Hash als QR-Codes anzeigen kann.';

  @override
  String get enrollStep3Title => 'Hardware-Hash erzeugen';

  @override
  String get enrollStep3Body =>
      'Führen Sie das Skript mit -QRCode aus. Es liest den Hardware-Hash und zeigt ihn als Folge von QR-Codes auf dem Bildschirm des neuen Geräts an. Gruppentag, primärer Benutzer, Gerätename und Gruppen sind optionale Parameter; Sie können sie auch in der App auswählen.';

  @override
  String get enrollStep4Title => 'Hardware-Hash scannen';

  @override
  String get enrollStep4Body =>
      'Tippen Sie auf „Hardware-Hash scannen“ und richten Sie die Kamera auf die QR-Codes. Die Reihenfolge spielt keine Rolle. Sie können auch die CSV-Datei von Get-WindowsAutopilotInfo importieren oder ihren Text einfügen.';

  @override
  String get enrollStep5Title =>
      'Gruppentag, primären Benutzer und Gruppen zuweisen';

  @override
  String get enrollStep5Body =>
      'Prüfen Sie, was die QR-Codes mitgebracht haben, und wählen Sie das Gruppentag, den primären Benutzer und die Gruppen des neuen Geräts aus. Fügen Sie das Gerät dann der Warteschlange hinzu. Wiederholen Sie die Schritte 3 bis 5 für jedes weitere Gerät.';

  @override
  String get enrollStep6Title =>
      'Warteschlange starten und warten, bis sie abgearbeitet ist';

  @override
  String get enrollStep6Body =>
      'Starten Sie die Warteschlange. Die App importiert alle Geräte gleichzeitig, wartet, bis sie registriert sind, und übernimmt Ihre Auswahl. Die Warteschlange zeigt den Status jedes Geräts an. Sie können das Warten überspringen oder die Seite verlassen; die Registrierungen laufen weiter, solange die App geöffnet bleibt. Das dauert in der Regel einige Minuten.';

  @override
  String get enrollStep7Title => 'Neu starten und mit Autopilot fortfahren';

  @override
  String get enrollStep7Body =>
      'Wenn die Warteschlange meldet, dass ein Gerät bereit ist, starten Sie dieses Gerät neu und fahren Sie mit der Autopilot-Bereitstellung fort.';

  @override
  String get enrollCopy => 'Kopieren';

  @override
  String get enrollCopied => 'In die Zwischenablage kopiert.';

  @override
  String get enrollScanButton => 'Hardware-Hash scannen';

  @override
  String get enrollDemoSample => 'Beispiel-Hardware-Hash verwenden (Demo)';

  @override
  String get hashScanTitle => 'Hardware-Hash scannen';

  @override
  String get hashScanNotice =>
      'Richten Sie die Kamera auf die QR-Codes auf dem neuen Gerät. Jeder Code ist ein Teil des Hardware-Hashs. Die Reihenfolge spielt keine Rolle, und wiederholte Codes werden ignoriert.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Teil $received von $total';
  }

  @override
  String get hashWaitingFirst => 'Warten auf den ersten Code …';

  @override
  String get hashImportCsv => 'CSV-Datei importieren';

  @override
  String get hashCsvTypeLabel => 'CSV- oder Textdatei';

  @override
  String get hashManualHint =>
      'Oder fügen Sie den CSV-Text von Get-WindowsAutopilotInfo oder den Text eines Codes ein.';

  @override
  String get hashManualLabel => 'Hardware-Hash-Daten';

  @override
  String get enrollNewDeviceTitle => 'Neues Gerät';

  @override
  String get enrollSerialLabel => 'Seriennummer';

  @override
  String enrollHashLength(Object length) {
    return 'Hardware-Hash: $length Zeichen';
  }

  @override
  String get enrollSettingsIntro =>
      'Wählen Sie aus, was das Gerät erhält. Alles ist optional. Werte aus den QR-Codes sind bereits eingetragen.';

  @override
  String enrollPlannedName(Object name) {
    return 'Geplanter Gerätename: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'Das Gruppentag „$tag“ aus den QR-Codes wird in diesem Mandanten noch nicht verwendet.';
  }

  @override
  String get enrollTagFromCodeAction => 'Neues Gruppentag prüfen';

  @override
  String enrollPrefillMissing(Object items) {
    return 'In diesem Mandanten nicht gefunden, bitte erneut auswählen: $items';
  }

  @override
  String get enrollUserTitle => 'Primärer Benutzer';

  @override
  String get enrollUserNone => 'Kein primärer Benutzer';

  @override
  String get enrollGroupsTitle => 'Gruppen';

  @override
  String get enrollGroupsHelp =>
      'Das Gerät wird diesen Sicherheitsgruppen hinzugefügt, sobald es registriert ist. Gruppen mit dynamischer Mitgliedschaft werden nicht angeboten.';

  @override
  String get enrollNoGroups => 'Keine Gruppen ausgewählt';

  @override
  String get enrollAddGroup => 'Gruppe hinzufügen';

  @override
  String get enrollRemoveGroup => 'Gruppe entfernen';

  @override
  String get groupPickerTitle => 'Gruppen im Mandanten suchen';

  @override
  String get groupPickerLabel => 'Gruppenname (Anfang)';

  @override
  String get groupPickerLimit =>
      'Höchstens 25 Ergebnisse. Verfeinern Sie die Suche bei Bedarf.';

  @override
  String get enrollStart => 'Zur Warteschlange hinzufügen';

  @override
  String get enrollConfirmTitle => 'Registrierung starten?';

  @override
  String get enrollConfirmAction => 'Starten';

  @override
  String get enrollStepCheck =>
      'Prüfen, ob das Gerät noch nicht registriert ist';

  @override
  String get enrollStepImport => 'Hardware-Hash importieren';

  @override
  String get enrollStepRegister => 'Auf die Autopilot-Registrierung warten';

  @override
  String get enrollStepGroupTag =>
      'Gruppentag und geplanten Gerätenamen festlegen';

  @override
  String get enrollStepUser => 'Primären Benutzer zuweisen';

  @override
  String get enrollStepGroups => 'Gerät zu Gruppen hinzufügen';

  @override
  String get enrollStepProfile => 'Auf das Bereitstellungsprofil warten';

  @override
  String get enrollStatusWaiting => 'Wartet';

  @override
  String get enrollStatusRunning => 'Läuft';

  @override
  String get enrollStatusDone => 'Fertig';

  @override
  String get enrollStatusFailed => 'Fehlgeschlagen';

  @override
  String get enrollStatusSkipped => 'Übersprungen';

  @override
  String get enrollSkipWait => 'Nicht länger warten';

  @override
  String get enrollIncompleteTitle => 'Registrierung mit Problemen beendet';

  @override
  String get enrollIncompleteBody =>
      'Öffnen Sie die Geräte, die Aufmerksamkeit erfordern, und prüfen Sie die als fehlgeschlagen markierten Schritte. Ein Gerät ist möglicherweise trotzdem registriert; den Rest können Sie auf der Geräteseite abschließen.';

  @override
  String get enrollOpenDevice => 'Geräteseite öffnen';

  @override
  String get enrollWaitAgain => 'Erneut auf das Profil warten';

  @override
  String get msgHashFormatInvalid =>
      'Dies sind keine Hardware-Hash-Daten von Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'Die Seriennummer in den Hardware-Hash-Daten fehlt oder ist ungültig.';

  @override
  String get msgHashDataInvalid =>
      'Der Hardware-Hash ist unvollständig oder keine gültigen Base64-Daten.';

  @override
  String get msgHashPartInvalid =>
      'Dieser QR-Code ist kein gültiger Teil eines Hardware-Hashs.';

  @override
  String get msgHashPartsMismatch =>
      'Die gescannten Teile passen nicht zusammen. Scannen Sie die Serie noch einmal von Anfang an.';

  @override
  String get msgNoGroupsFound => 'Keine Gruppen gefunden.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'Ein Gerät mit der Seriennummer $serial ist in Autopilot bereits registriert.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft hat den Hardware-Hash abgelehnt: $error (Code $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'Das hat zu lange gedauert. Der Import wird möglicherweise im Hintergrund noch abgeschlossen; prüfen Sie die Geräteliste später.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'Das Gerät konnte der Gruppe „$group“ nicht hinzugefügt werden. Dynamische Gruppen können keine Mitglieder direkt aufnehmen.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Das Entra-Geräteobjekt existiert noch nicht, daher konnte keine Gruppe zugewiesen werden. Fügen Sie die Gruppen später hinzu.';

  @override
  String get groupAccessTitle => 'Neue Geräte zu Gruppen hinzufügen';

  @override
  String get groupAccessBody =>
      'Die Browser-Anmeldung fragt zusätzlich die Berechtigungen Group.Read.All und GroupMember.ReadWrite.All an. Sie benötigen die Zustimmung eines Administrators; ohne diese wird die Anmeldung blockiert. Die anderen Anmeldemethoden verwenden die Berechtigungen der App-Registrierung.';

  @override
  String get navRecent => 'Zuletzt';

  @override
  String get enrollQueueTitle => 'Registrierungswarteschlange';

  @override
  String get enrollQueueIntro =>
      'Scannen Sie mehrere Geräte und fügen Sie sie der Warteschlange hinzu, dann starten Sie alle auf einmal. Die Geräte werden parallel registriert, und hier sehen Sie den Status jedes Geräts.';

  @override
  String get enrollQueueEmpty =>
      'Die Warteschlange ist leer. Scannen Sie ein Gerät und fügen Sie es der Warteschlange hinzu.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial wurde der Warteschlange hinzugefügt.';
  }

  @override
  String get enrollQueueOpen => 'Warteschlange öffnen';

  @override
  String get enrollQueueStartAll => 'Alle starten';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Zu startende Geräte: $count.\n\nDie Hardware-Hashes werden in Windows Autopilot dieses Mandanten importiert, und die Geräte werden parallel registriert (höchstens $parallel gleichzeitig). Die App muss geöffnet bleiben, bis die Registrierungen abgeschlossen sind.';
  }

  @override
  String get enrollWaitProfileTitle => 'Auf das Bereitstellungsprofil warten';

  @override
  String get enrollWaitProfileHelp =>
      'Wenn deaktiviert, ist ein Gerät fertig, sobald es registriert ist und Ihre Auswahl übernommen wurde, ohne auf das Bereitstellungsprofil zu warten. Gilt für Registrierungen, die danach starten.';

  @override
  String get enrollSkipWaitAll => 'Nicht länger warten (alle Geräte)';

  @override
  String get enrollQueueRemove => 'Aus Warteschlange entfernen';

  @override
  String get enrollQueueRemoveTitle =>
      'Dieses Gerät aus der Warteschlange entfernen?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial wird aus der Warteschlange entfernt. Eine laufende Registrierung wird gestoppt. Ein Gerät, das bereits importiert wurde, bleibt in Autopilot registriert.';
  }

  @override
  String get enrollQueueRemoveAction => 'Entfernen';

  @override
  String get enrollQueueClear => 'Alle entfernen';

  @override
  String get enrollQueueClearTitle =>
      'Alle Geräte aus der Warteschlange entfernen?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Geräte in der Warteschlange: $count. Laufende Registrierungen werden gestoppt. Geräte, die bereits importiert wurden, bleiben in Autopilot registriert.';
  }

  @override
  String get enrollQueueReadyTitle => 'Alle Geräte sind bereit';

  @override
  String get enrollQueueReadyBody =>
      'Starten Sie die neuen Geräte jetzt neu (in PowerShell: Restart-Computer, im Eingabeaufforderungsfenster: shutdown /r /t 0) und fahren Sie mit der Autopilot-Bereitstellung fort.';

  @override
  String get enrollBackgroundNote =>
      'Sie können diese Seite verlassen. Die Registrierungen laufen weiter, solange die App geöffnet bleibt.';

  @override
  String get enrollStateQueued => 'In der Warteschlange';

  @override
  String get enrollStateRunning => 'In Bearbeitung';

  @override
  String get enrollStateReady => 'Bereit';

  @override
  String get enrollStateRegistered => 'Registriert';

  @override
  String get enrollStateAttention => 'Erfordert Aufmerksamkeit';

  @override
  String get enrollStateFailed => 'Fehlgeschlagen';

  @override
  String get enrollStateStopped => 'Gestoppt';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Schritt $step von $total: $name';
  }

  @override
  String get enrollHintReady =>
      'Starten Sie das Gerät neu (PowerShell: Restart-Computer) und fahren Sie mit Autopilot fort.';

  @override
  String get enrollHintRegistered =>
      'Registriert und konfiguriert. Auf das Bereitstellungsprofil wurde nicht gewartet.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'Das Gerät $serial befindet sich bereits in der Warteschlange.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'Geben Sie eine ganze Zahl von Stunden zwischen 1 und 720 ein.';

  @override
  String get recentTitle => 'Kürzlich registrierte Geräte';

  @override
  String get recentIntro =>
      'Geräte, die im gewählten Zeitraum in Intune registriert wurden, die neuesten zuerst.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes Min.';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours Std.';
  }

  @override
  String get recentCustom => 'Benutzerdefiniert';

  @override
  String get recentCustomLabel => 'Stunden (1–720)';

  @override
  String get recentCustomApply => 'Anzeigen';

  @override
  String get recentRefresh => 'Aktualisieren';

  @override
  String recentSummary(Object period, Object count) {
    return 'Registriert in den letzten $period: $count';
  }

  @override
  String get recentEmpty => 'In diesem Zeitraum wurde kein Gerät registriert.';

  @override
  String recentTruncated(Object count) {
    return 'Es wurden nur $count Geräte gelesen. Wählen Sie einen kürzeren Zeitraum, um alle Geräte zu sehen.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return 'vor $minutes Min.';
  }

  @override
  String recentAgoHours(Object hours) {
    return 'vor $hours Std.';
  }

  @override
  String get recentComplianceOk => 'Konform';

  @override
  String get recentComplianceNot => 'Nicht konform';

  @override
  String get recentComplianceUnknown => 'Konformität unbekannt';

  @override
  String get recentDetailsTitle => 'Gerätedetails';

  @override
  String get recentHardwareLabel => 'Hardware';

  @override
  String get recentSystemLabel => 'Betriebssystem';

  @override
  String get recentEnrolledLabel => 'Registriert';

  @override
  String get recentNoAutopilot =>
      'Dieses Gerät ist nicht in Windows Autopilot registriert und hat daher weder einen Gruppentag noch einen zugewiesenen Benutzer aus Autopilot.';

  @override
  String get recentGroupsFailed =>
      'Die Gruppen konnten nicht gelesen werden. Wahrscheinlich fehlt die Berechtigung Group.Read.All (siehe Einstellungen → Neue Geräte zu Gruppen hinzufügen).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'Die Codes wechseln von selbst, standardmäßig jede Sekunde. Ein Durchlauf von $total Codes dauert bei dieser Geschwindigkeit etwa $seconds Sekunden. Halten Sie die Kamera auf den Bildschirm gerichtet, bis alle Teile erfasst sind.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Es fehlen noch: $parts';
  }

  @override
  String get hashStartOver => 'Neu starten';

  @override
  String get hashAutoScan =>
      'Automatisches Scannen: Halten Sie die Kamera ruhig vor den Bildschirm. Etwa jede Sekunde wird ein Bild geprüft.';

  @override
  String get ownAppRegistration => 'Eigene App-Registrierung (optional)';

  @override
  String get ownAppRegistrationHint =>
      'Nur nötig, wenn Ihre Organisation den Microsoft-Client blockiert. Lassen Sie das Feld leer, um den integrierten Client zu verwenden.';
}
