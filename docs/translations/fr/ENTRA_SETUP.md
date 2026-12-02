<a id="top"></a>
# Configuration de Microsoft Entra pour Autopilot Companion

Version originale en anglais : [ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Historique du document**

| Version | Date | Auteur | Modification |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Version initiale : méthodes de connexion, autorisations, identifiants enregistrés. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Verrouillage de l’application, autorisation pour la recherche d’applications Intune, remarque sur l’autorisation de la balise de groupe. Traduit en 30 langues (`translations/`). |
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Traduction du guide anglais, version 1.1.0. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Mise à jour pour la version 1.2.0 du guide anglais (inscription de nouveaux appareils, autorisations de groupe). |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | Mise à jour pour la version 1.4.0 du guide anglais (la connexion par navigateur n’a besoin que du nom d’utilisateur ; inscription d’application propre facultative). |

L’application peut se connecter à un locataire de quatre façons. Choisissez la méthode dans **Paramètres → Méthode d’authentification**.
Les connexions utilisateur (navigateur, code, mot de passe) utilisent le client public intégré et n’ont besoin d’aucun
ID, seulement du nom d’utilisateur. L’application d’entreprise utilise toujours votre propre inscription d’application ;
la connexion par navigateur peut en utiliser une de manière facultative.

| Méthode | Flux d’octroi | ID requis | Autorisations | Secret requis | MFA / Conditional Access |
|---|---|---|---|---|---|
| **Connexion utilisateur (navigateur)** – recommandée | Code d’autorisation + PKCE | Aucun (nom d’utilisateur) ; inscription d’application propre facultative | Déléguées | Non | Pris en charge |
| **Connexion utilisateur avec un code (MFA)** | Code d’appareil | Aucun (nom d’utilisateur) | Déléguées | Non | **Pris en charge** |
| **Nom d’utilisateur et mot de passe** | Mot de passe du propriétaire de la ressource (ROPC) | Aucun (nom d’utilisateur) | Déléguées | Non | Se poursuit comme connexion par code lorsque MFA est exigé |
| **Application d’entreprise (secret client)** | Informations d’identification du client | Locataire + ID de l’application | Application | Oui | s. o. (aucun utilisateur) |

<a id="sec-common"></a>
## Étapes communes (inscription d’application propre)

Uniquement pour l’application d’entreprise, ou pour la connexion par navigateur lorsque votre organisation bloque le client intégré.

1. Centre d’administration Entra → **Inscriptions d’applications** → **Nouvelle inscription** (locataire unique).
2. Copiez l’**ID de l’annuaire (locataire)** et l’**ID de l’application (client)** dans la page de connexion
   (connexion par navigateur : **Inscription d’application propre (facultatif)**).

<a id="sec-browser"></a>
## Connexion utilisateur (navigateur)

Recommandée. Prend en charge MFA, les clés d’accès (passkeys) et Conditional Access. **Aucun ID de locataire, aucun ID
d’application et aucune inscription d’application ne sont nécessaires** :

1. Saisissez votre nom d’utilisateur (`alex@contoso.com`). Le locataire est déterminé à partir de son domaine ; la page
   Microsoft s’ouvre avec le nom déjà renseigné.
2. Saisissez le mot de passe et MFA sur la page Microsoft (navigateur intégré à l’application sous Android/iOS,
   navigateur système sous Windows).
3. L’application se connecte avec le client public Microsoft *Microsoft Graph Command Line Tools*
   (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) et son URI de redirection inscrit `http://localhost` : l’application écoute
   sur un port local aléatoire et y reçoit la réponse.
4. Les autorisations déléguées ci-dessous nécessitent une fois le **consentement administrateur** (*Consentement au nom
   de votre organisation* lors de la première connexion d’un administrateur, ou *Applications d’entreprise → Microsoft
   Graph Command Line Tools → Autorisations*).

### Facultatif : inscription d’application propre

Nécessaire uniquement si votre organisation bloque le client intégré. Ouvrez **Inscription d’application propre
(facultatif)** sur la page de connexion et saisissez l’ID du locataire et l’ID de l’application ; ils sont mémorisés sur
cet appareil. Configurez l’inscription :

- **Authentification → Ajouter une plateforme → Applications mobiles et de bureau**. Ajoutez ces URI de redirection :
  - Android / iOS : `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows : `http://localhost`
- **Autoriser les flux de client public** : non requis.
- **Autorisations de l’API → Microsoft Graph → Déléguées** : `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (uniquement pour la recherche dans **Applications**), `Device.Read.All`. Accordez le consentement administrateur.
- L’utilisateur connecté a besoin d’un rôle Intune autorisé à gérer les appareils Windows Autopilot. Le même rôle et la
  même autorisation (`DeviceManagementServiceConfig.ReadWrite.All`) sont utilisés pour lire les balises de groupe que la
  page de l’appareil propose dans sa liste déroulante **Balise de groupe** (les balises de tous les appareils Autopilot du locataire) et pour
  **inscrire de nouveaux appareils** (importation du hachage matériel avec l’importation d’appareils Autopilot).
- Pour ajouter de nouveaux appareils à des groupes dans l’onglet **Inscrire** (rechercher des groupes, ajouter des membres), la connexion a aussi besoin des
  autorisations déléguées `Group.Read.All` et `GroupMember.ReadWrite.All`. Ajoutez-les à l’inscription d’application, accordez le
  consentement administrateur et activez **Paramètres → Ajouter de nouveaux appareils aux groupes**. Le commutateur est désactivé par défaut, car un
  consentement manquant bloque la connexion par navigateur. L’utilisateur connecté doit avoir le droit de modifier l’appartenance aux groupes
  (par exemple propriétaire du groupe ou rôle tel que *Administrateur de groupes*). Les groupes à appartenance dynamique ne peuvent pas recevoir
  directement des appareils et ne sont pas proposés.

Les autorisations et le rôle Intune ci-dessus s’appliquent également au client intégré.

<a id="sec-code"></a>
## Connexion utilisateur avec un code (MFA)

À utiliser lorsque le compte exige l’authentification multifacteur (MFA). C’est la méthode la plus simple pour se connecter
avec MFA, car elle ne nécessite **ni ID de locataire, ni ID d’application, ni inscription d’application**.

1. Choisissez **Paramètres → Méthode d’authentification → Connexion utilisateur avec un code (MFA)** et saisissez votre nom d’utilisateur
   (`alex@contoso.com`). Le locataire est déterminé à partir de son domaine.
2. L’application affiche un code court et la page Microsoft (`microsoft.com/devicelogin`). Appuyez sur **Ouvrir la page de
   connexion**, ou ouvrez la page sur n’importe quel autre appareil (par exemple votre téléphone).
3. Saisissez le code, connectez-vous et approuvez MFA. L’application continue d’elle-même.

Remarques :

- L’application se connecte avec le client public *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`), comme le faisait le Windows Autopilot Companion d’origine.
  Le locataire doit autoriser cette application (*Applications d’entreprise → Microsoft Graph Command Line Tools*).
  Si elle n’est pas disponible, l’application signale *« L’application de connexion n’est pas disponible dans ce locataire »* ;
  utilisez alors la connexion par navigateur avec votre propre inscription d’application.
- Conditional Access peut bloquer le flux de code d’appareil (condition *Flux d’authentification*). L’application affiche alors
  *« Une stratégie d’accès conditionnel (Conditional Access) a bloqué la connexion »* ; utilisez la connexion par navigateur.
- Le code est valable 15 minutes. Annuler ferme la boîte de dialogue et arrête l’attente.
- Seules les pages HTTPS de Microsoft sont affichées ou ouvertes. Aucun mot de passe n’est saisi dans l’application.
- Avec **Enregistrer les identifiants sur cet appareil**, seul le nom d’utilisateur est stocké.

<a id="sec-password"></a>
## Nom d’utilisateur et mot de passe

Uniquement pour les locataires de test ou les comptes de service exemptés de MFA. Microsoft déconseille ce flux.

**Si le compte exige MFA, l’application poursuit automatiquement avec la connexion par code ci-dessus**, de sorte que les comptes
MFA peuvent tout de même se connecter.

**Aucune inscription d’application, aucun ID de locataire ni aucun ID d’application n’est nécessaire.** L’application fait ce que faisait le Windows Autopilot
Companion d’origine :

- Le locataire est déterminé à partir du domaine du nom d’utilisateur (`alex@contoso.com` → `contoso.com`).
- L’application se connecte avec le client public *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) et demande les autorisations qui ont fait l’objet d’un consentement pour celui-ci
  (`https://graph.microsoft.com/.default`). Pour utiliser un autre client public, compilez avec
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. L’inscription de nouveaux appareils dans des groupes ne fonctionne que si les autorisations de groupe
  ci-dessus ont fait l’objet d’un consentement pour ce client.
- Le locataire doit autoriser cette application (consentement de l’utilisateur ou de l’administrateur pour l’application d’entreprise Microsoft Graph Command Line Tools) et
  l’utilisateur a besoin d’un rôle Intune autorisé à gérer les appareils Windows Autopilot.
- Le compte ne doit pas exiger MFA, une clé d’accès (passkey) ni une stratégie Conditional Access qui bloque ce flux.
  Sinon, l’application affiche *« Ce compte nécessite l’authentification multifacteur »* ou
  *« Une stratégie d’accès conditionnel (Conditional Access) a bloqué la connexion »*. Utilisez alors la connexion par navigateur.
- Comptes invités : utilisez la connexion par navigateur, ou connectez-vous avec le nom d’utilisateur du locataire cible.

<a id="sec-enterprise"></a>
## Application d’entreprise (secret client)

L’application agit en tant qu’inscription d’application elle-même, sans utilisateur connecté.

- **Certificats & secrets → Nouveau secret client**. Saisissez la **valeur** du secret (et non l’ID du secret) dans l’application.
  Définissez une durée de validité courte et renouvelez-le régulièrement.
- **Autorisations de l’API → Microsoft Graph → Application** : `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (uniquement pour la recherche dans **Applications**),
  `Device.Read.All`, `User.Read.All`, et pour ajouter de nouveaux appareils à des groupes `Group.Read.All` et
  `GroupMember.ReadWrite.All`. Accordez le consentement administrateur.
- Utilisez une inscription dédiée avec le moindre privilège. Le secret donne un accès à l’échelle du locataire à
  quiconque le détient.
- L’application demande l’étendue `https://graph.microsoft.com/.default`, de sorte que s’appliquent exactement les autorisations
  d’application accordées.

<a id="sec-credentials"></a>
## Enregistrement des identifiants

Par défaut, aucun secret n’est stocké. Dans **Paramètres → Identifiants**, vous pouvez activer
**Enregistrer les identifiants sur cet appareil** :

- Le nom d’utilisateur, le mot de passe et le secret client sont écrits dans le magasin du système d’exploitation après une connexion
  réussie : trousseau (iOS), chiffrement adossé au Keystore (Android), Gestionnaire d’informations d’identification (Windows).
- Ils ne sont jamais stockés dans les préférences, les journaux ou les sauvegardes (la sauvegarde Android est désactivée).
- Désactiver l’option, **Supprimer les identifiants enregistrés** et **Effacer la configuration** sur la page de connexion
  les suppriment. Les jetons restent toujours en mémoire et sont supprimés à la fin de la session de l’application.
- La connexion par navigateur ne stocke jamais de mot de passe ; Microsoft conserve cette session.

<a id="sec-applock"></a>
### Protéger les identifiants enregistrés avec le verrouillage de l’application

Les identifiants enregistrés sont stockés chiffrés, mais ils sont lisibles par quiconque peut ouvrir l’application sur un appareil déverrouillé.
Pour les appareils partagés ou mobiles, activez **Paramètres → Protection de l’application → Déverrouiller par biométrie** :

- L’application ne s’ouvre qu’après que le système d’exploitation a vérifié l’utilisateur par empreinte digitale, reconnaissance faciale ou code PIN de l’appareil
  (BiometricPrompt sur Android, Face ID / Touch ID sur iOS, Windows Hello sous Windows). L’application ne reçoit jamais
  de données biométriques.
- Après un démarrage à froid, le contenu de l’application, et avec lui les identifiants enregistrés, n’est même pas chargé avant le déverrouillage.
- Le verrouillage s’active de nouveau après le délai choisi passé en arrière-plan (immédiatement, 1, 5 ou 15 minutes). La connexion dans le
  navigateur, l’invite d’autorisation de l’appareil photo et le sélecteur d’images ne le déclenchent pas.
- L’activation ou la désactivation du verrouillage nécessite une vérification réussie. **Déverrouillage impossible ? Réinitialiser l’application** sur l’écran de verrouillage supprime
  les identifiants enregistrés, les ID enregistrés et le paramètre de verrouillage au lieu de contourner le verrouillage.
- Le paramètre de verrouillage est une préférence ordinaire de l’application : il protège contre les accès occasionnels, pas contre un appareil rooté ou
  jailbreaké. Pour cela, utilisez la gestion des appareils (conformité Intune, stratégie de code PIN de l’appareil).
- Conseil Intune/MDM : une stratégie de code PIN ou de biométrie de l’appareil est un prérequis. Sans verrouillage d’écran, l’application refuse
  d’activer le verrouillage.

<a id="sec-errors"></a>
## Messages d’erreur

| Message | Cause typique |
|---|---|
| Nom d’utilisateur ou mot de passe incorrect | Identifiants incorrects (AADSTS50126) |
| Nécessite l’authentification multifacteur | MFA imposé (AADSTS50076/50079) : utilisez la connexion par navigateur |
| L’accès conditionnel a bloqué la connexion | AADSTS53003 et codes associés |
| Le consentement de l’administrateur est manquant | AADSTS65001 : accordez le consentement administrateur |
| Le secret client n’est pas valide / a expiré | AADSTS7000215 / 7000222 : saisissez la valeur du secret ou créez-en un nouveau |
| ID d’application introuvable dans ce locataire | AADSTS700016 : vérifiez l’ID client et le locataire |
| Activez « Autoriser les flux de client public » | AADSTS7000218 : le client public du locataire n’autorise pas le nom d’utilisateur et le mot de passe |
| L’appareil n’a pas pu être ajouté au groupe | Le groupe est dynamique, ou `GroupMember.ReadWrite.All` n’est pas accordée / pas demandée (commutateur dans les paramètres), ou l’utilisateur n’a pas le droit de modifier le groupe |
