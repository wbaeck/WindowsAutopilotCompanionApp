// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get cancel => 'Annuleren';

  @override
  String get tryAgain => 'Opnieuw proberen';

  @override
  String get languageTooltip => 'Taal';

  @override
  String get languageSystem => 'Systeemstandaard';

  @override
  String get demoWorkspaceName => 'Demowerkruimte';

  @override
  String get noticeDismiss => 'Sluiten';

  @override
  String get brandLogoLabel => 'Logo van Autopilot Companion';

  @override
  String get privacyButton => 'Privacy';

  @override
  String get privacyTitle => 'Privacy en app-gegevens';

  @override
  String get privacyBody =>
      'De camera wordt alleen in de scanner gebruikt. Afbeeldingen worden op het apparaat verwerkt en nooit naar Carecon of Microsoft geüpload. Camera-opnamen van Windows worden na het decoderen uit de tijdelijke app-map verwijderd.\n\nApparaat-id’s, apparaatnamen en gebruikerstoewijzingen worden voor de gevraagde beheertaak rechtstreeks uitgewisseld met Microsoft Graph in de geselecteerde tenant. Er zijn geen advertenties en geen analysetelemetrie.\n\nDe tenant-id en de openbare client-id worden lokaal opgeslagen. Toegangstokens en apparaatgegevens blijven alleen in het geheugen. \"App-sessie beëindigen\" verwijdert ze, maar meldt u niet af bij Windows of bij uw Microsoft-account in de browser.\n\nAlleen als u \"Referenties opslaan\" inschakelt in de instellingen, worden uw gebruikersnaam, wachtwoord of clientgeheim versleuteld opgeslagen in de sleutelhanger of keystore van dit apparaat. U kunt ze op elk moment in de instellingen verwijderen.\n\nAls u de app-vergrendeling inschakelt in de instellingen, wordt de app pas geopend nadat uw besturingssysteem u heeft geverifieerd met vingerafdruk, gezicht of de pincode van het apparaat. De app ontvangt of bewaart nooit biometrische gegevens.\n\nDe app maakt geen gebruikersaccounts aan. Werkaccounts worden beheerd en verwijderd door uw organisatie. Microsoft kan aanmeldings- en beheergebeurtenissen registreren volgens het beleid van uw tenant.';

  @override
  String get privacyLicenses => 'Opensourcelicenties';

  @override
  String get privacyClose => 'Begrepen';

  @override
  String get loginHeroChip => 'PRE-PROVISIONING, OPNIEUW BEDACHT';

  @override
  String get loginHeroTitle => 'Scannen.\nConfigureren.\nImplementeren.';

  @override
  String get loginHeroSubtitle =>
      'Van de white glove QR-code tot de juiste apparaatconfiguratie. Eén duidelijke workflow voor uw IT-team.';

  @override
  String get chipQrBarcode => 'QR en barcode';

  @override
  String get loginTitle => 'Uw tenant.\nUw werkruimte.';

  @override
  String get loginIntro =>
      'Meld u aan met uw werkaccount van Microsoft. Veilig in de systeembrowser, met ondersteuning voor MFA.';

  @override
  String get tenantIdLabel => 'Map-id (tenant-id)';

  @override
  String get clientIdLabel => 'Toepassings-id (client-id)';

  @override
  String get clientSecretNote =>
      'Vereist een openbare app-registratie. Voer nooit een clientgeheim in. De app ontvangt alleen gedelegeerde machtigingen.';

  @override
  String get signingIn => 'Aanmelden …';

  @override
  String get signInButton => 'Aanmelden met Microsoft';

  @override
  String get exploreDemo => 'Offlinedemo verkennen';

  @override
  String get clearConfig => 'Configuratie wissen';

  @override
  String get accountFallback => 'Microsoft-account';

  @override
  String get navWorkspace => 'Werkruimte';

  @override
  String get navConnection => 'Verbinding';

  @override
  String get endSessionTooltip =>
      'App-sessie beëindigen (meldt niet af bij Windows)';

  @override
  String get demoBanner =>
      'DEMO • Alleen fictieve gegevens. Geen verbinding met Microsoft. Wijzigingen blijven in het geheugen totdat u deze demowerkruimte verlaat.';

  @override
  String get metricDevicesLoaded => 'Geladen apparaten';

  @override
  String get metricLoadedMore => 'Geladen • meer beschikbaar';

  @override
  String get metricOnDevice => 'Op apparaat verwerkt';

  @override
  String get metricOffline => 'Offline';

  @override
  String get metricDelegated => 'Gedelegeerde toegang';

  @override
  String get devicesTitle => 'Autopilot-apparaten';

  @override
  String get reloadDevices => 'Apparaten opnieuw laden';

  @override
  String get searchSerialHint => 'Zoeken op serienummer';

  @override
  String get emptyDevicesTitle => 'Geen apparaten gevonden';

  @override
  String get emptyDevicesError => 'Apparaten konden niet worden geladen';

  @override
  String get emptyDevicesBody =>
      'Zoek op serienummer of scan de QR-code voor pre-provisioning (White Glove).';

  @override
  String get noGroupTag => 'Geen groepstag';

  @override
  String get loadMoreDevices => 'Meer apparaten laden';

  @override
  String get heroKicker => 'KLAAR VOOR DE VOLGENDE KLANT';

  @override
  String get heroHeadline => 'Eén scan.\nAlles op de juiste plek.';

  @override
  String get heroBody =>
      'Identificeer het apparaat, controleer de toewijzing, pas de configuratie aan.\nUw pre-provisioning-workflow zonder omwegen.';

  @override
  String get scanDeviceCode => 'Apparaatcode scannen';

  @override
  String get connectionTitle => 'Verbinding en transparantie';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Tenant: $tenant\nAccount: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot is de bron van de geplande apparaatnaam, groepstag en Autopilot-gebruiker. Entra ID en Intune worden afzonderlijk uitgelezen. Wijzigingen die hier worden gemaakt, hernoemen reeds beheerde Windows-apparaten niet en wijzigen de primaire gebruiker in Intune niet.\n\nTijdens de pre-provisioning-fase kunnen records in Entra en Intune nog ontbreken. De app start nooit een implementatie, reseal of herstart.';

  @override
  String get showPrivacyNotice => 'Privacyverklaring weergeven';

  @override
  String get findDeviceTitle => 'Apparaat zoeken via code';

  @override
  String get findDeviceIntro =>
      'De code voert geen wijzigingen uit. Zoek in de momenteel aangemelde tenant:';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot-id: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Serienummer: $serial';
  }

  @override
  String get notIncluded => 'Niet opgenomen';

  @override
  String findTenant(Object tenant) {
    return 'Tenant: $tenant';
  }

  @override
  String get findDeviceAction => 'Apparaat zoeken';

  @override
  String get configureDevice => 'Apparaat configureren';

  @override
  String get reloadState => 'Status opnieuw laden';

  @override
  String get demoDeviceBanner =>
      'DEMO • Er worden geen echte apparaten gewijzigd.';

  @override
  String get newClient => 'Nieuwe klant';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'Concept verwerpen?';

  @override
  String get reloadDiscardBody =>
      'Bij opnieuw laden gaat uw niet-opgeslagen invoer verloren.';

  @override
  String get leaveDiscardBody =>
      'Niet-opgeslagen invoer gaat verloren bij het verlaten.';

  @override
  String get confirmDemo => 'Toepassen in demo';

  @override
  String get confirmChange => 'Wijziging bevestigen';

  @override
  String get reloadedDemo =>
      'Gegevens opnieuw gelezen uit de demo. Wijzigingen in de cloud zijn mogelijk pas met vertraging zichtbaar. Controleer de doelwaarden.';

  @override
  String get reloadedCloud =>
      'Gegevens opnieuw gelezen uit Microsoft. Wijzigingen in de cloud zijn mogelijk pas met vertraging zichtbaar. Controleer de doelwaarden.';

  @override
  String get saveConfirmTitle => 'Autopilot-configuratie wijzigen?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Apparaat: $serial\nAutopilot-id: $id\n\nGeplande naam: $oldName → $newName\nGroepstag: $oldTag → $newTag\n\nDit wijzigt de Autopilot-configuratie, niet de huidige naam van een reeds beheerd Windows-apparaat. Profiel- en groepstoewijzingen kunnen veranderen door een nieuwe groepstag.';
  }

  @override
  String get saveDoneDemo =>
      'Demowijziging toegepast. Laad opnieuw om de huidige status te zien.';

  @override
  String get saveDoneCloud =>
      'Microsoft heeft het wijzigingsverzoek geaccepteerd (HTTP 204). Dit bevestigt nog niet dat implementatie en profielen de wijziging hebben verwerkt. Laad na een korte wachttijd opnieuw.';

  @override
  String get assignRemoveTitle => 'Autopilot-toewijzing verwijderen?';

  @override
  String get assignTitle => 'Autopilot-gebruiker toewijzen?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Apparaat: $serial\n\nHuidig: $current\nNieuw: $next\n\nDeze actie wijzigt alleen de Autopilot-gebruiker, niet de primaire gebruiker in Intune en niet de eigenaar van het Entra-apparaat.';
  }

  @override
  String get notAssignedShort => 'Niet toegewezen';

  @override
  String get noAssignmentShort => 'Geen toewijzing';

  @override
  String get assignDoneDemo =>
      'Toewijzingsverzoek opgeslagen in de demo. Laad opnieuw en controleer de status.';

  @override
  String get assignDoneCloud =>
      'Toewijzingsverzoek geaccepteerd door Microsoft. Laad opnieuw en controleer de status.';

  @override
  String get scanNameTitle => 'Apparaatnaam scannen';

  @override
  String get useScannedNameTitle => 'Gescande naam gebruiken?';

  @override
  String useScannedNameBody(Object name) {
    return 'Nieuw concept: $name\n\nNog geen wijziging in de cloud.';
  }

  @override
  String get autopilotConfigTitle => 'Autopilot-configuratie';

  @override
  String get autopilotConfigIntro =>
      'Doelwaarden voor de implementatie. Serienummer en hardware-id blijven ongewijzigd.';

  @override
  String get plannedNameLabel => 'Geplande Windows-apparaatnaam';

  @override
  String get plannedNameHelper =>
      'Leeg = naamgeving via het implementatieprofiel';

  @override
  String get scanNameTooltip => 'Apparaatnaam lezen uit QR-code / barcode';

  @override
  String get groupTagLabel => 'Groepstag';

  @override
  String get reviewSave => 'Wijzigingen controleren en opslaan';

  @override
  String get reloadCloudState => 'Cloudstatus opnieuw laden';

  @override
  String get autopilotUserTitle => 'Autopilot-gebruiker';

  @override
  String get noDisplayName => 'Geen weergavenaam toegewezen';

  @override
  String get noUserAssigned => 'Geen gebruiker toegewezen';

  @override
  String get selectUser => 'Gebruiker selecteren';

  @override
  String get removeAssignment => 'Toewijzing verwijderen';

  @override
  String get identityTitle => 'Identiteit en huidige beheerstatus';

  @override
  String get labelAutopilotId => 'Autopilot-id';

  @override
  String get labelSerialReadOnly => 'Serienummer (alleen-lezen)';

  @override
  String get labelEnrollmentState => 'Inschrijvingsstatus';

  @override
  String contextNotLoaded(Object error) {
    return 'Intune-/Entra-gegevens niet volledig geladen: $error';
  }

  @override
  String get noIntuneRecord =>
      'Nog geen Intune-record, of het gekoppelde record is verwijderd. Dit kan normaal zijn tijdens pre-provisioning.';

  @override
  String get labelCurrentName => 'Huidige naam';

  @override
  String get labelOs => 'Besturingssysteem';

  @override
  String get labelCompliance => 'Naleving';

  @override
  String get labelLastSync => 'Laatste synchronisatie';

  @override
  String get labelIntuneUser => 'Intune-gebruiker';

  @override
  String get noEntraIdentity => 'Nog geen Entra-apparaatidentiteit gevonden.';

  @override
  String get labelDisplayName => 'Weergavenaam';

  @override
  String get labelDeviceId => 'Apparaat-id';

  @override
  String get labelJoinType => 'Type koppeling';

  @override
  String get labelEnabled => 'Ingeschakeld';

  @override
  String get pickerTitle => 'Gebruikers zoeken in tenant';

  @override
  String get pickerLabel => 'Naam of UPN (begin)';

  @override
  String get pickerLimit =>
      'Maximaal 25 resultaten. Verfijn de zoekopdracht indien nodig.';

  @override
  String get pickerSearch => 'Zoeken';

  @override
  String get scanCodeTitle => 'Code scannen';

  @override
  String get scanNotice =>
      'De camera start pas nadat u toestemming geeft. QR-codes en barcodes worden op dit apparaat gedecodeerd. Er worden geen foto’s geüpload en er worden geen wijzigingen automatisch toegepast.';

  @override
  String get startCamera => 'Camera starten';

  @override
  String get captureDecode => 'Vastleggen en decoderen';

  @override
  String get stopCamera => 'Camera stoppen';

  @override
  String get importImage => 'Afbeelding importeren';

  @override
  String get manualTitle => 'Hardwarescanner of handmatige invoer';

  @override
  String get manualHint =>
      'USB- en Bluetooth-scanners typen in dit veld en sluiten meestal af met Enter.';

  @override
  String get codeContentLabel => 'Code-inhoud';

  @override
  String get codeContentHint => 'Serienummer, apparaatnaam of QR-tekst';

  @override
  String get useText => 'Tekst gebruiken';

  @override
  String get cameraPreview => 'Cameravoorbeeld';

  @override
  String get cameraOff => 'Camera is uit';

  @override
  String get imageTypeLabel => 'Codeafbeelding';

  @override
  String get statusUnauthorized => 'Sessie verlopen. Meld u opnieuw aan.';

  @override
  String get statusForbidden =>
      'Machtiging ontbreekt. Controleer beheerderstoestemming, Intune-rol en licentie.';

  @override
  String get statusNotFound =>
      'Apparaat niet gevonden. Controleer de code en de actieve tenant.';

  @override
  String get statusConflict =>
      'Conflict met een andere wijziging. Laad het apparaat opnieuw.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft beperkt de aanvragen. Probeer het over $seconds seconden opnieuw.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft beperkt de aanvragen. Probeer het over enkele seconden opnieuw.';

  @override
  String get statusRejected =>
      'Microsoft Graph heeft de aanvraag geweigerd. Laad opnieuw voordat u wijzigingen opnieuw probeert.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' Aanvraag-id: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Voer een geldige GUID in.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 tekens: letters, cijfers, koppelteken; niet alleen cijfers.';

  @override
  String get msgGroupTagTooLong => 'Groepstag: maximaal 128 tekens.';

  @override
  String get msgNoControlCharacters => 'Geen besturingstekens toegestaan.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Besturingstekens zijn niet toegestaan.';

  @override
  String get msgScanEmpty => 'Voer een code in of scan een code.';

  @override
  String get msgScanTooLarge => 'De code is te groot (max. 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Voer minimaal twee tekens in.';

  @override
  String get msgSearchTooShort => 'Voer minimaal twee tekens in om te zoeken.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'De code is leeg of te groot (max. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'QR-codes met meerdere blokken worden niet ondersteund. Scan in plaats daarvan het serienummer.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Ongeldig veld in apparaatcode: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId in de QR-code is geen geldige GUID.';

  @override
  String get msgTenantIdInvalid =>
      'TenantId in de QR-code is geen geldige GUID.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Geen ZtdId, SerialNumber of DeviceName gevonden in de QR-code.';

  @override
  String get msgTextCodeInvalid =>
      'De tekstcode is te lang of bevat besturingstekens.';

  @override
  String get msgUrlRejected =>
      'Webadressen zijn geen apparaatcodes en worden nooit geopend.';

  @override
  String get msgJsonInvalid => 'De QR-code bevat geen geldige JSON.';

  @override
  String get msgJsonObjectRequired =>
      'Een apparaatcode moet een JSON-object bevatten.';

  @override
  String get msgTenantMismatch =>
      'Deze QR-code hoort bij een andere tenant. Er is geen aanvraag verzonden.';

  @override
  String get msgNameOnlyCode =>
      'De code bevat alleen een apparaatnaam. Scan een serienummer of een pre-provisioning-code.';

  @override
  String get msgNoNameInCode =>
      'Geen apparaatnaam in deze code. Scan een naamlabel.';

  @override
  String get msgGuidsRequired =>
      'Tenant-id en client-id moeten geldige GUID’s zijn.';

  @override
  String get msgInvalidCallback => 'Ongeldig callback-adres voor aanmelding.';

  @override
  String get msgBrowserNotOpened =>
      'De systeembrowser kon niet worden geopend.';

  @override
  String get msgSignInExpired => 'De aanmelding is verlopen.';

  @override
  String get msgSignInUnmatched =>
      'Het aanmeldingsantwoord kon niet worden gekoppeld.';

  @override
  String msgSignInRejected(Object error) {
    return 'Aanmelding bij Microsoft geweigerd: $error. Controleer tenant, machtigingen en Voorwaardelijke toegang.';
  }

  @override
  String get msgNoAuthCode =>
      'Microsoft heeft geen autorisatiecode geretourneerd.';

  @override
  String get msgSignInDiscarded => 'Deze aanmelding is verworpen.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Aanmelding geannuleerd of browserfout ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'Geen netwerkverbinding voor de aanmelding.';

  @override
  String get msgSignInUnreachable =>
      'Aanmelding bij Microsoft is niet bereikbaar.';

  @override
  String get msgSignInTimeout => 'Time-out bij aanmelden bij Microsoft.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Tokenaanvraag mislukt (HTTP $status). Meld u opnieuw aan en controleer de beheerderstoestemming.';
  }

  @override
  String get msgTokenInvalid => 'Ongeldig tokenantwoord van Microsoft.';

  @override
  String get msgTokenIncomplete => 'Onvolledig tokenantwoord van Microsoft.';

  @override
  String get msgSessionExpired => 'De sessie is verlopen. Meld u opnieuw aan.';

  @override
  String get msgSessionEnded => 'De app-sessie is al beëindigd.';

  @override
  String get msgRenewNoNetwork =>
      'Geen verbinding om de aanmelding te vernieuwen.';

  @override
  String get msgRenewUnreachable =>
      'Aanmeldingsservice niet bereikbaar. Probeer het opnieuw.';

  @override
  String get msgRenewTimeout => 'Time-out bij het vernieuwen van de sessie.';

  @override
  String get msgSignInResponseInvalid =>
      'Het aanmeldingsantwoord was ongeldig. Probeer het opnieuw.';

  @override
  String get msgConfigLoadFailed =>
      'Opgeslagen configuratie kon niet worden geladen. Voer de id’s opnieuw in.';

  @override
  String get msgConfigSaveFailed =>
      'De configuratie kon niet worden opgeslagen.';

  @override
  String get msgConfigDeleteFailed =>
      'Opgeslagen configuratie kon niet worden verwijderd.';

  @override
  String get msgUntrustedEndpoint =>
      'Niet-vertrouwd vervolgadres van Graph geblokkeerd.';

  @override
  String get msgInvalidDeviceId =>
      'Ongeldige apparaat-id. Er is geen aanvraag verzonden.';

  @override
  String get msgGraphNoNetwork =>
      'Geen netwerkverbinding. Wijzigingen zijn niet bevestigd; laad opnieuw voordat u het opnieuw probeert.';

  @override
  String get msgGraphUnreachable =>
      'Graph is niet bereikbaar. Laad opnieuw voordat u nogmaals opslaat.';

  @override
  String get msgGraphTimeout =>
      'Time-out. De server heeft de wijzigingen mogelijk al toegepast. Laad opnieuw.';

  @override
  String get msgGraphUnreadable =>
      'Het antwoord van Graph kon niet worden gelezen.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Onverwacht gegevensformaat van Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Demoapparaat niet gevonden.';

  @override
  String get msgConfigChanged =>
      'De configuratie is intussen gewijzigd. Laad opnieuw en controleer uw concept nogmaals.';

  @override
  String get msgAssignmentChanged =>
      'De gebruikerstoewijzing is intussen gewijzigd. Laad opnieuw.';

  @override
  String get msgNoUsersFound => 'Geen gebruikers gevonden.';

  @override
  String get msgImageFormat => 'Gebruik een PNG- of JPEG-afbeelding.';

  @override
  String get msgImageTooLarge =>
      'Ongeldige of te grote afbeelding (max. 25 megapixels).';

  @override
  String get msgImageCorrupt =>
      'Het afbeeldingsbestand is beschadigd of wordt niet ondersteund.';

  @override
  String get msgImageUnreadable => 'De afbeelding kon niet worden gelezen.';

  @override
  String get msgNoCodeFound =>
      'Geen leesbare QR-code of barcode gevonden. Ga dichterbij staan, vermijd reflecties en probeer het opnieuw.';

  @override
  String get msgCameraNotFound =>
      'Geen camera gevonden. Gebruik in plaats daarvan het importeren van een afbeelding.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Camera niet beschikbaar ($code).';
  }

  @override
  String get msgImageFileTooLarge =>
      'De afbeelding is te groot. Maximaal 20 MB.';

  @override
  String get msgImageFileUnopenable =>
      'Het afbeeldingsbestand kon niet worden geopend.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Afbeeldingen selecteren is niet beschikbaar ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Vastleggen mislukt ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'De tijdelijke opname kon niet worden verwerkt.';

  @override
  String get msgCaptureDeleteFailed =>
      'Tijdelijke opname kon niet worden verwijderd. Controleer de app-cache.';

  @override
  String get msgFieldRequired => 'Dit veld is verplicht.';

  @override
  String get msgInvalidCredentials =>
      'Ongeldige gebruikersnaam of ongeldig wachtwoord.';

  @override
  String get msgMfaRequired =>
      'Dit account vereist meervoudige verificatie. Gebruik in plaats daarvan \"Gebruikersaanmelding (browser)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Een beleid voor Voorwaardelijke toegang heeft de aanmelding geblokkeerd. Gebruik \"Gebruikersaanmelding (browser)\" of neem contact op met uw beheerder.';

  @override
  String get msgConsentRequired =>
      'Toestemming voor de app-machtigingen ontbreekt. Vraag uw beheerder om beheerderstoestemming te verlenen.';

  @override
  String get msgClientSecretInvalid =>
      'Het clientgeheim is ongeldig. Voer de waarde van het geheim in, niet de geheim-id.';

  @override
  String get msgClientSecretExpired =>
      'Het clientgeheim is verlopen. Maak een nieuw geheim aan in de app-registratie.';

  @override
  String get msgAppNotFound =>
      'De aanmeldings-app is niet beschikbaar in deze tenant. Vraag uw beheerder om deze toe te staan, of gebruik de aanmelding via de browser met uw eigen app-registratie.';

  @override
  String get msgTenantNotFound =>
      'De tenant is niet gevonden. Controleer de tenant-id of het domein van de gebruikersnaam.';

  @override
  String get msgUsernameInvalid =>
      'Voer de gebruikersnaam in als naam@bedrijf.com, zodat de tenant kan worden gevonden.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Schakel \"Openbare clientstromen toestaan\" in bij de app-registratie om gebruikersnaam en wachtwoord te gebruiken.';

  @override
  String get msgCredentialStoreFailed =>
      'Referenties konden niet veilig worden opgeslagen of gelezen op dit apparaat.';

  @override
  String get settingsTitle => 'Instellingen';

  @override
  String get settingsTooltip => 'Instellingen';

  @override
  String get authSectionTitle => 'Verificatiemethode';

  @override
  String get authInteractiveTitle => 'Gebruikersaanmelding (browser)';

  @override
  String get authInteractiveBody =>
      'Meld u aan met uw werkaccount van Microsoft in de systeembrowser. Ondersteunt MFA en Voorwaardelijke toegang. Aanbevolen.';

  @override
  String get authPasswordTitle => 'Gebruikersnaam en wachtwoord';

  @override
  String get authPasswordBody =>
      'Meld u rechtstreeks in de app aan met gebruikersnaam en wachtwoord. Een tenant-id of app-id is niet nodig: de tenant wordt bepaald op basis van uw gebruikersnaam.';

  @override
  String get authPasswordWarning =>
      'Microsoft raadt deze methode af. Als het account MFA vereist, gaat de app automatisch verder met aanmelden via een code. Beleid voor Voorwaardelijke toegang of uw organisatie kan dit nog steeds blokkeren, en de app Microsoft Intune PowerShell moet zijn toegestaan. Gebruik waar mogelijk de aanmelding via de browser.';

  @override
  String get authDeviceCodeTitle => 'Gebruikersaanmelding met code (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Meld u op elk apparaat aan met uw werkaccount van Microsoft, inclusief meervoudige verificatie (MFA). Een tenant-id of app-id is niet nodig: de tenant wordt bepaald op basis van uw gebruikersnaam.';

  @override
  String get authDeviceCodeShort => 'Aanmelden met code (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Voer uw gebruikersnaam in. U krijgt een korte code en meldt zich aan op de pagina van Microsoft, inclusief meervoudige verificatie. Uw wachtwoord wordt nooit in deze app ingevoerd.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Gebruikt de openbare client Microsoft Intune PowerShell. MFA wordt ondersteund. Sommige organisaties blokkeren deze aanmeldmethode met Voorwaardelijke toegang.';

  @override
  String get signInDeviceCode => 'Aanmelden met code';

  @override
  String get deviceCodeDialogTitle => 'Aanmelden met een code';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Open $url op een willekeurig apparaat en voer deze code in. Meld u daarna aan en bevestig indien nodig de meervoudige verificatie.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Dit account vereist meervoudige verificatie, daarom gaat de aanmelding verder met een code.';

  @override
  String get deviceCodeOpen => 'Aanmeldpagina openen';

  @override
  String get deviceCodeCopy => 'Code kopiëren';

  @override
  String get deviceCodeCopied => 'Code gekopieerd.';

  @override
  String get deviceCodeWaiting => 'Wachten tot u de aanmelding hebt voltooid …';

  @override
  String get deviceCodeCodeLabel => 'Aanmeldcode';

  @override
  String get msgDeviceCodeExpired =>
      'De code is verlopen voordat de aanmelding was voltooid. Probeer het opnieuw.';

  @override
  String get msgDeviceCodeDeclined => 'De aanmelding is geweigerd.';

  @override
  String get authEnterpriseTitle => 'Enterprise-app (clientgeheim)';

  @override
  String get authEnterpriseBody =>
      'Maak als de app zelf verbinding met een app-registratie en een clientgeheim. Gebruikt toepassingsmachtigingen zonder aangemelde gebruiker.';

  @override
  String get authEnterpriseWarning =>
      'Het clientgeheim verleent app-brede toegang. Gebruik een eigen app-registratie met minimale rechten, roteer het geheim regelmatig en verleen beheerderstoestemming voor de toepassingsmachtigingen.';

  @override
  String get credentialsSectionTitle => 'Referenties';

  @override
  String get saveCredentialsTitle => 'Referenties opslaan op dit apparaat';

  @override
  String get saveCredentialsBody =>
      'Slaat gebruikersnaam, wachtwoord of clientgeheim versleuteld op in de sleutelhanger of keystore van het systeem, zodat u ze niet opnieuw hoeft in te typen. Standaard uitgeschakeld.';

  @override
  String get savedCredentialsPresent =>
      'Referenties zijn opgeslagen op dit apparaat.';

  @override
  String get savedCredentialsNone => 'Er zijn geen referenties opgeslagen.';

  @override
  String get deleteCredentials => 'Opgeslagen referenties verwijderen';

  @override
  String get credentialsDeleted => 'Opgeslagen referenties zijn verwijderd.';

  @override
  String get languageSectionTitle => 'Taal';

  @override
  String authMethodLabel(Object method) {
    return 'Verificatie: $method';
  }

  @override
  String get changeAuth => 'Wijzigen';

  @override
  String get authInteractiveShort => 'Gebruikersaanmelding';

  @override
  String get authPasswordShort => 'Gebruikersnaam en wachtwoord';

  @override
  String get authEnterpriseShort => 'Enterprise-app';

  @override
  String get usernameLabel => 'Gebruikersnaam (UPN)';

  @override
  String get passwordLabel => 'Wachtwoord';

  @override
  String get clientSecretLabel => 'Waarde van clientgeheim';

  @override
  String get showSecret => 'Tonen';

  @override
  String get hideSecret => 'Verbergen';

  @override
  String get loginIntroPassword =>
      'Meld u aan met uw werkaccount van Microsoft. De tenant wordt bepaald op basis van uw gebruikersnaam. Het wachtwoord wordt rechtstreeks naar Microsoft verzonden en alleen opgeslagen als u opslaan inschakelt in de instellingen.';

  @override
  String get loginIntroEnterprise =>
      'Maak verbinding met uw enterprise-app-registratie. Het clientgeheim wordt rechtstreeks naar Microsoft verzonden en alleen opgeslagen als u opslaan inschakelt in de instellingen.';

  @override
  String get clientSecretNotePassword =>
      'Gebruikt de openbare client Microsoft Intune PowerShell, zoals de oorspronkelijke Windows Autopilot Companion. Geen MFA. De app ontvangt alleen gedelegeerde machtigingen.';

  @override
  String get clientSecretNoteEnterprise =>
      'Vereist een app-registratie met toepassingsmachtigingen en beheerderstoestemming. De app handelt zonder aangemelde gebruiker.';

  @override
  String get signInEnterprise => 'Verbinden met enterprise-app';

  @override
  String enterpriseUser(Object clientId) {
    return 'Enterprise-app $clientId';
  }

  @override
  String get rememberNote =>
      'Referenties worden na een geslaagde aanmelding veilig opgeslagen (zie Instellingen).';

  @override
  String get msgBiometricUnsupported =>
      'Dit apparaat heeft geen vingerafdruk, gezichtsherkenning of schermvergrendeling die de app kan gebruiken.';

  @override
  String get msgBiometricNotEnrolled =>
      'Op dit apparaat is geen vingerafdruk, gezichtsherkenning of schermvergrendeling ingesteld. Stel dit eerst in via de apparaatinstellingen.';

  @override
  String get msgBiometricFailed =>
      'De identiteit kon niet worden geverifieerd. Probeer het opnieuw.';

  @override
  String get msgBiometricLockedOut =>
      'Te veel mislukte pogingen. Wacht even of ontgrendel het apparaat met de pincode en probeer het daarna opnieuw.';

  @override
  String get appProtectionSectionTitle => 'App-beveiliging';

  @override
  String get appLockTitle => 'Ontgrendelen met biometrie';

  @override
  String get appLockBody =>
      'Voor het openen van de app is een vingerafdruk, gezichtsherkenning of de pincode van het apparaat vereist. Opgeslagen referenties blijven vergrendeld totdat u de app ontgrendelt.';

  @override
  String get appLockEnableReason =>
      'Bevestig uw identiteit om de app-vergrendeling in te schakelen';

  @override
  String get appLockDisableReason =>
      'Bevestig uw identiteit om de app-vergrendeling uit te schakelen';

  @override
  String get appLockEnabledNote => 'De app-vergrendeling is ingeschakeld.';

  @override
  String get appLockDisabledNote => 'De app-vergrendeling is uitgeschakeld.';

  @override
  String get appLockTimeoutTitle => 'App vergrendelen';

  @override
  String get lockTimeoutImmediately => 'Direct bij het verlaten van de app';

  @override
  String get lockTimeoutOneMinute => 'Na 1 minuut';

  @override
  String get lockTimeoutFiveMinutes => 'Na 5 minuten';

  @override
  String get lockTimeoutFifteenMinutes => 'Na 15 minuten';

  @override
  String get saveCredentialsLockHint =>
      'Tip: schakel de app-vergrendeling in onder \"App-beveiliging\", zodat opgeslagen referenties pas na het ontgrendelen van de app kunnen worden gebruikt.';

  @override
  String get lockTitle => 'De app is vergrendeld';

  @override
  String get lockBody =>
      'Verifieer uw identiteit om de app en uw opgeslagen referenties te openen.';

  @override
  String get lockUnlockButton => 'Ontgrendelen';

  @override
  String get lockUnlockReason => 'Autopilot Companion App ontgrendelen';

  @override
  String get lockResetLink => 'Kunt u niet ontgrendelen? App resetten';

  @override
  String get lockResetTitle => 'App resetten?';

  @override
  String get lockResetBody =>
      'Hiermee worden opgeslagen referenties en de opgeslagen tenant- en app-id’s verwijderd en wordt de app-vergrendeling uitgeschakeld. Taal en aanmeldmethode blijven behouden.';

  @override
  String get lockResetConfirm => 'Gegevens verwijderen en resetten';

  @override
  String get loginAppTitle => 'Companion-app voor Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Zoek Windows Autopilot-apparaten met een QR-code of barcode en bereid ze voor op pre-provisioning (white glove): apparaatnaam, groepstag en toegewezen gebruiker.';

  @override
  String get loginRefsTitle => 'Gebaseerd op';

  @override
  String get loginRefsIntro =>
      'Opvolger van de Xamarin-voorbeeld-app van Microsoft, uitgebreid met ideeën uit de Power Apps-versie.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (voorbeeld-app van Microsoft, gearchiveerd)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Onafhankelijke app van Carecon. Niet verbonden met, goedgekeurd of gesponsord door Microsoft. Microsoft, Intune, Windows en Entra zijn handelsmerken van de Microsoft-groep van bedrijven.';

  @override
  String get openInBrowser => 'Openen in de browser';

  @override
  String get navApps => 'Apps';

  @override
  String get appsTitle => 'Intune-app opzoeken';

  @override
  String get appsIntro =>
      'Voer een app-id uit het logboek van de Intune Management Extension of een deel van de app-naam in. Zo ziet u welke app achter een id zit, bijvoorbeeld wanneer de Enrollment Status Page (ESP) mislukt.';

  @override
  String get appsSearchHint => 'App-id of app-naam';

  @override
  String get appsSearchAction => 'Apps zoeken';

  @override
  String get appsPaste => 'Plakken van klembord';

  @override
  String appsResultCount(Object count) {
    return 'Resultaten: $count';
  }

  @override
  String get appsEmptyTitle => 'Geen app gevonden';

  @override
  String get appsEmptyBody =>
      'Controleer de id of de naam. Het account heeft toestemming nodig om Intune-apps te lezen.';

  @override
  String get appsIdLabel => 'App-id';

  @override
  String get appsCopyId => 'App-id kopiëren';

  @override
  String get appsIdCopied => 'App-id gekopieerd.';

  @override
  String get appsAssigned => 'Toegewezen';

  @override
  String get appsNotAssigned => 'Niet toegewezen';

  @override
  String appsPublisher(Object publisher) {
    return 'Uitgever: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Gemaakt: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Gewijzigd: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Voer een app-id (GUID) of minimaal twee tekens van de app-naam in.';

  @override
  String get msgIntuneAppNotFound =>
      'Er is geen Intune-app met deze id gevonden.';

  @override
  String get msgInvalidAppId =>
      'Ongeldige app-id. Er is geen aanvraag verzonden.';

  @override
  String get groupTagsLoading => 'Groepstags laden vanuit Intune …';

  @override
  String get groupTagsReload => 'Groepstags opnieuw laden';

  @override
  String get groupTagHelper =>
      'Alleen groepstags die al in Intune worden gebruikt, kunnen worden geselecteerd. Een nieuwe tag vereist uw bevestiging.';

  @override
  String get groupTagAddNew => 'Nieuwe groepstag toevoegen …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (nieuw)';
  }

  @override
  String get groupTagNewTitle => 'Nieuwe groepstag';

  @override
  String get groupTagNewLabel => 'Naam van de nieuwe groepstag';

  @override
  String get groupTagNewContinue => 'Doorgaan';

  @override
  String get groupTagConfirmTitle => 'Nieuwe groepstag maken?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” wordt in deze tenant nog door geen enkel Autopilot-apparaat gebruikt. De tag wordt gemaakt wanneer u de wijzigingen opslaat. Controleer de spelling, want dynamische groepen en Autopilot-toewijzingen zijn afhankelijk van de tag.';
  }

  @override
  String get groupTagConfirmAction => 'Tag maken';
}
