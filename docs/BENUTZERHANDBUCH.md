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
| 1.0.0 | 2026-11-21 | Wolfgang Bäck                     | Erste Version. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Abschnitt 4.1 App-Schutz (Entsperren mit Biometrie), Einträge zu Datenschutz und Fehlerbehebung, Screenshots 23–25. |
| 1.2.0 | 2026-11-30 | Wolfgang Bäck                     | Produkttitel und Verweise auf der Anmeldeseite, Vergleich mit dem Microsoft-Beispiel und der Power-Apps-Companion-App, Abschnitt 5.1 Apps (Intune-App-Suche), Screenshots 26–27. |
| 1.3.0 | 2026-11-30 | Wolfgang Bäck                     | Gruppentag ist eine Auswahlliste der in Intune verwendeten Tags mit Eintrag zum Entfernen und bestätigten neuen Tags (Abschnitt 7.1, Screenshots 28–29); die Gruppentag-Liste in den Einstellungen entfällt. |
| 1.4.0 | 2026-11-30 | Wolfgang Bäck                     | Die App und ihre Dokumentation sind in 30 Sprachen verfügbar (Abschnitt 9); Übersetzungen dieses Handbuchs in `translations/`. |
| 1.5.0 | 2026-12-01 | Wolfgang Bäck                     | Reiter Registrieren: neue Geräte mit dem Hardware-Hash von `Get-WindowsAutopilotInfo -QRCode` registrieren (Abschnitt 5.2, Screenshots 30–34), Einstellung für Gruppenberechtigungen, Einträge zur Fehlerbehebung. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Registrierungswarteschlange: mehrere Geräte scannen, gemeinsam starten, Status je Gerät, Warten überspringen, Geräte entfernen (Abschnitt 5.2, Screenshots 33–38); neuer Reiter Zuletzt mit den in den letzten 30 Minuten bis 24 Stunden oder benutzerdefinierten Stunden registrierten Geräten (Abschnitt 5.3, Screenshots 39–40); Demo-Benutzer Peter Parker (peter@contoso.com) und Gruppentag Bern_DE. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Reiter Zuletzt: Tippen auf ein Gerät zeigt Gruppentag, zugewiesenen Benutzer und Gruppen (Abschnitt 5.3, Screenshot 41). |
| 1.8.0 | 2026-12-01 | Wolfgang Bäck                     | Der Neustart eines bereiten Geräts geht auch mit `Restart-Computer` in PowerShell (Abschnitt 5.2, Schritt 7). |
| 1.9.0 | 2026-12-01 | Wolfgang Bäck                     | Scanner für die wechselnden QR-Codes: Übersicht der Teile, fehlende Teile, Dauer einer Runde, Neu beginnen, automatische Aufnahme auf Windows (Abschnitt 5.2). |
| 1.10.0 | 2026-12-01 | Wolfgang Bäck                     | Serie von 20 oder mehr QR-Codes (bis 100): Die Übersicht der Teile zeigt gescannte Teile grün und fehlende rot (Abschnitt 5.2). |
| 1.11.0 | 2026-12-02 | Wolfgang Bäck                     | Browser-Anmeldung braucht nur den Benutzernamen; die eigene App-Registrierung ist ein optionaler Bereich (Abschnitt 3.1). |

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
- Für die Unternehmens-App: die Mandanten-ID und die Anwendungs-ID (Client-ID) einer App-Registrierung
  (siehe [ENTRA_SETUP.md](ENTRA_SETUP.md)). Die Benutzeranmeldungen (Browser, Code, Kennwort) brauchen keine der beiden IDs.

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
| Neues Gerät (Hardware-Hash) mit Gruppentag, Benutzer und Gruppen registrieren | nur per Skript `Get-WindowsAutopilotInfo -Online` | – | ✔ ([5.2](#52-neue-geräte-registrieren)), per QR-Codes, wartet bis zum Ende |
| Android, iOS und Windows aus einer Codebasis | Xamarin (nicht mehr unterstützt) | Power Apps | ✔ Flutter |
| App-Sperre, 30 Sprachen, Offline-Demo | – | – | ✔ |

## 2. Installation

| Plattform | Vorgehen |
|---|---|
| **Windows 10/11 (x64)** | `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` ausführen, oder `AutopilotCompanion-1.1.0-Windows-x64.zip` entpacken und `autopilot_companion.exe` starten. |
| **Android 7.0+** | `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` auf das Gerät kopieren, öffnen und im Dateimanager „Unbekannte Apps installieren“ erlauben. Die Kamera erlauben, wenn der Scanner danach fragt. |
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

Unterstützt MFA und Conditional Access. **Keine Mandanten-ID und keine App-ID nötig.**

1. **Benutzername (UPN)** eingeben, zum Beispiel `alex@contoso.com`. Der Mandant wird aus der Domäne ermittelt.
2. **Mit Microsoft anmelden** tippen. Die Microsoft-Seite öffnet sich im Browser mit Ihrem Namen; geben Sie das Kennwort
   ein und bestätigen Sie MFA.
3. Der Browser kehrt zur App zurück, die den Arbeitsbereich öffnet.

Die erste Anmeldung in einem Mandanten braucht einmalig die Administratoreinwilligung, siehe
[Entra-Einrichtung](translations/de/ENTRA_SETUP.md). Nur wenn Ihre Organisation den integrierten Microsoft-Client sperrt:
**Eigene App-Registrierung (optional)** öffnen und **Verzeichnis-ID (Mandant)** und **Anwendungs-ID (Client)** Ihrer
App-Registrierung eingeben. Diese IDs werden auf diesem Gerät gemerkt (sie sind nicht geheim); **Konfiguration löschen**
entfernt sie.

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
Anmeldeseite verwendet. Manche Methoden zeigen einen Hinweis, etwa dass Microsoft von Kennwörtern abrät. Bei der
Browser-Anmeldung fordert der Schalter **Neue Geräte zu Gruppen hinzufügen** zusätzlich die Berechtigungen
`Group.Read.All` und `GroupMember.ReadWrite.All` an (Administratorzustimmung nötig; standardmäßig aus, damit bestehende
Anmeldungen weiter funktionieren).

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

Der Arbeitsbereich hat fünf Reiter: **Arbeitsbereich** (Geräte), **Registrieren** (neue Geräte, siehe [5.2](#52-neue-geräte-registrieren)),
**Zuletzt** (zuletzt registrierte Geräte, siehe [5.3](#53-zuletzt-registrierte-geräte)), **Apps** (App-Suche, siehe unten) und
**Verbindung**.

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

### 5.2 Neue Geräte registrieren

Der Reiter **Registrieren** meldet ein brandneues Gerät in Windows Autopilot an, wie `Get-WindowsAutopilotInfo -Online`,
aber ohne Anmeldung auf dem neuen Gerät: Das Gerät zeigt seinen Hardware-Hash als QR-Codes, die App liest sie mit der
Kamera, importiert das Gerät in Intune und wartet, bis alles fertig ist.

<img src="screenshots/manual/de/30_enroll_guide.png" width="280">

Der Reiter enthält die Schritt-für-Schritt-Anleitung mit kopierbaren Befehlen:

1. **Eingabeaufforderung auf dem neuen Gerät öffnen.** Drücken Sie bei der Windows-Einrichtung (OOBE) Umschalt+F10 und
   geben Sie `powershell` ein. Auf einem laufenden Gerät öffnen Sie Windows PowerShell als Administrator.
2. **Skript installieren.** Führen Sie `Set-ExecutionPolicy Bypass -Scope Process -Force` und
   `Install-Script -Name get-windowsautopilotinfocommunity -Force` aus.
3. **Hardware-Hash erzeugen.** Führen Sie
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`
   aus. Das Skript liest den Hash und zeigt ihn als Serie von QR-Codes in einem Fenster. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` und `-AddToGroup` sind optional und stecken dann in den QR-Codes; Sie können sie auch in der
   App wählen. Der Parameter `-QRCode` ist neu im Community-Skript
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   Pull Request andrew-s-taylor/WindowsAutopilotInfo#44). Bis er im PowerShell-Katalog veröffentlicht ist, laden Sie das
   Skript `Community Version/get-windowsautopilotinfocommunity.ps1` aus dem Branch `feature/qrcode-for-companion-app`
   von `wbaeck/WindowsAutopilotInfo` herunter und führen es aus der Datei aus.
4. **Hardware-Hash scannen.** Tippen Sie auf **Hardware-Hash scannen** und richten Sie die Kamera auf die Codes. Ein
   Hardware-Hash passt nicht in einen QR-Code, deshalb zeigt das Fenster die Teile nacheinander. Die Reihenfolge ist
   egal, wiederholte Codes werden ignoriert; ein Fortschrittsbalken zeigt, wie viele Teile da sind.
5. **Gruppentag, primären Benutzer und Gruppen zuweisen** (siehe unten) und auf **Zur Warteschlange hinzufügen** tippen.
   Wiederholen Sie die Schritte 3 bis 5 für jedes weitere Gerät: Die **Warteschlange** sammelt alle gescannten Geräte.
6. **Die Warteschlange starten und warten, bis sie fertig ist.** Alle Geräte der Warteschlange werden gleichzeitig importiert
   und registriert. Die Warteschlange zeigt den Status jedes Geräts (siehe unten). Sie können das Warten überspringen oder
   die Seite verlassen.
7. **Neu starten und mit Autopilot fortfahren.** Zeigt die Warteschlange für ein Gerät **Bereit**, starten Sie dieses Gerät
   neu (`Restart-Computer` in PowerShell, `shutdown /r /t 0` in der Eingabeaufforderung) und fahren Sie mit der Autopilot-Bereitstellung fort.
<img src="screenshots/manual/de/31_hash_scanner.png" width="280">

Ein Hardware-Hash hat etwa 4000 Zeichen oder mehr, deshalb zeigt das Skript 20 oder mehr QR-Codes nacheinander, jeden
standardmäßig 1 Sekunde lang (`-QRDelay`), in einer Schleife. Halten Sie die Kamera auf den Bildschirm, bis alle Teile gesammelt sind. Der
Scanner zeigt eine Übersicht der Teile als Zahlen: **grün** für gescannte Teile, **rot** für Teile, die noch fehlen; das zuletzt
gescannte Teil hat einen Rahmen. Nach dem ersten Scan kennt der Scanner die Anzahl der Teile (aus „x von y“). Er nennt außerdem die fehlenden Nummern und sagt,
wie lange eine Runde dauert (zum Beispiel 24 Codes etwa 24 Sekunden bei der Standardgeschwindigkeit). Sie können bei jedem Code beginnen, die Reihenfolge ist
egal. Auf Windows macht die Kamera etwa jede Sekunde von selbst ein Bild; auf dem Smartphone bestätigt eine kurze Vibration
jedes neue Teil. **Neu starten** verwirft die gesammelten Teile (das passiert auch automatisch, wenn Sie die Codes eines
anderen Geräts scannen).

Der Scanner hat dieselben Eingaben wie unter [Code scannen](#6-code-scannen): Live-Kamera auf Android und iOS, Einzelaufnahme
auf Windows, **Bild importieren** sowie Tastatur- oder eingefügter Text. Zusätzlich liest **CSV-Datei importieren** die Datei,
die `Get-WindowsAutopilotInfo -OutputFile` schreibt (mit oder ohne Kopfzeile, auch die Spalten **Group Tag** und
**Assigned User**), und Sie können den CSV-Text einfügen.

**Einstellungen des neuen Geräts**

<img src="screenshots/manual/de/32_enroll_form.png" width="280">

- **Gruppentag**: die Auswahlliste der in Intune verwendeten Tags, genau wie in [7.1](#71-gruppentag). Ein Gruppentag aus
  den QR-Codes, den der Mandant noch nicht kennt, wird **nicht** automatisch ausgewählt: Tippen Sie auf **Neues Gruppentag
  prüfen** und bestätigen Sie es.
- **Primärer Benutzer**: **Benutzer auswählen** durchsucht den Mandanten. Ein Benutzer aus den QR-Codes wird über seinen UPN
  nachgeschlagen.
- **Gruppen**: **Gruppe hinzufügen** sucht Sicherheitsgruppen nach Namen. Das Gerät wird ihnen hinzugefügt, sobald es
  registriert ist. Gruppen mit dynamischer Mitgliedschaft und Microsoft-365-Gruppen werden nicht angeboten, weil sie keine
  Geräte direkt aufnehmen können.
- Der geplante Gerätename aus `-AssignedComputerName` wird angezeigt und nach der Registrierung gesetzt.
- Namen aus den QR-Codes, die es im Mandanten nicht gibt, werden aufgelistet; Sie können neu wählen.

Tippen Sie auf **Zur Warteschlange hinzufügen**. Noch wird nichts an Microsoft gesendet: Das Gerät wartet nur in der
Warteschlange. Eine Meldung bestätigt, dass das Gerät hinzugefügt wurde, und der Reiter **Registrieren** zeigt die
Warteschlange mit der Anzahl der Geräte je Status. Eine Seriennummer kann nur einmal in der Warteschlange sein.

**Die Registrierungswarteschlange**

<img src="screenshots/manual/de/33_enroll_queue_card.png" width="280"> <img src="screenshots/manual/de/34_enroll_queue.png" width="280">

Scannen Sie beliebig viele Geräte und fügen Sie sie der Warteschlange hinzu. **Warteschlange öffnen** zeigt alle Geräte;
**Alle starten (n)** startet die wartenden Geräte.

- **Starten**: Ein Dialog fragt nach der Bestätigung (Screenshot 35). Erst dann werden die Hardware-Hashes in Windows
  Autopilot des Mandanten importiert. Die Geräte werden **parallel** bearbeitet, höchstens zehn gleichzeitig; die anderen
  warten auf einen freien Platz.
- **Status je Gerät**: Jedes Gerät zeigt seinen Zustand – *In der Warteschlange*, *In Bearbeitung* mit dem aktuellen Schritt
  („Schritt 2 von 7: Hardware-Hash importieren“ und Fortschrittsbalken), *Bereit*, *Registriert*, *Erfordert Aufmerksamkeit*,
  *Fehlgeschlagen* oder *Gestoppt*. Tippen Sie auf ein Gerät, um Gruppentag, Benutzer, Gruppen und alle sieben Schritte mit
  Status und Problemen zu sehen. Eine Zusammenfassung oben zählt die Geräte je Zustand.
- **Warten überspringen**: Der Schalter **Auf das Bereitstellungsprofil warten** legt fest, ob ein Gerät wartet, bis das
  Bereitstellungsprofil zugewiesen ist. Ausgeschaltet, ist ein Gerät **Registriert**, sobald es importiert und Ihre Auswahl
  angewendet ist. **Nicht länger warten** (je Gerät) und **Nicht länger warten (alle Geräte)** beenden das Warten auf das
  Entra-Objekt oder das Profil der Geräte, die gerade warten. Sie können die Seite der Warteschlange auch verlassen und
  weiterarbeiten: Die Registrierungen laufen im Hintergrund weiter, solange die App geöffnet bleibt.
- **Entfernen**: Das Papierkorbsymbol entfernt ein Gerät, **Alle entfernen** leert die Warteschlange. Beides fragt nach der
  Bestätigung (Screenshot 38). Eine laufende Registrierung wird nach ihrer aktuellen Anfrage gestoppt; ein Gerät, das schon
  importiert wurde, bleibt in Autopilot registriert.

<img src="screenshots/manual/de/35_enroll_start_confirm.png" width="200"> <img src="screenshots/manual/de/36_enroll_queue_running.png" width="200"> <img src="screenshots/manual/de/37_enroll_queue_done.png" width="200"> <img src="screenshots/manual/de/38_enroll_queue_remove.png" width="200">

Die Schritte eines Geräts sind: prüfen, ob die Seriennummer noch nicht registriert ist, Hardware-Hash importieren, auf die
Autopilot-Registrierung warten, Gruppentag und Gerätenamen festlegen, Benutzer zuweisen, Gerät zu Gruppen hinzufügen und auf
das Bereitstellungsprofil warten. Die ersten drei Schritte müssen gelingen; scheitert ein Gerät dort, ist es **Fehlgeschlagen**
und die anderen Geräte laufen weiter. Scheitert ein späterer Schritt (zum Beispiel eine Gruppe), erscheint das Problem bei
diesem Schritt und das Gerät endet als **Erfordert Aufmerksamkeit**.

Sind alle Geräte fertig und jedes ist **Bereit** oder **Registriert**, sagt die Warteschlange **Alle Geräte sind bereit**:
Starten Sie die neuen Geräte neu und fahren Sie mit Autopilot fort. Sonst zeigt sie **Registrierung mit Problemen beendet**;
öffnen Sie die Geräte, die Aufmerksamkeit brauchen, korrigieren Sie den Rest mit **Geräteseite öffnen** und warten Sie mit
**Erneut auf das Profil warten** noch einmal (das Profil kann bei dynamischen Gruppen länger dauern). Import und Zuweisungen
sind bei Microsoft langsame Vorgänge; mehrere Minuten sind normal. Die Warteschlange liegt nur im Arbeitsspeicher: Sie ist
nach dem Beenden der App-Sitzung wieder leer, und Hardware-Hashes werden nie auf den Datenträger geschrieben.
Berechtigungen: Der Import braucht `DeviceManagementServiceConfig.ReadWrite.All`. Zum Suchen und Beitreten von Gruppen braucht
die Browser-Anmeldung zusätzlich `Group.Read.All` und `GroupMember.ReadWrite.All`; sie werden nur angefordert, wenn Sie
**Einstellungen → Neue Geräte zu Gruppen hinzufügen** einschalten, weil sie eine Administratorzustimmung brauchen (siehe
[ENTRA_SETUP.md](translations/de/ENTRA_SETUP.md)). Der Demo-Modus hat die Schaltfläche **Beispiel-Hardware-Hash verwenden
(Demo)**, die ein fiktives Gerät (Benutzer Peter Parker, `peter@contoso.com`, Gruppentag `Bern_DE`) in die Warteschlange legt;
drücken Sie sie mehrmals, um mehrere Geräte einzureihen.

### 5.3 Zuletzt registrierte Geräte

Der Reiter **Zuletzt** listet die Geräte, die sich in einem Zeitraum in Intune registriert haben, das neueste zuerst. Er hilft zu
prüfen, ob die Geräte eines Stapels wirklich angekommen sind, zum Beispiel nachdem Sie sie für Autopilot neu gestartet haben.

<img src="screenshots/manual/de/39_recent_devices.png" width="200"> <img src="screenshots/manual/de/40_recent_custom.png" width="200"> <img src="screenshots/manual/de/41_recent_detail.png" width="200">

- Wählen Sie **30 Min.**, **1 Std.**, **4 Std.**, **12 Std.** oder **24 Std.**, oder **Benutzerdefiniert**, geben Sie eine ganze Zahl
  Stunden (1 bis 720) ein und tippen Sie auf **Anzeigen**. **Aktualisieren** (Kreispfeil) lädt die Liste neu.
- Jedes Gerät zeigt Namen, Seriennummer, Benutzer, Hersteller, Modell, Betriebssystemversion, die Registrierungszeit („vor 12 Min.“
  sowie Datum und Uhrzeit) und ob es konform ist.
- Die Liste liest verwaltete Intune-Geräte (`DeviceManagementManagedDevices.Read.All`, wird schon angefordert). Es werden höchstens
  1000 Geräte gelesen; bei einem längeren Zeitraum mit mehr Geräten weist die App darauf hin, und ein kürzerer Zeitraum zeigt alle.
- Tippen Sie auf ein Gerät, um seine **Details** zu öffnen (Screenshot 41): Seriennummer, Hardware, Betriebssystem und
  Registrierungszeit aus Intune sowie aus Autopilot das **Gruppentag** und den zugewiesenen Benutzer (den primären
  Intune-Benutzer, wenn Autopilot keinen hat) und die **Gruppen**, in denen das Gerät Mitglied ist. Ein Gerät, das nicht in
  Autopilot registriert ist, sagt das. Zum Lesen der Gruppen braucht es die Graph-Berechtigung `Group.Read.All` (siehe
  **Einstellungen → Neue Geräte zu Gruppen hinzufügen**); ohne sie zeigt die Seite einen Hinweis und die übrigen Details.
- Im Demo-Modus zeigt der Reiter sieben fiktive Geräte, sodass jeder Zeitraum etwas anderes zeigt.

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
- Gerätedaten gehen nur an Microsoft Graph in dem Mandanten, bei dem Sie angemeldet sind. Der Hardware-Hash eines neuen
  Geräts wird erst gesendet, wenn Sie die Registrierungswarteschlange starten.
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
| Die Anmelde-App ist in diesem Mandanten nicht verfügbar. | Der Mandant kennt die Anmelde-App nicht oder blockiert sie. Auf die aktuelle App-Version aktualisieren (ältere Versionen nutzten den abgeschalteten Client „Microsoft Intune PowerShell“); sonst den Administrator bitten, „Microsoft Graph Command Line Tools“ zuzulassen, oder die Browser-Anmeldung nutzen. |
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
| Dies sind keine Hardware-Hash-Daten von Get-WindowsAutopilotInfo. / Der Hardware-Hash ist unvollständig … | Der Text ist kein QR-Teil und keine CSV des Skripts. Scannen Sie die QR-Codes von `-QRCode` oder importieren Sie die CSV von `-OutputFile`. |
| Die gescannten Teile passen nicht zusammen. | Ein Code war beschädigt oder gehört zu einem anderen Gerät. Scannen Sie die Serie noch einmal von Anfang an. |
| Ein Gerät mit der Seriennummer … ist in Autopilot bereits registriert. | Das Gerät gibt es schon. Öffnen Sie es in der Geräteliste, statt es erneut zu registrieren. |
| Das Gerät … ist bereits in der Warteschlange. | Jede Seriennummer kann nur einmal in der Warteschlange sein. Öffnen Sie die Warteschlange oder entfernen Sie das Gerät zuerst. |
| Geben Sie eine ganze Zahl Stunden von 1 bis 720 ein. | Der benutzerdefinierte Zeitraum des Reiters **Zuletzt** muss zwischen 1 und 720 Stunden liegen. |
| Microsoft hat den Hardware-Hash abgelehnt … (Code …) | Microsoft hat den Import verweigert, etwa weil der Hash zu einem anderen Mandanten gehört. Den Code in der Microsoft-Dokumentation nachschlagen. |
| Das hat zu lange gedauert. Der Import wird möglicherweise … | Microsoft ist langsam. Prüfen Sie die Geräteliste nach einigen Minuten. |
| Das Gerät konnte der Gruppe … nicht hinzugefügt werden. | Die Gruppe ist dynamisch, oder der Anmeldung fehlt `GroupMember.ReadWrite.All` (in den Einstellungen **Neue Geräte zu Gruppen hinzufügen** einschalten und neu anmelden), oder Sie dürfen diese Gruppe nicht ändern. |
| Das Entra-Geräteobjekt existiert noch nicht … | Die Registrierung ist noch nicht abgeschlossen. Fügen Sie die Gruppen später auf der Geräteseite oder in Entra hinzu. |

Bleibt ein Problem, notieren Sie die bei HTTP-Fehlern angezeigte **Request-ID** und geben Sie sie Ihrem Administrator.
Die Einrichtung der App-Registrierung steht in [ENTRA_SETUP.md](ENTRA_SETUP.md).
