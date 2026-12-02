<a id="top"></a>
# Microsoft-Entra-Einrichtung für Autopilot Companion

Englisches Original: [ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Dokumenthistorie**

| Version | Datum | Autor | Änderung |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Erstversion: Anmeldemethoden, Berechtigungen, gespeicherte Anmeldedaten. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | App-Sperre, Berechtigung für die Intune-App-Suche, Hinweis zur Berechtigung für Gruppentags. In 30 Sprachen übersetzt (`translations/`). |
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Übersetzung der englischen Anleitung (Version 1.1.0). |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Aktualisiert für die englische Anleitung, Version 1.2.0 (Registrieren neuer Geräte, Gruppenberechtigungen). |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | Code- und Kennwortanmeldung verwenden *Microsoft Graph Command Line Tools*; der abgeschaltete Client *Microsoft Intune PowerShell* scheiterte mit AADSTS700016. Explizite Berechtigungen und Einwilligung. |
| 1.4.0 | 2026-12-02 | Wolfgang Bäck                     | Browser-Anmeldung braucht nur den Benutzernamen (integrierter Client, Umleitung `http://localhost`); die eigene App-Registrierung ist optional. |

Die App kann sich auf vier Arten mit einem Mandanten verbinden. Wählen Sie die Methode unter **Einstellungen → Authentifizierungsmethode**.
Die Benutzeranmeldungen (Browser, Code, Kennwort) verwenden den integrierten öffentlichen Client und benötigen keine IDs, nur den
Benutzernamen. Die Unternehmens-App verwendet immer Ihre eigene App-Registrierung; die Browser-Anmeldung kann optional eine verwenden.

| Methode | Grant | Benötigte IDs | Berechtigungen | Benötigt ein Geheimnis | MFA / Conditional Access |
|---|---|---|---|---|---|
| **Benutzeranmeldung (Browser)** – empfohlen | Authorization Code + PKCE | Keine (Benutzername); eigene App-Registrierung optional | Delegiert | Nein | Unterstützt |
| **Benutzeranmeldung mit Code (MFA)** | Gerätecode | Keine (Benutzername) | Delegiert | Nein | **Unterstützt** |
| **Benutzername & Kennwort** | Resource Owner Password (ROPC) | Keine (Benutzername) | Delegiert | Nein | Wechselt zur Codeanmeldung, wenn MFA erforderlich ist |
| **Unternehmens-App (Clientgeheimnis)** | Client Credentials | Mandant + App-ID | Anwendung | Ja | entfällt (kein Benutzer) |

<a id="sec-common"></a>
## Gemeinsame Schritte (eigene App-Registrierung)

Nur für die Unternehmens-App oder für die Browser-Anmeldung, wenn Ihre Organisation den integrierten Client sperrt.

1. Entra Admin Center → **App-Registrierungen** → **Neue Registrierung** (einzelner Mandant).
2. **Verzeichnis-ID (Mandant)** und **Anwendungs-ID (Client)** kopieren und auf der Anmeldeseite eintragen (Browser-Anmeldung:
   **Eigene App-Registrierung (optional)**).

<a id="sec-browser"></a>
## Benutzeranmeldung (Browser)

Empfohlen. Unterstützt MFA, Passkeys und Conditional Access. **Keine Mandanten-ID, keine App-ID und keine App-Registrierung
nötig**:

1. Geben Sie Ihren Benutzernamen ein (`alex@contoso.com`). Der Mandant wird aus der Domäne ermittelt; die Microsoft-Seite öffnet
   sich mit bereits eingetragenem Namen.
2. Geben Sie Kennwort und MFA auf der Microsoft-Seite ein (In-App-Browser unter Android/iOS, Systembrowser unter Windows).
3. Die App meldet sich mit dem öffentlichen Microsoft-Client *Microsoft Graph Command Line Tools*
   (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) und dessen registrierter Umleitungs-URI `http://localhost` an: Die App
   lauscht auf einem zufälligen lokalen Port und empfängt dort die Antwort.
4. Die unten aufgeführten delegierten Berechtigungen benötigen einmalig die **Administratoreinwilligung** (*Im Namen Ihrer
   Organisation zustimmen* bei der ersten Anmeldung eines Administrators oder *Unternehmensanwendungen → Microsoft Graph
   Command Line Tools → Berechtigungen*).

### Optional: eigene App-Registrierung

Nur nötig, wenn Ihre Organisation den integrierten Client sperrt. Öffnen Sie auf der Anmeldeseite **Eigene App-Registrierung
(optional)** und tragen Sie Mandanten- und App-ID ein; sie werden auf diesem Gerät gespeichert. Konfigurieren Sie die Registrierung:

- **Authentifizierung → Plattform hinzufügen → Mobil- und Desktopanwendungen**. Fügen Sie diese Umleitungs-URIs hinzu:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Öffentliche Clientflows zulassen**: nicht erforderlich.
- **API-Berechtigungen → Microsoft Graph → Delegierte Berechtigungen**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (nur für die Suche im Reiter **Apps**), `Device.Read.All`. Erteilen Sie die Administratoreinwilligung.
- Der angemeldete Benutzer benötigt eine Intune-Rolle, die Windows-Autopilot-Geräte verwalten darf. Dieselbe Rolle und dieselbe
  Berechtigung (`DeviceManagementServiceConfig.ReadWrite.All`) werden verwendet, um die Gruppentags zu lesen, die die
  Geräteseite in der Auswahlliste **Gruppentag** anbietet (die Tags aller Autopilot-Geräte des Mandanten) und um
  **neue Geräte zu registrieren** (Import des Hardware-Hashs mit dem Autopilot-Geräteimport).
- Um im Reiter **Registrieren** neue Geräte zu Gruppen hinzuzufügen (Gruppen suchen, Mitglieder hinzufügen), benötigt die Anmeldung zusätzlich die
  delegierten Berechtigungen `Group.Read.All` und `GroupMember.ReadWrite.All`. Fügen Sie sie der App-Registrierung hinzu, erteilen Sie die
  Administratoreinwilligung und schalten Sie **Einstellungen → Neue Geräte zu Gruppen hinzufügen** ein. Der Schalter ist standardmäßig aus, weil eine fehlende
  Einwilligung die Browser-Anmeldung blockiert. Der angemeldete Benutzer muss die Mitgliedschaft der Gruppen ändern dürfen
  (zum Beispiel als Gruppenbesitzer oder mit einer Rolle wie *Gruppenadministrator*). Gruppen mit dynamischer Mitgliedschaft können Geräte nicht
  direkt aufnehmen und werden nicht angeboten.

Die Berechtigungen und die Intune-Rolle oben gelten auch für den integrierten Client.

<a id="sec-devicecode"></a>
## Benutzeranmeldung mit Code (MFA)

Verwenden Sie diese Methode, wenn das Konto Multi-Faktor-Authentifizierung (MFA) verlangt. Sie ist der einfachste Weg, sich
mit MFA anzumelden, da sie **keine Mandanten-ID, keine App-ID und keine App-Registrierung** benötigt.

1. Wählen Sie **Einstellungen → Authentifizierungsmethode → Benutzeranmeldung mit Code (MFA)** und geben Sie Ihren Benutzernamen
   (`alex@contoso.com`) ein. Der Mandant wird aus dessen Domäne übernommen.
2. Die App zeigt einen kurzen Code und die Microsoft-Seite (`microsoft.com/devicelogin`). Tippen Sie auf **Anmeldeseite
   öffnen**, oder öffnen Sie die Seite auf einem anderen Gerät (zum Beispiel Ihrem Smartphone).
3. Geben Sie den Code ein, melden Sie sich an und bestätigen Sie MFA. Die App macht von selbst weiter.

Hinweise:

- Die App meldet sich mit dem öffentlichen Microsoft-Client *Microsoft Graph Command Line Tools* an
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`, der Client von `Connect-MgGraph`). Er ist in jedem Mandanten verfügbar.
  Der frühere Client *Microsoft Intune PowerShell* (`d1ddf0e4-…`) des ursprünglichen Windows Autopilot Companion
  wurde von Microsoft abgeschaltet und wird mit AADSTS700016 abgelehnt (*„Die Anmelde-App ist in diesem Mandanten
  nicht verfügbar“*); App-Versionen vor dieser Änderung müssen aktualisiert werden.
- Die App fordert die delegierten Berechtigungen an, die unter der Browser-Anmeldung aufgeführt sind (plus die
  Gruppenberechtigungen, wenn **Einstellungen → Neue Geräte zu Gruppen hinzufügen** eingeschaltet ist). Sie benötigen eine
  **Administratoreinwilligung**: Bei der ersten Anmeldung bestätigt ein Administrator sie auf der Microsoft-Seite
  (*Im Namen Ihrer Organisation zustimmen*), oder er erteilt sie unter *Unternehmensanwendungen → Microsoft Graph
  Command Line Tools → Berechtigungen*. Ohne Einwilligung meldet die App, dass die Einwilligung fehlt.
- Blockiert Ihr Mandant diese App (*Aktiviert für die Benutzeranmeldung?* = Nein oder *Zuweisung erforderlich*), lassen Sie
  sie zu oder verwenden Sie die Browser-Anmeldung mit Ihrer eigenen App-Registrierung.
- Conditional Access kann den Gerätecode-Flow blockieren (Bedingung *Authentifizierungsflüsse*). Die App zeigt dann
  *„Eine Conditional Access-Richtlinie hat die Anmeldung blockiert“*; verwenden Sie die Browser-Anmeldung.
- Der Code ist 15 Minuten gültig. **Abbrechen** schließt den Dialog und beendet das Warten.
- Es werden nur HTTPS-Seiten von Microsoft angezeigt oder geöffnet. In der App wird kein Kennwort eingegeben.
- Mit **Anmeldedaten auf diesem Gerät speichern** wird nur der Benutzername gespeichert.

<a id="sec-password"></a>
## Benutzername & Kennwort

Nur für Testmandanten oder Dienstkonten, die von MFA ausgenommen sind. Microsoft rät von diesem Flow ab.

**Verlangt das Konto MFA, macht die App automatisch mit der oben beschriebenen Codeanmeldung weiter**, sodass sich auch
MFA-Konten anmelden können.

**Es werden keine App-Registrierung, Mandanten-ID oder App-ID benötigt:**

- Der Mandant wird aus der Domäne des Benutzernamens übernommen (`alex@contoso.com` → `contoso.com`).
- Die App meldet sich mit demselben öffentlichen Client wie die Codeanmeldung an (*Microsoft Graph Command Line Tools*,
  `14d82eec-204b-4c2f-b7e8-296a70dab67e`) und fordert dieselben delegierten Berechtigungen an. Um einen anderen öffentlichen Client zu verwenden,
  erstellen Sie die App mit `--dart-define=PUBLIC_CLIENT_ID=<app id>`.
- Die Berechtigungen benötigen vorab eine Administratoreinwilligung (der Kennwort-Flow kann keine Einwilligungsseite anzeigen;
  melden Sie sich einmal als Administrator mit Code an), und der Benutzer benötigt eine Intune-Rolle, die Windows-Autopilot-Geräte verwalten darf.
- Das Konto darf weder MFA, einen Passkey noch eine Conditional-Access-Richtlinie verlangen, die diesen Flow blockiert.
  Andernfalls zeigt die App *„Dieses Konto erfordert Multi-Faktor-Authentifizierung (MFA)“* oder
  *„Eine Conditional Access-Richtlinie hat die Anmeldung blockiert“*. Verwenden Sie dann die Browser-Anmeldung.
- Gastkonten: Verwenden Sie die Browser-Anmeldung, oder melden Sie sich mit dem Benutzernamen des Zielmandanten an.

<a id="sec-enterprise"></a>
## Unternehmens-App (Clientgeheimnis)

Die App handelt als die App-Registrierung selbst, ohne angemeldeten Benutzer.

- **Zertifikate & Geheimnisse → Neuer geheimer Clientschlüssel**. Geben Sie den **Wert** des Geheimnisses (nicht die Geheimnis-ID) in der App ein.
  Legen Sie ein kurzes Ablaufdatum fest und erneuern Sie es regelmäßig.
- **API-Berechtigungen → Microsoft Graph → Anwendungsberechtigungen**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (nur für die Suche im Reiter **Apps**),
  `Device.Read.All`, `User.Read.All` und, um neue Geräte zu Gruppen hinzuzufügen, `Group.Read.All` und
  `GroupMember.ReadWrite.All`. Erteilen Sie die Administratoreinwilligung.
- Verwenden Sie eine eigene Registrierung mit minimalen Rechten. Das Geheimnis gewährt jedem, der es besitzt,
  mandantenweiten Zugriff.
- Die App fordert den Bereich `https://graph.microsoft.com/.default` an, sodass genau die erteilten Anwendungsberechtigungen
  gelten.

<a id="sec-credentials"></a>
## Anmeldedaten speichern

Standardmäßig wird nichts Geheimes gespeichert. Unter **Einstellungen → Anmeldedaten** können Sie
**Anmeldedaten auf diesem Gerät speichern** einschalten:

- Benutzername, Kennwort und Clientgeheimnis werden nach erfolgreicher Anmeldung im Speicher des Betriebssystems abgelegt:
  Keychain (iOS), Keystore-gestützte Verschlüsselung (Android), Anmeldeinformationsverwaltung (Windows).
- Sie werden nie in den Einstellungen, in Protokollen oder in Sicherungen gespeichert (die Android-Sicherung ist deaktiviert).
- Das Ausschalten der Option, **Gespeicherte Anmeldedaten löschen** und **Konfiguration löschen** auf der Anmeldeseite
  löschen sie. Tokens bleiben immer im Arbeitsspeicher und werden verworfen, wenn die App-Sitzung endet.
- Die Browser-Anmeldung speichert nie ein Kennwort; Microsoft verwaltet diese Sitzung.

<a id="sec-applock"></a>
### Gespeicherte Anmeldedaten mit der App-Sperre schützen

Gespeicherte Anmeldedaten werden verschlüsselt abgelegt, sind aber für jeden lesbar, der die App auf einem entsperrten Gerät öffnen kann.
Schalten Sie für gemeinsam genutzte oder mobile Geräte **Einstellungen → App-Schutz → Mit Biometrie entsperren** ein:

- Die App öffnet sich erst, nachdem das Betriebssystem den Benutzer per Fingerabdruck, Gesicht oder Geräte-PIN überprüft hat
  (BiometricPrompt unter Android, Face ID / Touch ID unter iOS, Windows Hello unter Windows). Die App erhält nie
  biometrische Daten.
- Nach einem Kaltstart werden die App-Inhalte und damit die gespeicherten Anmeldedaten vor dem Entsperren nicht einmal geladen.
- Die Sperre greift nach der gewählten Zeit im Hintergrund erneut (sofort, 1, 5 oder 15 Minuten). Die Anmeldung im
  Browser, die Abfrage der Kameraberechtigung und die Bildauswahl lösen sie nicht aus.
- Zum Ein- oder Ausschalten der Sperre ist eine erfolgreiche Überprüfung nötig. **Entsperren nicht möglich? App zurücksetzen** auf dem Sperrbildschirm löscht
  gespeicherte Anmeldedaten, gespeicherte IDs und die Sperreinstellung, anstatt die Sperre zu umgehen.
- Die Sperreinstellung ist eine normale App-Einstellung: Sie schützt vor beiläufigem Zugriff, nicht vor einem Gerät mit Root-Zugriff oder
  Jailbreak. Verwenden Sie dafür die Geräteverwaltung (Intune-Compliance, Richtlinie für die Geräte-PIN).
- Intune/MDM-Tipp: Eine Richtlinie für Geräte-PIN oder Biometrie ist Voraussetzung. Ohne Bildschirmsperre verweigert die App das
  Einschalten der Sperre.

<a id="sec-errors"></a>
## Fehlermeldungen

| Meldung | Typische Ursache |
|---|---|
| Ungültiger Benutzername oder ungültiges Kennwort | Falsche Anmeldedaten (AADSTS50126) |
| Erfordert Multi-Faktor-Authentifizierung | MFA erzwungen (AADSTS50076/50079): Browser-Anmeldung verwenden |
| Conditional Access hat die Anmeldung blockiert | AADSTS53003 und verwandte |
| Administratoreinwilligung fehlt | AADSTS65001: Administratoreinwilligung erteilen |
| Clientgeheimnis ist ungültig / abgelaufen | AADSTS7000215 / 7000222: den Wert des Geheimnisses eingeben oder ein neues erstellen |
| Anwendungs-ID in diesem Mandanten nicht gefunden | AADSTS700016: Client-ID und Mandant prüfen |
| „Öffentliche Clientflows zulassen“ aktivieren | AADSTS7000218: Der öffentliche Client des Mandanten erlaubt keine Anmeldung mit Benutzername und Kennwort |
| Das Gerät konnte der Gruppe nicht hinzugefügt werden | Die Gruppe ist dynamisch, oder `GroupMember.ReadWrite.All` ist nicht erteilt bzw. nicht angefordert (Schalter in den Einstellungen), oder der Benutzer darf die Gruppe nicht ändern |
