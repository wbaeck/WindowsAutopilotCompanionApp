// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swahili (`sw`).
class AppLocalizationsSw extends AppLocalizations {
  AppLocalizationsSw([String locale = 'sw']) : super(locale);

  @override
  String get cancel => 'Ghairi';

  @override
  String get tryAgain => 'Jaribu tena';

  @override
  String get languageTooltip => 'Lugha';

  @override
  String get languageSystem => 'Chaguo-msingi la mfumo';

  @override
  String get demoWorkspaceName => 'Eneo la kazi la onyesho';

  @override
  String get noticeDismiss => 'Funga';

  @override
  String get brandLogoLabel => 'Nembo ya Autopilot Companion';

  @override
  String get privacyButton => 'Faragha';

  @override
  String get privacyTitle => 'Faragha na data ya programu';

  @override
  String get privacyBody =>
      'Kamera hutumika ndani ya kichanganuzi pekee. Picha huchakatwa kwenye kifaa na hazipakiwi kamwe kwa Carecon wala Microsoft. Picha za kamera za Windows hufutwa kutoka kwenye folda ya muda ya programu baada ya kusimbuliwa.\n\nVitambulisho vya kifaa, majina ya vifaa na ugawaji wa watumiaji hubadilishwa moja kwa moja na Microsoft Graph katika tenant iliyochaguliwa kwa ajili ya kazi ya usimamizi iliyoombwa. Hakuna matangazo wala telemetria ya uchanganuzi.\n\nKitambulisho cha tenant na kitambulisho cha umma cha mteja huhifadhiwa kwenye kifaa. Tokeni za ufikiaji na data ya kifaa hubaki kwenye kumbukumbu pekee. \"Maliza kipindi cha programu\" huzifuta, lakini hakikutoi kwenye Windows wala kwenye akaunti yako ya Microsoft kwenye kivinjari.\n\nIkiwa tu utawasha \"Hifadhi kitambulisho cha kuingia\" katika Mipangilio, jina lako la mtumiaji, nenosiri au siri ya mteja huhifadhiwa kwa usimbaji fiche kwenye keychain au keystore ya kifaa hiki. Unaweza kuvifuta katika Mipangilio wakati wowote.\n\nUkiwasha kufuli ya programu katika Mipangilio, programu hufunguka tu baada ya mfumo wako wa uendeshaji kukuthibitisha kwa alama ya kidole, uso au PIN ya kifaa. Programu haipokei wala kuhifadhi data ya kibayometriki.\n\nProgramu haiundi akaunti za watumiaji. Akaunti za kazi husimamiwa na kufutwa na shirika lako. Microsoft inaweza kurekodi matukio ya kuingia na ya usimamizi kulingana na sera za tenant yako.';

  @override
  String get privacyLicenses => 'Leseni za chanzo huria';

  @override
  String get privacyClose => 'Nimeelewa';

  @override
  String get loginHeroChip => 'PRE-PROVISIONING, KWA MTAZAMO MPYA';

  @override
  String get loginHeroTitle => 'Changanua.\nSanidi.\nWasilisha.';

  @override
  String get loginHeroSubtitle =>
      'Kuanzia msimbo wa QR wa white glove hadi usanidi sahihi wa kifaa. Mtiririko mmoja wazi kwa timu yako ya TEHAMA.';

  @override
  String get chipQrBarcode => 'QR na msimbopau';

  @override
  String get loginTitle => 'Tenant yako.\nEneo lako la kazi.';

  @override
  String get loginIntro =>
      'Ingia kwa akaunti yako ya kazi ya Microsoft. Kwa usalama kwenye kivinjari cha mfumo, kukiwa na usaidizi wa MFA.';

  @override
  String get tenantIdLabel => 'Kitambulisho cha saraka (tenant)';

  @override
  String get clientIdLabel => 'Kitambulisho cha programu (mteja)';

  @override
  String get clientSecretNote =>
      'Inahitaji usajili wa programu ya umma. Usiweke kamwe siri ya mteja. Programu hupokea ruhusa zilizokabidhiwa pekee.';

  @override
  String get signingIn => 'Inaingia …';

  @override
  String get signInButton => 'Ingia kwa Microsoft';

  @override
  String get exploreDemo => 'Gundua onyesho la nje ya mtandao';

  @override
  String get clearConfig => 'Futa usanidi';

  @override
  String get accountFallback => 'Akaunti ya Microsoft';

  @override
  String get navWorkspace => 'Eneo la kazi';

  @override
  String get navConnection => 'Muunganisho';

  @override
  String get endSessionTooltip =>
      'Maliza kipindi cha programu (hakikutoi kwenye Windows)';

  @override
  String get demoBanner =>
      'ONYESHO • Data ya kubuni pekee. Hakuna muunganisho na Microsoft. Mabadiliko hubaki kwenye kumbukumbu hadi utakapoondoka kwenye eneo hili la kazi la onyesho.';

  @override
  String get metricDevicesLoaded => 'Vifaa vilivyopakiwa';

  @override
  String get metricLoadedMore => 'Vimepakiwa • vingine vinapatikana';

  @override
  String get metricOnDevice => 'Imechakatwa kwenye kifaa';

  @override
  String get metricOffline => 'Nje ya mtandao';

  @override
  String get metricDelegated => 'Ufikiaji uliokabidhiwa';

  @override
  String get devicesTitle => 'Vifaa vya Autopilot';

  @override
  String get reloadDevices => 'Pakia upya vifaa';

  @override
  String get searchSerialHint => 'Tafuta nambari ya ufuatiliaji';

  @override
  String get emptyDevicesTitle => 'Hakuna vifaa vilivyopatikana';

  @override
  String get emptyDevicesError => 'Vifaa havikuweza kupakiwa';

  @override
  String get emptyDevicesBody =>
      'Tafuta kwa nambari ya ufuatiliaji au changanua msimbo wa QR wa pre-provisioning (White Glove).';

  @override
  String get noGroupTag => 'Hakuna group tag';

  @override
  String get loadMoreDevices => 'Pakia vifaa zaidi';

  @override
  String get heroKicker => 'TAYARI KWA MTEJA ANAYEFUATA';

  @override
  String get heroHeadline => 'Uchanganuzi mmoja.\nKila kitu mahali pake.';

  @override
  String get heroBody =>
      'Tambua kifaa, kagua ugawaji, rekebisha usanidi.\nMtiririko wako wa pre-provisioning bila kuzunguka.';

  @override
  String get scanDeviceCode => 'Changanua msimbo wa kifaa';

  @override
  String get connectionTitle => 'Muunganisho na uwazi';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Tenant: $tenant\nAkaunti: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot ndiyo chanzo cha jina lililopangwa la kifaa, group tag na mtumiaji wa Autopilot. Entra ID na Intune husomwa kando. Mabadiliko yanayofanywa hapa hayabadilishi majina ya vifaa vya Windows vilivyo tayari chini ya usimamizi na hayabadilishi mtumiaji mkuu wa Intune.\n\nKatika awamu ya pre-provisioning rekodi za Entra na Intune zinaweza kuwa bado hazipo. Programu haianzishi kamwe usambazaji, reseal wala kuwasha upya.';

  @override
  String get showPrivacyNotice => 'Onyesha ilani ya faragha';

  @override
  String get findDeviceTitle => 'Tafuta kifaa kwa msimbo';

  @override
  String get findDeviceIntro =>
      'Msimbo haufanyi mabadiliko yoyote. Tafuta katika tenant uliyoingia nayo sasa:';

  @override
  String findAutopilotId(Object id) {
    return 'Kitambulisho cha Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Nambari ya ufuatiliaji: $serial';
  }

  @override
  String get notIncluded => 'Haijajumuishwa';

  @override
  String findTenant(Object tenant) {
    return 'Tenant: $tenant';
  }

  @override
  String get findDeviceAction => 'Tafuta kifaa';

  @override
  String get configureDevice => 'Sanidi kifaa';

  @override
  String get reloadState => 'Pakia upya hali';

  @override
  String get demoDeviceBanner =>
      'ONYESHO • Hakuna vifaa halisi vinavyobadilishwa.';

  @override
  String get newClient => 'Mteja mpya';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'Tupa rasimu?';

  @override
  String get reloadDiscardBody =>
      'Kupakia upya kunatupa data ambayo hujahifadhi.';

  @override
  String get leaveDiscardBody =>
      'Data ambayo haijahifadhiwa hutupwa unapoondoka.';

  @override
  String get confirmDemo => 'Tekeleza kwenye onyesho';

  @override
  String get confirmChange => 'Thibitisha mabadiliko';

  @override
  String get reloadedDemo =>
      'Data imesomwa tena kutoka kwenye onyesho. Mabadiliko ya wingu yanaweza kuonekana kwa kuchelewa. Tafadhali kagua thamani lengwa.';

  @override
  String get reloadedCloud =>
      'Data imesomwa tena kutoka Microsoft. Mabadiliko ya wingu yanaweza kuonekana kwa kuchelewa. Tafadhali kagua thamani lengwa.';

  @override
  String get saveConfirmTitle => 'Kubadilisha usanidi wa Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Kifaa: $serial\nKitambulisho cha Autopilot: $id\n\nJina lililopangwa: $oldName → $newName\nGroup Tag: $oldTag → $newTag\n\nHii hubadilisha usanidi wa Autopilot, si jina la sasa la kifaa cha Windows kilicho tayari chini ya usimamizi. Wasifu na ugawaji wa vikundi vinaweza kubadilika kwa sababu ya group tag mpya.';
  }

  @override
  String get saveDoneDemo =>
      'Mabadiliko ya onyesho yametekelezwa. Pakia upya ili kuona hali ya sasa.';

  @override
  String get saveDoneCloud =>
      'Microsoft imekubali ombi la mabadiliko (HTTP 204). Hii bado haithibitishi kwamba usambazaji na wasifu vimeyapokea. Tafadhali pakia upya baada ya kusubiri kidogo.';

  @override
  String get assignRemoveTitle => 'Kuondoa ugawaji wa Autopilot?';

  @override
  String get assignTitle => 'Kugawa mtumiaji wa Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Kifaa: $serial\n\nSasa: $current\nMpya: $next\n\nHatua hii hubadilisha mtumiaji wa Autopilot pekee, si mtumiaji mkuu wa Intune wala mmiliki wa kifaa cha Entra.';
  }

  @override
  String get notAssignedShort => 'Haijagawiwa';

  @override
  String get noAssignmentShort => 'Hakuna ugawaji';

  @override
  String get assignDoneDemo =>
      'Ombi la ugawaji limehifadhiwa kwenye onyesho. Tafadhali pakia upya na ukague hali.';

  @override
  String get assignDoneCloud =>
      'Ombi la ugawaji limekubaliwa na Microsoft. Tafadhali pakia upya na ukague hali.';

  @override
  String get scanNameTitle => 'Changanua jina la kifaa';

  @override
  String get useScannedNameTitle => 'Kutumia jina lililochanganuliwa?';

  @override
  String useScannedNameBody(Object name) {
    return 'Rasimu mpya: $name\n\nBado hakuna mabadiliko ya wingu.';
  }

  @override
  String get autopilotConfigTitle => 'Usanidi wa Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Thamani lengwa za usambazaji. Nambari ya ufuatiliaji na kitambulisho cha maunzi havibadiliki.';

  @override
  String get plannedNameLabel => 'Jina lililopangwa la kifaa cha Windows';

  @override
  String get plannedNameHelper =>
      'Tupu = jina litatolewa na wasifu wa usambazaji';

  @override
  String get scanNameTooltip =>
      'Soma jina la kifaa kutoka msimbo wa QR / msimbopau';

  @override
  String get groupTagLabel => 'Group Tag';

  @override
  String get reviewSave => 'Kagua na uhifadhi mabadiliko';

  @override
  String get reloadCloudState => 'Pakia upya hali ya wingu';

  @override
  String get autopilotUserTitle => 'Mtumiaji wa Autopilot';

  @override
  String get noDisplayName => 'Hakuna jina la kuonyesha lililogawiwa';

  @override
  String get noUserAssigned => 'Hakuna mtumiaji aliyegawiwa';

  @override
  String get selectUser => 'Chagua mtumiaji';

  @override
  String get removeAssignment => 'Ondoa ugawaji';

  @override
  String get identityTitle => 'Utambulisho na hali ya sasa ya usimamizi';

  @override
  String get labelAutopilotId => 'Kitambulisho cha Autopilot';

  @override
  String get labelSerialReadOnly => 'Nambari ya ufuatiliaji (kusoma tu)';

  @override
  String get labelEnrollmentState => 'Hali ya usajili';

  @override
  String contextNotLoaded(Object error) {
    return 'Data ya Intune/Entra haikupakiwa kikamilifu: $error';
  }

  @override
  String get noIntuneRecord =>
      'Bado hakuna rekodi ya Intune, au rekodi iliyounganishwa ilifutwa. Hii inaweza kuwa kawaida wakati wa pre-provisioning.';

  @override
  String get labelCurrentName => 'Jina la sasa';

  @override
  String get labelOs => 'Mfumo wa uendeshaji';

  @override
  String get labelCompliance => 'Utiifu';

  @override
  String get labelLastSync => 'Usawazishaji wa mwisho';

  @override
  String get labelIntuneUser => 'Mtumiaji wa Intune';

  @override
  String get noEntraIdentity =>
      'Bado hakuna utambulisho wa kifaa cha Entra uliopatikana.';

  @override
  String get labelDisplayName => 'Jina la kuonyesha';

  @override
  String get labelDeviceId => 'Kitambulisho cha kifaa';

  @override
  String get labelJoinType => 'Aina ya kujiunga';

  @override
  String get labelEnabled => 'Imewezeshwa';

  @override
  String get pickerTitle => 'Tafuta watumiaji katika tenant';

  @override
  String get pickerLabel => 'Jina au UPN (mwanzo)';

  @override
  String get pickerLimit =>
      'Matokeo 25 kwa upeo. Boresha utafutaji ikihitajika.';

  @override
  String get pickerSearch => 'Tafuta';

  @override
  String get scanCodeTitle => 'Changanua msimbo';

  @override
  String get scanNotice =>
      'Kamera huanza tu baada ya kuiruhusu. Misimbo ya QR na misimbopau husimbuliwa kwenye kifaa hiki. Hakuna picha zinazopakiwa na hakuna mabadiliko yanayotekelezwa kiotomatiki.';

  @override
  String get startCamera => 'Washa kamera';

  @override
  String get captureDecode => 'Nasa na usimbue';

  @override
  String get stopCamera => 'Zima kamera';

  @override
  String get importImage => 'Leta picha';

  @override
  String get manualTitle => 'Kichanganuzi cha maunzi au uingizaji wa mkono';

  @override
  String get manualHint =>
      'Vichanganuzi vya USB na Bluetooth huandika kwenye sehemu hii na kwa kawaida humaliza kwa Enter.';

  @override
  String get codeContentLabel => 'Maudhui ya msimbo';

  @override
  String get codeContentHint =>
      'Nambari ya ufuatiliaji, jina la kifaa au maandishi ya QR';

  @override
  String get useText => 'Tumia maandishi';

  @override
  String get cameraPreview => 'Onyesho la awali la kamera';

  @override
  String get cameraOff => 'Kamera imezimwa';

  @override
  String get imageTypeLabel => 'Picha ya msimbo';

  @override
  String get statusUnauthorized =>
      'Kipindi kimeisha muda. Tafadhali ingia tena.';

  @override
  String get statusForbidden =>
      'Ruhusa haipo. Kagua idhini ya msimamizi, jukumu la Intune na leseni.';

  @override
  String get statusNotFound =>
      'Kifaa hakijapatikana. Kagua msimbo na tenant inayotumika.';

  @override
  String get statusConflict =>
      'Mgongano na mabadiliko mengine. Pakia upya kifaa.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft inapunguza kasi ya maombi. Jaribu tena baada ya sekunde $seconds.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft inapunguza kasi ya maombi. Jaribu tena baada ya sekunde chache.';

  @override
  String get statusRejected =>
      'Microsoft Graph imekataa ombi. Pakia upya kabla ya kujaribu mabadiliko tena.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' Kitambulisho cha ombi: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Tafadhali weka GUID halali.';

  @override
  String get msgDeviceNameInvalid =>
      'Herufi 1–15: herufi, tarakimu, kistari; si tarakimu pekee.';

  @override
  String get msgGroupTagTooLong => 'Group tag: herufi 128 kwa upeo.';

  @override
  String get msgNoControlCharacters => 'Vibambo vya udhibiti haviruhusiwi.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Vibambo vya udhibiti haviruhusiwi.';

  @override
  String get msgScanEmpty => 'Tafadhali weka au changanua msimbo.';

  @override
  String get msgScanTooLarge => 'Msimbo ni mkubwa mno (KB 16 kwa upeo).';

  @override
  String get msgPickerQueryTooShort => 'Tafadhali weka angalau herufi mbili.';

  @override
  String get msgSearchTooShort => 'Weka angalau herufi mbili ili kutafuta.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Msimbo ni tupu au ni mkubwa mno (KB 16 kwa upeo).';

  @override
  String get msgMultiBlockUnsupported =>
      'Misimbo ya QR yenye vizuizi vingi haitumiki. Changanua nambari ya ufuatiliaji badala yake.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Sehemu isiyo sahihi katika msimbo wa kifaa: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId katika msimbo wa QR si GUID halali.';

  @override
  String get msgTenantIdInvalid =>
      'TenantId katika msimbo wa QR si GUID halali.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Hakuna ZtdId, SerialNumber wala DeviceName katika msimbo wa QR.';

  @override
  String get msgTextCodeInvalid =>
      'Msimbo wa maandishi ni mrefu mno au una vibambo vya udhibiti.';

  @override
  String get msgUrlRejected =>
      'Anwani za wavuti si misimbo ya vifaa na hazifunguliwi kamwe.';

  @override
  String get msgJsonInvalid => 'Msimbo wa QR hauna JSON halali.';

  @override
  String get msgJsonObjectRequired =>
      'Msimbo wa kifaa lazima uwe na kipengee cha JSON.';

  @override
  String get msgTenantMismatch =>
      'Msimbo huu wa QR ni wa tenant tofauti. Hakuna ombi lililotumwa.';

  @override
  String get msgNameOnlyCode =>
      'Msimbo una jina la kifaa pekee. Tafadhali changanua nambari ya ufuatiliaji au msimbo wa pre-provisioning.';

  @override
  String get msgNoNameInCode =>
      'Hakuna jina la kifaa katika msimbo huu. Tafadhali changanua lebo ya jina.';

  @override
  String get msgGuidsRequired =>
      'Kitambulisho cha tenant na cha mteja lazima viwe GUID halali.';

  @override
  String get msgInvalidCallback => 'Anwani ya kurudisha ya kuingia si sahihi.';

  @override
  String get msgBrowserNotOpened =>
      'Kivinjari cha mfumo hakikuweza kufunguliwa.';

  @override
  String get msgSignInExpired => 'Kuingia kumeisha muda.';

  @override
  String get msgSignInUnmatched => 'Jibu la kuingia halikuweza kulinganishwa.';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft imekataa kuingia: $error. Kagua tenant, ruhusa na Conditional Access.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft haikurudisha msimbo wa uidhinishaji.';

  @override
  String get msgSignInDiscarded => 'Kuingia huku kumetupwa.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Kuingia kumeghairiwa au kumetokea hitilafu ya kivinjari ($code).';
  }

  @override
  String get msgSignInNoNetwork =>
      'Hakuna muunganisho wa mtandao kwa ajili ya kuingia.';

  @override
  String get msgSignInUnreachable =>
      'Huduma ya kuingia ya Microsoft haipatikani.';

  @override
  String get msgSignInTimeout => 'Kuingia kwa Microsoft kumepitiliza muda.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Ombi la tokeni limeshindwa (HTTP $status). Ingia tena na ukague idhini ya msimamizi.';
  }

  @override
  String get msgTokenInvalid => 'Jibu la tokeni kutoka Microsoft si sahihi.';

  @override
  String get msgTokenIncomplete =>
      'Jibu la tokeni kutoka Microsoft halijakamilika.';

  @override
  String get msgSessionExpired =>
      'Kipindi kimeisha muda. Tafadhali ingia tena.';

  @override
  String get msgSessionEnded => 'Kipindi cha programu kimeshaisha.';

  @override
  String get msgRenewNoNetwork => 'Hakuna muunganisho wa kusasisha kuingia.';

  @override
  String get msgRenewUnreachable =>
      'Huduma ya kuingia haipatikani. Jaribu tena.';

  @override
  String get msgRenewTimeout => 'Kusasisha kipindi kumepitiliza muda.';

  @override
  String get msgSignInResponseInvalid =>
      'Jibu la kuingia halikuwa sahihi. Jaribu tena.';

  @override
  String get msgConfigLoadFailed =>
      'Usanidi uliohifadhiwa haukuweza kupakiwa. Weka vitambulisho tena.';

  @override
  String get msgConfigSaveFailed => 'Usanidi haukuweza kuhifadhiwa.';

  @override
  String get msgConfigDeleteFailed =>
      'Usanidi uliohifadhiwa haukuweza kufutwa.';

  @override
  String get msgUntrustedEndpoint =>
      'Anwani ya muendelezo ya Graph isiyoaminika imezuiwa.';

  @override
  String get msgInvalidDeviceId =>
      'Kitambulisho cha kifaa si sahihi. Hakuna ombi lililotumwa.';

  @override
  String get msgGraphNoNetwork =>
      'Hakuna muunganisho wa mtandao. Mabadiliko hayajathibitishwa; pakia upya kabla ya kujaribu tena.';

  @override
  String get msgGraphUnreachable =>
      'Graph haipatikani. Pakia upya kabla ya kuhifadhi tena.';

  @override
  String get msgGraphTimeout =>
      'Muda umepitiliza. Seva inaweza kuwa tayari imetekeleza mabadiliko. Tafadhali pakia upya.';

  @override
  String get msgGraphUnreadable => 'Jibu la Graph halikuweza kusomwa.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Muundo wa data usiotarajiwa kutoka Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Kifaa cha onyesho hakijapatikana.';

  @override
  String get msgConfigChanged =>
      'Usanidi ulibadilishwa katika kipindi hicho. Tafadhali pakia upya na ukague rasimu yako tena.';

  @override
  String get msgAssignmentChanged =>
      'Ugawaji wa mtumiaji ulibadilishwa katika kipindi hicho. Tafadhali pakia upya.';

  @override
  String get msgNoUsersFound => 'Hakuna watumiaji waliopatikana.';

  @override
  String get msgImageFormat => 'Tafadhali tumia picha ya PNG au JPEG.';

  @override
  String get msgImageTooLarge =>
      'Picha si sahihi au ni kubwa mno (megapikseli 25 kwa upeo).';

  @override
  String get msgImageCorrupt => 'Faili ya picha imeharibika au haitumiki.';

  @override
  String get msgImageUnreadable => 'Picha haikuweza kusomwa.';

  @override
  String get msgNoCodeFound =>
      'Hakuna msimbo wa QR au msimbopau unaosomeka uliopatikana. Sogea karibu, epuka mng’ao na ujaribu tena.';

  @override
  String get msgCameraNotFound =>
      'Hakuna kamera iliyopatikana. Tumia kuleta picha badala yake.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Kamera haipatikani ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'Picha ni kubwa mno. MB 20 kwa upeo.';

  @override
  String get msgImageFileUnopenable => 'Faili ya picha haikuweza kufunguliwa.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Uchaguzi wa picha haupatikani ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Kunasa kumeshindwa ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Picha ya muda iliyonaswa haikuweza kuchakatwa.';

  @override
  String get msgCaptureDeleteFailed =>
      'Picha ya muda iliyonaswa haikuweza kufutwa. Kagua akiba ya programu.';

  @override
  String get msgFieldRequired => 'Sehemu hii ni ya lazima.';

  @override
  String get msgInvalidCredentials => 'Jina la mtumiaji au nenosiri si sahihi.';

  @override
  String get msgMfaRequired =>
      'Akaunti hii inahitaji uthibitishaji wa vipengele vingi. Tumia \"Kuingia kwa mtumiaji (kivinjari)\" badala yake.';

  @override
  String get msgConditionalAccessBlocked =>
      'Sera ya Conditional Access imezuia kuingia. Tumia \"Kuingia kwa mtumiaji (kivinjari)\" au mwombe msimamizi wako.';

  @override
  String get msgConsentRequired =>
      'Idhini ya ruhusa za programu haipo. Mwombe msimamizi wako atoe idhini ya msimamizi.';

  @override
  String get msgClientSecretInvalid =>
      'Siri ya mteja si sahihi. Weka thamani ya siri, si kitambulisho cha siri.';

  @override
  String get msgClientSecretExpired =>
      'Siri ya mteja imeisha muda. Unda siri mpya katika usajili wa programu.';

  @override
  String get msgAppNotFound =>
      'Programu ya kuingia haipatikani katika tenant hii. Mwombe msimamizi wako airuhusu, au tumia kuingia kwa kivinjari ukitumia usajili wako wa programu.';

  @override
  String get msgTenantNotFound =>
      'Tenant haijapatikana. Kagua kitambulisho cha tenant au kikoa cha jina la mtumiaji.';

  @override
  String get msgUsernameInvalid =>
      'Weka jina la mtumiaji kama jina@kampuni.com ili tenant iweze kupatikana.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Washa \"Allow public client flows\" katika usajili wa programu ili kutumia jina la mtumiaji na nenosiri.';

  @override
  String get msgCredentialStoreFailed =>
      'Kitambulisho cha kuingia hakikuweza kuhifadhiwa au kusomwa kwa usalama kwenye kifaa hiki.';

  @override
  String get settingsTitle => 'Mipangilio';

  @override
  String get settingsTooltip => 'Mipangilio';

  @override
  String get authSectionTitle => 'Njia ya uthibitishaji';

  @override
  String get authInteractiveTitle => 'Kuingia kwa mtumiaji (kivinjari)';

  @override
  String get authInteractiveBody =>
      'Ingia kwa akaunti yako ya kazi ya Microsoft kwenye kivinjari cha mfumo. Inasaidia MFA na Conditional Access. Inapendekezwa.';

  @override
  String get authPasswordTitle => 'Jina la mtumiaji na nenosiri';

  @override
  String get authPasswordBody =>
      'Ingia kwa jina la mtumiaji na nenosiri moja kwa moja kwenye programu. Hakuna kitambulisho cha tenant wala cha programu kinachohitajika: tenant hupatikana kutoka kwenye jina lako la mtumiaji.';

  @override
  String get authPasswordWarning =>
      'Microsoft haishauri njia hii. Ikiwa akaunti inahitaji MFA, programu huendelea kiotomatiki kwa kuingia kwa msimbo. Sera za Conditional Access au shirika lako zinaweza bado kuizuia, na programu ya Microsoft Intune PowerShell lazima iruhusiwe. Tumia kuingia kwa kivinjari kila inapowezekana.';

  @override
  String get authDeviceCodeTitle => 'Kuingia kwa mtumiaji kwa msimbo (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Ingia kwa akaunti yako ya kazi ya Microsoft kwenye kifaa chochote, ikijumuisha uthibitishaji wa vipengele vingi (MFA). Hakuna kitambulisho cha tenant wala cha programu kinachohitajika: tenant hupatikana kutoka kwenye jina lako la mtumiaji.';

  @override
  String get authDeviceCodeShort => 'Kuingia kwa msimbo (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Weka jina lako la mtumiaji. Utapata msimbo mfupi na utaingia kwenye ukurasa wa Microsoft, ikijumuisha uthibitishaji wa vipengele vingi. Nenosiri lako halihitaji kuingizwa kamwe kwenye programu hii.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Hutumia mteja wa umma wa Microsoft Intune PowerShell. MFA inatumika. Baadhi ya mashirika huzuia njia hii ya kuingia kwa Conditional Access.';

  @override
  String get signInDeviceCode => 'Ingia kwa msimbo';

  @override
  String get deviceCodeDialogTitle => 'Ingia kwa msimbo';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Fungua $url kwenye kifaa chochote na uweke msimbo huu. Kisha ingia na uthibitishe uthibitishaji wa vipengele vingi ukiombwa.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Akaunti hii inahitaji uthibitishaji wa vipengele vingi, kwa hiyo kuingia kunaendelea kwa msimbo.';

  @override
  String get deviceCodeOpen => 'Fungua ukurasa wa kuingia';

  @override
  String get deviceCodeCopy => 'Nakili msimbo';

  @override
  String get deviceCodeCopied => 'Msimbo umenakiliwa.';

  @override
  String get deviceCodeWaiting => 'Inasubiri ukamilishe kuingia …';

  @override
  String get deviceCodeCodeLabel => 'Msimbo wa kuingia';

  @override
  String get msgDeviceCodeExpired =>
      'Msimbo uliisha muda kabla kuingia kukamilika. Jaribu tena.';

  @override
  String get msgDeviceCodeDeclined => 'Kuingia kulikataliwa.';

  @override
  String get authEnterpriseTitle => 'Programu ya biashara (siri ya mteja)';

  @override
  String get authEnterpriseBody =>
      'Unganisha kama programu yenyewe kwa usajili wa programu na siri ya mteja. Hutumia ruhusa za programu bila mtumiaji aliyeingia.';

  @override
  String get authEnterpriseWarning =>
      'Siri ya mteja hutoa ufikiaji wa programu nzima. Tumia usajili maalum wa programu wenye ruhusa chache kabisa, badilisha siri mara kwa mara na toa idhini ya msimamizi kwa ruhusa za programu.';

  @override
  String get credentialsSectionTitle => 'Kitambulisho cha kuingia';

  @override
  String get saveCredentialsTitle =>
      'Hifadhi kitambulisho cha kuingia kwenye kifaa hiki';

  @override
  String get saveCredentialsBody =>
      'Huhifadhi jina la mtumiaji, nenosiri au siri ya mteja kwa usimbaji fiche kwenye keychain au keystore ya mfumo ili usilazimike kuviandika tena. Imezimwa kwa chaguo-msingi.';

  @override
  String get savedCredentialsPresent =>
      'Kitambulisho cha kuingia kimehifadhiwa kwenye kifaa hiki.';

  @override
  String get savedCredentialsNone =>
      'Hakuna kitambulisho cha kuingia kilichohifadhiwa.';

  @override
  String get deleteCredentials => 'Futa kitambulisho kilichohifadhiwa';

  @override
  String get credentialsDeleted =>
      'Kitambulisho cha kuingia kilichohifadhiwa kimefutwa.';

  @override
  String get languageSectionTitle => 'Lugha';

  @override
  String authMethodLabel(Object method) {
    return 'Uthibitishaji: $method';
  }

  @override
  String get changeAuth => 'Badilisha';

  @override
  String get authInteractiveShort => 'Kuingia kwa mtumiaji';

  @override
  String get authPasswordShort => 'Jina la mtumiaji na nenosiri';

  @override
  String get authEnterpriseShort => 'Programu ya biashara';

  @override
  String get usernameLabel => 'Jina la mtumiaji (UPN)';

  @override
  String get passwordLabel => 'Nenosiri';

  @override
  String get clientSecretLabel => 'Thamani ya siri ya mteja';

  @override
  String get showSecret => 'Onyesha';

  @override
  String get hideSecret => 'Ficha';

  @override
  String get loginIntroPassword =>
      'Ingia kwa akaunti yako ya kazi ya Microsoft. Tenant hupatikana kutoka kwenye jina lako la mtumiaji. Nenosiri hutumwa moja kwa moja kwa Microsoft na huhifadhiwa tu ukiwasha uhifadhi katika Mipangilio.';

  @override
  String get loginIntroEnterprise =>
      'Unganisha kwa usajili wa programu yako ya biashara. Siri ya mteja hutumwa moja kwa moja kwa Microsoft na huhifadhiwa tu ukiwasha uhifadhi katika Mipangilio.';

  @override
  String get clientSecretNotePassword =>
      'Hutumia mteja wa umma wa Microsoft Intune PowerShell, kama Windows Autopilot Companion ya awali. Hakuna MFA. Programu hupokea ruhusa zilizokabidhiwa pekee.';

  @override
  String get clientSecretNoteEnterprise =>
      'Inahitaji usajili wa programu wenye ruhusa za programu na idhini ya msimamizi. Programu hufanya kazi bila mtumiaji aliyeingia.';

  @override
  String get signInEnterprise => 'Unganisha na programu ya biashara';

  @override
  String enterpriseUser(Object clientId) {
    return 'Programu ya biashara $clientId';
  }

  @override
  String get rememberNote =>
      'Kitambulisho cha kuingia huhifadhiwa kwa usalama baada ya kuingia kwa mafanikio (angalia Mipangilio).';

  @override
  String get msgBiometricUnsupported =>
      'Kifaa hiki hakina alama ya kidole, uso wala kufuli ya skrini ambayo programu inaweza kutumia.';

  @override
  String get msgBiometricNotEnrolled =>
      'Hakuna alama ya kidole, uso wala kufuli ya skrini iliyosanidiwa kwenye kifaa hiki. Sanidi moja kwanza katika mipangilio ya kifaa.';

  @override
  String get msgBiometricFailed =>
      'Utambulisho haukuweza kuthibitishwa. Tafadhali jaribu tena.';

  @override
  String get msgBiometricLockedOut =>
      'Majaribio mengi yameshindwa. Subiri kidogo au fungua kifaa kwa PIN yake, kisha ujaribu tena.';

  @override
  String get appProtectionSectionTitle => 'Ulinzi wa programu';

  @override
  String get appLockTitle => 'Fungua kwa kibayometriki';

  @override
  String get appLockBody =>
      'Alama ya kidole, uso au PIN ya kifaa inahitajika ili kufungua programu. Kitambulisho cha kuingia kilichohifadhiwa hubaki kimefungiwa hadi utakapofungua programu.';

  @override
  String get appLockEnableReason =>
      'Thibitisha utambulisho wako ili kuwasha kufuli ya programu';

  @override
  String get appLockDisableReason =>
      'Thibitisha utambulisho wako ili kuzima kufuli ya programu';

  @override
  String get appLockEnabledNote => 'Kufuli ya programu imewashwa.';

  @override
  String get appLockDisabledNote => 'Kufuli ya programu imezimwa.';

  @override
  String get appLockTimeoutTitle => 'Funga programu';

  @override
  String get lockTimeoutImmediately => 'Mara moja unapoondoka kwenye programu';

  @override
  String get lockTimeoutOneMinute => 'Baada ya dakika 1';

  @override
  String get lockTimeoutFiveMinutes => 'Baada ya dakika 5';

  @override
  String get lockTimeoutFifteenMinutes => 'Baada ya dakika 15';

  @override
  String get saveCredentialsLockHint =>
      'Kidokezo: washa kufuli ya programu chini ya \"Ulinzi wa programu\" ili kitambulisho cha kuingia kilichohifadhiwa kitumike tu baada ya kufungua programu.';

  @override
  String get lockTitle => 'Programu imefungwa';

  @override
  String get lockBody =>
      'Thibitisha utambulisho wako ili kufungua programu na kitambulisho chako cha kuingia kilichohifadhiwa.';

  @override
  String get lockUnlockButton => 'Fungua';

  @override
  String get lockUnlockReason => 'Fungua Autopilot Companion App';

  @override
  String get lockResetLink => 'Huwezi kufungua? Weka upya programu';

  @override
  String get lockResetTitle => 'Kuweka upya programu?';

  @override
  String get lockResetBody =>
      'Hii inafuta kitambulisho cha kuingia kilichohifadhiwa pamoja na vitambulisho vya tenant na programu vilivyohifadhiwa, na kuzima kufuli ya programu. Lugha na njia ya kuingia hubaki.';

  @override
  String get lockResetConfirm => 'Futa data na uweke upya';

  @override
  String get loginAppTitle =>
      'Programu ya Companion ya Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Tafuta vifaa vya Windows Autopilot kwa msimbo wa QR au msimbopau na uvitayarishe kwa pre-provisioning (white glove): jina la kifaa, group tag na mtumiaji aliyegawiwa.';

  @override
  String get loginRefsTitle => 'Msingi wake';

  @override
  String get loginRefsIntro =>
      'Mrithi wa programu ya mfano ya Xamarin kutoka Microsoft, iliyopanuliwa kwa mawazo kutoka toleo la Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (programu ya mfano ya Microsoft, iliyohifadhiwa kwenye kumbukumbu)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Programu huru ya Carecon. Haihusiani na Microsoft, haijaidhinishwa wala kudhaminiwa nayo. Microsoft, Intune, Windows na Entra ni alama za biashara za kundi la kampuni za Microsoft.';

  @override
  String get openInBrowser => 'Fungua kwenye kivinjari';

  @override
  String get navApps => 'Programu';

  @override
  String get appsTitle => 'Utafutaji wa programu za Intune';

  @override
  String get appsIntro =>
      'Weka kitambulisho cha programu kutoka kwenye kumbukumbu ya Intune Management Extension au sehemu ya jina la programu. Hii inaonyesha programu iliyo nyuma ya kitambulisho, kwa mfano Enrollment Status Page (ESP) inaposhindwa.';

  @override
  String get appsSearchHint => 'Kitambulisho au jina la programu';

  @override
  String get appsSearchAction => 'Tafuta programu';

  @override
  String get appsPaste => 'Bandika kutoka ubaoni';

  @override
  String appsResultCount(Object count) {
    return 'Matokeo: $count';
  }

  @override
  String get appsEmptyTitle => 'Hakuna programu iliyopatikana';

  @override
  String get appsEmptyBody =>
      'Kagua kitambulisho au jina. Akaunti inahitaji ruhusa ya kusoma programu za Intune.';

  @override
  String get appsIdLabel => 'Kitambulisho cha programu';

  @override
  String get appsCopyId => 'Nakili kitambulisho cha programu';

  @override
  String get appsIdCopied => 'Kitambulisho cha programu kimenakiliwa.';

  @override
  String get appsAssigned => 'Imegawiwa';

  @override
  String get appsNotAssigned => 'Haijagawiwa';

  @override
  String appsPublisher(Object publisher) {
    return 'Mchapishaji: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Iliundwa: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Ilibadilishwa: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Weka kitambulisho cha programu (GUID) au angalau herufi mbili za jina la programu.';

  @override
  String get msgIntuneAppNotFound =>
      'Hakuna programu ya Intune yenye kitambulisho hiki iliyopatikana.';

  @override
  String get msgInvalidAppId =>
      'Kitambulisho cha programu si sahihi. Hakuna ombi lililotumwa.';

  @override
  String get groupTagsLoading => 'Inapakia group tag kutoka Intune …';

  @override
  String get groupTagsReload => 'Pakia upya group tag';

  @override
  String get groupTagHelper =>
      'Ni group tag zinazotumika tayari katika Intune pekee ndizo zinazoweza kuchaguliwa. Tag mpya inahitaji uthibitisho wako.';

  @override
  String get groupTagAddNew => 'Ongeza group tag mpya …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (mpya)';
  }

  @override
  String get groupTagNewTitle => 'Group tag mpya';

  @override
  String get groupTagNewLabel => 'Jina la group tag mpya';

  @override
  String get groupTagNewContinue => 'Endelea';

  @override
  String get groupTagConfirmTitle => 'Kuunda group tag mpya?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” bado haitumiki na kifaa chochote cha Autopilot katika tenant hii. Itaundwa utakapohifadhi mabadiliko. Kagua tahajia, kwa sababu vikundi vinavyobadilika na ugawaji wa Autopilot hutegemea tag hiyo.';
  }

  @override
  String get groupTagConfirmAction => 'Unda tag';
}
