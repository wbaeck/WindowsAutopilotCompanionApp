# Autopilot Companion App

<p align="center">
  <img src="assets/brand/logo.png" width="128" alt="Autopilot Companion logo">
</p>

**Companion-App für Microsoft Intune Autopilot.** Finden Sie Windows-Autopilot-Geräte per QR-Code, Barcode oder
Seriennummer und bereiten Sie sie für das Pre-Provisioning (White Glove) vor: geplanter Gerätename, Gruppentag und
zugewiesener Benutzer. Eine Flutter-Codebasis für **Android, iOS und Windows**.

| | |
|---|---|
| **Version** | 1.1.0 (Build 2) |
| **Paket** | `com.carecon.autopilot.companionapp` |
| **Plattformen** | Android 7.0+ (API 24), iOS 15+, Windows 10/11 (x64) |
| **Sprachen** | 30 Sprachen, siehe [Sprachen](#10-sprachen) |
| **Lizenz** | [MIT](LICENSE) |
| **Handbücher** | [Benutzerhandbuch (de)](docs/BENUTZERHANDBUCH.md) · [User manual (en)](docs/USER_MANUAL.md) · [Entra-Einrichtung](docs/translations/de/ENTRA_SETUP.md) · [Alle 30 Sprachen](docs/translations/README.md) |
| **Diese Seite** | [English](README.md) · Deutsch |

**Dokumenthistorie**

| Version | Datum | Autor | Änderung |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Erste deutsche Version, entspricht der englischen README 1.3.0: Rundgang durch die App mit allen deutschen Screenshots und Erklärungen, 30 Sprachen. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Reiter Registrieren: neue Geräte mit dem Hardware-Hash von `get-windowsautopilotinfocommunity -QRCode` registrieren (Abschnitt 3.6, Screenshots 30–34), entspricht der englischen README 1.4.0. |
| 1.2.0 | 2026-12-01 | Wolfgang Bäck                     | Registrierungswarteschlange (mehrere Geräte scannen, gemeinsam starten, Status je Gerät, Warten überspringen, Geräte entfernen; Abschnitt 3.6, Screenshots 33–38), Reiter Zuletzt mit den zuletzt registrierten Geräten (Abschnitt 3.7, Screenshots 39–40), Demo-Benutzer Peter Parker und Gruppentag Bern_DE, entspricht der englischen README 1.5.0. |
| 1.3.0 | 2026-12-01 | Wolfgang Bäck                     | Reiter Zuletzt: Tippen auf ein Gerät zeigt Gruppentag, zugewiesenen Benutzer und Gruppen (Abschnitt 3.7, Screenshot 41), entspricht der englischen README 1.6.0. |
| 1.4.0 | 2026-12-01 | Wolfgang Bäck                     | Neues App-Logo (QR-Code mit Navigationspfeil) in der App, den Startsymbolen von Android, iOS und Windows und auf dieser Seite; Quelle in `assets/brand/logo.svg`, entspricht der englischen README 1.7.0. |
| 1.5.0 | 2026-12-01 | Wolfgang Bäck                     | Android: Release-APKs mit etwa 13 MB statt des 207-MB-Debug-Builds (R8, Aufteilung nach CPU-Typ, komprimierte Bibliotheken, Barcode-Modell der Google Play-Dienste) und ein App-Bundle; die Startsymbole zeigen jetzt wirklich das neue Logo, entspricht der englischen README 1.8.0. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Scanner für die wechselnden QR-Codes (20 oder mehr Codes zu je 1 Sekunde): Übersicht der Teile, fehlende Teile, Dauer einer Runde, Neu starten, automatische Aufnahme auf Windows, entspricht der englischen README 1.9.0. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Serie von 20 oder mehr QR-Codes (bis 100); Übersicht der Teile grün (gescannt) und rot (fehlt), entspricht der englischen README 1.10.0. |
| 1.8.0 | 2026-12-02 | Wolfgang Bäck                     | Browser-Anmeldung braucht nur den Benutzernamen (integrierter Microsoft-Client); eigene App-Registrierung optional, entspricht der englischen README 1.11.0. |

<p align="center">
  <img src="docs/screenshots/manual/de/01_login_browser.png" width="220" alt="Anmeldeseite">
  <img src="docs/screenshots/manual/de/13_workspace_home.png" width="220" alt="Arbeitsbereich">
  <img src="docs/screenshots/manual/de/20_device_detail.png" width="220" alt="Geräteseite">
</p>

---

## Inhalt

1. [Warum diese App](#1-warum-diese-app)
2. [Funktionen](#2-funktionen)
3. [Rundgang durch die App](#3-rundgang-durch-die-app)
4. [Anmeldemethoden](#4-anmeldemethoden)
5. [Sicherheit und Datenschutz](#5-sicherheit-und-datenschutz)
6. [Architektur](#6-architektur)
7. [Installation](#7-installation)
8. [Aus dem Quellcode bauen](#8-aus-dem-quellcode-bauen)
9. [Tests und Qualität](#9-tests-und-qualität)
10. [Sprachen](#10-sprachen)
11. [Dokumentation](#11-dokumentation)
12. [Bekannte Einschränkungen](#12-bekannte-einschränkungen)
13. [Danksagung, Lizenz und Marken](#13-danksagung-lizenz-und-marken)

---

## 1. Warum diese App

Die Beispiel-App von Microsoft,
[WindowsAutopilotCompanion](https://github.com/microsoft/WindowsAutopilotCompanion), erlaubt es einem Techniker, die
Einstellungen eines Geräts beim Windows-Autopilot-Pre-Provisioning (White Glove) zu ändern. Sie ist in Xamarin
geschrieben, das nicht mehr unterstützt wird, und das Repository ist archiviert. Die Power-Apps-Version von Mike’s MDM
Blog ([Update-Beitrag](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)) ergänzte
Benutzerzuweisung, Gruppentag-Listen und eine Intune-App-Suche, benötigt aber Power Apps und Power Automate.

Diese App ist eine neue Flutter-Implementierung, die beides nicht braucht. Sie spricht direkt mit Microsoft Graph und
läuft nativ auf Smartphones und PCs mit gleichem Aussehen und Verhalten.

| Funktion | Microsoft-Beispiel | Power-Apps-Companion | Diese App |
|---|:---:|:---:|:---:|
| Anmeldung am eigenen Mandanten | ✔ | ✔ | ✔ (4 Methoden, MFA) |
| In einem anderen Mandanten arbeiten (Gast / Partner) | ✔ (Mandanten-ID) | – | ✔ |
| Geräte nach Seriennummer suchen | ✔ | ✔ | ✔ |
| Pre-Provisioning-QR-Code scannen | ✔ | ✔ | ✔ |
| Barcode der Seriennummer scannen | – | ✔ | ✔ (auch Gerätenamen-Etiketten) |
| Gruppentag ändern | ✔ | ✔ | ✔ (Auswahlliste der in Intune verwendeten Tags) |
| Geplanten Gerätenamen ändern | ✔ | – | ✔ |
| Benutzer zuweisen, ändern oder entfernen | ✔ | ✔ | ✔ |
| Intune-/Entra-Gerätedetails anzeigen | – | ✔ | ✔ |
| Intune-App per ID nachschlagen (ESP-Fehlersuche) | – | ✔ | ✔ (auch per Name) |
| Neues Gerät (Hardware-Hash) mit Gruppentag, Benutzer und Gruppen registrieren | nur per Skript `Get-WindowsAutopilotInfo -Online` | – | ✔ (QR-Codes, wartet bis zum Ende) |
| Android, iOS und Windows aus einer Codebasis | Xamarin (nicht mehr unterstützt) | Power Apps | ✔ Flutter |
| App-Sperre, 30 Sprachen, Offline-Demo | – | – | ✔ |

„–“ bedeutet: Die Funktion wird in dieser Quelle nicht beschrieben.

---

## 2. Funktionen

- **Gerät finden** per Seriennummer (Präfixsuche mit Seitenwechsel), durch Scannen des Autopilot-QR-Codes oder durch
  Scannen eines Seriennummer-Barcodes. Ein gescannter Code ändert nie von selbst etwas.
- **Gerät konfigurieren**: geplanter Windows-Gerätename (eingetippt oder von einem Etikett gescannt), Gruppentag,
  Autopilot-Benutzer. Jede Änderung zeigt eine Zusammenfassung und braucht Ihre Bestätigung; der Cloud-Status wird
  unmittelbar vor dem Schreiben erneut gelesen.
- **Gruppentag-Auswahlliste**: zeigt die Tags, die Autopilot-Geräte des Mandanten bereits verwenden. Wählen Sie einen aus,
  entfernen Sie ihn oder fügen Sie nach ausdrücklicher Bestätigung einen neuen hinzu.
- **Intune-App-Suche**: Fügen Sie eine App-ID (oder eine ganze Logzeile) oder einen Teil des Namens ein und sehen Sie,
  welche App hinter einer ID steckt, zum Beispiel wenn die Enrollment Status Page (ESP) fehlschlägt.
- **Neue Geräte registrieren**: Melden Sie ein brandneues Gerät wie mit `Get-WindowsAutopilotInfo -Online` in Autopilot an.
  Das neue Gerät zeigt seinen Hardware-Hash als QR-Codes (`get-windowsautopilotinfocommunity -QRCode`), die App scannt sie,
  Sie wählen Gruppentag, primären Benutzer und Gruppen, und die App importiert das Gerät und **wartet, bis alles fertig
  ist**. Eine Schritt-für-Schritt-Anleitung steht in der App.
- **Registrierungswarteschlange**: Scannen Sie mehrere Geräte und starten Sie sie dann gemeinsam. Sie werden **parallel**
  registriert, und eine Übersicht zeigt den Status jedes Geräts. Sie können das Warten überspringen, die Seite verlassen und
  einzelne Geräte oder die ganze Warteschlange entfernen (mit Bestätigung).
- **Zuletzt registrierte Geräte**: Der Reiter **Zuletzt** listet die Geräte, die sich in den letzten 30 Minuten, 1, 4, 12 oder
  24 Stunden oder in einer benutzerdefinierten Zahl von Stunden in Intune registriert haben.
- **Vier Anmeldemethoden** einschließlich MFA, optionales Speichern der Anmeldedaten im Schlüsselspeicher des Systems.
- **App-Sperre**: optional Fingerabdruck, Gesicht oder Geräte-PIN, bevor sich die App öffnet.
- **QR-Code- und Barcode-Scanner**: Live-Kamera auf Android und iOS, Einzelaufnahme auf Windows, Bildimport und
  Tastatur-Eingabe für Hardware-Scanner überall.
- **30 Sprachen** (darunter die Rechts-nach-links-Sprachen Arabisch, Persisch und Urdu) mit Sprachmenü sowie eine
  **Offline-Demo** mit fiktiven Daten zum Ausprobieren und für die Store-Prüfung.
- **Moderne Material-3-Oberfläche**, heller und dunkler Modus, Layouts für Smartphone und Desktop.

---

## 3. Rundgang durch die App

Jeder Bildschirm der App, mit dem, was er zeigt, und wie man ihn bedient. Die Bilder werden aus der App selbst erzeugt
(`tool/generate_manual_screenshots.ps1`) und entsprechen deshalb der aktuellen Version. Die Bildunterschrift nennt die
Bilddatei in `docs/screenshots/manual/de`. Die vollständige Schritt-für-Schritt-Anleitung steht im
[Benutzerhandbuch](docs/BENUTZERHANDBUCH.md). Die englischen Screenshots zeigt die [englische README](README.md).

Die Bildschirme sind auf einem Smartphone aufgenommen, sofern nichts anderes steht. Auf einem breiten Fenster (Windows,
Tablets) passt sich das Layout an.

### 3.1 Anmelden

Die Anmeldeseite ist der erste Bildschirm. Sie fragt die Angaben der gewählten [Anmeldemethode](#4-anmeldemethoden) ab.
Die Karte beginnt immer mit dem Produkttitel **Companion-App für Microsoft Intune Autopilot** und endet mit Links zu den
beiden Projekten, auf denen diese App aufbaut.

| Bildschirm | Was er zeigt |
|---|---|
| <img src="docs/screenshots/manual/de/01_login_browser.png" width="240" alt="Anmeldung mit dem Browser"> | **Browser-Anmeldung** (`01_login_browser`)<br>Die empfohlene Methode. Geben Sie nur Ihren **Benutzernamen (UPN)** ein und tippen Sie auf **Mit Microsoft anmelden**; Mandanten-ID, App-ID oder App-Registrierung sind nicht nötig. Der Browser öffnet die Microsoft-Seite für Kennwort und MFA. **Eigene App-Registrierung (optional)** nimmt Mandanten- und App-ID Ihrer eigenen Registrierung auf, falls Ihre Organisation den integrierten Client sperrt; diese IDs sind nicht geheim und werden auf dem Gerät gemerkt, **Konfiguration löschen** entfernt sie. Die Zeile **Authentifizierung: …** zeigt die Methode, **Ändern** öffnet die Einstellungen. |
| <img src="docs/screenshots/manual/de/02_login_code.png" width="240" alt="Anmeldung mit Code"> | **Anmeldung mit Code (MFA)** (`02_login_code`)<br>Nur der **Benutzername (UPN)** wird gebraucht: keine Mandanten-ID und keine App-ID. Die App ermittelt den Mandanten aus der Domäne des Benutzernamens und zeigt einen kurzen Code, den Sie auf der Microsoft-Seite eingeben, auf einem beliebigen Gerät. Funktioniert mit MFA. |
| <img src="docs/screenshots/manual/de/03_login_password.png" width="240" alt="Benutzername und Kennwort"> | **Benutzername & Kennwort** (`03_login_password`)<br>Für Testmandanten und Konten ohne MFA. Geben Sie Benutzername und Kennwort ein (das Augensymbol zeigt oder verbirgt es). Mandanten-ID und App-ID sind nicht nötig. Microsoft rät von diesem Verfahren ab; verlangt das Konto MFA, macht die App automatisch mit der Code-Anmeldung weiter. |
| <img src="docs/screenshots/manual/de/04_login_enterprise.png" width="240" alt="Unternehmens-App"> | **Unternehmens-App** (`04_login_enterprise`)<br>Die App tritt selbst als App-Registrierung auf, ohne angemeldeten Benutzer. Geben Sie Mandanten-ID, Anwendungs-ID und den **Wert des Clientgeheimnisses** ein (nicht die Geheimnis-ID). Verwenden Sie eine eigene Registrierung mit minimalen Rechten. |
| <img src="docs/screenshots/manual/de/05_login_desktop.png" width="420" alt="Anmeldeseite auf dem Desktop"> | **Desktop-Layout** (`05_login_desktop`)<br>Auf einem breiten Fenster zeigt die Seite neben dem Formular ein Informationsfeld. Die Schaltflächen oben rechts wechseln die Sprache und öffnen die Einstellungen. **Offline-Demo erkunden** öffnet den Arbeitsbereich mit fiktiven Daten und ohne Netzwerkzugriff. |
| <img src="docs/screenshots/manual/de/06_login_validation.png" width="240" alt="Eingabeprüfung"> | **Eingabeprüfung** (`06_login_validation`)<br>Leere oder ungültige Felder werden neben dem Feld gemeldet, bevor etwas gesendet wird. Unter den Schaltflächen finden Sie **Datenschutz**, **Konfiguration löschen** und den Block **Basiert auf** mit Links zur Microsoft-Beispiel-App und zur Power-Apps-Companion-App sowie den Hinweis, dass dies eine unabhängige App ist. |
| <img src="docs/screenshots/manual/de/07_language_menu.png" width="240" alt="Sprachmenü"> | **Sprachmenü** (`07_language_menu`)<br>Das Übersetzen-Symbol öffnet die Liste der 30 Sprachen (sie lässt sich scrollen) oder kehrt zu **Systemstandard** zurück. Die Auswahl gilt sofort und wird gemerkt. Arabisch, Persisch und Urdu spiegeln das gesamte Layout. |
| <img src="docs/screenshots/manual/de/11_device_code_dialog.png" width="240" alt="Code-Dialog"> | **Code-Dialog** (`11_device_code_dialog`)<br>Wird bei der Code-Anmeldung angezeigt. Er zeigt den kurzen **Anmeldecode** und die Microsoft-Seite. **Anmeldeseite öffnen** öffnet sie im Browser, **Code kopieren** kopiert den Code, und die App meldet sich selbst an, sobald Sie fertig sind (auch auf einem anderen Gerät, etwa Ihrem Smartphone). **Abbrechen** beendet das Warten; der Code gilt 15 Minuten. |
| <img src="docs/screenshots/manual/de/12_mfa_fallback_dialog.png" width="240" alt="Automatisches MFA-Ausweichen"> | **Automatisches MFA-Ausweichen** (`12_mfa_fallback_dialog`)<br>Wird eine Kennwort-Anmeldung abgelehnt, weil das Konto Multi-Faktor-Authentifizierung verlangt, erklärt die App das und macht mit der Code-Anmeldung weiter, statt zu scheitern. |

### 3.2 Einstellungen, Anmeldedaten und App-Schutz

Das Zahnrad auf der Anmeldeseite öffnet die Einstellungen. Änderungen gelten sofort.

| Bildschirm | Was er zeigt |
|---|---|
| <img src="docs/screenshots/manual/de/08_settings.png" width="240" alt="Einstellungen"> | **Einstellungen** (`08_settings`)<br>**Authentifizierungsmethode**: die vier Methoden als wählbare Karten, jeweils mit kurzer Beschreibung. Die Auswahl wird sofort gespeichert und von der Anmeldeseite verwendet. Bei der Browser-Methode fordert der Schalter **Neue Geräte zu Gruppen hinzufügen** (standardmäßig aus) zusätzlich die Gruppenberechtigungen an, die der Reiter Registrieren braucht. Weiter unten: **Anmeldedaten**, **App-Schutz** und **Sprache**. |
| <img src="docs/screenshots/manual/de/09_settings_password.png" width="240" alt="Einstellungen mit Kennwort-Methode und gespeicherten Anmeldedaten"> | **Anmeldedaten speichern** (`09_settings_password`)<br>Manche Methoden zeigen einen Hinweis, etwa dass Microsoft von Kennwörtern abrät. **Anmeldedaten auf diesem Gerät speichern** ist **standardmäßig aus**. Ist es an, werden Benutzername, Kennwort oder Clientgeheimnis nach einer erfolgreichen Anmeldung verschlüsselt im Schlüsselspeicher des Systems abgelegt (Keychain, Keystore, Anmeldeinformationsverwaltung). **Gespeicherte Anmeldedaten löschen** entfernt sie; auch das Ausschalten der Option löscht sie. Ein Tipp empfiehlt die App-Sperre. |
| <img src="docs/screenshots/manual/de/23_settings_app_lock.png" width="240" alt="App-Schutz eingeschaltet"> | **App-Schutz** (`23_settings_app_lock`)<br>Der Schalter **Mit Biometrie entsperren** verlangt Fingerabdruck, Gesicht oder die Geräte-PIN zum Öffnen der App; das System bittet beim Ein- und Ausschalten einmal um Bestätigung. **App sperren** legt fest, wann sich die App erneut sperrt: sofort, nach 1, 5 oder 15 Minuten. Ein Gerät ohne Bildschirmsperre oder Biometrie zeigt stattdessen eine erklärende Meldung. |
| <img src="docs/screenshots/manual/de/24_lock_screen.png" width="240" alt="Sperrbildschirm"> | **Sperrbildschirm** (`24_lock_screen`)<br>Ist die Sperre an, startet die App hier. Die Systemabfrage erscheint von selbst; **Entsperren** zeigt sie erneut. Vor dem Entsperren wird nichts von der App geladen, auch keine gespeicherten Anmeldedaten. Unter Android und iOS ist der Inhalt auch in der App-Übersicht verdeckt. |
| <img src="docs/screenshots/manual/de/25_lock_reset.png" width="240" alt="Zurücksetzen statt Umgehen"> | **Entsperren nicht möglich? App zurücksetzen** (`25_lock_reset`)<br>Ist das Entsperren nicht mehr möglich (zum Beispiel weil die Bildschirmsperre des Geräts entfernt wurde), gibt es keine Umgehung. Nach einer Bestätigung **löscht** das Zurücksetzen gespeicherte Anmeldedaten, gespeicherte Mandanten- und App-IDs und die Sperreinstellung. Sprache und Anmeldemethode bleiben erhalten. |
| <img src="docs/screenshots/manual/de/10_privacy.png" width="240" alt="Datenschutzhinweis"> | **Datenschutzhinweis** (`10_privacy`)<br>Erklärt, was die App mit Daten macht: Bilder werden auf dem Gerät verarbeitet, Gerätedaten gehen nur an Microsoft Graph in Ihrem Mandanten, Tokens bleiben im Speicher, Anmeldedaten werden nur gespeichert, wenn Sie es erlauben, und es gibt weder Werbung noch Analysen. Ein Link öffnet die **Open-Source-Lizenzen**. Von den App-Stores gefordert und über die Anmeldeseite und den Arbeitsbereich erreichbar. |

### 3.3 Arbeitsbereich

Nach der Anmeldung (oder in der Demo) listet der Arbeitsbereich die Autopilot-Geräte des Mandanten. Er hat fünf Reiter:
**Arbeitsbereich**, **Registrieren**, **Zuletzt**, **Apps** und **Verbindung**.

| Bildschirm | Was er zeigt |
|---|---|
| <img src="docs/screenshots/manual/de/13_workspace_home.png" width="240" alt="Arbeitsbereich"> | **Arbeitsbereich** (`13_workspace_home`)<br>Die Kopfzeile hat das Sprachmenü, den Datenschutzhinweis und **App-Sitzung beenden** (das Pfeilsymbol, das die Tokens verwirft, Sie aber nicht von Windows oder Ihrem Microsoft-Konto abmeldet). Die Schaltfläche **Gerätecode scannen** startet den Scanner. In der Demo kennzeichnet ein **DEMO**-Banner die fiktiven Daten. |
| <img src="docs/screenshots/manual/de/14_workspace_devices.png" width="240" alt="Geräteliste"> | **Autopilot-Geräte** (`14_workspace_devices`)<br>Karten zeigen Name, Modell, Seriennummer und Gruppentag. Tippen Sie eine an, um sie zu konfigurieren. **Geräte neu laden** oder die Liste nach unten ziehen aktualisiert sie; **Weitere Geräte laden** holt die nächste Seite. |
| <img src="docs/screenshots/manual/de/15_workspace_search.png" width="240" alt="Suche nach Seriennummer"> | **Seriennummer suchen** (`15_workspace_search`)<br>Geben Sie einen Teil einer Seriennummer ein und drücken Sie den Pfeil oder Enter. Die Suche läuft auf dem Server mit einem „enthält“-Filter, ein Teil der Seriennummer genügt also. |
| <img src="docs/screenshots/manual/de/16_workspace_connection.png" width="240" alt="Reiter Verbindung"> | **Verbindung & Transparenz** (`16_workspace_connection`)<br>Zeigt Mandant und Konto und sagt klar, was die App kann und was nicht: Autopilot ist die Quelle für geplanten Namen, Gruppentag und Benutzer; Intune und Entra werden getrennt gelesen; verwaltete Geräte werden nicht umbenannt; die App startet nie eine Bereitstellung, ein Reseal oder einen Neustart. |
| <img src="docs/screenshots/manual/de/17_workspace_desktop.png" width="420" alt="Arbeitsbereich auf dem Desktop"> | **Desktop-Layout** (`17_workspace_desktop`)<br>Auf einem breiten Fenster wandern die Reiter in eine Navigationsleiste links, oben mit dem Logo und unten mit **App-Sitzung beenden**. Der Kontoname steht in der Kopfzeile. |

### 3.4 Code scannen, Gerät finden und konfigurieren

| Bildschirm | Was er zeigt |
|---|---|
| <img src="docs/screenshots/manual/de/18_scanner.png" width="240" alt="Scanner"> | **Scanner** (`18_scanner`)<br>Liest QR-Codes (zum Beispiel den Autopilot-Pre-Provisioning-Code), Barcodes (Seriennummer) und Gerätenamen-Etiketten. **Kamera starten** fragt zuerst nach der Kameraberechtigung; auf Android und iOS wird der Code automatisch erkannt, auf Windows tippen Sie **Aufnehmen & dekodieren**. **Bild importieren** liest ein PNG oder JPEG. Hardware-Scanner (USB oder Bluetooth) und manuelles Eintippen funktionieren in **Code-Inhalt** mit **Text verwenden**. Bilder werden auf dem Gerät dekodiert und nie hochgeladen. |
| <img src="docs/screenshots/manual/de/19_find_device_dialog.png" width="240" alt="Gerät suchen"> | **Gerät suchen** (`19_find_device_dialog`)<br>Nach einem Scan zeigt die App, was sie gefunden hat, und fragt, bevor sie sucht. Ein Code mit Autopilot-ID öffnet dieses Gerät, eine Seriennummer öffnet das Gerät mit genau dieser Seriennummer, und ein Code eines anderen Mandanten wird abgelehnt. Ein gescannter Code ändert nie von selbst etwas. |
| <img src="docs/screenshots/manual/de/20_device_detail.png" width="240" alt="Geräteseite"> | **Gerät konfigurieren** (`20_device_detail`)<br>Bearbeiten Sie den **geplanten Windows-Gerätenamen** (1–15 Buchstaben, Ziffern oder Bindestriche; das QR-Symbol liest ihn von einem Etikett) und den **Gruppentag**, weisen Sie den **Autopilot-Benutzer** zu oder entfernen Sie ihn und lesen Sie Autopilot-ID, Seriennummer sowie die Intune- und Entra-Einträge. Intune- und Entra-Einträge können beim Pre-Provisioning fehlen, das ist normal. |
| <img src="docs/screenshots/manual/de/28_group_tag_dropdown.png" width="240" alt="Gruppentag-Auswahlliste"> | **Gruppentag-Auswahlliste** (`28_group_tag_dropdown`)<br>Der Gruppentag wird ausgewählt, nicht eingetippt. Die Liste enthält die Tags, die Autopilot-Geräte Ihres Mandanten in Intune bereits verwenden. **Kein Gruppentag** entfernt den Tag, **Neuer Gruppentag …** fügt einen neuen hinzu. |
| <img src="docs/screenshots/manual/de/29_group_tag_confirm.png" width="240" alt="Bestätigung eines neuen Gruppentags"> | **Neuer Tag braucht Bestätigung** (`29_group_tag_confirm`)<br>Nach Eingabe eines neuen Namens fragt die App **Neuen Gruppentag erstellen?** und warnt, die Schreibweise zu prüfen, weil dynamische Gruppen und Autopilot-Zuweisungen vom Tag abhängen. Erst **Tag erstellen** wählt ihn aus (angezeigt als „Name (neu)“). Ein vorhandener Name, in beliebiger Groß-/Kleinschreibung, wird ohne Rückfrage ausgewählt. Es wird noch nichts geschrieben. |
| <img src="docs/screenshots/manual/de/21_device_confirm.png" width="240" alt="Änderung bestätigen"> | **Änderung bestätigen** (`21_device_confirm`)<br>**Änderungen prüfen & speichern** zeigt eine Zusammenfassung der alten und neuen Werte und warnt, dass sich die Autopilot-Konfiguration ändert, nicht der Name eines bereits verwalteten Geräts. Erst **Änderung bestätigen** schreibt, nach einem frischen Lesen, das gleichzeitige Änderungen durch andere erkennt. Microsoft übernimmt Autopilot-Änderungen mit Verzögerung; die Felder bleiben gesperrt, bis Sie **Cloud-Status neu laden**. |
| <img src="docs/screenshots/manual/de/22_user_picker.png" width="240" alt="Benutzer wählen"> | **Autopilot-Benutzer** (`22_user_picker`)<br>**Benutzer auswählen** sucht im Mandanten nach Name oder UPN-Anfang (höchstens 25 Treffer). Die Auswahl eines Benutzers fragt nach Bestätigung, bevor die Zuweisung gesendet wird; **Zuweisung entfernen** löscht den Benutzer auf dieselbe Weise. |

### 3.5 Apps: eine Intune-App nachschlagen

Der Reiter **Apps** beantwortet die Frage „Welche App steckt hinter dieser ID?“. Das Protokoll der Intune Management
Extension und die Fehlersuche zur Enrollment Status Page (ESP) nennen Apps nur mit ihrer ID, zum Beispiel wenn eine App bei
Autopilot nicht installiert werden kann.

| Bildschirm | Was er zeigt |
|---|---|
| <img src="docs/screenshots/manual/de/26_apps_lookup.png" width="240" alt="App-Suche"> | **Suche** (`26_apps_lookup`)<br>Geben Sie eine **App-ID** (GUID) oder einen Teil eines App-Namens oder Herausgebers ein oder fügen Sie ihn ein. Das Zwischenablage-Symbol fügt den Text ein und sucht sofort; fügen Sie eine ganze Logzeile ein, wird die erste GUID darin verwendet. |
| <img src="docs/screenshots/manual/de/27_apps_results.png" width="240" alt="App-Ergebnisse"> | **Ergebnisse** (`27_apps_results`)<br>Eine ID zeigt genau diese App, ein Name zeigt bis zu 50 passende Apps, nach Name sortiert. Jede Karte zeigt Name, Herausgeber, Typ (zum Beispiel `win32LobApp`), ob die App zugewiesen ist, ihren Status, die App-ID mit der Schaltfläche **App-ID kopieren**, die Daten und den Anfang der Beschreibung. Die Suche ist schreibgeschützt. |

### 3.6 Neue Geräte registrieren

Der Reiter **Registrieren** meldet ein brandneues Gerät in Windows Autopilot an, wie `Get-WindowsAutopilotInfo -Online`, ohne
Anmeldung auf dem neuen Gerät. Das Gerät zeigt seinen Hardware-Hash als Serie von QR-Codes
(`get-windowsautopilotinfocommunity -QRCode`, siehe [QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md)),
die App liest sie mit der Kamera, importiert das Gerät und wartet, bis alles fertig ist. Sie müssen das Gerät dann nur noch
neu starten und mit Autopilot fortfahren.

| Bildschirm | Was er zeigt |
|---|---|
| <img src="docs/screenshots/manual/de/30_enroll_guide.png" width="240" alt="Reiter Registrieren mit der Anleitung"> | **Reiter Registrieren** (`30_enroll_guide`)<br>Die Schritt-für-Schritt-Anleitung mit kopierbaren Befehlen: 1. Eingabeaufforderung auf dem neuen Gerät öffnen (Umschalt+F10 bei OOBE, dann `powershell`), 2. Skript installieren, 3. Hardware-Hash mit `-QRCode` erzeugen (optional mit `-GroupTag`, `-AssignedUser`, `-AssignedComputerName`, `-AddToGroup`), 4. Hardware-Hash scannen, 5. Gruppentag, primären Benutzer und Gruppen zuweisen und das Gerät zur Warteschlange hinzufügen (3–5 für weitere Geräte wiederholen), 6. die Warteschlange starten und warten, bis sie fertig ist, 7. neu starten und mit Autopilot fortfahren. **Hardware-Hash scannen** startet den Scanner; die Demo bietet außerdem **Beispiel-Hardware-Hash verwenden (Demo)**. |
| <img src="docs/screenshots/manual/de/31_hash_scanner.png" width="240" alt="Scanner für den Hardware-Hash"> | **Hardware-Hash scannen** (`31_hash_scanner`)<br>Ein Hardware-Hash passt nicht in einen QR-Code, die Codes sind deshalb Teile einer Serie. Sie lassen sich in beliebiger Reihenfolge scannen, wiederholte Codes werden ignoriert und ein Fortschrittsbalken zeigt **Teil 2 von 5**. Der Scanner zeigt außerdem eine Übersicht der Teile als Zahlen (**grün** = gescannt, **rot** = fehlt, das zuletzt gescannte Teil hat einen Rahmen), die noch fehlenden Nummern und die Dauer einer Runde. Das Skript zeigt 20 oder mehr Codes zu je 1 Sekunde (standardmäßig) in einer Schleife; halten Sie die Kamera deshalb eine ganze Runde auf den Bildschirm. Auf Windows werden Bilder automatisch aufgenommen, **Neu starten** verwirft die gesammelten Teile. Neben der Kamera (live auf Android und iOS, Einzelaufnahme auf Windows) gibt es **Bild importieren**, **CSV-Datei importieren** (die Datei von `Get-WindowsAutopilotInfo -OutputFile`) und eingefügten Text. |
| <img src="docs/screenshots/manual/de/32_enroll_form.png" width="240" alt="Einstellungen des neuen Geräts"> | **Einstellungen des neuen Geräts** (`32_enroll_form`)<br>Zeigt die Seriennummer und alles, was die QR-Codes mitgebracht haben. Das **Gruppentag** ist die Auswahlliste der in Intune verwendeten Tags; ein Tag aus den QR-Codes, den der Mandant noch nicht kennt, braucht Ihre Bestätigung (**Neues Gruppentag prüfen**). **Primärer Benutzer** und **Gruppen** werden über den Namen nachgeschlagen; Sie können sie ändern. Gruppen mit dynamischer Mitgliedschaft werden nicht angeboten. **Zur Warteschlange hinzufügen** legt das Gerät in die Warteschlange; noch wird nichts an Microsoft gesendet. |
| <img src="docs/screenshots/manual/de/33_enroll_queue_card.png" width="240" alt="Reiter Registrieren mit der Warteschlange"> | **Warteschlange im Reiter Registrieren** (`33_enroll_queue_card`)<br>Jedes gescannte Gerät kommt in die Warteschlange. Die Karte oben im Reiter Registrieren zählt die Geräte je Zustand und bietet **Warteschlange öffnen** und **Alle starten (n)**. Ein Gerät kann nur einmal in der Warteschlange sein. |
| <img src="docs/screenshots/manual/de/34_enroll_queue.png" width="240" alt="Registrierungswarteschlange"> | **Registrierungswarteschlange** (`34_enroll_queue`)<br>Alle Geräte auf einen Blick, eine Zusammenfassung je Zustand und der Schalter **Auf das Bereitstellungsprofil warten** (ausgeschaltet, ist ein Gerät fertig, sobald es registriert und konfiguriert ist). Tippen Sie auf ein Gerät, um Gruppentag, Benutzer, Gruppen und die sieben Schritte zu sehen. Das Papierkorbsymbol entfernt ein Gerät, **Alle entfernen** leert die Warteschlange. |
| <img src="docs/screenshots/manual/de/35_enroll_start_confirm.png" width="240" alt="Start bestätigen"> | **Registrierung starten?** (`35_enroll_start_confirm`)<br>Erst nach dieser Bestätigung werden die Hardware-Hashes in Windows Autopilot des Mandanten importiert. Die Geräte laufen parallel, höchstens zehn gleichzeitig. |
| <img src="docs/screenshots/manual/de/36_enroll_queue_running.png" width="240" alt="Warteschlange läuft"> | **Status je Gerät** (`36_enroll_queue_running`)<br>Jedes Gerät zeigt seinen aktuellen Schritt („Schritt 2 von 7: Hardware-Hash importieren“) mit Fortschrittsbalken. Prüfen, dass die Seriennummer noch nicht registriert ist, Hash importieren, auf die Autopilot-Registrierung warten, Gruppentag und Gerätenamen festlegen, Benutzer zuweisen, Gerät zu Gruppen hinzufügen und auf das Bereitstellungsprofil warten. **Nicht länger warten** (je Gerät oder für alle) überspringt das Warten; Sie können die Seite verlassen, die Registrierungen laufen weiter, solange die App geöffnet ist. |
| <img src="docs/screenshots/manual/de/37_enroll_queue_done.png" width="240" alt="Alle Geräte sind bereit"> | **Alle Geräte sind bereit** (`37_enroll_queue_done`)<br>Alles ist importiert und angewendet und die Bereitstellungsprofile sind zugewiesen: Starten Sie die neuen Geräte neu und fahren Sie mit Autopilot fort. Geräte sind **Bereit**, **Registriert** (Profil nicht abgewartet), **Erfordert Aufmerksamkeit** (ein Schritt scheiterte), **Fehlgeschlagen** oder **Gestoppt**; **Geräteseite öffnen** und **Erneut auf das Profil warten** helfen beim Abschließen. |
| <img src="docs/screenshots/manual/de/38_enroll_queue_remove.png" width="240" alt="Gerät entfernen"> | **Aus der Warteschlange entfernen** (`38_enroll_queue_remove`)<br>Das Entfernen eines Geräts oder aller Geräte fragt nach der Bestätigung. Eine laufende Registrierung wird gestoppt; ein Gerät, das schon importiert wurde, bleibt in Autopilot registriert. |

Das Hinzufügen zu Gruppen braucht die Graph-Berechtigungen `Group.Read.All` und `GroupMember.ReadWrite.All`
(Administratorzustimmung). Die Browser-Anmeldung fordert sie nur an, wenn **Einstellungen → Neue Geräte zu Gruppen hinzufügen**
eingeschaltet ist (siehe [ENTRA_SETUP.md](docs/translations/de/ENTRA_SETUP.md)).

### 3.7 Zuletzt registrierte Geräte

Der Reiter **Zuletzt** listet die Geräte, die sich in einem Zeitraum in Intune registriert haben, das neueste zuerst, damit Sie
prüfen können, ob die Geräte eines Stapels angekommen sind. Wählen Sie 30 Min., 1 Std., 4 Std., 12 Std. oder 24 Std., oder geben
Sie eine benutzerdefinierte Zahl von Stunden (1 bis 720) ein. Jedes Gerät zeigt Namen, Seriennummer, Benutzer, Modell,
Betriebssystemversion, Registrierungszeit und Konformität.

| Bildschirm | Was er zeigt |
|---|---|
| <img src="docs/screenshots/manual/de/39_recent_devices.png" width="240" alt="Zuletzt registrierte Geräte"> | **Reiter Zuletzt** (`39_recent_devices`)<br>Die Geräte, die sich in den letzten 4 Stunden registriert haben, das neueste zuerst, mit „vor 12 Min.“, Datum, Uhrzeit und Konformitätsstatus. **Aktualisieren** lädt die Liste neu. Die Demo zeigt sieben fiktive Geräte. |
| <img src="docs/screenshots/manual/de/40_recent_custom.png" width="240" alt="Benutzerdefinierter Zeitraum"> | **Benutzerdefinierter Zeitraum** (`40_recent_custom`)<br>**Benutzerdefiniert** nimmt eine ganze Zahl Stunden von 1 bis 720 (hier 36 Std.). Ein falscher Wert wird mit einem Hinweis abgelehnt. |
| <img src="docs/screenshots/manual/de/41_recent_detail.png" width="240" alt="Gerätedetails"> | **Gerätedetails** (`41_recent_detail`)<br>Tippen Sie in der Liste auf ein Gerät: Seriennummer, Hardware, Betriebssystem und Registrierungszeit aus Intune, das **Gruppentag** und der zugewiesene Benutzer aus Autopilot (der primäre Intune-Benutzer, wenn es keinen gibt) und die **Gruppen**, in denen das Gerät Mitglied ist. Ein Gerät außerhalb von Autopilot sagt das. Zum Lesen der Gruppen braucht es `Group.Read.All`; ohne sie zeigt die Seite einen Hinweis. |

---

## 4. Anmeldemethoden

Wählen Sie die Methode unter **Einstellungen → Authentifizierungsmethode**. Alle Methoden nutzen die eigenen
Anmeldeseiten oder Endpunkte von Microsoft; bei den Methoden Browser und Code verarbeitet die App nie ein Kennwort.

| Methode | Braucht Mandanten- und App-ID | MFA | Einsatz |
|---|:---:|:---:|---|
| **Benutzeranmeldung (Browser)**, Autorisierungscode mit PKCE | nein (eigene App-Registrierung optional) | ja | Empfohlen. Funktioniert mit Conditional Access. |
| **Benutzeranmeldung mit Code**, Device-Code-Flow | nein | ja | Das Konto verlangt MFA und Sie wollen keine App-Registrierung. |
| **Benutzername & Kennwort**, Resource Owner Password | nein | nein, weicht auf den Code-Flow aus | Schneller Start für Konten ohne MFA. Microsoft rät von diesem Verfahren ab. |
| **Unternehmens-App**, Client Credentials | ja + Clientgeheimnis | entfällt | Reiner App-Zugriff ohne angemeldeten Benutzer. |

Bei den Methoden mit Benutzernamen wird der Mandant aus der Domäne des Benutzernamens abgeleitet und ein eingebauter
öffentlicher Client verwendet. Eine Schritt-für-Schritt-Anleitung für App-Registrierung, Umleitungs-URIs und
Graph-Berechtigungen steht in [docs/translations/de/ENTRA_SETUP.md](docs/translations/de/ENTRA_SETUP.md).

---

## 5. Sicherheit und Datenschutz

- **Keine Werbung, keine Analysen, kein Tracking.** Kamerabilder werden auf dem Gerät verarbeitet und nie hochgeladen.
- **Tokens bleiben im Speicher** und werden verworfen, wenn die App-Sitzung endet.
- **Anmeldedaten werden nur gespeichert, wenn Sie es einschalten** (standardmäßig aus), und dann nur im Speicher des
  Betriebssystems: Keychain (iOS), durch den Keystore gestützte Verschlüsselung (Android), Anmeldeinformationsverwaltung
  (Windows).
- **Tokens gehen nur an Microsoft.** Der Graph-Client sendet das Bearer-Token nur an `https://graph.microsoft.com/v1.0`,
  folgt nie Weiterleitungen und prüft Fortsetzungslinks.
- **Sicheres Schreiben**: IDs werden als GUIDs geprüft, bevor sie zu URL-Segmenten werden, Schreibzugriffe werden einmal
  gesendet und nie automatisch wiederholt, und ein frisches Lesen erkennt gleichzeitige Änderungen, bevor etwas
  geschrieben wird.
- **App-Sperre** (optional): Das Betriebssystem prüft Sie mit Fingerabdruck, Gesicht oder Geräte-PIN (BiometricPrompt,
  Face ID / Touch ID, Windows Hello). Die App sieht nie biometrische Daten. Nach einem Kaltstart werden App-Inhalt und
  damit gespeicherte Anmeldedaten vor dem Entsperren nicht einmal geladen. Der Wiederherstellungsweg **löscht**
  gespeicherte Daten, statt die Sperre zu umgehen. Die Einstellung schützt vor beiläufigem Zugriff, nicht vor einem
  Gerät mit Root- oder Jailbreak-Zugriff.
- **Berechtigungen**: Kamera (erst nach Ihrem Tipp auf Kamera starten) und unter Android Biometrie für die optionale Sperre.
- **Datenschutzhinweis** in der App (in allen Sprachen), eine gekennzeichnete **Offline-Demo**, die nie einen
  Netzwerkdienst kontaktiert, und eine Seite mit Open-Source-Lizenzen.

---

## 6. Architektur

Der Code ist in Schichten aufgeteilt. Die Oberfläche hängt von einer Repository-Schnittstelle ab, sodass dieselben
Bildschirme gegen Microsoft Graph und gegen die Offline-Demo funktionieren.

```mermaid
flowchart TD
  subgraph UI["lib/ui  (Material 3 screens)"]
    L[login_screen] --> W[workspace_screen]
    W --> D[device_screen]
    W --> A[app_lookup_view]
    W --> S[scanner_screen]
    L --> ST[settings_screen]
    G[app_lock_gate]
  end
  subgraph Data["lib/data"]
    AU[auth_service]
    GR[graph_repository]
    DR[demo_repository]
    SR[settings_repository]
    LC[app_lock_controller]
    BS[biometric_service]
    BD[barcode_decoder]
  end
  subgraph Domain["lib/domain"]
    M[models: devices, apps, messages, validators]
  end
  UI --> Data
  Data --> Domain
  GR -. implements .-> I((DeviceRepository))
  DR -. implements .-> I
  D --> I
  W --> I
  A --> I
  G --> LC --> BS
  L --> AU
  AU --> GR
```

| Ordner | Inhalt |
|---|---|
| [`lib/domain`](lib/domain) | Reine Dart-Modelle, Validatoren, QR-Payload-Parser und der `MessageCode`-Katalog aller Benutzermeldungen. Kein I/O, kein Flutter. |
| [`lib/data`](lib/data) | `AuthService` (alle Anmeldeabläufe), `GraphRepository` und `DemoRepository` hinter `DeviceRepository`, `EnrollmentRun` und `EnrollmentQueue` (parallele Registrierung), Einstellungen und Geheimnisspeicher, App-Sperr-Controller, Biometrie-Wrapper, Barcode-Decoder. |
| [`lib/ui`](lib/ui) | Bildschirme und Widgets, Theme, App-Sperre. |
| [`lib/l10n`](lib/l10n) | ARB-Dateien für 30 Sprachen, generierte Lokalisierungen, Sprach-Controller. |
| [`test`](test) | Unit-, Widget-, Golden- und Layout-Tests. |
| [`tool`](tool) | Lokales Build-Skript, Marken-Assets, Generator für die Handbuch-Screenshots. |
| [`docs`](docs) | Handbücher, Entra-Einrichtungsanleitung und alle Screenshots. |
| `android`, `ios`, `windows` | Plattformprojekte. |
| [`third_party`](third_party) | Lokale Kopie von `flutter_secure_storage_windows` ohne den nativen Teil (siehe [Bekannte Einschränkungen](#12-bekannte-einschränkungen)). |

Konventionen: Jede Datei hat einen Kopf mit Beschreibung und Historie (Version, Datum, Autor), Kommentare und Texte im
Code sind auf Englisch, und jede Benutzermeldung ist ein `MessageCode` mit einem Eintrag je Sprache, sodass in der
Oberfläche nichts fest verdrahtet ist.

---

## 7. Installation

Die Pakete werden zusammen mit `SHA256SUMS.txt` in den Ordner `dist` gebaut (siehe [Aus dem Quellcode bauen](#8-aus-dem-quellcode-bauen)).

| Plattform | Vorgehen |
|---|---|
| **Windows 10/11 (x64)** | `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` ausführen, oder `AutopilotCompanion-1.1.0-Windows-x64.zip` entpacken und `autopilot_companion.exe` starten. |
| **Android 7.0+** | `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` (alle aktuellen Smartphones) auf das Smartphone kopieren, öffnen und „Unbekannte Apps installieren“ erlauben. Alte 32-Bit-Geräte brauchen `AutopilotCompanion-1.1.0-Android-armeabi-v7a.apk`, Emulatoren `…-x86_64.apk`. Die Kamera erlauben, wenn der Scanner danach fragt. |
| **iOS 15+** | Mit Xcode auf einem Mac bauen und über TestFlight oder den App Store verteilen. |

Die Android-APKs sind **Release-Builds mit etwa 13 MB** je APK (eine pro CPU-Typ; der frühere Debug-Build hatte 207 MB). Sie
sind mit einem lokalen Schlüssel signiert, nicht mit einem Play-Store-Schlüssel. Für Google Play dient
`AutopilotCompanion-1.1.0-Android.aab`, das Sie mit Ihrem eigenen Upload-Schlüssel signieren. Der Schlüssel und
`android/key.properties` stehen in der `.gitignore` und dürfen nie eingecheckt werden.

Das macht die APK klein: R8 entfernt ungenutzten Code und Ressourcen, eine APK pro CPU-Typ (`--split-per-abi`), komprimierte
native Bibliotheken, verkleinerte Icon-Schrift, Dart-Obfuskation, und das Barcode-Modell kommt aus den Google Play-Diensten
(`dev.steenbakker.mobile_scanner.useUnbundled=true` in `android/gradle.properties`; auf `false` setzen für Geräte ohne
Google Play-Dienste, dann etwa 2 MB größer).

---

## 8. Aus dem Quellcode bauen

**Voraussetzungen:** Flutter 3.47 (Dart 3.9 oder neuer). Android-Builds brauchen außerdem JDK 21 und das Android SDK;
iOS-Builds brauchen einen Mac mit Xcode.

```bash
flutter pub get
flutter gen-l10n          # nur nach Änderungen an lib/l10n/*.arb nötig
flutter analyze
flutter test
flutter run -d windows    # oder ein Android-/iOS-Gerät bzw. -Emulator
```

Optionale Vorgaben zur Build-Zeit (keine Geheimnisse):

```bash
flutter run --dart-define=TENANT_ID=<tenant-guid> --dart-define=CLIENT_ID=<app-guid>
flutter run --dart-define=PUBLIC_CLIENT_ID=<guid>   # ersetzt den eingebauten öffentlichen Client für die Benutzeranmeldungen
```

**Release-Builds**

```bash
flutter build windows --release
flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols   # braucht android/key.properties
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols             # Google Play
flutter build ios --release        # auf einem Mac
```

**Reproduzierbarer lokaler Build unter Windows** (portable Toolchain in `.tooling`, keine Administratorrechte, berührt Ihre
Sitzung nie):

```powershell
powershell -ExecutionPolicy Bypass -File tool\build_local.ps1 [-SkipTests]
```

Das Skript analysiert, testet, baut das Windows-Release und die Android-APKs (Release-Builds für arm64, armeabi-v7a und
x86_64 plus das App-Bundle, wenn `android/key.properties` existiert, sonst eine Debug-APK), packt einen NSIS-Installer und
eine ZIP-Datei und schreibt alles mit `SHA256SUMS.txt` nach `dist/`.

Einen lokalen Signierschlüssel legen Sie einmal an (die Dateien stehen in der `.gitignore`):

```powershell
keytool -genkeypair -keystore android\app\local-release.jks -storetype PKCS12 -alias companion -keyalg RSA -keysize 2048 -validity 10000
# android\key.properties: storePassword=…, keyPassword=…, keyAlias=companion, storeFile=local-release.jks
```

Die Icons entstehen aus `assets/brand/logo.svg` mit `python tool/generate_icons.py` (braucht Pillow und Microsoft Edge).

**Continuous Integration:** [`.github/workflows/quality.yml`](.github/workflows/quality.yml) analysiert, testet und baut
bei jedem Push Windows, die Android-Debug-APK und einen iOS-Simulator-Build.

---

## 9. Tests und Qualität

Das Projekt wird testgetrieben entwickelt. Über 1000 Tests laufen in wenigen Minuten:

- Unit-Tests für Modelle, Validatoren, den QR-/Barcode-Payload-Parser, Anmeldeabläufe, die Graph- und Demo-Repositories,
  Einstellungen und den App-Sperr-Controller,
- Widget-Tests für jeden Bildschirm, einschließlich der Bestätigungsdialoge, Fehlerzustände und des Lebenszyklus der
  App-Sperre,
- Layout-Tests, die die Bildschirme auf einem kleinen Smartphone in **allen 30 Sprachen** darstellen (und die
  Spiegelung bei Rechts-nach-links-Sprachen prüfen),
- Golden-Tests (visuelle Referenzen) für die wichtigsten Bildschirme in `test/goldens`.

```bash
flutter test                                   # alles
flutter test test/device_screen_test.dart      # eine Datei
flutter test test/app_test.dart --update-goldens   # visuelle Referenzen nach einer UI-Änderung erneuern
```

Die Handbuch-Screenshots werden neu erzeugt mit:

```powershell
powershell -ExecutionPolicy Bypass -File tool\generate_manual_screenshots.ps1
```

`flutter analyze` und `dart format` sollen ohne Befunde laufen.

---

## 10. Sprachen

Die App und ihre Dokumentation gibt es in **30 Sprachen**, gewählt als die meistgesprochenen Sprachen, die die
Material-Komponenten von Flutter unterstützen:

| | | | | | |
|---|---|---|---|---|---|
| English | Deutsch | Français | Español | Italiano | 中文（简体） |
| हिन्दी | العربية (RTL) | বাংলা | Português (Brasil) | Русский | اردو (RTL) |
| Bahasa Indonesia | 日本語 | मराठी | తెలుగు | Türkçe | தமிழ் |
| Tiếng Việt | 한국어 | فارسی (RTL) | ไทย | Kiswahili | Filipino |
| Bahasa Melayu | Polski | Українська | Nederlands | Română | ਪੰਜਾਬੀ |

Beispiele der Anmeldeseite auf Arabisch (rechts-nach-links gespiegelt), Japanisch und Hindi:

<p align="center">
  <img src="docs/screenshots/manual/languages/login_ar.png" width="220" alt="Anmeldeseite auf Arabisch">
  <img src="docs/screenshots/manual/languages/login_ja.png" width="220" alt="Anmeldeseite auf Japanisch">
  <img src="docs/screenshots/manual/languages/login_hi.png" width="220" alt="Anmeldeseite auf Hindi">
</p>

Die App folgt der Gerätesprache, und das Sprachmenü auf der Anmeldeseite und im Arbeitsbereich wechselt sie sofort; die
Auswahl wird gemerkt. Andere Gerätesprachen zeigen Englisch. Arabisch, Persisch und Urdu werden von rechts nach links
geschrieben, das gesamte Layout wird gespiegelt. Ab Android 13 und auf iOS lässt sich die Sprache auch pro App in den
Systemeinstellungen setzen.

Das Benutzerhandbuch und die Entra-Einrichtungsanleitung gibt es in allen 30 Sprachen
([Übersicht](docs/translations/README.md)). Die übersetzten Handbücher verwenden die englischen Screenshots; die Namen
von Schaltflächen und Feldern im Text folgen dem Wortlaut der App in der jeweiligen Sprache. Die Screenshots der deutschen
Oberfläche sind in dieser README und im [Benutzerhandbuch](docs/BENUTZERHANDBUCH.md).

Eine Sprache hinzufügen: `lib/l10n/app_<code>.arb` mit den Schlüsseln von `app_en.arb` anlegen, die Sprache in
`supportedLanguages` in `lib/l10n/locale_controller.dart`, in `ios/Runner/Info.plist` (`CFBundleLocalizations`) und in
`android/app/src/main/res/xml/locales_config.xml` eintragen und `flutter gen-l10n` ausführen. Die Sprache muss von den
Material-Lokalisierungen von Flutter unterstützt werden. Ein Test prüft, dass alle ARB-Dateien identische Schlüssel und
Platzhalter haben und dass jeder `MessageCode` übersetzt ist.

**Alle Übersetzungen außer Englisch und Deutsch sind KI-generiert und nicht von Muttersprachlern geprüft.** Prüfen Sie den
Wortlaut, besonders bei Microsoft-Begriffen wie Mandant (Tenant), Gruppentag und App-Registrierung, die Microsofts eigene
lokalisierte Portale womöglich anders benennen. Haussa und Traditionelles Chinesisch sind nicht enthalten (Flutter hat
keine Material-Lokalisierung für Haussa, und Traditionelles Chinesisch wäre eine eigene Locale).

---

## 11. Dokumentation

| Dokument | Inhalt |
|---|---|
| [docs/BENUTZERHANDBUCH.md](docs/BENUTZERHANDBUCH.md) | Benutzerhandbuch auf Deutsch mit einem Screenshot jedes Bildschirms. |
| [docs/USER_MANUAL.md](docs/USER_MANUAL.md) | Dasselbe Handbuch auf Englisch mit den englischen Screenshots. |
| [docs/translations/de/ENTRA_SETUP.md](docs/translations/de/ENTRA_SETUP.md) | App-Registrierung, Berechtigungen je Anmeldemethode, gespeicherte Anmeldedaten und App-Sperre, Fehlermeldungen (Deutsch; Original: [ENTRA_SETUP.md](docs/ENTRA_SETUP.md)). |
| [docs/translations](docs/translations/README.md) | Benutzerhandbuch und Entra-Einrichtungsanleitung in allen 30 Sprachen. |
| [README.md](README.md) | Diese README auf Englisch, mit den englischen Screenshots. |

---

## 12. Bekannte Einschränkungen

- **iOS** ist konfiguriert (Face-ID-Text, URL-Schema, Sprachen, Deployment-Target 15.0) und wird vom CI-Workflow auf einem
  Mac gebaut, wurde vom Autor dieses Repositorys aber nicht auf einem Gerät gebaut oder ausgeführt.
- **Windows-Geheimnisspeicher**: Das Plugin `flutter_secure_storage_windows` braucht die ATL-Komponente von Visual Studio,
  die sich ohne Administratorrechte nicht installieren ließ. `third_party/flutter_secure_storage_windows` ist eine reine
  Dart/FFI-Kopie, die über `dependency_overrides` verwendet wird. Entfernen Sie die Überschreibung, wenn ATL auf Ihrem
  Build-Rechner installiert ist.
- **Graph-Verhalten** wurde gegen simulierte Antworten und den Demo-Modus geprüft, nicht gegen einen produktiven Mandanten.
  Die Namenssuche der Intune-App-Suche liest die App-Liste und filtert sie in der App. Die Gruppentag-Liste liest höchstens
  10.000 Geräte.
- Die Anmeldung mit **Benutzername & Kennwort** unterstützt kein MFA (sie macht mit dem Code-Flow weiter), der eingebaute
  öffentliche Client ist in manchen Mandanten womöglich nicht erlaubt, und Conditional Access kann den Code-Flow blockieren.
  Siehe die Fehlerbehebungs-Tabelle im [Benutzerhandbuch](docs/BENUTZERHANDBUCH.md#11-fehlerbehebung).
- Die Einstellung der App-Sperre ist eine normale App-Einstellung und schützt kein Gerät mit Root- oder Jailbreak-Zugriff.
- Das **Registrieren neuer Geräte** wurde gegen simulierte Graph-Antworten und die Demo getestet, nicht gegen einen
  produktiven Mandanten. Die QR-Codes stammen vom neuen Parameter `-QRCode` des Community-Skripts (Pull Request
  andrew-s-taylor/WindowsAutopilotInfo#44; bis er im PowerShell-Katalog veröffentlicht ist, nutzen Sie das Skript aus dem
  Branch `feature/qrcode-for-companion-app` von `wbaeck/WindowsAutopilotInfo`) oder aus der CSV von
  `Get-WindowsAutopilotInfo -OutputFile`, die die App importieren kann. Das Lesen einer Serie dichter QR-Codes mit der
  Smartphone-Kamera wurde nicht auf echten Geräten ausprobiert.
- **Schriften und Screenshots**: Die mitgelieferte Schrift Inter deckt Lateinisch und Kyrillisch ab. Chinesisch, Japanisch,
  Koreanisch, Arabisch, Persisch, Urdu sowie die indischen Schriften und Thai verwenden die Systemschriften des Geräts, die
  Android, iOS und Windows mitbringen (das Theme nennt Windows-Familien wie Segoe UI, Nirmala UI, Microsoft YaHei und
  Malgun Gothic als ausdrückliche Ersatzschriften). Die Handbuch-Screenshots gibt es nur für Englisch und Deutsch; die
  übersetzten Handbücher verwenden die englischen.

---

## 13. Danksagung, Lizenz und Marken

Die App steht unter der [MIT-Lizenz](LICENSE). Komponenten von Drittanbietern behalten ihre eigenen Lizenzen.

Dies ist eine unabhängige App von Carecon. Sie steht in keiner Verbindung zu Microsoft und wird von Microsoft weder
unterstützt noch gesponsert. Microsoft, Intune, Windows und Entra sind Marken der Microsoft-Unternehmensgruppe.

Sie baut auf den Ideen von:

- [microsoft/WindowsAutopilotCompanion](https://github.com/microsoft/WindowsAutopilotCompanion), der Xamarin-Beispiel-App
  (archiviert),
- [Autopilot Companion based on Power Apps](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
  von Mike’s MDM Blog.

Die mitgelieferte Schrift **Inter** steht unter der SIL Open Font License (siehe `assets/fonts/OFL.txt`); die Lizenzen
aller Dart- und Flutter-Pakete zeigt die App unter **Datenschutz → Open-Source-Lizenzen**.
