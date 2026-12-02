<a id="top"></a>
# Autopilot Companion – Manuel d’utilisation

| | |
|---|---|
| **Produit** | Autopilot Companion App (Android, iOS, Windows) |
| **Version** | 1.1.0 |
| **Langues** | 30 langues, voir [Langue](#sec-9) et les [traductions](../README.md) |
| **Original anglais** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Toutes les langues** | [README.md](../README.md) |

**Historique du document**

| Version | Date | Auteur | Modification |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Traduction du manuel anglais, version 1.5.0. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | File d’attente d’inscription : scanner plusieurs appareils, les lancer ensemble, état par appareil, ignorer l’attente, retirer des appareils (section 5.2, captures d’écran 33–38) ; nouvel onglet Récents avec les appareils inscrits au cours des 30 dernières minutes à 24 heures ou d’un nombre d’heures personnalisé (section 5.3, captures d’écran 39–40) ; utilisateur de démo Peter Parker (peter@contoso.com) et balise de groupe Bern_DE. |
| 1.2.0 | 2026-12-01 | Wolfgang Bäck                     | Mis à jour pour la version 1.7.0 du manuel anglais. Onglet Récents : appuyer sur un appareil affiche sa balise de groupe, l’utilisateur attribué et les groupes (section 5.3, capture d’écran 41). |
| 1.3.0 | 2026-12-01 | Wolfgang Bäck                     | Mis à jour pour la version 1.9.0 du manuel anglais. Scanner des codes QR rotatifs : aperçu des parties, parties manquantes, durée d’un tour, recommencer, capture automatique sous Windows (section 5.2). |
| 1.4.0 | 2026-12-02 | Wolfgang Bäck                     | Mis à jour pour la version 1.11.0 du manuel anglais. La connexion par navigateur n’a besoin que du nom d’utilisateur ; l’inscription d’application propre est une section facultative (section 3.1). |

Les captures d’écran montrent l’interface anglaise sur un téléphone, sauf indication contraire. Elles sont générées par l’application elle-même
(`tool/generate_manual_screenshots.ps1`) et correspondent donc à la version actuelle.
Les captures d’écran montrent l’interface anglaise ; les noms des boutons et des champs dans le texte sont donnés en français, comme dans l’application.

---

<a id="contents"></a>
## Sommaire

1. [Ce que fait l’application](#sec-1)
2. [Installation](#sec-2)
3. [Connexion](#sec-3)
4. [Paramètres](#sec-4)
5. [Espace de travail](#sec-5)
6. [Scanner un code](#sec-6)
7. [Configurer un appareil](#sec-7)
8. [Mode démo](#sec-8)
9. [Langue](#sec-9)
10. [Confidentialité et sécurité](#sec-10)
11. [Dépannage](#sec-11)

---

<a id="sec-1"></a>
## 1. Ce que fait l’application

Autopilot Companion aide le personnel informatique à préparer les appareils Windows pendant le **pré-provisionnement Windows Autopilot
(White Glove)**. Vous identifiez un appareil par son code QR, son code-barres ou son numéro de série, puis, dans Microsoft
Intune / Autopilot :

- vous modifiez le **nom d’appareil prévu** (nom de l’ordinateur),
- vous modifiez la **balise de groupe**,
- vous **attribuez ou supprimez l’utilisateur Autopilot**,
- vous consultez l’état **Intune et Entra ID** de l’appareil, en lecture seule.

L’application ne démarre jamais de déploiement, de réinitialisation (reseal) ni de redémarrage, et un code scanné ne modifie jamais rien à lui seul.
Chaque modification nécessite votre confirmation.

**Ce dont vous avez besoin**

- Un compte professionnel Microsoft dans le locataire propriétaire des appareils, avec un rôle Intune autorisé à gérer
  les appareils Windows Autopilot.
- Pour la méthode de connexion par application d’entreprise : l’ID du locataire et l’ID de l’application (client) d’une
  inscription d’application (voir [ENTRA_SETUP.md](ENTRA_SETUP.md)). Les connexions utilisateur (navigateur, code, mot
  de passe) n’en ont pas besoin.

**Comparaison avec les deux applications dont celle-ci s’inspire**

L’application est le successeur de l’exemple Xamarin archivé
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) de Microsoft et reprend les
fonctions de l’[application compagnon Power Apps](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
de Mike’s MDM Blog. « – » signifie que la fonction n’est pas décrite dans cette source.

| Fonction | Exemple Microsoft | Application compagnon Power Apps | Cette application |
|---|:---:|:---:|:---:|
| Se connecter à son propre locataire | ✔ | ✔ | ✔ (4 méthodes, MFA) |
| Travailler dans un autre locataire (invité / partenaire) | ✔ (ID du locataire) | – | ✔ |
| Rechercher des appareils par numéro de série | ✔ | ✔ | ✔ |
| Scanner le code QR de pré-provisionnement | ✔ | ✔ | ✔ |
| Scanner un code-barres de numéro de série | – | ✔ | ✔ (également les étiquettes de nom d’appareil) |
| Modifier la balise de groupe | ✔ | ✔ | ✔ |
| Choisir la balise de groupe dans une liste | – | ✔ | ✔ (liste déroulante des balises utilisées dans Intune, nouvelles balises avec confirmation, [7.1](#sec-7-1)) |
| Modifier le nom d’appareil prévu | ✔ | – | ✔ |
| Attribuer, modifier ou supprimer l’utilisateur | ✔ | ✔ | ✔ |
| Afficher les détails de l’appareil Intune / Entra | – | ✔ | ✔ |
| Rechercher une application Intune par ID (dépannage de l’ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), également par nom |
| Inscrire un nouvel appareil (hachage matériel) avec balise de groupe, utilisateur et groupes | Uniquement le script `Get-WindowsAutopilotInfo -Online` | – | ✔ ([5.2](#sec-5-2)), par codes QR, attend la fin |
| Android, iOS et Windows à partir d’une seule base de code | Xamarin (n’est plus pris en charge) | Power Apps | ✔ Flutter |
| Verrouillage de l’application, 30 langues, démo hors ligne | – | – | ✔ |

<a id="sec-2"></a>
## 2. Installation

| Plateforme | Procédure |
|---|---|
| **Windows 10/11 (x64)** | Exécutez `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, ou décompressez `AutopilotCompanion-1.1.0-Windows-x64.zip` et lancez `autopilot_companion.exe`. |
| **Android 7.0+** | Copiez `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` sur le téléphone, ouvrez-le et autorisez « Installer des applications inconnues » pour votre gestionnaire de fichiers. Autorisez l’appareil photo lorsque le scanner le demande. |
| **iOS** | Compilée avec Xcode sur un Mac et distribuée via TestFlight ou l’App Store. |

Les fichiers se trouvent dans le dossier `dist`, avec `SHA256SUMS.txt` pour vérifier les téléchargements.

<a id="sec-3"></a>
## 3. Connexion

La page de connexion demande les informations de la méthode sélectionnée. **Découvrir la démo hors ligne** fonctionne sans compte
Microsoft ([mode démo](#sec-8)). Les deux boutons en haut à droite permettent de changer la
[langue](#sec-9) et d’ouvrir les [paramètres](#sec-4).

| 1. Navigateur (recommandé) | 2. Code (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Nom d’utilisateur et mot de passe** | **4. Application d’entreprise** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

La ligne **Authentification : …** indique la méthode actuelle. **Modifier** ouvre les paramètres.

La carte commence par le titre **Application compagnon pour Microsoft Intune Autopilot**. À la fin, **Basé sur** renvoie à
l’application d’exemple Microsoft et à l’application compagnon Power Apps dont cette application s’inspire (elles s’ouvrent dans le navigateur). Il s’agit d’une
application indépendante de Carecon, non affiliée à Microsoft.

<a id="sec-3-1"></a>
### 3.1 Connexion utilisateur (navigateur) – recommandée

Prend en charge MFA et Conditional Access. **Aucun ID de locataire ni ID d’application n’est nécessaire.**

1. Saisissez votre **Nom d’utilisateur (UPN)**, par exemple `alex@contoso.com`. Le locataire est déterminé à partir de
   son domaine.
2. Appuyez sur **Se connecter avec Microsoft**. La page Microsoft s’ouvre dans le navigateur avec votre nom déjà
   renseigné ; saisissez votre mot de passe et approuvez MFA.
3. Le navigateur revient dans l’application, qui ouvre l’espace de travail.

La première connexion dans un locataire nécessite une fois le consentement de l’administrateur, voir
[Configuration d’Entra](ENTRA_SETUP.md). Uniquement si votre organisation bloque le client Microsoft intégré : ouvrez
**Inscription d’application propre (facultatif)** et saisissez l’**ID de l’annuaire (locataire)** et l’**ID de
l’application (client)** de votre inscription d’application. Ces ID sont mémorisés sur cet appareil (ils ne sont pas
secrets) ; **Effacer la configuration** les supprime.

<a id="sec-3-2"></a>
### 3.2 Connexion utilisateur avec un code (MFA)

La méthode la plus simple pour les comptes avec MFA. **Aucun ID de locataire ni ID d’application n’est nécessaire.**

1. Saisissez votre **Nom d’utilisateur (UPN)**, par exemple `alex@contoso.com`, puis appuyez sur **Se connecter avec un code**.
2. Une boîte de dialogue affiche un code court et la page Microsoft.
3. Appuyez sur **Ouvrir la page de connexion**, ou ouvrez la page sur un autre appareil, par exemple votre téléphone. Saisissez le code, connectez-vous et
   approuvez MFA. **Copier le code** place le code dans le presse-papiers.
4. L’application se connecte d’elle-même dès que vous avez terminé. **Annuler** arrête l’attente. Le code est valable 15 minutes.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>
### 3.3 Nom d’utilisateur et mot de passe

Pour les locataires de test et les comptes sans MFA. **Aucun ID de locataire ni ID d’application n’est nécessaire.**

1. Saisissez le **Nom d’utilisateur (UPN)** (`name@company.com`) et le **Mot de passe**. L’icône en forme d’œil affiche ou masque le mot de passe.
2. Appuyez sur **Se connecter avec Microsoft**.

**Si le compte exige MFA, l’application poursuit automatiquement avec la connexion par code** et en explique la raison :

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft déconseille les mots de passe dans les applications. Conditional Access peut bloquer cette méthode ; utilisez alors la connexion par navigateur.

<a id="sec-3-4"></a>
### 3.4 Application d’entreprise (secret client)

L’application agit en tant qu’inscription d’application elle-même, sans utilisateur connecté.

1. Saisissez l’**ID du locataire**, l’**ID de l’application (client)** et la **valeur du secret client** (et non l’ID du secret).
2. Appuyez sur **Se connecter avec l’application d’entreprise**.

Utilisez une inscription dédiée avec le moindre privilège et renouvelez régulièrement le secret.

<a id="sec-3-5"></a>
### 3.5 Erreurs de saisie

Les champs manquants ou incorrects sont signalés avant que quoi que ce soit ne soit envoyé à Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Sur un ordinateur de bureau ou une tablette, la page affiche un panneau supplémentaire à côté du formulaire :

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>
## 4. Paramètres

Ouvrez les paramètres avec l’icône en forme d’engrenage de la page de connexion (ou **Modifier** dans la ligne *Authentification*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Méthode d’authentification** – sélectionnez l’une des quatre méthodes. Le choix est enregistré immédiatement et utilisé par la page de
connexion. Certaines méthodes affichent une remarque, par exemple que Microsoft déconseille les mots de passe. Avec la connexion par navigateur,
le commutateur **Ajouter de nouveaux appareils aux groupes** demande en plus les autorisations `Group.Read.All` et
`GroupMember.ReadWrite.All` (consentement de l’administrateur nécessaire ; désactivé par défaut afin que les connexions existantes continuent de fonctionner).

**Identifiants**

- **Enregistrer les identifiants sur cet appareil** est **désactivé par défaut**. Lorsqu’il est activé et qu’une connexion a réussi, l’application
  stocke votre nom d’utilisateur, votre mot de passe ou votre secret client chiffrés dans le magasin de clés du système (trousseau sur iOS,
  Keystore sur Android, Gestionnaire d’informations d’identification sur Windows). Ils sont de nouveau renseignés au prochain démarrage.
- Avec la connexion par code, seul le nom d’utilisateur est stocké. La connexion par navigateur ne stocke jamais de mot de passe.
- **Supprimer les identifiants enregistrés** supprime tout. Désactiver l’option les supprime également.

**Langue** – choisissez la langue de l’application (voir [Langue](#sec-9)).

<a id="sec-4-1"></a>
### 4.1 Protection de l’application (déverrouillage biométrique)

Vous pouvez exiger une empreinte digitale, une reconnaissance faciale ou le code PIN de l’appareil à chaque ouverture de l’application. Les identifiants enregistrés
restent ainsi verrouillés derrière l’identité de votre appareil, même si quelqu’un d’autre tient le téléphone ou le PC déverrouillé.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Ouvrez **Paramètres → Protection de l’application** et activez **Déverrouiller par biométrie**. Le système vous demande de confirmer
   votre identité une fois. La **désactivation** du verrouillage nécessite la même confirmation.
2. Choisissez **Verrouiller l’application** : *Dès que je quitte l’application*, *Après 1 minute* (par défaut), *Après 5 minutes* ou
   *Après 15 minutes*. L’application se verrouille de nouveau lorsque vous y revenez après ce délai.
3. Lorsque le verrouillage est activé, l’application démarre avec l’**écran de verrouillage**. L’invite du système s’affiche d’elle-même ; appuyez sur **Déverrouiller**
   pour l’afficher à nouveau. Rien de l’application, y compris les identifiants enregistrés, n’est chargé avant le déverrouillage.
4. Sur Android et iOS, le contenu de l’application est masqué lorsque l’application est en arrière-plan ou dans le sélecteur d’applications.
   Sur Windows, l’application se verrouille lorsqu’elle est réduite plus longtemps que le délai choisi.

Remarques :

- Le verrouillage fonctionne avec **Face ID / Touch ID** (iOS), **empreinte digitale / visage / PIN / schéma** (Android) et
  **Windows Hello** (Windows). Le code PIN ou le mot de passe de l’appareil est toujours accepté comme solution de repli, de sorte qu’un capteur défaillant ne
  vous bloque jamais. Si l’appareil n’a ni verrouillage d’écran ni biométrie configuré, le commutateur affiche un message à la place.
- L’application ne voit ni ne stocke jamais de données biométriques. C’est le système d’exploitation qui effectue la vérification.
- La connexion, l’invite d’autorisation de l’appareil photo et le sélecteur d’images ne déclenchent pas le verrouillage.
- Si vous ne parvenez plus à déverrouiller l’application (par exemple parce que le verrouillage d’écran de l’appareil a été supprimé), appuyez sur
  **Déverrouillage impossible ? Réinitialiser l’application** sur l’écran de verrouillage. Après une confirmation, cette action **supprime** les identifiants enregistrés, les ID
  de locataire et d’application enregistrés et le paramètre de verrouillage. Elle ne les ouvre jamais. La langue et la méthode de connexion sont conservées.
- Le verrouillage protège contre les accès occasionnels. Il ne protège pas contre un appareil rooté ou jailbreaké.
- Astuce : lorsque vous activez **Enregistrer les identifiants**, la page des paramètres vous rappelle d’activer également le verrouillage de l’application.

<a id="sec-5"></a>
## 5. Espace de travail

Après la connexion, l’espace de travail affiche les appareils Autopilot de votre locataire.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **En-tête** : menu de langue, avis de confidentialité et **Terminer la session de l’application** (l’icône en forme de flèche). Terminer la session
  supprime les jetons de la mémoire. Cela ne vous déconnecte **pas** de Windows ni de votre compte Microsoft dans le navigateur.
- **Scanner le code de l’appareil** lance le [scanner](#sec-6).
- **Appareils Autopilot** : appuyez sur un appareil pour le [configurer](#sec-7). **Recharger les appareils** (flèche
  circulaire) ou tirez la liste vers le bas pour l’actualiser. **Charger plus d’appareils** charge la page suivante.
- **Rechercher un numéro de série** : saisissez une partie du numéro de série et appuyez sur la flèche ou sur Entrée.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

L’espace de travail comporte cinq onglets : **Espace de travail** (appareils), **Inscrire** (nouveaux appareils, voir [5.2](#sec-5-2)),
**Récents** (appareils récemment inscrits, voir [5.3](#sec-5-3)), **Applications** (recherche d’applications, voir ci-dessous) et **Connexion**.

<a id="sec-5-1"></a>
### 5.1 Applications : rechercher une application Intune

L’onglet **Applications** répond à la question « quelle application se cache derrière cet ID ? ». Le journal de l’Intune Management Extension et le
dépannage de l’Enrollment Status Page (ESP) désignent les applications uniquement par leur ID, par exemple lorsqu’une application ne parvient pas à s’installer
pendant Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Saisissez ou collez un **ID d’application** (GUID) ou une partie du **nom de l’application** ou de l’éditeur. L’icône de presse-papiers colle le texte
   et lance la recherche immédiatement. Si vous collez une ligne de journal entière, le premier GUID qu’elle contient est utilisé.
2. Appuyez sur la flèche ou sur Entrée. Un ID affiche cette application précise. Un nom affiche jusqu’à 50 applications correspondantes, triées par nom.
3. Chaque résultat affiche le nom, l’éditeur, le type (par exemple `win32LobApp`), si l’application est attribuée, son état, l’ID de
   l’application (sélectionnez le texte ou appuyez sur **Copier l’ID de l’application**), les dates et le début de la description.

La recherche est en lecture seule. Elle nécessite l’autorisation Intune de lire les applications
(`DeviceManagementApps.Read.All`, voir [ENTRA_SETUP.md](ENTRA_SETUP.md)). Le mode démo contient trois applications fictives,
par exemple l’ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

L’onglet **Connexion** affiche le locataire, le compte et ce que l’application peut et ne peut pas faire :

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Sur un écran large, les onglets se déplacent vers une barre latérale :

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>
### 5.2 Inscrire de nouveaux appareils

L’onglet **Inscrire** enregistre un tout nouvel appareil dans Windows Autopilot, comme `Get-WindowsAutopilotInfo -Online`, mais
sans connexion sur le nouvel appareil : l’appareil affiche son hachage matériel sous forme de codes QR, et l’application les lit avec
l’appareil photo, importe l’appareil dans Intune et attend que tout soit terminé.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

L’onglet contient les instructions pas à pas, avec des commandes copiables :

1. **Ouvrir une fenêtre de commande sur le nouvel appareil.** Pendant la configuration de Windows (OOBE), appuyez sur Shift+F10, puis tapez
   `powershell`. Sur un appareil déjà en service, ouvrez Windows PowerShell en tant qu’administrateur.
2. **Installer le script.** Exécutez `Set-ExecutionPolicy Bypass -Scope Process -Force` et
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Générer le hachage matériel.** Exécutez
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   Le script lit le hachage et l’affiche sous forme d’une série de codes QR dans une fenêtre. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` et `-AddToGroup` sont facultatifs et sont intégrés aux codes QR ; vous pouvez aussi les choisir dans
   l’application. Le paramètre `-QRCode` est nouveau dans le script communautaire
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Tant qu’il n’est pas publié dans la PowerShell Gallery, téléchargez
   le script `Community Version/get-windowsautopilotinfocommunity.ps1` depuis la branche `feature/qrcode-for-companion-app`
   de `wbaeck/WindowsAutopilotInfo` et exécutez-le à partir du fichier.
4. **Scanner le hachage matériel.** Appuyez sur **Scanner le hachage matériel** et dirigez l’appareil photo vers les codes. Un hachage matériel ne
   tient pas dans un seul code QR : la fenêtre affiche donc les parties les unes après les autres. L’ordre n’a pas d’importance et les codes
   répétés sont ignorés ; une barre de progression indique combien de parties sont déjà là.
5. **Attribuer la balise de groupe, l’utilisateur principal et les groupes** (voir ci-dessous) et appuyer sur **Ajouter à la file**. Répétez les étapes 3 à 5 pour chaque
   autre appareil : la **file d’attente** rassemble tous les appareils scannés.
6. **Lancer la file d’attente et attendre la fin.** Tous les appareils de la file sont importés et inscrits en même temps.
   La file affiche l’état de chaque appareil (voir ci-dessous). Vous pouvez ignorer l’attente ou quitter la page.
7. **Redémarrer et poursuivre avec Autopilot.** Lorsque la file indique **Prêt** pour un appareil, redémarrez cet appareil
   (`Restart-Computer` / `shutdown /r /t 0`) et poursuivez le déploiement Autopilot.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Un hachage matériel (hardware hash) compte environ 4 000 caractères ou plus ; le script affiche donc jusqu’à environ onze codes QR l’un après l’autre, chacun pendant 1 seconde par défaut (`-QRDelay`), en boucle. Maintenez l’appareil photo sur l’écran jusqu’à ce que toutes les parties soient collectées. Le scanner affiche un aperçu numéroté des parties (les parties collectées passent au vert), indique les numéros encore manquants et précise la durée d’un tour (par exemple, 11 codes durent environ 11 secondes à la vitesse par défaut). Vous pouvez commencer par n’importe quel code, l’ordre n’a pas d’importance. Sous Windows, l’appareil photo prend des images de lui-même environ chaque seconde ; sur les téléphones, une courte vibration confirme chaque nouvelle partie. **Recommencer** oublie les parties collectées (cela se produit aussi automatiquement lorsque vous scannez les codes d’un autre appareil).

Le scanner dispose des mêmes entrées que dans [Scanner un code](#sec-6) : appareil photo en direct sur Android et iOS, capture d’image sous
Windows, **Importer une image**, ainsi que la saisie au clavier ou le texte collé. En outre, **Importer un fichier CSV** lit le fichier que
`Get-WindowsAutopilotInfo -OutputFile` écrit (avec ou sans en-tête, y compris les colonnes **Group Tag** et **Assigned User**),
et vous pouvez coller le texte CSV.

**Paramètres du nouvel appareil**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Balise de groupe** : la liste déroulante des balises utilisées dans Intune, exactement comme en [7.1](#sec-7-1). Une balise de groupe provenant
  des codes QR et nouvelle pour le locataire n’est **pas** sélectionnée automatiquement : appuyez sur **Vérifier la nouvelle balise** et
  confirmez-la.
- **Utilisateur principal** : **Sélectionner un utilisateur** effectue la recherche dans le locataire. Un utilisateur issu des codes QR est recherché par son UPN.
- **Groupes** : **Ajouter un groupe** recherche les groupes de sécurité par nom. L’appareil y est ajouté dès qu’il est enregistré.
  Les groupes à appartenance dynamique et les groupes Microsoft 365 ne sont pas proposés, car ils ne peuvent pas recevoir directement des appareils.
- Le nom d’appareil prévu issu de `-AssignedComputerName` est affiché et défini après l’enregistrement.
- Les noms issus des codes QR qui n’existent pas dans le locataire sont listés, et vous pouvez choisir à nouveau.

Appuyez sur **Ajouter à la file**. Rien n’est encore envoyé à Microsoft : l’appareil attend simplement dans la file. Un message confirme que
l’appareil a été ajouté, et l’onglet **Inscrire** affiche la file avec le nombre d’appareils par état. Un numéro de série ne peut figurer
qu’une seule fois dans la file.

**La file d’attente d’inscription**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Scannez autant d’appareils que vous le souhaitez et ajoutez-les à la file. **Ouvrir la file** affiche tous les appareils ; **Tout lancer (n)** lance
les appareils en attente.

- **Lancer** : une boîte de dialogue demande confirmation (capture d’écran 35). Ce n’est qu’alors que les hachages matériels sont importés dans Windows
  Autopilot du locataire. Les appareils sont traités **en parallèle**, dix au maximum en même temps ; les autres attendent
  qu’une place se libère.
- **État par appareil** : chaque appareil affiche son état – *En file d’attente*, *En cours* avec l’étape actuelle
  (« Étape 2 sur 7 : Importer le hachage matériel » et une barre de progression), *Prêt*, *Enregistré*, *À vérifier*, *Échec* ou
  *Arrêté*. Appuyez sur un appareil pour voir sa balise de groupe, son utilisateur, ses groupes et les sept étapes avec leur état et leurs problèmes.
  Un récapitulatif en haut compte les appareils par état.
- **Ignorer l’attente** : **Attendre le profil de déploiement** (interrupteur) détermine si un appareil attend que le profil de
  déploiement soit attribué. Désactivé, un appareil est **Enregistré** dès qu’il est importé et que vos choix
  sont appliqués. **Ne plus attendre** (par appareil) et **Ne plus attendre (tous les appareils)** mettent fin à l’attente de l’objet
  Entra ou du profil pour les appareils qui attendent à ce moment-là. Vous pouvez aussi quitter la page de la file et continuer à travailler :
  les inscriptions se poursuivent en arrière-plan tant que l’application reste ouverte.
- **Retirer** : l’icône de corbeille retire un appareil, **Tout retirer** vide la file. Les deux demandent confirmation
  (capture d’écran 38). Une inscription en cours s’arrête après sa requête en cours ; un appareil déjà importé reste
  enregistré dans Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

Les étapes d’un appareil sont les suivantes : vérifier que le numéro de série n’est pas encore enregistré, importer le hachage matériel, attendre l’enregistrement
Autopilot, définir la balise de groupe et le nom d’appareil, attribuer l’utilisateur, ajouter l’appareil aux groupes et attendre le profil de
déploiement. Les trois premières étapes doivent réussir ; si un appareil échoue à ce stade, il est marqué **Échec** et les autres
appareils se poursuivent. Si une étape suivante échoue (par exemple un groupe), le problème est affiché à cette étape et l’appareil se termine
avec l’état **À vérifier**.

Lorsque tous les appareils sont traités et que chacun est **Prêt** ou **Enregistré**, la file indique **Tous les appareils sont prêts** : redémarrez
les nouveaux appareils et poursuivez avec Autopilot. Sinon, elle indique **Inscription terminée avec des problèmes** ; ouvrez les appareils
à vérifier, utilisez **Ouvrir la page de l’appareil** pour corriger le reste et **Attendre à nouveau le profil** pour attendre de nouveau
(le profil peut prendre plus de temps pour les groupes dynamiques). L’importation et les attributions sont des processus lents
chez Microsoft ; des durées de plusieurs minutes sont normales. La file n’est conservée qu’en mémoire : elle est de nouveau vide après la fin de la
session de l’application, et les hachages matériels ne sont jamais écrits sur le disque.

Autorisations : l’importation nécessite `DeviceManagementServiceConfig.ReadWrite.All`. Pour rechercher des groupes et en devenir membre, la connexion par navigateur
a en outre besoin de `Group.Read.All` et `GroupMember.ReadWrite.All` ; elles ne sont demandées que lorsque vous activez
**Paramètres → Ajouter de nouveaux appareils aux groupes**, car elles nécessitent le consentement de l’administrateur (voir [ENTRA_SETUP.md](ENTRA_SETUP.md)).
Le mode démo propose un bouton **Utiliser un hachage matériel d’exemple (démo)** qui ajoute à la file un appareil fictif (utilisateur Peter Parker,
peter@contoso.com, balise de groupe Bern_DE) ; appuyez dessus plusieurs fois pour mettre plusieurs appareils en file.

<a id="sec-5-3"></a>
### 5.3 Appareils récemment inscrits

L’onglet **Récents** liste les appareils qui se sont inscrits dans Intune au cours d’une période, du plus récent au plus ancien. Il permet de vérifier que les
appareils d’un lot sont bien arrivés, par exemple après les avoir redémarrés pour Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Choisissez **30 min**, **1 h**, **4 h**, **12 h** ou **24 h**, ou **Personnalisé**, saisissez un nombre entier d’heures (1 à 720) et
  appuyez sur **Afficher**. **Actualiser** (flèche circulaire) recharge la liste.
- Chaque appareil affiche son nom, son numéro de série, son utilisateur, son fabricant, son modèle, la version du système d’exploitation, l’heure d’inscription
  (par exemple « il y a 12 min ») et son état de conformité (**Conforme** ou **Non conforme**).
- Appuyez sur un appareil pour ouvrir ses **Détails de l’appareil** (capture d’écran 41) : numéro de série, matériel, système d’exploitation et heure d’inscription provenant d’Intune, et, depuis Autopilot, la **Balise de groupe** et l’utilisateur attribué (l’utilisateur principal d’Intune si Autopilot n’en a pas), ainsi que les **Groupes** dont l’appareil est membre. Un appareil non enregistré dans Autopilot est signalé comme tel. La lecture des groupes nécessite l’autorisation Graph `Group.Read.All` (voir **Paramètres → Ajouter de nouveaux appareils aux groupes**) ; sans elle, la page affiche une indication et le reste des détails.

<a id="sec-6"></a>
## 6. Scanner un code

Le scanner lit les codes QR (par exemple le code de pré-provisionnement Autopilot), les codes-barres (numéro de série) et
les étiquettes de nom d’appareil.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Source | Procédure |
|---|---|
| **Appareil photo** | Appuyez sur **Démarrer l’appareil photo** et autorisez l’appareil photo. Sur Android et iOS, le code est détecté automatiquement. Sur Windows, appuyez sur **Capturer et décoder**. **Arrêter l’appareil photo** le désactive. |
| **Image** | **Importer une image** lit un fichier PNG ou JPEG (jusqu’à 20 Mo). |
| **Lecteur matériel / clavier** | Les lecteurs USB et Bluetooth saisissent dans **Contenu du code** et terminent généralement par Entrée. Vous pouvez aussi saisir le texte et appuyer sur **Utiliser le texte**. |

Les images sont décodées sur l’appareil et ne sont jamais envoyées. L’appareil photo ne démarre qu’après que vous avez appuyé sur le bouton.

**Après un scan depuis l’espace de travail**, l’application affiche ce qu’elle a trouvé et demande confirmation avant de lancer la recherche :

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Appuyez sur **Rechercher l’appareil**. Un code contenant un ID Autopilot ouvre cet appareil. Un numéro de série ouvre l’appareil ayant exactement
ce numéro de série. Un code d’un autre locataire est rejeté. Les adresses web contenues dans les codes ne sont jamais ouvertes.

<a id="sec-7"></a>
## 7. Configurer un appareil

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Nom d’appareil Windows prévu** – le nom attribué à l’appareil pendant le déploiement. Vide signifie que le profil de
   déploiement nomme l’appareil. 1 à 15 lettres, chiffres ou traits d’union, pas uniquement des chiffres. L’icône QR du champ lit le
   nom depuis une étiquette.
2. **Balise de groupe** – une liste déroulante. Voir [Balise de groupe](#sec-7-1) ci-dessous.
3. Appuyez sur **Vérifier et enregistrer les modifications**. Un récapitulatif affiche les anciennes et les nouvelles valeurs. Confirmez avec **Confirmer la modification** :

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft applique les modifications Autopilot avec un délai. Les champs restent verrouillés ; appuyez sur **Recharger l’état du cloud** après une
   courte attente et vérifiez les valeurs. Si quelqu’un d’autre a modifié l’appareil entre-temps, l’application s’arrête et vous demande de recharger.

<a id="sec-7-1"></a>
### 7.1 Balise de groupe

La balise de groupe ne se saisit pas. Le champ **Balise de groupe** est une liste déroulante contenant les balises de groupe que les appareils Autopilot
de votre locataire utilisent déjà dans Intune (chargées à l’ouverture de la page, triées par nom). La liste affiche aussi la balise propre à
l’appareil.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Sélectionner une balise** dans la liste. Seules les balises déjà utilisées peuvent être sélectionnées.
- **Effacer la balise** avec la première entrée, **Aucune balise de groupe**.
- **Ajouter une nouvelle balise** avec **Nouvelle balise**. Saisissez le nom (128 caractères au maximum, sans caractères de contrôle)
  et appuyez sur **Continuer**. L’application demande alors **Créer une nouvelle balise de groupe ?** et indique le nom de la balise. Ce n’est qu’après votre confirmation avec
  **Créer la balise** qu’elle est sélectionnée. Elle apparaît sous la forme *nom (nouveau)* tant qu’elle n’est pas enregistrée. Si le nom existe déjà (même avec une
  casse différente), la balise existante est sélectionnée et aucune question n’est posée.
- Rien n’est encore écrit. La modification, y compris une nouvelle balise, n’est appliquée qu’avec **Vérifier et enregistrer les modifications** et sa confirmation.
- Pendant le chargement de la liste, le champ est désactivé. S’il est impossible de la charger, l’erreur s’affiche avec **Recharger les balises** ;
  vous pouvez toujours effacer la balise ou en ajouter une nouvelle avec confirmation.

Vérifiez soigneusement l’orthographe d’une nouvelle balise : les groupes d’appareils dynamiques et les attributions Autopilot en dépendent.
Ce sont les rôles Intune et les balises d’étendue de votre compte, et non cette liste, qui déterminent qui peut modifier quels appareils.

**Utilisateur Autopilot** – **Sélectionner un utilisateur** recherche dans le locataire par nom ou début d’UPN (25 résultats au maximum). **Supprimer l’attribution**
efface l’utilisateur. Les deux demandent une confirmation.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Identité et état de gestion actuel** affiche l’ID Autopilot, le numéro de série (lecture seule) et, lorsqu’ils sont disponibles,
les enregistrements Intune et Entra ID. Ils peuvent être absents pendant le pré-provisionnement, ce qui est normal.

Les modifications effectuées ici ne renomment pas un appareil Windows déjà géré et ne changent pas l’utilisateur principal Intune.

<a id="sec-8"></a>
## 8. Mode démo

**Découvrir la démo hors ligne** ouvre l’espace de travail avec deux appareils fictifs. Rien n’est envoyé à Microsoft et
les modifications restent en mémoire jusqu’à ce que vous quittiez la démo. Utilisez-la pour essayer l’application, pour la formation ou pour la validation par les stores.
Les écrans de démonstration portent une bannière **DÉMO**.

<a id="sec-9"></a>
## 9. Langue

L’application suit la langue de l’appareil et prend en charge 30 langues : English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română et ਪੰਜਾਬੀ.
Les autres langues affichent l’anglais. L’arabe, le persan et l’ourdou s’écrivent de droite à gauche et toute la mise en page est inversée.
Changez la langue avec l’icône de traduction (ou dans les paramètres). La liste défile :

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Par défaut du système** revient à la langue de l’appareil. Le choix est mémorisé. Sous Android 13+ et iOS, vous pouvez aussi
définir la langue par application dans les paramètres du système.

<a id="sec-10"></a>
## 10. Confidentialité et sécurité

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Les images sont traitées sur l’appareil et ne sont jamais envoyées. Pas de publicité, pas d’analyse.
- Les données des appareils sont échangées uniquement avec Microsoft Graph dans le locataire auquel vous êtes connecté. Le hachage matériel d’un nouvel
  appareil n’est envoyé à Microsoft Graph que lorsque vous lancez la file d’attente d’inscription.
- Les jetons et les données des appareils restent en mémoire et sont supprimés à la fin de la session de l’application.
- Seuls l’ID du locataire, l’ID de l’application et la langue sont stockés en clair. Les mots de passe et les secrets client ne sont stockés
  que si vous activez **Enregistrer les identifiants**, et alors uniquement dans le magasin de clés du système d’exploitation.
- Le **verrouillage de l’application** facultatif ([4.1](#sec-4-1)) permet au système d’exploitation de vous vérifier par
  empreinte digitale, reconnaissance faciale ou code PIN de l’appareil avant l’ouverture de l’application. Les données biométriques n’atteignent jamais l’application.
- La connexion utilise les pages de Microsoft (navigateur ou code). La page du code n’est ouverte que pour les adresses HTTPS de Microsoft.
- **Confidentialité** affiche l’avis à tout moment, avec les licences open source.

<a id="sec-11"></a>
## 11. Dépannage

| Message | Que faire |
|---|---|
| Nom d’utilisateur ou mot de passe incorrect. | Vérifiez le compte. Essayez la connexion par navigateur ou par code. |
| Ce compte nécessite l’authentification multifacteur… | Utilisez **Connexion utilisateur avec un code (MFA)** ou la connexion par navigateur. |
| Une stratégie d’accès conditionnel (Conditional Access) a bloqué la connexion. | Votre organisation bloque cette méthode. Utilisez la connexion par navigateur avec votre inscription d’application. |
| L’application de connexion n’est pas disponible dans ce locataire. | L’application Microsoft Graph Command Line Tools n’est pas autorisée dans le locataire. Contactez votre administrateur ou utilisez la connexion par navigateur. |
| Le consentement pour les autorisations de l’application est manquant. | Un administrateur doit accorder le consentement de l’administrateur. |
| Le locataire est introuvable. | Vérifiez le domaine du nom d’utilisateur ou l’ID du locataire. |
| Saisissez le nom d’utilisateur sous la forme name@company.com… | Le locataire est déterminé à partir du domaine du nom d’utilisateur. |
| Le code a expiré… / La connexion a été refusée. | Relancez la connexion par code. |
| Le secret client n’est pas valide. / Le secret client a expiré. | Saisissez la **valeur** du secret, et non l’ID du secret, ou créez un nouveau secret. |
| HTTP 403 : Autorisation manquante… | Il manque un rôle Intune au compte, ou le consentement administrateur est manquant. |
| HTTP 404 : Appareil introuvable… | Code incorrect ou locataire incorrect. |
| HTTP 429 : Microsoft limite les requêtes… | Attendez le nombre de secondes indiqué et réessayez. |
| Ce code QR appartient à un autre locataire. | Vous êtes connecté à un autre locataire que celui du code QR. |
| Aucun code QR ni code-barres lisible trouvé. | Rapprochez-vous, évitez les reflets, ou saisissez le numéro de série. |
| Appareil photo non disponible. | Autorisez l’appareil photo dans les paramètres du système ou utilisez **Importer une image** / la saisie manuelle. |
| Les identifiants n’ont pas pu être enregistrés ou lus de manière sécurisée sur cet appareil. | Le magasin de clés de l’appareil est verrouillé ou indisponible. Désactivez **Enregistrer les identifiants** ou déverrouillez l’appareil. |
| Aucune empreinte digitale, reconnaissance faciale ni verrouillage d’écran n’est configuré sur cet appareil… | Configurez un verrouillage d’écran ou la biométrie dans les paramètres de l’appareil, puis activez de nouveau le verrouillage de l’application. |
| Trop de tentatives échouées… | Patientez un instant ou déverrouillez l’appareil avec son code PIN, puis appuyez de nouveau sur **Déverrouiller**. |
| L’identité n’a pas pu être vérifiée. | Appuyez sur **Déverrouiller** et réessayez. Utilisez le code PIN de l’appareil si le capteur continue d’échouer. |
| Saisissez un ID d’application (GUID) ou au moins deux caractères du nom de l’application. | La recherche d’applications nécessite un GUID complet ou au moins deux caractères du nom. |
| Aucune application trouvée / Aucune application Intune avec cet ID n’a été trouvée. | Vérifiez l’ID et le locataire. Les noms sont recherchés dans le nom de l’application et chez l’éditeur. |
| HTTP 403 dans l’onglet **Applications**. | Le compte ou l’inscription d’application ne dispose pas de `DeviceManagementApps.Read.All` ou d’un rôle Intune autorisé à lire les applications. |
| Impossible de charger les balises de groupe (erreur avec **Recharger les balises**). | Vérifiez la connexion et l’autorisation Intune, puis appuyez sur **Recharger les balises**. Effacer la balise ou en ajouter une nouvelle fonctionne toujours. |
| Je ne parviens plus à déverrouiller l’application. | Appuyez sur **Déverrouillage impossible ? Réinitialiser l’application** sur l’écran de verrouillage (supprime les identifiants et les ID enregistrés). |
| Il ne s’agit pas de données de hachage matériel de Get-WindowsAutopilotInfo. / Le hachage matériel est incomplet… | Le texte n’est ni une partie de code QR ni le CSV du script. Scannez les codes QR affichés par `-QRCode` ou importez le CSV de `-OutputFile`. |
| Les parties scannées ne correspondent pas. | Un code est endommagé ou appartient à un autre appareil. Scannez à nouveau la série depuis le début. |
| Un appareil portant le numéro de série … est déjà enregistré dans Autopilot. | L’appareil existe déjà. Ouvrez-le dans la liste des appareils au lieu de l’inscrire de nouveau. |
| L’appareil … est déjà dans la file d’attente. | Chaque numéro de série ne peut figurer qu’une seule fois dans la file. Ouvrez la file pour le voir, ou retirez-le d’abord. |
| Saisissez un nombre entier d’heures de 1 à 720. | La période personnalisée de l’onglet **Récents** doit être comprise entre 1 et 720 heures. |
| Microsoft a rejeté le hachage matériel… (code …) | Microsoft a refusé l’importation, par exemple parce que le hachage appartient à un autre locataire. Consultez le code dans la documentation Microsoft. |
| Cela a pris trop de temps. L’importation peut encore aboutir… | Microsoft est lent. Consultez la liste des appareils après quelques minutes. |
| L’appareil n’a pas pu être ajouté au groupe… | Le groupe est dynamique, ou la connexion n’a pas `GroupMember.ReadWrite.All` (activez **Ajouter de nouveaux appareils aux groupes** dans les paramètres et reconnectez-vous), ou vous n’avez pas le droit de modifier ce groupe. |
| L’objet appareil Entra n’existe pas encore… | L’enregistrement n’est pas terminé. Ajoutez les groupes plus tard sur la page de l’appareil ou dans Entra. |

Si un problème persiste, notez l’**ID de requête** affiché avec les erreurs HTTP et communiquez-le à votre administrateur.
La configuration de l’inscription d’application est décrite dans [ENTRA_SETUP.md](ENTRA_SETUP.md).
