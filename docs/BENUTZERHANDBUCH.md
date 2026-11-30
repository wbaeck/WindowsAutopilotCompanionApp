# Autopilot Companion – Benutzerhandbuch

| | |
|---|---|
| **Produkt** | Autopilot Companion App (Android, iOS, Windows) |
| **Version** | 1.1.0 |
| **Sprachen** | 30 Sprachen, siehe [Sprache](#9-sprache) und die [Übersetzungen](translations/README.md) |
| **Englische Version** | [USER_MANUAL.md](USER_MANUAL.md) |

**Dokumenthistorie**

| Version | Datum | Autor | Änderung |
|---|---|---|---|
| 1.0.0 | 2026-11-21 | Carecon Engineering (AI-assisted) | Erste Version. |
| 1.1.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Abschnitt 4.1 App-Schutz (Entsperren mit Biometrie), Einträge zu Datenschutz und Fehlerbehebung, Screenshots 23–25. |
| 1.2.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Produkttitel und Verweise auf der Anmeldeseite, Vergleich mit dem Microsoft-Beispiel und der Power-Apps-Companion-App, Abschnitt 5.1 Apps (Intune-App-Suche), Screenshots 26–27. |
| 1.3.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Gruppentag ist eine Auswahlliste der in Intune verwendeten Tags mit Eintrag zum Entfernen und bestätigten neuen Tags (Abschnitt 7.1, Screenshots 28–29); die Gruppentag-Liste in den Einstellungen entfällt. |
| 1.4.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Die App und ihre Dokumentation sind in 30 Sprachen verfügbar (Abschnitt 9); Übersetzungen dieses Handbuchs in `translations/`. |

Die Screenshots zeigen die deutsche Oberfläche auf einem Smartphone, sofern nichts anderes steht. Sie werden aus
der App selbst erzeugt (`tool/generate_manual_screenshots.ps1`) und entsprechen deshalb der aktuellen Version.

---

## Inhalt

1. [Wofür die App da ist](#1-wofür-die-app-da-ist)
2. [Installation](#2-installation)
3. [Anmelden](#3-anmelden)
4. [Einstellungen](#4-einstellungen)
5. [Arbeitsbereich](#5-arbeitsbereich)
6. [Code scannen](#6-code-scannen)
7. [Gerät konfigurieren](#7-gerät-konfigurieren)
8. [Demo-Modus](#8-demo-modus)
9. [Sprache](#9-sprache)
10. [Datenschutz und Sicherheit](#10-datenschutz-und-sicherheit)
11. [Fehlerbehebung](#11-fehlerbehebung)

---

## 1. Wofür die App da ist

Autopilot Companion unterstützt die IT bei der **Windows-Autopilot-Vorbereitung (Pre-Provisioning / White Glove)**.
Sie erkennen ein Gerät am QR-Code, Barcode oder an der Seriennummer und ändern dann in Microsoft Intune / Autopilot:

- den **geplanten Gerätenamen** (Computername),
- den **Gruppentag**,
- den **Autopilot-Benutzer** (zuweisen oder entfernen),
- und sehen den schreibgeschützten **Intune- und Entra-ID-Status** des Geräts.

Die App startet nie eine Bereitstellung, ein Reseal oder einen Neustart. Ein gescannter Code ändert nie von selbst
etwas. Jede Änderung braucht Ihre Bestätigung.

**Sie benötigen**

- Ein Microsoft-Geschäftskonto im Mandanten, dem die Geräte gehören, mit einer Intune-Rolle, die Windows-Autopilot-Geräte
  verwalten darf.
- Für Browser-Anmeldung und Unternehmens-App: die Mandanten-ID und die Anwendungs-ID (Client-ID) einer App-Registrierung
  (siehe [ENTRA_SETUP.md](ENTRA_SETUP.md)). Die anderen Methoden brauchen keine der beiden IDs.

**Vergleich mit den beiden Apps, auf denen diese App aufbaut**

Die App ist der Nachfolger der archivierten Xamarin-Beispiel-App
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) von Microsoft und übernimmt die
Funktionen der
[Power-Apps-Companion-App](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
von Mike’s MDM Blog. „–“ bedeutet: Die Funktion wird in dieser Quelle nicht beschrieben.

| Funktion | Microsoft-Beispiel | Power-Apps-Companion | Diese App |
|---|:---:|:---:|:---:|
| Anmeldung am eigenen Mandanten | ✔ | ✔ | ✔ (4 Methoden, MFA) |
| In einem anderen Mandanten arbeiten (Gast / Partner) | ✔ (Mandanten-ID) | – | ✔ |
| Geräte nach Seriennummer suchen | ✔ | ✔ | ✔ |
| Pre-Provisioning-QR-Code scannen | ✔ | ✔ | ✔ |
| Barcode der Seriennummer scannen | – | ✔ | ✔ (auch Gerätenamen-Etiketten) |
| Gruppentag ändern | ✔ | ✔ | ✔ |
| Gruppentag aus einer Liste wählen | – | ✔ | ✔ (Auswahlliste der in Intune verwendeten Tags, neue Tags mit Bestätigung, [7.1](#71-gruppentag)) |
| Geplanten Gerätenamen ändern | ✔ | – | ✔ |
| Benutzer zuweisen, ändern oder entfernen | ✔ | ✔ | ✔ |
| Intune-/Entra-Gerätedetails anzeigen | – | ✔ | ✔ |
| Intune-App per ID nachschlagen (ESP-Fehlersuche) | – | ✔ | ✔ ([5.1](#51-apps-eine-intune-app-nachschlagen)), auch per Name |
| Android, iOS und Windows aus einer Codebasis | Xamarin (nicht mehr unterstützt) | Power Apps | ✔ Flutter |
| App-Sperre, 30 Sprachen, Offline-Demo | – | – | ✔ |

## 2. Installation

| Plattform | Vorgehen |
|---|---|
| **Windows 10/11 (x64)** | `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` ausführen, oder `AutopilotCompanion-1.1.0-Windows-x64.zip` entpacken und `autopilot_companion.exe` starten. |
| **Android 7.0+** | `AutopilotCompanion-1.1.0-Android-debug.apk` auf das Gerät kopieren, öffnen und im Dateimanager „Unbekannte Apps installieren“ erlauben. Die Kamera erlauben, wenn der Scanner danach fragt. |
| **iOS** | Mit Xcode auf einem Mac gebaut und über TestFlight oder den App Store verteilt. |

Die Dateien liegen im Ordner `dist`, zusammen mit `SHA256SUMS.txt` zur Prüfung der Downloads.

## 3. Anmelden

Die Anmeldeseite fragt nach den Angaben der gewählten Methode. **Offline-Demo erkunden** funktioniert ohne
Microsoft-Konto ([Demo-Modus](#8-demo-modus)). Die beiden Symbole oben rechts wechseln die [Sprache](#9-sprache) und öffnen
die [Einstellungen](#4-einstellungen).

| 1. Browser (empfohlen) | 2. Code (MFA) |
|:---:|:---:|
| <img src="screenshots/manual/de/01_login_browser.png" width="280"> | <img src="screenshots/manual/de/02_login_code.png" width="280"> |
| **3. Benutzername & Kennwort** | **4. Unternehmens-App** |
| <img src="screenshots/manual/de/03_login_password.png" width="280"> | <img src="screenshots/manual/de/04_login_enterprise.png" width="280"> |

Die Zeile **Authentifizierung: …** zeigt die aktuelle Methode. **Ändern** öffnet die Einstellungen.

Die Karte beginnt mit dem Titel **Companion-App für Microsoft Intune Autopilot**. Am Ende verweist **Basiert auf** auf die
Microsoft-Beispiel-App und die Power-Apps-Companion-App, auf denen diese App aufbaut (sie öffnen sich im Browser). Dies
ist eine unabhängige App von Carecon und steht in keiner Verbindung zu Microsoft.

### 3.1 Benutzeranmeldung (Browser) – empfohlen

Unterstützt MFA und Conditional Access.

1. **Verzeichnis-ID (Mandant)** und **Anwendungs-ID (Client)** Ihrer App-Registrierung eingeben.
2. **Mit Microsoft anmelden** tippen. Der Systembrowser öffnet sich; melden Sie sich an und bestätigen Sie MFA.
3. Der Browser kehrt zur App zurück, die den Arbeitsbereich öffnet.

Beide IDs werden auf diesem Gerät gemerkt (sie sind nicht geheim). **Konfiguration löschen** entfernt sie.

### 3.2 Benutzeranmeldung mit Code (MFA)

Der einfachste Weg für Konten mit MFA. **Mandanten-ID und App-ID sind nicht nötig.**

1. **Benutzername (UPN)** eingeben, zum Beispiel `alex@contoso.com`, und **Mit Code anmelden** tippen.
2. Ein Dialog zeigt einen kurzen Code und die Microsoft-Seite.
3. **Anmeldeseite öffnen** tippen, oder die Seite auf einem anderen Gerät öffnen, etwa dem Smartphone. Code eingeben,
   anmelden und MFA bestätigen. **Code kopieren** legt den Code in die Zwischenablage.
4. Sobald Sie fertig sind, meldet sich die App selbst an. **Abbrechen** beendet das Warten. Der Code gilt 15 Minuten.

<img src="screenshots/manual/de/11_device_code_dialog.png" width="280">

### 3.3 Benutzername & Kennwort

Für Testmandanten und Konten ohne MFA. **Mandanten-ID und App-ID sind nicht nötig.**

1. **Benutzername (UPN)** (`name@firma.com`) und **Kennwort** eingeben. Das Augensymbol zeigt oder verbirgt das Kennwort.
2. **Mit Microsoft anmelden** tippen.

**Verlangt das Konto MFA, macht die App automatisch mit der Code-Anmeldung weiter** und erklärt, warum:

<img src="screenshots/manual/de/12_mfa_fallback_dialog.png" width="280">

Microsoft rät von Kennwörtern in Apps ab. Conditional Access kann diese Methode blockieren; nutzen Sie dann die
Browser-Anmeldung.

### 3.4 Unternehmens-App (Clientgeheimnis)

Die App tritt selbst als App-Registrierung auf, ohne angemeldeten Benutzer.

1. **Mandanten-ID**, **Anwendungs-ID (Client)** und den **Wert des Clientgeheimnisses** (nicht die Geheimnis-ID) eingeben.
2. **Mit Unternehmens-App verbinden** tippen.

Verwenden Sie eine eigene Registrierung mit minimalen Rechten und erneuern Sie das Geheimnis regelmäßig.

### 3.5 Eingabefehler

Fehlende oder falsche Felder werden markiert, bevor etwas an Microsoft gesendet wird.

<img src="screenshots/manual/de/06_login_validation.png" width="280">

Auf Desktop und Tablet zeigt die Seite neben dem Formular zusätzlich ein Informationsfeld:

<img src="screenshots/manual/de/05_login_desktop.png" width="640">

## 4. Einstellungen

Die Einstellungen öffnen Sie mit dem Zahnrad auf der Anmeldeseite (oder mit **Ändern** in der Zeile *Authentifizierung*).

<img src="screenshots/manual/de/08_settings.png" width="280"> <img src="screenshots/manual/de/09_settings_password.png" width="280">

**Authentifizierungsmethode** – eine der vier Methoden wählen. Die Auswahl wird sofort gespeichert und von der
Anmeldeseite verwendet. Manche Methoden zeigen einen Hinweis, etwa dass Microsoft von Kennwörtern abrät.

**Anmeldedaten**

- **Anmeldedaten auf diesem Gerät speichern** ist **standardmäßig aus**. Ist es an und eine Anmeldung gelang, legt die App
  Benutzername, Kennwort oder Clientgeheimnis verschlüsselt im Schlüsselspeicher des Systems ab (Keychain auf iOS,
  Keystore auf Android, Anmeldeinformationsverwaltung auf Windows). Sie werden beim nächsten Start wieder eingetragen.
- Bei der Code-Anmeldung wird nur der Benutzername gespeichert. Die Browser-Anmeldung speichert nie ein Kennwort.
- **Gespeicherte Anmeldedaten löschen** entfernt alles. Auch das Ausschalten der Option löscht sie.

**Sprache** – die App-Sprache wählen (siehe [Sprache](#9-sprache)).

### 4.1 App-Schutz (Entsperren mit Biometrie)

Sie können verlangen, dass die App bei jedem Öffnen mit Fingerabdruck, Gesichtserkennung oder der Geräte-PIN
entsperrt wird. Gespeicherte Anmeldedaten bleiben dadurch hinter Ihrer Geräteidentität gesperrt, auch wenn jemand
anderes das entsperrte Smartphone oder den PC in der Hand hält.

<img src="screenshots/manual/de/23_settings_app_lock.png" width="280"> <img src="screenshots/manual/de/24_lock_screen.png" width="280"> <img src="screenshots/manual/de/25_lock_reset.png" width="280">

1. Öffnen Sie **Einstellungen → App-Schutz** und schalten Sie **Mit Biometrie entsperren** ein. Das System bittet
   einmal um die Bestätigung Ihrer Identität. Zum **Ausschalten** ist dieselbe Bestätigung nötig.
2. Wählen Sie **App sperren**: *Sofort beim Verlassen der App*, *Nach 1 Minute* (Standard), *Nach 5 Minuten* oder
   *Nach 15 Minuten*. Die App sperrt sich erneut, wenn Sie nach dieser Zeit zurückkehren.
3. Ist die Sperre eingeschaltet, startet die App mit dem **Sperrbildschirm**. Die Systemabfrage erscheint von selbst;
   mit **Entsperren** zeigen Sie sie erneut an. Vor dem Entsperren wird nichts von der App geladen, auch keine
   gespeicherten Anmeldedaten.
4. Unter Android und iOS ist der Inhalt der App verdeckt, solange sie im Hintergrund oder in der App-Übersicht ist.
   Unter Windows sperrt sich die App, wenn sie länger als die gewählte Zeit minimiert war.

Hinweise:

- Die Sperre funktioniert mit **Face ID / Touch ID** (iOS), **Fingerabdruck / Gesicht / PIN / Muster** (Android) und
  **Windows Hello** (Windows). Die Geräte-PIN bzw. das Kennwort wird immer als Ausweichmöglichkeit akzeptiert, ein
  defekter Sensor sperrt Sie also nie aus. Hat das Gerät keine Bildschirmsperre oder Biometrie, zeigt der Schalter eine
  Meldung.
- Die App sieht und speichert nie biometrische Daten. Die Prüfung erledigt das Betriebssystem.
- Anmeldung, die Kameraberechtigung und die Bildauswahl lösen die Sperre nicht aus.
- Können Sie die App nicht mehr entsperren (z. B. weil die Bildschirmsperre des Geräts entfernt wurde), tippen Sie auf dem
  Sperrbildschirm auf **Entsperren nicht möglich? App zurücksetzen**. Nach einer Bestätigung werden gespeicherte
  Anmeldedaten, gespeicherte Mandanten- und App-IDs und die Sperreinstellung **gelöscht**. Sie werden nie geöffnet.
  Sprache und Anmeldemethode bleiben erhalten.
- Die Sperre schützt vor beiläufigem Zugriff, nicht vor einem Gerät mit Root- oder Jailbreak-Zugriff.
- Tipp: Schalten Sie **Anmeldedaten speichern** ein, erinnert die Einstellungsseite daran, auch die App-Sperre zu aktivieren.

## 5. Arbeitsbereich

Nach der Anmeldung zeigt der Arbeitsbereich die Autopilot-Geräte Ihres Mandanten.

<img src="screenshots/manual/de/13_workspace_home.png" width="280"> <img src="screenshots/manual/de/14_workspace_devices.png" width="280">

- **Kopfzeile**: Sprachmenü, Datenschutzhinweis und **App-Sitzung beenden** (Pfeilsymbol). Das Beenden löscht die Tokens aus
  dem Speicher. Es meldet Sie **nicht** von Windows oder von Ihrem Microsoft-Konto im Browser ab.
- **Gerätecode scannen** startet den [Scanner](#6-code-scannen).
- **Autopilot-Geräte**: Ein Gerät antippen, um es zu [konfigurieren](#7-gerät-konfigurieren). **Geräte neu laden** (Kreispfeil)
  oder die Liste nach unten ziehen aktualisiert sie. **Weitere Geräte laden** holt die nächste Seite.
- **Seriennummer suchen**: Einen Teil der Seriennummer eingeben und Pfeil oder Enter drücken.

<img src="screenshots/manual/de/15_workspace_search.png" width="280">

Der Arbeitsbereich hat drei Reiter: **Arbeitsbereich** (Geräte), **Apps** (App-Suche, siehe unten) und **Verbindung**.

### 5.1 Apps: eine Intune-App nachschlagen

Der Reiter **Apps** beantwortet die Frage „Welche App steckt hinter dieser ID?“. Das Protokoll der Intune Management
Extension und die Fehlersuche zur Enrollment Status Page (ESP) nennen Apps nur mit ihrer ID, zum Beispiel wenn eine App
bei Autopilot nicht installiert werden kann.

<img src="screenshots/manual/de/26_apps_lookup.png" width="280"> <img src="screenshots/manual/de/27_apps_results.png" width="280">

1. Geben Sie eine **App-ID** (GUID) oder einen Teil des **App-Namens** oder Herausgebers ein oder fügen Sie ihn ein.
   Das Zwischenablage-Symbol fügt den Text ein und sucht sofort. Fügen Sie eine ganze Logzeile ein, wird die erste GUID darin
   verwendet.
2. Tippen Sie auf den Pfeil oder drücken Sie Enter. Eine ID zeigt genau eine App. Ein Name zeigt bis zu 50 passende Apps,
   nach Name sortiert.
3. Jedes Ergebnis zeigt Name, Herausgeber, Typ (zum Beispiel `win32LobApp`), ob die App zugewiesen ist, den Status, die
   App-ID (Text markieren oder **App-ID kopieren** antippen), die Daten und den Anfang der Beschreibung.

Die Suche ist schreibgeschützt. Sie braucht die Intune-Berechtigung zum Lesen von Apps
(`DeviceManagementApps.Read.All`, siehe [ENTRA_SETUP.md](ENTRA_SETUP.md)). Der Demo-Modus enthält drei erfundene Apps,
zum Beispiel die ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

Der Reiter **Verbindung** zeigt Mandant, Konto und was die App kann und nicht kann:

<img src="screenshots/manual/de/16_workspace_connection.png" width="280">

Auf breiten Bildschirmen wandern die Reiter in eine Seitenleiste:

<img src="screenshots/manual/de/17_workspace_desktop.png" width="640">

## 6. Code scannen

Der Scanner liest QR-Codes (zum Beispiel den Autopilot-Pre-Provisioning-Code), Barcodes (Seriennummer) und
Gerätenamen-Etiketten.

<img src="screenshots/manual/de/18_scanner.png" width="280">

| Quelle | Vorgehen |
|---|---|
| **Kamera** | **Kamera starten** tippen und die Kamera erlauben. Auf Android und iOS wird der Code automatisch erkannt. Auf Windows **Aufnehmen & dekodieren** tippen. **Kamera stoppen** schaltet sie aus. |
| **Bild** | **Bild importieren** liest ein PNG oder JPEG (bis 20 MB). |
| **Hardware-Scanner / Tastatur** | USB- und Bluetooth-Scanner tippen in **Code-Inhalt** und enden meist mit Enter. Sie können den Text auch eintippen und **Text verwenden** tippen. |

Bilder werden auf dem Gerät dekodiert und nie hochgeladen. Die Kamera startet erst nach Ihrem Tipp auf den Knopf.

**Nach einem Scan aus dem Arbeitsbereich** zeigt die App, was sie gefunden hat, und fragt, bevor sie sucht:

<img src="screenshots/manual/de/19_find_device_dialog.png" width="280">

**Gerät suchen** tippen. Ein Code mit Autopilot-ID öffnet dieses Gerät. Eine Seriennummer öffnet das Gerät mit genau dieser
Seriennummer. Ein Code eines anderen Mandanten wird abgelehnt. Webadressen in Codes werden nie geöffnet.

## 7. Gerät konfigurieren

<img src="screenshots/manual/de/20_device_detail.png" width="280">

1. **Geplanter Windows-Gerätename** – der Name, den das Gerät bei der Bereitstellung bekommt. Leer bedeutet, dass das
   Bereitstellungsprofil das Gerät benennt. 1–15 Buchstaben, Ziffern oder Bindestriche, nicht nur Ziffern. Das QR-Symbol im
   Feld liest den Namen von einem Etikett.
2. **Gruppentag** – eine Auswahlliste. Siehe [Gruppentag](#71-gruppentag) unten.
3. **Änderungen prüfen & speichern** tippen. Eine Zusammenfassung zeigt alte und neue Werte. Mit **Änderung bestätigen** bestätigen:

<img src="screenshots/manual/de/21_device_confirm.png" width="280">

4. Microsoft übernimmt Autopilot-Änderungen mit Verzögerung. Die Felder bleiben gesperrt; nach kurzer Wartezeit **Cloud-Status
   neu laden** tippen und die Werte prüfen. Hat inzwischen jemand anderes das Gerät geändert, bricht die App ab und bittet um
   erneutes Laden.

### 7.1 Gruppentag

Der Gruppentag wird nicht eingetippt. Das Feld **Gruppentag** ist eine Auswahlliste mit den Gruppentags, die Autopilot-Geräte
Ihres Mandanten in Intune bereits verwenden (sie werden beim Öffnen der Seite geladen und nach Name sortiert). Die Liste
zeigt auch den eigenen Tag des Geräts.

<img src="screenshots/manual/de/28_group_tag_dropdown.png" width="280"> <img src="screenshots/manual/de/29_group_tag_confirm.png" width="280">

- **Tag auswählen**: aus der Liste. Es können nur Tags gewählt werden, die bereits verwendet werden.
- **Tag entfernen**: mit dem ersten Eintrag **Kein Gruppentag**.
- **Neuen Tag hinzufügen**: mit **Neuer Gruppentag …**. Geben Sie den Namen ein (bis zu 128 Zeichen, keine Steuerzeichen) und
  tippen Sie auf **Weiter**. Die App fragt dann **Neuen Gruppentag erstellen?** und nennt den Tag. Erst nach der Bestätigung mit
  **Tag erstellen** wird er ausgewählt. Er erscheint als *Name (neu)*, bis er gespeichert ist. Existiert der Name bereits
  (auch in anderer Groß-/Kleinschreibung), wird der vorhandene Tag ausgewählt und nichts gefragt.
- Es wird noch nichts geschrieben. Die Änderung, auch ein neuer Tag, wird erst mit **Änderungen prüfen & speichern** und
  dessen Bestätigung angewendet.
- Während die Liste lädt, ist das Feld gesperrt. Lässt sie sich nicht laden, erscheint der Fehler mit **Gruppentags neu
  laden**; den Tag entfernen oder mit Bestätigung einen neuen hinzufügen geht weiterhin.

Prüfen Sie die Schreibweise eines neuen Tags sorgfältig: Dynamische Gerätegruppen und Autopilot-Zuweisungen hängen davon ab.
Wer welche Geräte ändern darf, bestimmen die Intune-Rollen und Bereichstags Ihres Kontos, nicht diese Liste.

**Autopilot-Benutzer** – **Benutzer auswählen** sucht im Mandanten nach Name oder UPN-Anfang (höchstens 25 Treffer).
**Zuweisung entfernen** löscht den Benutzer. Beides fragt nach Bestätigung.

<img src="screenshots/manual/de/22_user_picker.png" width="280">

**Identität & aktueller Verwaltungsstatus** zeigt Autopilot-ID, Seriennummer (schreibgeschützt) und, wenn vorhanden, die
Intune- und Entra-ID-Einträge. Beim Pre-Provisioning können sie fehlen, das ist normal.

Änderungen hier benennen ein bereits verwaltetes Windows-Gerät nicht um und ändern nicht den primären Intune-Benutzer.

## 8. Demo-Modus

**Offline-Demo erkunden** öffnet den Arbeitsbereich mit zwei fiktiven Geräten. Nichts wird an Microsoft gesendet, und
Änderungen bleiben bis zum Verlassen der Demo im Speicher. Nutzen Sie sie zum Ausprobieren, für Schulungen oder für die
Store-Prüfung. Demo-Seiten tragen den Hinweis **DEMO**.

## 9. Sprache

Die App folgt der Gerätesprache und unterstützt 30 Sprachen: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română und ਪੰਜਾਬੀ.
Andere Sprachen zeigen Englisch. Arabisch, Persisch und Urdu werden von rechts nach links geschrieben, das gesamte Layout
wird gespiegelt. Ändern Sie die Sprache mit dem Übersetzen-Symbol (oder in den Einstellungen). Die Liste lässt sich
scrollen:

<img src="screenshots/manual/de/07_language_menu.png" width="280">

**Systemstandard** kehrt zur Gerätesprache zurück. Die Auswahl wird gemerkt. Ab Android 13 und auf iOS lässt sich die
Sprache auch pro App in den Systemeinstellungen setzen.

## 10. Datenschutz und Sicherheit

<img src="screenshots/manual/de/10_privacy.png" width="280">

- Bilder werden auf dem Gerät verarbeitet und nie hochgeladen. Keine Werbung, keine Analyse.
- Gerätedaten gehen nur an Microsoft Graph in dem Mandanten, bei dem Sie angemeldet sind.
- Tokens und Gerätedaten bleiben im Speicher und werden beim Ende der App-Sitzung verworfen.
- Nur Mandanten-ID, App-ID und Sprache werden im Klartext gespeichert. Kennwörter und Clientgeheimnisse werden nur gespeichert,
  wenn Sie **Anmeldedaten speichern** einschalten, und dann nur im Schlüsselspeicher des Betriebssystems.
- Die optionale **App-Sperre** ([4.1](#41-app-schutz-entsperren-mit-biometrie)) lässt das Betriebssystem Sie mit
  Fingerabdruck, Gesicht oder Geräte-PIN prüfen, bevor die App sich öffnet. Biometrische Daten erreichen die App nie.
- Die Anmeldung läuft über Microsoft-Seiten (Browser oder Code). Die Code-Seite wird nur für Microsoft-HTTPS-Adressen geöffnet.
- **Datenschutz** zeigt den Hinweis jederzeit, mit den Open-Source-Lizenzen.

## 11. Fehlerbehebung

| Meldung | Was tun |
|---|---|
| Ungültiger Benutzername oder ungültiges Kennwort. | Konto prüfen. Browser- oder Code-Anmeldung versuchen. |
| Dieses Konto erfordert Multi-Faktor-Authentifizierung (MFA)… | **Benutzeranmeldung mit Code (MFA)** oder die Browser-Anmeldung nutzen. |
| Eine Conditional Access-Richtlinie hat die Anmeldung blockiert. | Ihre Organisation blockiert diese Methode. Browser-Anmeldung mit Ihrer App-Registrierung nutzen. |
| Die Anmelde-App ist in diesem Mandanten nicht verfügbar. | Die App „Microsoft Intune PowerShell“ ist im Mandanten nicht zugelassen. Administrator fragen oder die Browser-Anmeldung nutzen. |
| Die Zustimmung für die App-Berechtigungen fehlt. | Ein Administrator muss die Administratorzustimmung erteilen. |
| Der Mandant wurde nicht gefunden. | Domain des Benutzernamens oder Mandanten-ID prüfen. |
| Geben Sie den Benutzernamen im Format name@company.com ein… | Der Mandant wird aus der Domain des Benutzernamens ermittelt. |
| Der Code ist abgelaufen… / Die Anmeldung wurde abgelehnt. | Die Code-Anmeldung neu starten. |
| Das Clientgeheimnis ist ungültig / abgelaufen. | Den **Wert** des Geheimnisses eingeben, nicht die Geheimnis-ID, oder ein neues Geheimnis erstellen. |
| HTTP 403: Berechtigung fehlt… | Dem Konto fehlt eine Intune-Rolle, oder die Administratorzustimmung fehlt. |
| HTTP 404: Gerät nicht gefunden… | Falscher Code oder falscher Mandant. |
| HTTP 429: Microsoft drosselt Anfragen… | Die angezeigte Zahl Sekunden warten und erneut versuchen. |
| Dieser QR-Code gehört zu einem anderen Mandanten. | Sie sind bei einem anderen Mandanten angemeldet als im QR-Code. |
| Kein lesbarer QR-Code oder Barcode gefunden. | Näher herangehen, Spiegelungen vermeiden oder die Seriennummer eintippen. |
| Kamera nicht verfügbar. | Kamera in den Systemeinstellungen erlauben oder **Bild importieren** / manuelle Eingabe nutzen. |
| Die Anmeldedaten konnten auf diesem Gerät nicht sicher gespeichert oder gelesen werden. | Der Schlüsselspeicher ist gesperrt oder nicht verfügbar. **Anmeldedaten speichern** ausschalten oder das Gerät entsperren. |
| Auf diesem Gerät ist kein Fingerabdruck, keine Gesichtserkennung und keine Bildschirmsperre eingerichtet… | Richten Sie in den Geräteeinstellungen eine Bildschirmsperre oder Biometrie ein und schalten Sie die App-Sperre dann erneut ein. |
| Zu viele fehlgeschlagene Versuche… | Einen Moment warten oder das Gerät mit seiner PIN entsperren, dann erneut auf **Entsperren** tippen. |
| Die Identität konnte nicht bestätigt werden. | Auf **Entsperren** tippen und es erneut versuchen. Bei einem defekten Sensor die Geräte-PIN verwenden. |
| Geben Sie eine App-ID (GUID) oder mindestens zwei Zeichen des App-Namens ein. | Die App-Suche braucht eine vollständige GUID oder zwei und mehr Zeichen des Namens. |
| Keine App gefunden / Es wurde keine Intune-App mit dieser ID gefunden. | ID und Mandant prüfen. Namen werden im App-Namen und im Herausgeber gesucht. |
| HTTP 403 im Reiter **Apps**. | Dem Konto oder der App-Registrierung fehlt `DeviceManagementApps.Read.All` oder eine Intune-Rolle, die Apps lesen darf. |
| Gruppentags konnten nicht geladen werden (Fehler mit **Gruppentags neu laden**). | Verbindung und Intune-Berechtigung prüfen, dann **Gruppentags neu laden** tippen. Den Tag entfernen oder einen neuen hinzufügen geht weiterhin. |
| Ich kann die App nicht mehr entsperren. | Auf dem Sperrbildschirm **Entsperren nicht möglich? App zurücksetzen** wählen (löscht gespeicherte Anmeldedaten und IDs). |

Bleibt ein Problem, notieren Sie die bei HTTP-Fehlern angezeigte **Request-ID** und geben Sie sie Ihrem Administrator.
Die Einrichtung der App-Registrierung steht in [ENTRA_SETUP.md](ENTRA_SETUP.md).
