// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get cancel => 'Annuler';

  @override
  String get tryAgain => 'Réessayer';

  @override
  String get languageTooltip => 'Langue';

  @override
  String get languageSystem => 'Par défaut du système';

  @override
  String get demoWorkspaceName => 'Espace de travail de démonstration';

  @override
  String get noticeDismiss => 'Fermer';

  @override
  String get brandLogoLabel => 'Logo Autopilot Companion';

  @override
  String get privacyButton => 'Confidentialité';

  @override
  String get privacyTitle => 'Confidentialité et données de l’application';

  @override
  String get privacyBody =>
      'L’appareil photo est utilisé uniquement dans le scanner. Les images sont traitées sur l’appareil et ne sont jamais envoyées à Carecon ni à Microsoft. Les captures de la caméra Windows sont supprimées du dossier temporaire de l’application après le décodage.\n\nLes identifiants d’appareil, les noms d’appareil et les attributions d’utilisateurs sont échangés directement avec Microsoft Graph dans le locataire sélectionné pour la tâche de gestion demandée. Il n’y a ni publicité ni télémétrie d’analyse.\n\nL’ID du locataire et l’ID client public sont stockés localement. Les jetons d’accès et les données d’appareil restent uniquement en mémoire. « Terminer la session de l’application » les supprime, mais ne vous déconnecte ni de Windows ni de votre compte Microsoft dans le navigateur.\n\nUniquement si vous activez « Enregistrer les identifiants » dans les paramètres, votre nom d’utilisateur, votre mot de passe ou votre secret client sont stockés chiffrés dans le trousseau ou le magasin de clés de cet appareil. Vous pouvez les supprimer à tout moment dans les paramètres.\n\nSi vous activez le verrouillage de l’application dans les paramètres, l’application ne s’ouvre qu’après que votre système d’exploitation vous a vérifié par empreinte digitale, reconnaissance faciale ou code PIN de l’appareil. L’application ne reçoit ni ne stocke jamais de données biométriques.\n\nL’application ne crée pas de comptes utilisateur. Les comptes professionnels sont gérés et supprimés par votre organisation. Microsoft peut journaliser les événements de connexion et de gestion selon les stratégies de votre locataire.';

  @override
  String get privacyLicenses => 'Licences open source';

  @override
  String get privacyClose => 'Compris';

  @override
  String get loginHeroChip => 'PRÉ-PROVISIONNEMENT, RÉINVENTÉ';

  @override
  String get loginHeroTitle => 'Scanner.\nConfigurer.\nDéployer.';

  @override
  String get loginHeroSubtitle =>
      'Du code QR White Glove à la bonne configuration de l’appareil. Un flux de travail clair pour votre équipe informatique.';

  @override
  String get chipQrBarcode => 'QR et code-barres';

  @override
  String get loginTitle => 'Votre locataire.\nVotre espace de travail.';

  @override
  String get loginIntro =>
      'Connectez-vous avec votre compte professionnel Microsoft. En toute sécurité dans le navigateur système, avec prise en charge de MFA.';

  @override
  String get tenantIdLabel => 'ID de l’annuaire (locataire)';

  @override
  String get clientIdLabel => 'ID de l’application (client)';

  @override
  String get clientSecretNote =>
      'Aucune inscription d’application nécessaire : l’application utilise le client public Microsoft Graph Command Line Tools de Microsoft. Votre mot de passe et MFA sont saisis uniquement sur la page Microsoft. Ne saisissez jamais de secret client.';

  @override
  String get signingIn => 'Connexion en cours …';

  @override
  String get signInButton => 'Se connecter avec Microsoft';

  @override
  String get exploreDemo => 'Découvrir la démo hors ligne';

  @override
  String get clearConfig => 'Effacer la configuration';

  @override
  String get accountFallback => 'Compte Microsoft';

  @override
  String get navWorkspace => 'Espace de travail';

  @override
  String get navConnection => 'Connexion';

  @override
  String get endSessionTooltip =>
      'Terminer la session de l’application (ne vous déconnecte pas de Windows)';

  @override
  String get demoBanner =>
      'DÉMO • Données fictives uniquement. Aucune connexion à Microsoft. Les modifications restent en mémoire jusqu’à votre sortie de cet espace de travail de démonstration.';

  @override
  String get metricDevicesLoaded => 'Appareils chargés';

  @override
  String get metricLoadedMore => 'Chargés • d’autres disponibles';

  @override
  String get metricOnDevice => 'Traité sur l’appareil';

  @override
  String get metricOffline => 'Hors ligne';

  @override
  String get metricDelegated => 'Accès délégué';

  @override
  String get devicesTitle => 'Appareils Autopilot';

  @override
  String get reloadDevices => 'Recharger les appareils';

  @override
  String get searchSerialHint => 'Rechercher un numéro de série';

  @override
  String get emptyDevicesTitle => 'Aucun appareil trouvé';

  @override
  String get emptyDevicesError => 'Impossible de charger les appareils';

  @override
  String get emptyDevicesBody =>
      'Recherchez par numéro de série ou scannez le code QR de pré-provisionnement (White Glove).';

  @override
  String get noGroupTag => 'Aucune balise de groupe';

  @override
  String get loadMoreDevices => 'Charger plus d’appareils';

  @override
  String get heroKicker => 'PRÊT POUR LE CLIENT SUIVANT';

  @override
  String get heroHeadline => 'Un scan.\nTout au bon endroit.';

  @override
  String get heroBody =>
      'Identifiez l’appareil, vérifiez l’attribution, ajustez la configuration.\nVotre flux de pré-provisionnement sans détour.';

  @override
  String get scanDeviceCode => 'Scanner le code de l’appareil';

  @override
  String get connectionTitle => 'Connexion et transparence';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Locataire : $tenant\nCompte : $account';
  }

  @override
  String get connectionBody =>
      'Autopilot est la source du nom d’appareil prévu, de la balise de groupe et de l’utilisateur Autopilot. Entra ID et Intune sont lus séparément. Les modifications effectuées ici ne renomment pas les appareils Windows déjà gérés et ne changent pas l’utilisateur principal Intune.\n\nPendant la phase de pré-provisionnement, les enregistrements Entra et Intune peuvent encore être absents. L’application ne démarre jamais de déploiement, de réinitialisation (reseal) ni de redémarrage.';

  @override
  String get showPrivacyNotice => 'Afficher l’avis de confidentialité';

  @override
  String get findDeviceTitle => 'Rechercher l’appareil à partir du code';

  @override
  String get findDeviceIntro =>
      'Le code n’effectue aucune modification. Recherche dans le locataire actuellement connecté :';

  @override
  String findAutopilotId(Object id) {
    return 'ID Autopilot : $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Numéro de série : $serial';
  }

  @override
  String get notIncluded => 'Non inclus';

  @override
  String findTenant(Object tenant) {
    return 'Locataire : $tenant';
  }

  @override
  String get findDeviceAction => 'Rechercher l’appareil';

  @override
  String get configureDevice => 'Configurer l’appareil';

  @override
  String get reloadState => 'Recharger l’état';

  @override
  String get demoDeviceBanner => 'DÉMO • Aucun appareil réel n’est modifié.';

  @override
  String get newClient => 'Nouveau client';

  @override
  String serialShort(Object serial) {
    return 'N° de série $serial';
  }

  @override
  String get discardDraftTitle => 'Abandonner le brouillon ?';

  @override
  String get reloadDiscardBody =>
      'Le rechargement supprime vos saisies non enregistrées.';

  @override
  String get leaveDiscardBody =>
      'Les saisies non enregistrées sont supprimées à la sortie.';

  @override
  String get confirmDemo => 'Appliquer dans la démo';

  @override
  String get confirmChange => 'Confirmer la modification';

  @override
  String get reloadedDemo =>
      'Données relues depuis la démo. Les modifications dans le cloud peuvent apparaître avec un délai. Veuillez vérifier les valeurs cibles.';

  @override
  String get reloadedCloud =>
      'Données relues depuis Microsoft. Les modifications dans le cloud peuvent apparaître avec un délai. Veuillez vérifier les valeurs cibles.';

  @override
  String get saveConfirmTitle => 'Modifier la configuration Autopilot ?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Appareil : $serial\nID Autopilot : $id\n\nNom prévu : $oldName → $newName\nBalise de groupe : $oldTag → $newTag\n\nCela modifie la configuration Autopilot, et non le nom actuel d’un appareil Windows déjà géré. Les profils et les attributions de groupes peuvent changer en raison d’une nouvelle balise de groupe.';
  }

  @override
  String get saveDoneDemo =>
      'Modification de démonstration appliquée. Rechargez pour voir l’état actuel.';

  @override
  String get saveDoneCloud =>
      'Microsoft a accepté la demande de modification (HTTP 204). Cela ne confirme pas encore que le déploiement et les profils l’ont prise en compte. Veuillez recharger après une courte attente.';

  @override
  String get assignRemoveTitle => 'Supprimer l’attribution Autopilot ?';

  @override
  String get assignTitle => 'Attribuer l’utilisateur Autopilot ?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Appareil : $serial\n\nActuel : $current\nNouveau : $next\n\nCette action modifie uniquement l’utilisateur Autopilot, pas l’utilisateur principal Intune ni le propriétaire de l’appareil Entra.';
  }

  @override
  String get notAssignedShort => 'Non attribué';

  @override
  String get noAssignmentShort => 'Aucune attribution';

  @override
  String get assignDoneDemo =>
      'Demande d’attribution enregistrée dans la démo. Veuillez recharger et vérifier l’état.';

  @override
  String get assignDoneCloud =>
      'Demande d’attribution acceptée par Microsoft. Veuillez recharger et vérifier l’état.';

  @override
  String get scanNameTitle => 'Scanner le nom de l’appareil';

  @override
  String get useScannedNameTitle => 'Utiliser le nom scanné ?';

  @override
  String useScannedNameBody(Object name) {
    return 'Nouveau brouillon : $name\n\nAucune modification dans le cloud pour l’instant.';
  }

  @override
  String get autopilotConfigTitle => 'Configuration Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Valeurs cibles pour le déploiement. Le numéro de série et l’ID matériel restent inchangés.';

  @override
  String get plannedNameLabel => 'Nom d’appareil Windows prévu';

  @override
  String get plannedNameHelper =>
      'Vide = nommage selon le profil de déploiement';

  @override
  String get scanNameTooltip =>
      'Lire le nom de l’appareil depuis le code QR / code-barres';

  @override
  String get groupTagLabel => 'Balise de groupe';

  @override
  String get reviewSave => 'Vérifier et enregistrer les modifications';

  @override
  String get reloadCloudState => 'Recharger l’état du cloud';

  @override
  String get autopilotUserTitle => 'Utilisateur Autopilot';

  @override
  String get noDisplayName => 'Aucun nom d’affichage attribué';

  @override
  String get noUserAssigned => 'Aucun utilisateur attribué';

  @override
  String get selectUser => 'Sélectionner un utilisateur';

  @override
  String get removeAssignment => 'Supprimer l’attribution';

  @override
  String get identityTitle => 'Identité et état de gestion actuel';

  @override
  String get labelAutopilotId => 'ID Autopilot';

  @override
  String get labelSerialReadOnly => 'Numéro de série (lecture seule)';

  @override
  String get labelEnrollmentState => 'État d’inscription';

  @override
  String contextNotLoaded(Object error) {
    return 'Données Intune/Entra non entièrement chargées : $error';
  }

  @override
  String get noIntuneRecord =>
      'Aucun enregistrement Intune pour l’instant, ou l’enregistrement lié a été supprimé. Cela peut être normal pendant le pré-provisionnement.';

  @override
  String get labelCurrentName => 'Nom actuel';

  @override
  String get labelOs => 'Système d’exploitation';

  @override
  String get labelCompliance => 'Conformité';

  @override
  String get labelLastSync => 'Dernière synchronisation';

  @override
  String get labelIntuneUser => 'Utilisateur Intune';

  @override
  String get noEntraIdentity =>
      'Aucune identité d’appareil Entra trouvée pour l’instant.';

  @override
  String get labelDisplayName => 'Nom d’affichage';

  @override
  String get labelDeviceId => 'ID de l’appareil';

  @override
  String get labelJoinType => 'Type de jointure';

  @override
  String get labelEnabled => 'Activé';

  @override
  String get pickerTitle => 'Rechercher des utilisateurs dans le locataire';

  @override
  String get pickerLabel => 'Nom ou UPN (début)';

  @override
  String get pickerLimit =>
      '25 résultats au maximum. Affinez la recherche si nécessaire.';

  @override
  String get pickerSearch => 'Rechercher';

  @override
  String get scanCodeTitle => 'Scanner un code';

  @override
  String get scanNotice =>
      'L’appareil photo ne démarre qu’après votre autorisation. Les codes QR et les codes-barres sont décodés sur cet appareil. Aucune photo n’est envoyée et aucune modification n’est appliquée automatiquement.';

  @override
  String get startCamera => 'Démarrer l’appareil photo';

  @override
  String get captureDecode => 'Capturer et décoder';

  @override
  String get stopCamera => 'Arrêter l’appareil photo';

  @override
  String get importImage => 'Importer une image';

  @override
  String get manualTitle => 'Lecteur matériel ou saisie manuelle';

  @override
  String get manualHint =>
      'Les lecteurs USB et Bluetooth saisissent dans ce champ et terminent généralement par Entrée.';

  @override
  String get codeContentLabel => 'Contenu du code';

  @override
  String get codeContentHint =>
      'Numéro de série, nom d’appareil ou texte du code QR';

  @override
  String get useText => 'Utiliser le texte';

  @override
  String get cameraPreview => 'Aperçu de l’appareil photo';

  @override
  String get cameraOff => 'L’appareil photo est désactivé';

  @override
  String get imageTypeLabel => 'Image du code';

  @override
  String get statusUnauthorized =>
      'Session expirée. Veuillez vous reconnecter.';

  @override
  String get statusForbidden =>
      'Autorisation manquante. Vérifiez le consentement administrateur, le rôle Intune et la licence.';

  @override
  String get statusNotFound =>
      'Appareil introuvable. Vérifiez le code et le locataire actif.';

  @override
  String get statusConflict =>
      'Conflit avec une autre modification. Rechargez l’appareil.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft limite les requêtes. Réessayez dans $seconds secondes.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft limite les requêtes. Réessayez dans quelques secondes.';

  @override
  String get statusRejected =>
      'Microsoft Graph a rejeté la requête. Rechargez avant de réessayer les modifications.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status : $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' ID de requête : $requestId';
  }

  @override
  String get msgGuidInvalid => 'Veuillez saisir un GUID valide.';

  @override
  String get msgDeviceNameInvalid =>
      '1 à 15 caractères : lettres, chiffres, trait d’union ; pas uniquement des chiffres.';

  @override
  String get msgGroupTagTooLong => 'Balise de groupe : 128 caractères maximum.';

  @override
  String get msgNoControlCharacters =>
      'Les caractères de contrôle ne sont pas autorisés.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Les caractères de contrôle ne sont pas autorisés.';

  @override
  String get msgScanEmpty => 'Veuillez saisir ou scanner un code.';

  @override
  String get msgScanTooLarge => 'Le code est trop volumineux (16 Ko max.).';

  @override
  String get msgPickerQueryTooShort =>
      'Veuillez saisir au moins deux caractères.';

  @override
  String get msgSearchTooShort =>
      'Saisissez au moins deux caractères pour lancer la recherche.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Le code est vide ou trop volumineux (16 Ko max.).';

  @override
  String get msgMultiBlockUnsupported =>
      'Les codes QR multiblocs ne sont pas pris en charge. Scannez plutôt le numéro de série.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Champ non valide dans le code de l’appareil : $field.';
  }

  @override
  String get msgZtdIdInvalid => 'Le ZtdId du code QR n’est pas un GUID valide.';

  @override
  String get msgTenantIdInvalid =>
      'Le TenantId du code QR n’est pas un GUID valide.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Aucun ZtdId, SerialNumber ou DeviceName trouvé dans le code QR.';

  @override
  String get msgTextCodeInvalid =>
      'Le code texte est trop long ou contient des caractères de contrôle.';

  @override
  String get msgUrlRejected =>
      'Les adresses web ne sont pas des codes d’appareil et ne sont jamais ouvertes.';

  @override
  String get msgJsonInvalid => 'Le code QR ne contient pas de JSON valide.';

  @override
  String get msgJsonObjectRequired =>
      'Un code d’appareil doit contenir un objet JSON.';

  @override
  String get msgTenantMismatch =>
      'Ce code QR appartient à un autre locataire. Aucune requête n’a été envoyée.';

  @override
  String get msgNameOnlyCode =>
      'Le code ne contient qu’un nom d’appareil. Veuillez scanner un numéro de série ou un code de pré-provisionnement.';

  @override
  String get msgNoNameInCode =>
      'Aucun nom d’appareil dans ce code. Veuillez scanner une étiquette de nom.';

  @override
  String get msgGuidsRequired =>
      'L’ID du locataire et l’ID client doivent être des GUID valides.';

  @override
  String get msgInvalidCallback => 'Adresse de rappel de connexion non valide.';

  @override
  String get msgBrowserNotOpened =>
      'Impossible d’ouvrir le navigateur système.';

  @override
  String get msgSignInExpired => 'La connexion a expiré.';

  @override
  String get msgSignInUnmatched =>
      'La réponse de connexion n’a pas pu être associée.';

  @override
  String msgSignInRejected(Object error) {
    return 'Connexion Microsoft rejetée : $error. Vérifiez le locataire, les autorisations et l’accès conditionnel (Conditional Access).';
  }

  @override
  String get msgNoAuthCode =>
      'Microsoft n’a renvoyé aucun code d’autorisation.';

  @override
  String get msgSignInDiscarded => 'Cette connexion a été abandonnée.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Connexion annulée ou erreur du navigateur ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'Aucune connexion réseau pour la connexion.';

  @override
  String get msgSignInUnreachable => 'La connexion Microsoft est inaccessible.';

  @override
  String get msgSignInTimeout => 'La connexion Microsoft a expiré.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Échec de la demande de jeton (HTTP $status). Reconnectez-vous et vérifiez le consentement administrateur.';
  }

  @override
  String get msgTokenInvalid =>
      'Réponse de jeton non valide de la part de Microsoft.';

  @override
  String get msgTokenIncomplete =>
      'Réponse de jeton incomplète de la part de Microsoft.';

  @override
  String get msgSessionExpired =>
      'La session a expiré. Veuillez vous reconnecter.';

  @override
  String get msgSessionEnded =>
      'La session de l’application est déjà terminée.';

  @override
  String get msgRenewNoNetwork =>
      'Aucune connexion pour renouveler la connexion.';

  @override
  String get msgRenewUnreachable =>
      'Service de connexion inaccessible. Réessayez.';

  @override
  String get msgRenewTimeout => 'Le renouvellement de la session a expiré.';

  @override
  String get msgSignInResponseInvalid =>
      'La réponse de connexion n’était pas valide. Réessayez.';

  @override
  String get msgConfigLoadFailed =>
      'Impossible de charger la configuration enregistrée. Saisissez à nouveau les ID.';

  @override
  String get msgConfigSaveFailed =>
      'Impossible d’enregistrer la configuration.';

  @override
  String get msgConfigDeleteFailed =>
      'Impossible de supprimer la configuration enregistrée.';

  @override
  String get msgUntrustedEndpoint =>
      'Adresse de continuation Graph non fiable bloquée.';

  @override
  String get msgInvalidDeviceId =>
      'ID d’appareil non valide. Aucune requête n’a été envoyée.';

  @override
  String get msgGraphNoNetwork =>
      'Aucune connexion réseau. Les modifications ne sont pas confirmées ; rechargez avant de réessayer.';

  @override
  String get msgGraphUnreachable =>
      'Graph est inaccessible. Rechargez avant d’enregistrer à nouveau.';

  @override
  String get msgGraphTimeout =>
      'Délai dépassé. Le serveur a peut-être déjà appliqué les modifications. Veuillez recharger.';

  @override
  String get msgGraphUnreadable => 'Impossible de lire la réponse de Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Format de données inattendu de la part de Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Appareil de démonstration introuvable.';

  @override
  String get msgConfigChanged =>
      'La configuration a été modifiée entre-temps. Veuillez recharger et vérifier à nouveau votre brouillon.';

  @override
  String get msgAssignmentChanged =>
      'L’attribution de l’utilisateur a été modifiée entre-temps. Veuillez recharger.';

  @override
  String get msgNoUsersFound => 'Aucun utilisateur trouvé.';

  @override
  String get msgImageFormat => 'Veuillez utiliser une image PNG ou JPEG.';

  @override
  String get msgImageTooLarge =>
      'Image non valide ou trop grande (25 mégapixels max.).';

  @override
  String get msgImageCorrupt =>
      'Le fichier image est corrompu ou non pris en charge.';

  @override
  String get msgImageUnreadable => 'Impossible de lire l’image.';

  @override
  String get msgNoCodeFound =>
      'Aucun code QR ni code-barres lisible trouvé. Rapprochez-vous, évitez les reflets et réessayez.';

  @override
  String get msgCameraNotFound =>
      'Aucun appareil photo trouvé. Utilisez plutôt l’importation d’image.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Appareil photo non disponible ($code).';
  }

  @override
  String get msgImageFileTooLarge =>
      'L’image est trop volumineuse. 20 Mo maximum.';

  @override
  String get msgImageFileUnopenable => 'Impossible d’ouvrir le fichier image.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Sélection d’image non disponible ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Échec de la capture ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Impossible de traiter la capture temporaire.';

  @override
  String get msgCaptureDeleteFailed =>
      'Impossible de supprimer la capture temporaire.   Vérifiez le cache de l’application.';

  @override
  String get msgFieldRequired => 'Ce champ est obligatoire.';

  @override
  String get msgInvalidCredentials =>
      'Nom d’utilisateur ou mot de passe incorrect.';

  @override
  String get msgMfaRequired =>
      'Ce compte nécessite l’authentification multifacteur. Utilisez plutôt \"Connexion utilisateur (navigateur)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Une stratégie d’accès conditionnel (Conditional Access) a bloqué la connexion. Utilisez \"Connexion utilisateur (navigateur)\" ou contactez votre administrateur.';

  @override
  String get msgConsentRequired =>
      'Le consentement pour les autorisations de l’application est manquant. Demandez à votre administrateur d’accorder le consentement de l’administrateur.';

  @override
  String get msgClientSecretInvalid =>
      'Le secret client n’est pas valide. Saisissez la valeur du secret, et non l’ID du secret.';

  @override
  String get msgClientSecretExpired =>
      'Le secret client a expiré. Créez un nouveau secret dans l’inscription de l’application.';

  @override
  String get msgAppNotFound =>
      'L’application de connexion n’est pas disponible dans ce locataire. Demandez à votre administrateur de l’autoriser, ou utilisez la connexion par navigateur avec votre propre inscription d’application.';

  @override
  String get msgTenantNotFound =>
      'Le locataire est introuvable. Vérifiez l’ID du locataire ou le domaine du nom d’utilisateur.';

  @override
  String get msgUsernameInvalid =>
      'Saisissez le nom d’utilisateur sous la forme name@company.com afin que le locataire puisse être déterminé.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Activez \"Autoriser les flux de client public\" dans l’inscription de l’application pour utiliser le nom d’utilisateur et le mot de passe.';

  @override
  String get msgCredentialStoreFailed =>
      'Les identifiants n’ont pas pu être enregistrés ou lus de manière sécurisée sur cet appareil.';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get settingsTooltip => 'Paramètres';

  @override
  String get authSectionTitle => 'Méthode d’authentification';

  @override
  String get authInteractiveTitle => 'Connexion utilisateur (navigateur)';

  @override
  String get authInteractiveBody =>
      'Connectez-vous avec votre compte professionnel Microsoft dans le navigateur système. Prend en charge MFA et Conditional Access. Recommandé.';

  @override
  String get authPasswordTitle => 'Nom d’utilisateur et mot de passe';

  @override
  String get authPasswordBody =>
      'Connectez-vous avec votre nom d’utilisateur et votre mot de passe directement dans l’application. Aucun ID de locataire ni ID d’application n’est nécessaire : le locataire est déterminé à partir de votre nom d’utilisateur.';

  @override
  String get authPasswordWarning =>
      'Microsoft déconseille ce flux. Si le compte exige MFA, l’application poursuit automatiquement avec une connexion par code. Les stratégies d’accès conditionnel (Conditional Access) ou votre organisation peuvent tout de même la bloquer, et l’application Microsoft Graph Command Line Tools doit être autorisée. Utilisez la connexion par navigateur dès que possible.';

  @override
  String get authDeviceCodeTitle => 'Connexion utilisateur avec un code (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Connectez-vous avec votre compte professionnel Microsoft sur n’importe quel appareil, y compris avec l’authentification multifacteur (MFA). Aucun ID de locataire ni ID d’application n’est nécessaire : le locataire est déterminé à partir de votre nom d’utilisateur.';

  @override
  String get authDeviceCodeShort => 'Connexion avec un code (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Saisissez votre nom d’utilisateur. Vous recevez un code court et vous vous connectez sur la page Microsoft, y compris avec l’authentification multifacteur. Votre mot de passe n’est jamais saisi dans cette application.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Utilise le client public Microsoft Graph Command Line Tools. MFA est pris en charge. Certaines organisations bloquent cette méthode de connexion avec Conditional Access.';

  @override
  String get signInDeviceCode => 'Se connecter avec un code';

  @override
  String get deviceCodeDialogTitle => 'Se connecter avec un code';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Ouvrez $url sur n’importe quel appareil et saisissez ce code. Connectez-vous ensuite et confirmez l’authentification multifacteur si elle est demandée.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Ce compte nécessite l’authentification multifacteur ; la connexion se poursuit donc avec un code.';

  @override
  String get deviceCodeOpen => 'Ouvrir la page de connexion';

  @override
  String get deviceCodeCopy => 'Copier le code';

  @override
  String get deviceCodeCopied => 'Code copié.';

  @override
  String get deviceCodeWaiting => 'En attente de la fin de votre connexion …';

  @override
  String get deviceCodeCodeLabel => 'Code de connexion';

  @override
  String get msgDeviceCodeExpired =>
      'Le code a expiré avant la fin de la connexion. Réessayez.';

  @override
  String get msgDeviceCodeDeclined => 'La connexion a été refusée.';

  @override
  String get authEnterpriseTitle => 'Application d’entreprise (secret client)';

  @override
  String get authEnterpriseBody =>
      'Connectez-vous en tant qu’application elle-même avec une inscription d’application et un secret client. Utilise des autorisations d’application sans utilisateur connecté.';

  @override
  String get authEnterpriseWarning =>
      'Le secret client donne un accès à l’échelle de l’application. Utilisez une inscription d’application dédiée avec le moindre privilège, renouvelez régulièrement le secret et accordez le consentement de l’administrateur pour les autorisations d’application.';

  @override
  String get credentialsSectionTitle => 'Identifiants';

  @override
  String get saveCredentialsTitle =>
      'Enregistrer les identifiants sur cet appareil';

  @override
  String get saveCredentialsBody =>
      'Stocke le nom d’utilisateur, le mot de passe ou le secret client chiffrés dans le trousseau ou le magasin de clés du système afin que vous n’ayez pas à les ressaisir. Désactivé par défaut.';

  @override
  String get savedCredentialsPresent =>
      'Des identifiants sont enregistrés sur cet appareil.';

  @override
  String get savedCredentialsNone => 'Aucun identifiant n’est enregistré.';

  @override
  String get deleteCredentials => 'Supprimer les identifiants enregistrés';

  @override
  String get credentialsDeleted =>
      'Les identifiants enregistrés ont été supprimés.';

  @override
  String get languageSectionTitle => 'Langue';

  @override
  String authMethodLabel(Object method) {
    return 'Authentification : $method';
  }

  @override
  String get changeAuth => 'Modifier';

  @override
  String get authInteractiveShort => 'Connexion utilisateur';

  @override
  String get authPasswordShort => 'Nom d’utilisateur et mot de passe';

  @override
  String get authEnterpriseShort => 'Application d’entreprise';

  @override
  String get usernameLabel => 'Nom d’utilisateur (UPN)';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get clientSecretLabel => 'Valeur du secret client';

  @override
  String get showSecret => 'Afficher';

  @override
  String get hideSecret => 'Masquer';

  @override
  String get loginIntroPassword =>
      'Connectez-vous avec votre compte professionnel Microsoft. Le locataire est déterminé à partir de votre nom d’utilisateur. Le mot de passe est envoyé directement à Microsoft et n’est enregistré que si vous activez l’enregistrement dans les paramètres.';

  @override
  String get loginIntroEnterprise =>
      'Connectez-vous avec l’inscription de votre application d’entreprise. Le secret client est envoyé directement à Microsoft et n’est enregistré que si vous activez l’enregistrement dans les paramètres.';

  @override
  String get clientSecretNotePassword =>
      'Utilise le client public Microsoft Graph Command Line Tools de Microsoft, aucune inscription d’application nécessaire. Pas de MFA. L’application ne reçoit que des autorisations déléguées.';

  @override
  String get clientSecretNoteEnterprise =>
      'Nécessite une inscription d’application avec des autorisations d’application et le consentement de l’administrateur. L’application agit sans utilisateur connecté.';

  @override
  String get signInEnterprise => 'Se connecter avec l’application d’entreprise';

  @override
  String enterpriseUser(Object clientId) {
    return 'Application d’entreprise $clientId';
  }

  @override
  String get rememberNote =>
      'Les identifiants sont enregistrés de manière sécurisée après une connexion réussie     (voir les paramètres).';

  @override
  String get msgBiometricUnsupported =>
      'Cet appareil n’a ni empreinte digitale, ni reconnaissance faciale, ni verrouillage d’écran utilisable par l’application.';

  @override
  String get msgBiometricNotEnrolled =>
      'Aucune empreinte digitale, reconnaissance faciale ni verrouillage d’écran n’est configuré sur cet appareil. Configurez-en un d’abord dans les paramètres de l’appareil.';

  @override
  String get msgBiometricFailed =>
      'L’identité n’a pas pu être vérifiée. Veuillez réessayer.';

  @override
  String get msgBiometricLockedOut =>
      'Trop de tentatives échouées. Patientez un instant ou déverrouillez l’appareil avec son code PIN, puis réessayez.';

  @override
  String get appProtectionSectionTitle => 'Protection de l’application';

  @override
  String get appLockTitle => 'Déverrouiller par biométrie';

  @override
  String get appLockBody =>
      'L’empreinte digitale, le visage ou le code PIN de l’appareil est requis pour ouvrir l’application. Les identifiants enregistrés restent verrouillés tant que vous n’avez pas déverrouillé l’application.';

  @override
  String get appLockEnableReason =>
      'Confirmez votre identité pour activer le verrouillage de l’application';

  @override
  String get appLockDisableReason =>
      'Confirmez votre identité pour désactiver le verrouillage de l’application';

  @override
  String get appLockEnabledNote =>
      'Le verrouillage de l’application est activé.';

  @override
  String get appLockDisabledNote =>
      'Le verrouillage de l’application est désactivé.';

  @override
  String get appLockTimeoutTitle => 'Verrouiller l’application';

  @override
  String get lockTimeoutImmediately => 'Dès que je quitte l’application';

  @override
  String get lockTimeoutOneMinute => 'Après 1 minute';

  @override
  String get lockTimeoutFiveMinutes => 'Après 5 minutes';

  @override
  String get lockTimeoutFifteenMinutes => 'Après 15 minutes';

  @override
  String get saveCredentialsLockHint =>
      'Astuce : activez le verrouillage de l’application sous « Protection de l’application » afin que les identifiants enregistrés ne puissent être utilisés qu’après avoir déverrouillé l’application.';

  @override
  String get lockTitle => 'L’application est verrouillée';

  @override
  String get lockBody =>
      'Vérifiez votre identité pour ouvrir l’application et vos identifiants enregistrés.';

  @override
  String get lockUnlockButton => 'Déverrouiller';

  @override
  String get lockUnlockReason => 'Déverrouiller Autopilot Companion App';

  @override
  String get lockResetLink =>
      'Déverrouillage impossible ? Réinitialiser l’application';

  @override
  String get lockResetTitle => 'Réinitialiser l’application ?';

  @override
  String get lockResetBody =>
      'Cette action supprime les identifiants enregistrés ainsi que l’ID du locataire et l’ID de l’application enregistrés, et désactive le verrouillage de l’application. La langue et la méthode de connexion sont conservées.';

  @override
  String get lockResetConfirm => 'Supprimer les données et réinitialiser';

  @override
  String get loginAppTitle =>
      'Application compagnon pour Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Recherchez des appareils Windows Autopilot avec un code QR ou un code-barres et préparez-les pour le pré-provisionnement (White Glove) : nom de l’appareil, balise de groupe et utilisateur attribué.';

  @override
  String get loginRefsTitle => 'Basé sur';

  @override
  String get loginRefsIntro =>
      'Successeur de l’application d’exemple Xamarin de Microsoft, enrichi d’idées issues de la version Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (application d’exemple Microsoft, archivée)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Application indépendante de Carecon. Sans affiliation, approbation ni parrainage de Microsoft. Microsoft, Intune, Windows et Entra sont des marques du groupe de sociétés Microsoft.';

  @override
  String get openInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get navApps => 'Applications';

  @override
  String get appsTitle => 'Recherche d’applications Intune';

  @override
  String get appsIntro =>
      'Saisissez un ID d’application issu du journal Intune Management Extension ou une partie du nom de l’application. Vous voyez ainsi quelle application se cache derrière un ID, par exemple lorsque l’Enrollment Status Page (ESP) échoue.';

  @override
  String get appsSearchHint => 'ID ou nom de l’application';

  @override
  String get appsSearchAction => 'Rechercher des applications';

  @override
  String get appsPaste => 'Coller depuis le presse-papiers';

  @override
  String appsResultCount(Object count) {
    return 'Résultats : $count';
  }

  @override
  String get appsEmptyTitle => 'Aucune application trouvée';

  @override
  String get appsEmptyBody =>
      'Vérifiez l’ID ou le nom. Le compte doit disposer de l’autorisation de lire les applications Intune.';

  @override
  String get appsIdLabel => 'ID de l’application';

  @override
  String get appsCopyId => 'Copier l’ID de l’application';

  @override
  String get appsIdCopied => 'ID de l’application copié.';

  @override
  String get appsAssigned => 'Attribuée';

  @override
  String get appsNotAssigned => 'Non attribuée';

  @override
  String appsPublisher(Object publisher) {
    return 'Éditeur : $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Créée : $date';
  }

  @override
  String appsModified(Object date) {
    return 'Modifiée : $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Saisissez un ID d’application (GUID) ou au moins deux caractères du nom de l’application.';

  @override
  String get msgIntuneAppNotFound =>
      'Aucune application Intune avec cet ID n’a été trouvée.';

  @override
  String get msgInvalidAppId =>
      'ID d’application non valide. Aucune requête n’a été envoyée.';

  @override
  String get groupTagsLoading =>
      'Chargement des balises de groupe depuis Intune …';

  @override
  String get groupTagsReload => 'Recharger les balises';

  @override
  String get groupTagHelper =>
      'Seules les balises de groupe déjà utilisées dans Intune peuvent être sélectionnées. Une nouvelle balise doit être confirmée par vos soins.';

  @override
  String get groupTagAddNew => 'Nouvelle balise …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (nouveau)';
  }

  @override
  String get groupTagNewTitle => 'Nouvelle balise de groupe';

  @override
  String get groupTagNewLabel => 'Nom de la nouvelle balise de groupe';

  @override
  String get groupTagNewContinue => 'Continuer';

  @override
  String get groupTagConfirmTitle => 'Créer une nouvelle balise de groupe ?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '« $tag » n’est pas encore utilisée par un appareil Autopilot de ce tenant. Elle sera créée lors de l’enregistrement des modifications. Vérifiez l’orthographe, car les groupes dynamiques et les attributions Autopilot dépendent de la balise.';
  }

  @override
  String get groupTagConfirmAction => 'Créer la balise';

  @override
  String get navEnroll => 'Inscrire';

  @override
  String get enrollTitle => 'Inscrire de nouveaux appareils';

  @override
  String get enrollIntro =>
      'Enregistrez un tout nouvel appareil dans Windows Autopilot avec son hachage matériel, comme avec Get-WindowsAutopilotInfo -Online, et attendez que tout soit prêt.';

  @override
  String get enrollGuideTitle => 'Pas à pas';

  @override
  String get enrollStep1Title =>
      'Ouvrir une fenêtre de commande sur le nouvel appareil';

  @override
  String get enrollStep1Body =>
      'Pendant la configuration de Windows (OOBE), appuyez sur Shift+F10, puis tapez powershell et appuyez sur Entrée. Sur un appareil déjà en service, ouvrez Windows PowerShell en tant qu’administrateur.';

  @override
  String get enrollStep2Title => 'Installer le script';

  @override
  String get enrollStep2Body =>
      'Exécutez cette commande. Elle installe la version communautaire de Get-WindowsAutopilotInfo, qui peut afficher le hachage matériel sous forme de codes QR.';

  @override
  String get enrollStep3Title => 'Générer le hachage matériel';

  @override
  String get enrollStep3Body =>
      'Exécutez le script avec -QRCode. Il lit le hachage matériel et l’affiche sous forme d’une série de codes QR sur l’écran du nouvel appareil. La balise de groupe, l’utilisateur principal, le nom de l’appareil et les groupes sont des paramètres facultatifs ; vous pouvez aussi les choisir dans l’application.';

  @override
  String get enrollStep4Title => 'Scanner le hachage matériel';

  @override
  String get enrollStep4Body =>
      'Touchez « Scanner le hachage matériel » et dirigez la caméra vers les codes QR. L’ordre n’a pas d’importance. Vous pouvez aussi importer le fichier CSV de Get-WindowsAutopilotInfo ou coller son texte.';

  @override
  String get enrollStep5Title =>
      'Attribuer la balise de groupe, l’utilisateur principal et les groupes';

  @override
  String get enrollStep5Body =>
      'Vérifiez ce que les codes QR ont fourni et choisissez la balise de groupe, l’utilisateur principal et les groupes du nouvel appareil. Ajoutez ensuite l’appareil à la file d’attente. Répétez les étapes 3 à 5 pour chaque autre appareil.';

  @override
  String get enrollStep6Title => 'Lancer la file d’attente et attendre la fin';

  @override
  String get enrollStep6Body =>
      'Lancez la file d’attente. L’application importe tous les appareils en même temps, attend qu’ils soient enregistrés et applique vos choix. La file d’attente affiche l’état de chaque appareil. Vous pouvez ignorer l’attente ou quitter la page ; les inscriptions se poursuivent tant que l’application reste ouverte. Cela prend généralement quelques minutes.';

  @override
  String get enrollStep7Title => 'Redémarrer et poursuivre avec Autopilot';

  @override
  String get enrollStep7Body =>
      'Lorsque la file d’attente indique qu’un appareil est prêt, redémarrez-le et poursuivez le déploiement Autopilot.';

  @override
  String get enrollCopy => 'Copier';

  @override
  String get enrollCopied => 'Copié dans le presse-papiers.';

  @override
  String get enrollScanButton => 'Scanner le hachage matériel';

  @override
  String get enrollDemoSample =>
      'Utiliser un hachage matériel d’exemple (démo)';

  @override
  String get hashScanTitle => 'Scanner le hachage matériel';

  @override
  String get hashScanNotice =>
      'Dirigez la caméra vers les codes QR du nouvel appareil. Chaque code est une partie du hachage matériel. L’ordre n’a pas d’importance et les codes répétés sont ignorés.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Partie $received sur $total';
  }

  @override
  String get hashWaitingFirst => 'En attente du premier code …';

  @override
  String get hashImportCsv => 'Importer un fichier CSV';

  @override
  String get hashCsvTypeLabel => 'Fichier CSV ou texte';

  @override
  String get hashManualHint =>
      'Ou collez le texte CSV de Get-WindowsAutopilotInfo, ou le texte d’un code.';

  @override
  String get hashManualLabel => 'Données du hachage matériel';

  @override
  String get enrollNewDeviceTitle => 'Nouvel appareil';

  @override
  String get enrollSerialLabel => 'Numéro de série';

  @override
  String enrollHashLength(Object length) {
    return 'Hachage matériel : $length caractères';
  }

  @override
  String get enrollSettingsIntro =>
      'Choisissez ce que reçoit l’appareil. Tout est facultatif. Les valeurs issues des codes QR sont déjà renseignées.';

  @override
  String enrollPlannedName(Object name) {
    return 'Nom d’appareil prévu : $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'La balise de groupe « $tag » issue des codes QR n’est pas encore utilisée dans ce tenant.';
  }

  @override
  String get enrollTagFromCodeAction => 'Vérifier la nouvelle balise';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Introuvable dans ce tenant, veuillez choisir à nouveau : $items';
  }

  @override
  String get enrollUserTitle => 'Utilisateur principal';

  @override
  String get enrollUserNone => 'Aucun utilisateur principal';

  @override
  String get enrollGroupsTitle => 'Groupes';

  @override
  String get enrollGroupsHelp =>
      'L’appareil est ajouté à ces groupes de sécurité une fois enregistré. Les groupes à appartenance dynamique ne sont pas proposés.';

  @override
  String get enrollNoGroups => 'Aucun groupe sélectionné';

  @override
  String get enrollAddGroup => 'Ajouter un groupe';

  @override
  String get enrollRemoveGroup => 'Retirer le groupe';

  @override
  String get groupPickerTitle => 'Rechercher des groupes dans le tenant';

  @override
  String get groupPickerLabel => 'Nom du groupe (début)';

  @override
  String get groupPickerLimit =>
      '25 résultats au maximum. Affinez la recherche si nécessaire.';

  @override
  String get enrollStart => 'Ajouter à la file';

  @override
  String get enrollConfirmTitle => 'Lancer l’inscription ?';

  @override
  String get enrollConfirmAction => 'Lancer';

  @override
  String get enrollStepCheck =>
      'Vérifier que l’appareil n’est pas encore enregistré';

  @override
  String get enrollStepImport => 'Importer le hachage matériel';

  @override
  String get enrollStepRegister => 'Attendre l’enregistrement Autopilot';

  @override
  String get enrollStepGroupTag =>
      'Définir la balise de groupe et le nom d’appareil prévu';

  @override
  String get enrollStepUser => 'Attribuer l’utilisateur principal';

  @override
  String get enrollStepGroups => 'Ajouter l’appareil aux groupes';

  @override
  String get enrollStepProfile => 'Attendre le profil de déploiement';

  @override
  String get enrollStatusWaiting => 'En attente';

  @override
  String get enrollStatusRunning => 'En cours';

  @override
  String get enrollStatusDone => 'Terminé';

  @override
  String get enrollStatusFailed => 'Échec';

  @override
  String get enrollStatusSkipped => 'Ignoré';

  @override
  String get enrollSkipWait => 'Ne plus attendre';

  @override
  String get enrollIncompleteTitle => 'Inscription terminée avec des problèmes';

  @override
  String get enrollIncompleteBody =>
      'Ouvrez les appareils qui demandent votre attention et vérifiez les étapes marquées comme échouées. Un appareil est peut-être tout de même enregistré ; vous pouvez terminer le reste sur sa page d’appareil.';

  @override
  String get enrollOpenDevice => 'Ouvrir la page de l’appareil';

  @override
  String get enrollWaitAgain => 'Attendre à nouveau le profil';

  @override
  String get msgHashFormatInvalid =>
      'Il ne s’agit pas de données de hachage matériel de Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'Le numéro de série est absent ou invalide dans les données du hachage matériel.';

  @override
  String get msgHashDataInvalid =>
      'Le hachage matériel est incomplet ou ne contient pas de données Base64 valides.';

  @override
  String get msgHashPartInvalid =>
      'Ce code QR n’est pas une partie valide d’un hachage matériel.';

  @override
  String get msgHashPartsMismatch =>
      'Les parties scannées ne correspondent pas. Scannez à nouveau la série depuis le début.';

  @override
  String get msgNoGroupsFound => 'Aucun groupe trouvé.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'Un appareil portant le numéro de série $serial est déjà enregistré dans Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft a rejeté le hachage matériel : $error (code $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'Cela a pris trop de temps. L’importation peut encore aboutir en arrière-plan ; consultez la liste des appareils plus tard.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'L’appareil n’a pas pu être ajouté au groupe « $group ». Les groupes dynamiques ne peuvent pas recevoir de membres directement.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'L’objet appareil Entra n’existe pas encore, aucun groupe n’a donc pu être attribué. Ajoutez les groupes plus tard.';

  @override
  String get groupAccessTitle => 'Ajouter de nouveaux appareils aux groupes';

  @override
  String get groupAccessBody =>
      'La connexion par navigateur demande en plus les autorisations Group.Read.All et GroupMember.ReadWrite.All. Elles nécessitent le consentement de l’administrateur ; sans lui, la connexion est bloquée. Les autres méthodes de connexion utilisent les autorisations de l’inscription d’application.';

  @override
  String get navRecent => 'Récents';

  @override
  String get enrollQueueTitle => 'File d’attente d’inscription';

  @override
  String get enrollQueueIntro =>
      'Scannez plusieurs appareils et ajoutez-les à la file d’attente, puis lancez-les tous en une fois. Les appareils sont inscrits en parallèle et vous voyez ici l’état de chacun.';

  @override
  String get enrollQueueEmpty =>
      'La file d’attente est vide. Scannez un appareil et ajoutez-le à la file.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial a été ajouté à la file d’attente.';
  }

  @override
  String get enrollQueueOpen => 'Ouvrir la file';

  @override
  String get enrollQueueStartAll => 'Tout lancer';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Appareils à lancer : $count.\n\nLes hachages matériels sont importés dans Windows Autopilot de ce tenant et les appareils sont inscrits en parallèle (au maximum $parallel en même temps). L’application doit rester ouverte jusqu’à la fin des inscriptions.';
  }

  @override
  String get enrollWaitProfileTitle => 'Attendre le profil de déploiement';

  @override
  String get enrollWaitProfileHelp =>
      'Si l’option est désactivée, un appareil est terminé dès qu’il est enregistré et que vos choix sont appliqués, sans attendre le profil de déploiement. S’applique aux inscriptions lancées ensuite.';

  @override
  String get enrollSkipWaitAll => 'Ne plus attendre (tous les appareils)';

  @override
  String get enrollQueueRemove => 'Retirer de la file';

  @override
  String get enrollQueueRemoveTitle =>
      'Retirer cet appareil de la file d’attente ?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial est retiré de la file d’attente. Une inscription en cours est arrêtée. Un appareil déjà importé reste enregistré dans Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'Retirer';

  @override
  String get enrollQueueClear => 'Tout retirer';

  @override
  String get enrollQueueClearTitle =>
      'Retirer tous les appareils de la file d’attente ?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Appareils dans la file d’attente : $count. Les inscriptions en cours sont arrêtées. Les appareils déjà importés restent enregistrés dans Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'Tous les appareils sont prêts';

  @override
  String get enrollQueueReadyBody =>
      'Redémarrez maintenant les nouveaux appareils (dans PowerShell : Restart-Computer, dans la fenêtre de commande : shutdown /r /t 0) et poursuivez le déploiement Autopilot.';

  @override
  String get enrollBackgroundNote =>
      'Vous pouvez quitter cette page. Les inscriptions se poursuivent tant que l’application reste ouverte.';

  @override
  String get enrollStateQueued => 'En file d’attente';

  @override
  String get enrollStateRunning => 'En cours';

  @override
  String get enrollStateReady => 'Prêt';

  @override
  String get enrollStateRegistered => 'Enregistré';

  @override
  String get enrollStateAttention => 'À vérifier';

  @override
  String get enrollStateFailed => 'Échec';

  @override
  String get enrollStateStopped => 'Arrêté';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Étape $step sur $total : $name';
  }

  @override
  String get enrollHintReady =>
      'Redémarrez l’appareil (PowerShell : Restart-Computer) et poursuivez avec Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Enregistré et configuré. Le profil de déploiement n’a pas été attendu.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'L’appareil $serial est déjà dans la file d’attente.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'Saisissez un nombre entier d’heures de 1 à 720.';

  @override
  String get recentTitle => 'Appareils récemment inscrits';

  @override
  String get recentIntro =>
      'Appareils inscrits dans Intune pendant la période choisie, du plus récent au plus ancien.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours h';
  }

  @override
  String get recentCustom => 'Personnalisé';

  @override
  String get recentCustomLabel => 'Heures (1–720)';

  @override
  String get recentCustomApply => 'Afficher';

  @override
  String get recentRefresh => 'Actualiser';

  @override
  String recentSummary(Object period, Object count) {
    return 'Inscrits (période : $period) : $count';
  }

  @override
  String get recentEmpty => 'Aucun appareil inscrit pendant cette période.';

  @override
  String recentTruncated(Object count) {
    return 'Seuls $count appareils ont été lus. Choisissez une période plus courte pour voir tous les appareils.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return 'il y a $minutes min';
  }

  @override
  String recentAgoHours(Object hours) {
    return 'il y a $hours h';
  }

  @override
  String get recentComplianceOk => 'Conforme';

  @override
  String get recentComplianceNot => 'Non conforme';

  @override
  String get recentComplianceUnknown => 'Conformité inconnue';

  @override
  String get recentDetailsTitle => 'Détails de l’appareil';

  @override
  String get recentHardwareLabel => 'Matériel';

  @override
  String get recentSystemLabel => 'Système';

  @override
  String get recentEnrolledLabel => 'Inscrit';

  @override
  String get recentNoAutopilot =>
      'Cet appareil n’est pas enregistré dans Windows Autopilot ; il n’a donc ni balise de groupe ni utilisateur affecté provenant d’Autopilot.';

  @override
  String get recentGroupsFailed =>
      'Impossible de lire les groupes. L’autorisation Group.Read.All est probablement manquante (voir Paramètres → Ajouter de nouveaux appareils aux groupes).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'Les codes changent d’eux-mêmes, toutes les secondes par défaut. Un cycle de $total codes dure environ $seconds secondes à cette vitesse. Gardez la caméra braquée sur l’écran jusqu’à ce que toutes les parties soient collectées.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Parties manquantes : $parts';
  }

  @override
  String get hashStartOver => 'Recommencer';

  @override
  String get hashAutoScan =>
      'Analyse automatique : maintenez la caméra immobile devant l’écran. Une image est vérifiée environ toutes les secondes.';

  @override
  String get ownAppRegistration =>
      'Inscription d’application propre (facultatif)';

  @override
  String get ownAppRegistrationHint =>
      'Nécessaire uniquement si votre organisation bloque le client Microsoft. Laissez vide pour utiliser le client intégré.';
}
