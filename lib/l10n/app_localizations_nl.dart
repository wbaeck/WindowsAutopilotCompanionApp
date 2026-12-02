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
      'Geen app-registratie nodig: de app gebruikt de openbare client Microsoft Graph Command Line Tools van Microsoft. Uw wachtwoord en MFA voert u alleen in op de pagina van Microsoft. Voer nooit een clientgeheim in.';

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
      'Microsoft raadt deze methode af. Als het account MFA vereist, gaat de app automatisch verder met aanmelden via een code. Beleid voor Voorwaardelijke toegang of uw organisatie kan dit nog steeds blokkeren, en de app Microsoft Graph Command Line Tools moet zijn toegestaan. Gebruik waar mogelijk de aanmelding via de browser.';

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
      'Gebruikt de openbare client Microsoft Graph Command Line Tools. MFA wordt ondersteund. Sommige organisaties blokkeren deze aanmeldmethode met Voorwaardelijke toegang.';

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
      'Gebruikt de openbare client Microsoft Graph Command Line Tools van Microsoft, geen app-registratie nodig. Geen MFA. De app ontvangt alleen gedelegeerde machtigingen.';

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

  @override
  String get navEnroll => 'Inschrijven';

  @override
  String get enrollTitle => 'Nieuwe apparaten inschrijven';

  @override
  String get enrollIntro =>
      'Registreer een gloednieuw apparaat in Windows Autopilot met de hardware-hash, zoals Get-WindowsAutopilotInfo -Online, en wacht tot alles klaar is.';

  @override
  String get enrollGuideTitle => 'Stap voor stap';

  @override
  String get enrollStep1Title =>
      'Open een opdrachtvenster op het nieuwe apparaat';

  @override
  String get enrollStep1Body =>
      'Druk tijdens de Windows-installatie (OOBE) op Shift+F10, typ powershell en druk op Enter. Open op een apparaat dat al draait Windows PowerShell als beheerder.';

  @override
  String get enrollStep2Title => 'Installeer het script';

  @override
  String get enrollStep2Body =>
      'Voer deze opdracht uit. Hiermee installeert u de communityversie van Get-WindowsAutopilotInfo, die de hardware-hash als QR-codes kan tonen.';

  @override
  String get enrollStep3Title => 'Genereer de hardware-hash';

  @override
  String get enrollStep3Body =>
      'Voer het script uit met -QRCode. Het leest de hardware-hash uit en toont die als reeks QR-codes op het scherm van het nieuwe apparaat. Groepstag, primaire gebruiker, apparaatnaam en groepen zijn optionele parameters; u kunt ze ook in de app kiezen.';

  @override
  String get enrollStep4Title => 'Scan de hardware-hash';

  @override
  String get enrollStep4Body =>
      'Tik op “Hardware-hash scannen” en richt de camera op de QR-codes. De volgorde maakt niet uit. U kunt ook het CSV-bestand van Get-WindowsAutopilotInfo importeren of de tekst ervan plakken.';

  @override
  String get enrollStep5Title =>
      'Wijs groepstag, primaire gebruiker en groepen toe';

  @override
  String get enrollStep5Body =>
      'Controleer wat de QR-codes hebben meegebracht en kies de groepstag, de primaire gebruiker en de groepen van het nieuwe apparaat. Voeg het apparaat daarna toe aan de wachtrij. Herhaal stap 3 tot en met 5 voor elk volgend apparaat.';

  @override
  String get enrollStep6Title => 'Start de wachtrij en wacht tot deze klaar is';

  @override
  String get enrollStep6Body =>
      'Start de wachtrij. De app importeert alle apparaten tegelijk, wacht tot ze zijn geregistreerd en past uw keuzes toe. De wachtrij toont de status van elk apparaat. U kunt het wachten overslaan of de pagina verlaten; de inschrijvingen gaan door zolang de app geopend blijft. Dit duurt meestal enkele minuten.';

  @override
  String get enrollStep7Title => 'Herstart en ga verder met Autopilot';

  @override
  String get enrollStep7Body =>
      'Wanneer de wachtrij meldt dat een apparaat klaar is, herstart u dat apparaat en gaat u verder met de Autopilot-implementatie.';

  @override
  String get enrollCopy => 'Kopiëren';

  @override
  String get enrollCopied => 'Gekopieerd naar het klembord.';

  @override
  String get enrollScanButton => 'Hardware-hash scannen';

  @override
  String get enrollDemoSample => 'Voorbeeld-hardware-hash gebruiken (demo)';

  @override
  String get hashScanTitle => 'Hardware-hash scannen';

  @override
  String get hashScanNotice =>
      'Richt de camera op de QR-codes op het nieuwe apparaat. Elke code is één deel van de hardware-hash. De volgorde maakt niet uit en herhaalde codes worden genegeerd.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Deel $received van $total';
  }

  @override
  String get hashWaitingFirst => 'Wachten op de eerste code …';

  @override
  String get hashImportCsv => 'CSV-bestand importeren';

  @override
  String get hashCsvTypeLabel => 'CSV- of tekstbestand';

  @override
  String get hashManualHint =>
      'Of plak de CSV-tekst van Get-WindowsAutopilotInfo, of de tekst van een code.';

  @override
  String get hashManualLabel => 'Hardware-hashgegevens';

  @override
  String get enrollNewDeviceTitle => 'Nieuw apparaat';

  @override
  String get enrollSerialLabel => 'Serienummer';

  @override
  String enrollHashLength(Object length) {
    return 'Hardware-hash: $length tekens';
  }

  @override
  String get enrollSettingsIntro =>
      'Kies wat het apparaat krijgt. Alles is optioneel. Waarden uit de QR-codes zijn al ingevuld.';

  @override
  String enrollPlannedName(Object name) {
    return 'Geplande apparaatnaam: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'De groepstag “$tag” uit de QR-codes wordt in deze tenant nog niet gebruikt.';
  }

  @override
  String get enrollTagFromCodeAction => 'Nieuwe groepstag controleren';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Niet gevonden in deze tenant, kies opnieuw: $items';
  }

  @override
  String get enrollUserTitle => 'Primaire gebruiker';

  @override
  String get enrollUserNone => 'Geen primaire gebruiker';

  @override
  String get enrollGroupsTitle => 'Groepen';

  @override
  String get enrollGroupsHelp =>
      'Het apparaat wordt aan deze beveiligingsgroepen toegevoegd zodra het is geregistreerd. Groepen met dynamisch lidmaatschap worden niet aangeboden.';

  @override
  String get enrollNoGroups => 'Geen groepen geselecteerd';

  @override
  String get enrollAddGroup => 'Groep toevoegen';

  @override
  String get enrollRemoveGroup => 'Groep verwijderen';

  @override
  String get groupPickerTitle => 'Groepen zoeken in tenant';

  @override
  String get groupPickerLabel => 'Groepsnaam (begin)';

  @override
  String get groupPickerLimit =>
      'Maximaal 25 resultaten. Verfijn de zoekopdracht indien nodig.';

  @override
  String get enrollStart => 'Aan wachtrij toevoegen';

  @override
  String get enrollConfirmTitle => 'Inschrijving starten?';

  @override
  String get enrollConfirmAction => 'Starten';

  @override
  String get enrollStepCheck =>
      'Controleren of het apparaat nog niet is geregistreerd';

  @override
  String get enrollStepImport => 'Hardware-hash importeren';

  @override
  String get enrollStepRegister => 'Wachten op de Autopilot-registratie';

  @override
  String get enrollStepGroupTag =>
      'Groepstag en geplande apparaatnaam instellen';

  @override
  String get enrollStepUser => 'Primaire gebruiker toewijzen';

  @override
  String get enrollStepGroups => 'Apparaat aan groepen toevoegen';

  @override
  String get enrollStepProfile => 'Wachten op het implementatieprofiel';

  @override
  String get enrollStatusWaiting => 'Wacht';

  @override
  String get enrollStatusRunning => 'Bezig';

  @override
  String get enrollStatusDone => 'Klaar';

  @override
  String get enrollStatusFailed => 'Mislukt';

  @override
  String get enrollStatusSkipped => 'Overgeslagen';

  @override
  String get enrollSkipWait => 'Niet langer wachten';

  @override
  String get enrollIncompleteTitle => 'Inschrijving met problemen voltooid';

  @override
  String get enrollIncompleteBody =>
      'Open de apparaten die aandacht nodig hebben en controleer de stappen die als mislukt zijn gemarkeerd. Een apparaat kan toch geregistreerd zijn; de rest kunt u afronden op de apparaatpagina.';

  @override
  String get enrollOpenDevice => 'Apparaatpagina openen';

  @override
  String get enrollWaitAgain => 'Opnieuw op het profiel wachten';

  @override
  String get msgHashFormatInvalid =>
      'Dit zijn geen hardware-hashgegevens van Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'Het serienummer in de hardware-hashgegevens ontbreekt of is ongeldig.';

  @override
  String get msgHashDataInvalid =>
      'De hardware-hash is onvolledig of geen geldige Base64-gegevens.';

  @override
  String get msgHashPartInvalid =>
      'Deze QR-code is geen geldig deel van een hardware-hash.';

  @override
  String get msgHashPartsMismatch =>
      'De gescande delen passen niet bij elkaar. Scan de reeks opnieuw vanaf het begin.';

  @override
  String get msgNoGroupsFound => 'Geen groepen gevonden.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'Een apparaat met serienummer $serial is al geregistreerd in Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft heeft de hardware-hash geweigerd: $error (code $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'Dit duurde te lang. De import kan nog op de achtergrond voltooid worden; controleer de apparatenlijst later.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'Het apparaat kon niet aan de groep “$group” worden toegevoegd. Dynamische groepen kunnen niet rechtstreeks leden opnemen.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Het Entra-apparaatobject bestaat nog niet, dus er kon geen groep worden toegewezen. Voeg de groepen later toe.';

  @override
  String get groupAccessTitle => 'Nieuwe apparaten aan groepen toevoegen';

  @override
  String get groupAccessBody =>
      'De aanmelding via de browser vraagt ook de machtigingen Group.Read.All en GroupMember.ReadWrite.All aan. Hiervoor is beheerderstoestemming nodig; zonder die toestemming wordt de aanmelding geblokkeerd. De andere aanmeldmethoden gebruiken de machtigingen van de app-registratie.';

  @override
  String get navRecent => 'Recent';

  @override
  String get enrollQueueTitle => 'Inschrijvingswachtrij';

  @override
  String get enrollQueueIntro =>
      'Scan meerdere apparaten en voeg ze toe aan de wachtrij. Start ze daarna allemaal tegelijk. De apparaten worden parallel ingeschreven en u ziet hier de status van elk apparaat.';

  @override
  String get enrollQueueEmpty =>
      'De wachtrij is leeg. Scan een apparaat en voeg het toe aan de wachtrij.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial is toegevoegd aan de wachtrij.';
  }

  @override
  String get enrollQueueOpen => 'Wachtrij openen';

  @override
  String get enrollQueueStartAll => 'Alles starten';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Te starten apparaten: $count.\n\nDe hardware-hashes worden geïmporteerd in Windows Autopilot van deze tenant en de apparaten worden parallel ingeschreven (maximaal $parallel tegelijk). De app moet geopend blijven tot de inschrijvingen klaar zijn.';
  }

  @override
  String get enrollWaitProfileTitle => 'Wachten op het implementatieprofiel';

  @override
  String get enrollWaitProfileHelp =>
      'Als dit is uitgeschakeld, is een apparaat klaar zodra het is geregistreerd en uw keuzes zijn toegepast, zonder te wachten op het implementatieprofiel. Geldt voor inschrijvingen die daarna starten.';

  @override
  String get enrollSkipWaitAll => 'Niet langer wachten (alle apparaten)';

  @override
  String get enrollQueueRemove => 'Uit wachtrij verwijderen';

  @override
  String get enrollQueueRemoveTitle =>
      'Dit apparaat uit de wachtrij verwijderen?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial wordt uit de wachtrij verwijderd. Een lopende inschrijving wordt gestopt. Een apparaat dat al is geïmporteerd, blijft geregistreerd in Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'Verwijderen';

  @override
  String get enrollQueueClear => 'Alles verwijderen';

  @override
  String get enrollQueueClearTitle =>
      'Alle apparaten uit de wachtrij verwijderen?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Apparaten in de wachtrij: $count. Lopende inschrijvingen worden gestopt. Apparaten die al zijn geïmporteerd, blijven geregistreerd in Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'Alle apparaten zijn klaar';

  @override
  String get enrollQueueReadyBody =>
      'Herstart de nieuwe apparaten nu (in PowerShell: Restart-Computer, in het opdrachtvenster: shutdown /r /t 0) en ga verder met de Autopilot-implementatie.';

  @override
  String get enrollBackgroundNote =>
      'U kunt deze pagina verlaten. De inschrijvingen gaan door zolang de app geopend blijft.';

  @override
  String get enrollStateQueued => 'In de wachtrij';

  @override
  String get enrollStateRunning => 'Bezig';

  @override
  String get enrollStateReady => 'Klaar';

  @override
  String get enrollStateRegistered => 'Geregistreerd';

  @override
  String get enrollStateAttention => 'Aandacht nodig';

  @override
  String get enrollStateFailed => 'Mislukt';

  @override
  String get enrollStateStopped => 'Gestopt';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Stap $step van $total: $name';
  }

  @override
  String get enrollHintReady =>
      'Herstart het apparaat (PowerShell: Restart-Computer) en ga verder met Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Geregistreerd en geconfigureerd. Er is niet gewacht op het implementatieprofiel.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'Het apparaat $serial staat al in de wachtrij.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'Voer een geheel aantal uren in van 1 tot 720.';

  @override
  String get recentTitle => 'Recent ingeschreven apparaten';

  @override
  String get recentIntro =>
      'Apparaten die zich in de gekozen periode bij Intune hebben ingeschreven, nieuwste eerst.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours u';
  }

  @override
  String get recentCustom => 'Aangepast';

  @override
  String get recentCustomLabel => 'Uren (1–720)';

  @override
  String get recentCustomApply => 'Tonen';

  @override
  String get recentRefresh => 'Vernieuwen';

  @override
  String recentSummary(Object period, Object count) {
    return 'Ingeschreven in de afgelopen $period: $count';
  }

  @override
  String get recentEmpty => 'In deze periode is geen apparaat ingeschreven.';

  @override
  String recentTruncated(Object count) {
    return 'Er zijn slechts $count apparaten gelezen. Kies een kortere periode om alle apparaten te zien.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes min geleden';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours u geleden';
  }

  @override
  String get recentComplianceOk => 'Voldoet aan beleid';

  @override
  String get recentComplianceNot => 'Voldoet niet aan beleid';

  @override
  String get recentComplianceUnknown => 'Naleving onbekend';

  @override
  String get recentDetailsTitle => 'Apparaatgegevens';

  @override
  String get recentHardwareLabel => 'Hardware';

  @override
  String get recentSystemLabel => 'Besturingssysteem';

  @override
  String get recentEnrolledLabel => 'Ingeschreven';

  @override
  String get recentNoAutopilot =>
      'Dit apparaat is niet geregistreerd in Windows Autopilot en heeft daarom geen groepstag en geen toegewezen gebruiker vanuit Autopilot.';

  @override
  String get recentGroupsFailed =>
      'De groepen konden niet worden gelezen. Waarschijnlijk ontbreekt de machtiging Group.Read.All (zie Instellingen → Nieuwe apparaten aan groepen toevoegen).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'De codes wisselen vanzelf, standaard elke seconde. Eén ronde van $total codes duurt op die snelheid ongeveer $seconds seconden. Houd de camera op het scherm gericht totdat alle delen zijn verzameld.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Nog ontbrekend: $parts';
  }

  @override
  String get hashStartOver => 'Opnieuw beginnen';

  @override
  String get hashAutoScan =>
      'Automatisch scannen: houd de camera stil voor het scherm. Ongeveer elke seconde wordt een beeld gecontroleerd.';

  @override
  String get ownAppRegistration => 'Eigen app-registratie (optioneel)';

  @override
  String get ownAppRegistrationHint =>
      'Alleen nodig als uw organisatie de Microsoft-client blokkeert. Laat leeg om de ingebouwde client te gebruiken.';
}
