# Autopilot Companion App

<p align="center">
  <img src="assets/brand/logo.png" width="128" alt="Autopilot Companion logo">
</p>

**Companion app for Microsoft Intune Autopilot.** Find Windows Autopilot devices with a QR code, a barcode or a serial
number and prepare them for pre-provisioning (white glove): planned device name, group tag and assigned user. One
Flutter code base for **Android, iOS and Windows**.

| | |
|---|---|
| **Version** | 1.1.0 (build 2) |
| **Package** | `com.carecon.autopilot.companionapp` |
| **Platforms** | Android 7.0+ (API 24), iOS 15+, Windows 10/11 (x64) |
| **Languages** | 30 languages, see [Languages](#10-languages) |
| **License** | [MIT](LICENSE) |
| **Manuals** | [User manual (en)](docs/USER_MANUAL.md) · [Benutzerhandbuch (de)](docs/BENUTZERHANDBUCH.md) · [Entra setup](docs/ENTRA_SETUP.md) · [All 30 languages](docs/translations/README.md) |
| **This page** | English · [Deutsch](README.de.md) |

**Document history**

| Version | Date | Author | Change |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Initial version. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Added the MIT license. |
| 1.2.0 | 2026-11-30 | Wolfgang Bäck                     | Tour of the app: every screenshot with an explanation, plus the German screens. |
| 1.3.0 | 2026-11-30 | Wolfgang Bäck                     | App, manuals and Entra guide in 30 languages; German version of this README ([README.de.md](README.de.md)) with the German screenshots. |
| 1.4.0 | 2026-12-01 | Wolfgang Bäck                     | Enroll tab: enroll new devices from the hardware hash that `get-windowsautopilotinfocommunity -QRCode` shows as QR codes (section 3.6, screenshots 30–34). |
| 1.5.0 | 2026-12-01 | Wolfgang Bäck                     | Enrollment queue (scan several devices, start them together, status per device, skip the waiting, remove devices; section 3.6, screenshots 33–38), Recent tab with the recently enrolled devices (section 3.7, screenshots 39–40), demo user Peter Parker and group tag Bern_DE. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Recent tab: tap a device to see its group tag, assigned user and groups (section 3.7, screenshot 41). |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | New app logo (QR code with a navigation arrow) in the app, the launcher icons of Android, iOS and Windows and this page; source in `assets/brand/logo.svg`. |
| 1.8.0 | 2026-12-01 | Wolfgang Bäck                     | Android: release APKs of about 13 MB instead of the 207 MB debug build (R8, split per CPU type, compressed libraries, Google Play services barcode model) and an app bundle; the launcher icons now really show the new logo. |
| 1.9.0 | 2026-12-01 | Wolfgang Bäck                     | Scanner for the rotating QR codes (20 or more codes of 1 second each): part overview, missing parts, time of a round, start over, automatic capture on Windows. |
| 1.10.0 | 2026-12-01 | Wolfgang Bäck                     | Series of 20 or more QR codes (up to 100); part overview in green (scanned) and red (missing). |
| 1.11.0 | 2026-12-02 | Wolfgang Bäck                     | Browser sign-in needs only the user name (built-in Microsoft client); own app registration optional. |

<p align="center">
  <img src="docs/screenshots/manual/en/01_login_browser.png" width="220" alt="Sign-in page">
  <img src="docs/screenshots/manual/en/13_workspace_home.png" width="220" alt="Workspace">
  <img src="docs/screenshots/manual/en/20_device_detail.png" width="220" alt="Device page">
</p>

---

## Contents

1. [Why this app](#1-why-this-app)
2. [Features](#2-features)
3. [Tour of the app](#3-tour-of-the-app)
4. [Sign-in methods](#4-sign-in-methods)
5. [Security and privacy](#5-security-and-privacy)
6. [Architecture](#6-architecture)
7. [Install](#7-install)
8. [Build from source](#8-build-from-source)
9. [Tests and quality](#9-tests-and-quality)
10. [Languages](#10-languages)
11. [Documentation](#11-documentation)
12. [Known limits](#12-known-limits)
13. [Credits, license and trademarks](#13-credits-license-and-trademarks)

---

## 1. Why this app

Microsoft’s sample app
[WindowsAutopilotCompanion](https://github.com/microsoft/WindowsAutopilotCompanion) lets a technician change the
settings of a device during Windows Autopilot pre-provisioning (white glove). It is written in Xamarin, which is no
longer supported, and the repository is archived. The Power Apps version by Mike’s MDM Blog
([update post](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)) added user assignment,
group tag lists and an Intune app lookup, but needs Power Apps and Power Automate.

This app is a new Flutter implementation that needs neither. It talks to Microsoft Graph directly and runs natively on
phones and PCs with the same look and behaviour.

| Function | Microsoft sample | Power Apps companion | This app |
|---|:---:|:---:|:---:|
| Sign in to your own tenant | ✔ | ✔ | ✔ (4 methods, MFA) |
| Work in another tenant (guest / partner) | ✔ (tenant ID) | – | ✔ |
| Search devices by serial number | ✔ | ✔ | ✔ |
| Scan the pre-provisioning QR code | ✔ | ✔ | ✔ |
| Scan a serial number barcode | – | ✔ | ✔ (also device name labels) |
| Change the group tag | ✔ | ✔ | ✔ (drop-down of the tags used in Intune) |
| Change the planned device name | ✔ | – | ✔ |
| Assign, change or remove the user | ✔ | ✔ | ✔ |
| Show Intune / Entra device details | – | ✔ | ✔ |
| Look up an Intune app by ID (ESP troubleshooting) | – | ✔ | ✔ (also by name) |
| Enroll a new device (hardware hash) with group tag, user and groups | `Get-WindowsAutopilotInfo -Online` script only | – | ✔ (QR codes, waits until done) |
| Android, iOS and Windows from one code base | Xamarin (unsupported) | Power Apps | ✔ Flutter |
| App lock, 30 languages, offline demo | – | – | ✔ |

“–” means the function is not described in that source.

---

## 2. Features

- **Find a device** by serial number (prefix search with paging), by scanning the Autopilot QR code, or by scanning a
  serial number barcode. A scanned code never changes anything by itself.
- **Configure a device**: planned Windows device name (typed or scanned from a label), group tag, Autopilot user.
  Every change shows a summary and needs your confirmation; the cloud state is re-read right before the write.
- **Group tag drop-down**: lists the tags that Autopilot devices of the tenant already use. Choose one, clear it, or
  add a new one after an explicit confirmation.
- **Intune app lookup**: paste an app ID (or a whole log line) or part of the name to see which app is behind an ID,
  for example when the Enrollment Status Page (ESP) fails.
- **Enroll new devices**: register a brand-new device in Autopilot like `Get-WindowsAutopilotInfo -Online`. The new
  device shows its hardware hash as QR codes (`get-windowsautopilotinfocommunity -QRCode`), the app scans them, you
  choose group tag, primary user and groups, and the app imports the device and **waits until everything is done**.
  Step-by-step instructions are in the app.
- **Enrollment queue**: scan several devices, then start them all together. They are enrolled **in parallel** and an
  overview shows the status of every device. You can skip the waiting, leave the page, and remove single devices or
  the whole queue (with confirmation).
- **Recently enrolled devices**: the **Recent** tab lists the devices that enrolled in Intune in the last 30 minutes,
  1, 4, 12 or 24 hours, or in a custom number of hours.
- **Four sign-in methods** including MFA, optional saving of credentials in the system key store.
- **App lock**: optional fingerprint, face or device PIN before the app opens.
- **QR code and barcode scanner**: live camera on Android and iOS, still capture on Windows, image import and
  keyboard-wedge input for hardware scanners everywhere.
- **30 languages** (including right-to-left Arabic, Persian and Urdu) with a language menu, and an **offline demo** with
  fictitious data for exploring and store review.
- **Modern Material 3 UI**, light and dark mode, phone and desktop layouts.

---

## 3. Tour of the app

Every screen of the app, with what it shows and how to use it. The images are generated from the app itself
(`tool/generate_manual_screenshots.ps1`), so they match the current version. Each caption names the image file in
`docs/screenshots/manual/en`. The full step-by-step instructions are in the [user manual](docs/USER_MANUAL.md); the
same screens in German are at the end of this section and in the [German README](README.de.md).

The screens are on a phone unless noted. On a wide window (Windows, tablets) the layout adapts.

### 3.1 Sign in

The sign-in page is the first screen. It asks for the details of the selected
[sign-in method](#4-sign-in-methods). The card always starts with the product title **Companion app for Microsoft
Intune Autopilot** and ends with links to the two projects this app builds on.

| Screen | What it shows |
|---|---|
| <img src="docs/screenshots/manual/en/01_login_browser.png" width="240" alt="Sign-in with the browser"> | **Browser sign-in** (`01_login_browser`)<br>The recommended method. Enter only your **User name (UPN)** and tap **Sign in with Microsoft**; no tenant ID, app ID or app registration is needed. The browser opens the Microsoft page for password and MFA. **Own app registration (optional)** takes the tenant and app ID of your own registration if your organisation blocks the built-in client; these IDs are not secret and are remembered on the device, **Clear configuration** removes them. The line **Authentication: …** shows the method, and **Change** opens the settings. |
| <img src="docs/screenshots/manual/en/02_login_code.png" width="240" alt="Sign-in with a code"> | **Sign-in with a code (MFA)** (`02_login_code`)<br>Only the **User name (UPN)** is needed: no tenant ID and no app ID. The app finds the tenant from the domain of the user name and shows a short code that you enter on the Microsoft page, on any device. Works with MFA. |
| <img src="docs/screenshots/manual/en/03_login_password.png" width="240" alt="User name and password"> | **User name & password** (`03_login_password`)<br>For test tenants and accounts without MFA. Enter the user name and password (the eye icon shows or hides it). No tenant ID or app ID is needed. Microsoft discourages this flow; if the account needs MFA the app continues with the code sign-in automatically. |
| <img src="docs/screenshots/manual/en/04_login_enterprise.png" width="240" alt="Enterprise app"> | **Enterprise app** (`04_login_enterprise`)<br>The app acts as the app registration itself, without a signed-in user. Enter tenant ID, application ID and the **client secret value** (not the secret ID). Use a dedicated registration with the least privilege. |
| <img src="docs/screenshots/manual/en/05_login_desktop.png" width="420" alt="Sign-in page on a desktop"> | **Desktop layout** (`05_login_desktop`)<br>On a wide window the page gets a hero panel next to the form. The buttons at the top right switch the language and open the settings. **Explore offline demo** opens the workspace with fictitious data and no network access. |
| <img src="docs/screenshots/manual/en/06_login_validation.png" width="240" alt="Input checks"> | **Input checks** (`06_login_validation`)<br>Empty or invalid fields are reported next to the field before anything is sent, for example "This field is required". Below the buttons you find **Privacy**, **Clear configuration** and the **Based on** block with links to Microsoft’s sample app and the Power Apps companion, plus the note that this is an independent app. |
| <img src="docs/screenshots/manual/en/07_language_menu.png" width="240" alt="Language menu"> | **Language menu** (`07_language_menu`)<br>The translate icon opens the list of the 30 languages (it scrolls) or goes back to **System default**. The choice applies at once and is remembered. Arabic, Persian and Urdu mirror the whole layout. |
| <img src="docs/screenshots/manual/en/11_device_code_dialog.png" width="240" alt="Code dialog"> | **Code dialog** (`11_device_code_dialog`)<br>Shown during the code sign-in. It displays the short **sign-in code** and the Microsoft page. **Open sign-in page** opens it in the browser, **Copy code** copies the code, and the app signs in by itself when you finish (also on another device, for example your phone). **Cancel** stops waiting; the code is valid for 15 minutes. |
| <img src="docs/screenshots/manual/en/12_mfa_fallback_dialog.png" width="240" alt="Automatic MFA fallback"> | **Automatic MFA fallback** (`12_mfa_fallback_dialog`)<br>When a password sign-in is rejected because the account requires multi-factor authentication, the app explains this and continues with the code sign-in instead of failing. |

### 3.2 Settings, credentials and app protection

The gear icon on the sign-in page opens the settings. Changes apply immediately.

| Screen | What it shows |
|---|---|
| <img src="docs/screenshots/manual/en/08_settings.png" width="240" alt="Settings"> | **Settings** (`08_settings`)<br>**Authentication method**: the four methods as selectable cards, each with a short description. The choice is saved at once and used by the sign-in page. With the browser method the switch **Add new devices to groups** (off by default) also requests the group permissions needed by the Enroll tab. Further down: **Credentials**, **App protection** and **Language**. |
| <img src="docs/screenshots/manual/en/09_settings_password.png" width="240" alt="Settings with password method and saved credentials"> | **Save credentials** (`09_settings_password`)<br>Some methods show a hint, for example that Microsoft discourages passwords. **Save credentials on this device** is **off by default**. When it is on, user name, password or client secret are stored encrypted in the system key store (Keychain, Keystore, Credential Manager) after a successful sign-in. **Delete saved credentials** removes them; switching the option off does too. A tip recommends the app lock. |
| <img src="docs/screenshots/manual/en/23_settings_app_lock.png" width="240" alt="App protection switched on"> | **App protection** (`23_settings_app_lock`)<br>The switch **Unlock with biometrics** requires a fingerprint, face or the device PIN to open the app; the system asks you once to confirm when you turn it on or off. **Lock the app** sets when it locks again: immediately, after 1, 5 or 15 minutes. A device without screen lock or biometrics gets an explanatory message instead. |
| <img src="docs/screenshots/manual/en/24_lock_screen.png" width="240" alt="Lock screen"> | **Lock screen** (`24_lock_screen`)<br>With the lock on, the app starts here. The system prompt appears by itself; **Unlock** shows it again. Nothing of the app, including saved credentials, is loaded before you unlock. On Android and iOS the content is also hidden in the app switcher. |
| <img src="docs/screenshots/manual/en/25_lock_reset.png" width="240" alt="Reset instead of bypass"> | **Can’t unlock? Reset the app** (`25_lock_reset`)<br>If the unlock is no longer possible (for example the device screen lock was removed) there is no bypass. After a confirmation, the reset **deletes** saved credentials, saved tenant and app IDs and the lock setting. Language and sign-in method are kept. |
| <img src="docs/screenshots/manual/en/10_privacy.png" width="240" alt="Privacy notice"> | **Privacy notice** (`10_privacy`)<br>Explains what the app does with data: images are processed on the device, device data goes only to Microsoft Graph in your tenant, tokens stay in memory, credentials are only saved if you allow it, and there are no ads or analytics. A link opens the open-source licenses. Required by the app stores and available from the sign-in page and from the workspace. |

### 3.3 Workspace

After sign-in (or in the demo) the workspace lists the Autopilot devices of the tenant. It has five tabs:
**Workspace**, **Enroll**, **Recent**, **Apps** and **Connection**.

| Screen | What it shows |
|---|---|
| <img src="docs/screenshots/manual/en/13_workspace_home.png" width="240" alt="Workspace home"> | **Workspace** (`13_workspace_home`)<br>The header has the language menu, the privacy notice and **End app session** (the arrow icon, which discards the tokens but does not sign you out of Windows or your Microsoft account). The **Scan device code** button starts the scanner. In the demo, a **DEMO** banner marks the fictitious data. |
| <img src="docs/screenshots/manual/en/14_workspace_devices.png" width="240" alt="Device list"> | **Autopilot devices** (`14_workspace_devices`)<br>Cards show name, model, serial number and group tag. Tap one to configure it. **Reload devices** or pull the list down to refresh; **Load more devices** loads the next page. |
| <img src="docs/screenshots/manual/en/15_workspace_search.png" width="240" alt="Serial number search"> | **Search by serial number** (`15_workspace_search`)<br>Type part of a serial number and press the arrow or Enter. The search runs on the server and uses a "contains" filter, so a partial serial number is enough. |
| <img src="docs/screenshots/manual/en/16_workspace_connection.png" width="240" alt="Connection tab"> | **Connection & transparency** (`16_workspace_connection`)<br>Shows the tenant and the account, and states plainly what the app can and cannot do: Autopilot is the source of the planned name, group tag and user; Intune and Entra are read separately; managed devices are not renamed; the app never starts a deployment, reseal or restart. |
| <img src="docs/screenshots/manual/en/17_workspace_desktop.png" width="420" alt="Workspace on a desktop"> | **Desktop layout** (`17_workspace_desktop`)<br>On a wide window the tabs move into a navigation rail on the left, with the logo on top and **End app session** at the bottom. The account name is shown in the header. |

### 3.4 Scan, find and configure a device

| Screen | What it shows |
|---|---|
| <img src="docs/screenshots/manual/en/18_scanner.png" width="240" alt="Scanner"> | **Scanner** (`18_scanner`)<br>Reads QR codes (for example the Autopilot pre-provisioning code), barcodes (serial number) and device name labels. **Start camera** asks for the camera permission first; on Android and iOS the code is detected automatically, on Windows tap **Capture & decode**. **Import image** reads a PNG or JPEG. Hardware (USB or Bluetooth) scanners and manual typing work in **Code content** with **Use text**. Images are decoded on the device and never uploaded. |
| <img src="docs/screenshots/manual/en/19_find_device_dialog.png" width="240" alt="Find device"> | **Find device** (`19_find_device_dialog`)<br>After a scan the app shows what it found and asks before it searches. A code with an Autopilot ID opens that device, a serial number opens the device with exactly that serial number, and a code of another tenant is rejected. A scanned code never changes anything by itself. |
| <img src="docs/screenshots/manual/en/20_device_detail.png" width="240" alt="Device page"> | **Configure device** (`20_device_detail`)<br>Edit the **planned Windows device name** (1–15 letters, digits or hyphens; the QR icon reads it from a label) and the **group tag**, assign or remove the **Autopilot user**, and read the Autopilot ID, serial number and the Intune and Entra records. Intune and Entra records can be missing during pre-provisioning, which is normal. |
| <img src="docs/screenshots/manual/en/28_group_tag_dropdown.png" width="240" alt="Group tag drop-down"> | **Group tag drop-down** (`28_group_tag_dropdown`)<br>The group tag is selected, not typed. The list holds the tags that Autopilot devices of your tenant already use in Intune. **No group tag** clears the tag, and **Add new group tag …** adds a new one. |
| <img src="docs/screenshots/manual/en/29_group_tag_confirm.png" width="240" alt="New group tag confirmation"> | **New tag needs confirmation** (`29_group_tag_confirm`)<br>After you enter a new name, the app asks **Create new group tag?** and warns to check the spelling, because dynamic groups and Autopilot assignments depend on the tag. Only **Create tag** selects it (shown as "name (new)"). An existing name, in any letter case, is selected without a question. Nothing is written yet. |
| <img src="docs/screenshots/manual/en/21_device_confirm.png" width="240" alt="Confirm the change"> | **Confirm the change** (`21_device_confirm`)<br>**Review & save changes** shows a summary of the old and new values and a warning that the Autopilot configuration changes, not the name of an already managed device. Only **Confirm change** writes it, after a fresh read that detects concurrent changes by someone else. Microsoft applies Autopilot changes with a delay, so the fields stay locked until you **Reload cloud state**. |
| <img src="docs/screenshots/manual/en/22_user_picker.png" width="240" alt="Pick a user"> | **Autopilot user** (`22_user_picker`)<br>**Select user** searches the tenant by name or UPN prefix (at most 25 hits). Selecting a user asks for confirmation before the assignment is sent; **Remove assignment** clears the user the same way. |

### 3.5 Apps: look up an Intune app

The **Apps** tab answers "which app is behind this ID?". The Intune Management Extension log and the Enrollment
Status Page (ESP) troubleshooting name apps only by their ID, for example when an app fails to install during Autopilot.

| Screen | What it shows |
|---|---|
| <img src="docs/screenshots/manual/en/26_apps_lookup.png" width="240" alt="App lookup"> | **Search** (`26_apps_lookup`)<br>Type or paste an **app ID** (GUID) or part of an app name or publisher. The clipboard icon pastes the text and searches at once; if you paste a whole log line, the first GUID in it is used. |
| <img src="docs/screenshots/manual/en/27_apps_results.png" width="240" alt="App results"> | **Results** (`27_apps_results`)<br>An ID shows that one app, a name shows up to 50 matching apps sorted by name. Each card shows name, publisher, type (for example `win32LobApp`), whether the app is assigned, its state, the app ID with a **Copy app ID** button, the dates and the start of the description. The lookup is read-only. |

### 3.6 Enroll new devices

The **Enroll** tab registers a brand-new device in Windows Autopilot, like `Get-WindowsAutopilotInfo -Online`, without a
sign-in on the new device. The device shows its hardware hash as a series of QR codes
(`get-windowsautopilotinfocommunity -QRCode`, see [QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md)),
the app reads them with the camera, imports the device and waits until everything is done, so you only have to restart the
device and continue with Autopilot.

| Screen | What it shows |
|---|---|
| <img src="docs/screenshots/manual/en/30_enroll_guide.png" width="240" alt="Enroll tab with the instructions"> | **Enroll tab** (`30_enroll_guide`)<br>The step-by-step instructions with copyable commands: 1. open a command window on the new device (Shift+F10 during OOBE, then `powershell`), 2. install the script, 3. generate the hardware hash with `-QRCode` (optionally with `-GroupTag`, `-AssignedUser`, `-AssignedComputerName`, `-AddToGroup`), 4. scan the hardware hash, 5. assign group tag, primary user and groups and add the device to the queue (repeat 3–5 for more devices), 6. start the queue and wait until it is done, 7. restart and continue with Autopilot. **Scan hardware hash** starts the scanner; the demo also offers **Use a sample hardware hash (demo)**. |
| <img src="docs/screenshots/manual/en/31_hash_scanner.png" width="240" alt="Scanner for the hardware hash"> | **Scan hardware hash** (`31_hash_scanner`)<br>A hardware hash does not fit into one QR code, so the codes are parts of a series. They can be scanned in any order, repeated codes are ignored and the scanner shows **Part 2 of 5**, an overview of the parts as numbers (**green** = scanned, **red** = missing, the last scanned part has an outline), the numbers still missing and how long one round takes. The script shows 20 or more codes of 1 second each (by default) in a loop, so keep the camera on the screen for a full round; on Windows pictures are taken automatically, **Start over** forgets the collected parts. Besides the camera (live on Android and iOS, still capture on Windows) there are **Import image**, **Import CSV file** (the file of `Get-WindowsAutopilotInfo -OutputFile`) and pasted text. |
| <img src="docs/screenshots/manual/en/32_enroll_form.png" width="240" alt="Settings of the new device"> | **Settings of the new device** (`32_enroll_form`)<br>Shows the serial number and everything that came with the QR codes. The **Group Tag** is the drop-down of the tags used in Intune; a tag from the QR codes that is new to the tenant needs your confirmation (**Review new group tag**). **Primary user** and **Groups** are looked up by name; you can change them. Groups with dynamic membership are not offered. **Add to queue** puts the device into the queue; nothing is sent to Microsoft yet. |
| <img src="docs/screenshots/manual/en/33_enroll_queue_card.png" width="240" alt="Enroll tab with the queue"> | **Queue on the Enroll tab** (`33_enroll_queue_card`)<br>Every scanned device is added to the queue. The card at the top of the Enroll tab counts the devices per state and offers **Open queue** and **Start all (n)**. A device can be in the queue once. |
| <img src="docs/screenshots/manual/en/34_enroll_queue.png" width="240" alt="Enrollment queue"> | **Enrollment queue** (`34_enroll_queue`)<br>All devices at a glance, a summary per state and the switch **Wait for the deployment profile** (switched off, a device is done as soon as it is registered and configured). Tap a device to see its group tag, user, groups and the seven steps. The bin icon removes a device, **Remove all** empties the queue. |
| <img src="docs/screenshots/manual/en/35_enroll_start_confirm.png" width="240" alt="Confirm the start"> | **Start the enrollment?** (`35_enroll_start_confirm`)<br>Only after this confirmation are the hardware hashes imported into Windows Autopilot of the tenant. The devices run in parallel, at most ten at a time. |
| <img src="docs/screenshots/manual/en/36_enroll_queue_running.png" width="240" alt="Queue in progress"> | **Status per device** (`36_enroll_queue_running`)<br>Every device shows its current step (“Step 2 of 7: Import the hardware hash”) with a progress bar. Check that the serial number is not registered yet, import the hash, wait for the Autopilot registration, set group tag and device name, assign the user, add the device to groups and wait for the deployment profile. **Don’t wait any longer** (per device or for all) skips the waiting; you can leave the page, the enrollments go on while the app is open. |
| <img src="docs/screenshots/manual/en/37_enroll_queue_done.png" width="240" alt="All devices are ready"> | **All devices are ready** (`37_enroll_queue_done`)<br>Everything is imported and applied and the deployment profiles are assigned: restart the new devices and continue with Autopilot. Devices are **Ready**, **Registered** (profile not awaited), **Needs attention** (a step failed), **Failed** or **Stopped**; **Open device page** and **Wait for the profile again** help to finish. |
| <img src="docs/screenshots/manual/en/38_enroll_queue_remove.png" width="240" alt="Remove a device"> | **Remove from the queue** (`38_enroll_queue_remove`)<br>Removing a device or all devices asks for confirmation. A running enrollment is stopped; a device that was already imported stays registered in Autopilot. |

Adding devices to groups needs the Graph permissions `Group.Read.All` and `GroupMember.ReadWrite.All` (admin consent). The
browser sign-in requests them only when **Settings → Add new devices to groups** is on (see
[ENTRA_SETUP.md](docs/ENTRA_SETUP.md)).

### 3.7 Recently enrolled devices

The **Recent** tab lists the devices that enrolled in Intune in a period, newest first, so you can check that the devices of a
batch arrived. Choose 30 min, 1 h, 4 h, 12 h or 24 h, or type a custom number of hours (1 to 720). Each device shows its
name, serial number, user, model, operating system version, enrollment time and compliance.

| Screen | What it shows |
|---|---|
| <img src="docs/screenshots/manual/en/39_recent_devices.png" width="240" alt="Recently enrolled devices"> | **Recent tab** (`39_recent_devices`)<br>The devices that enrolled in the last 4 hours, newest first, with “12 min ago”, the date and time and the compliance state. **Refresh** loads the list again. The demo shows seven fictitious devices. |
| <img src="docs/screenshots/manual/en/40_recent_custom.png" width="240" alt="Custom period"> | **Custom period** (`40_recent_custom`)<br>**Custom** takes a whole number of hours from 1 to 720 (here 36 h). A wrong value is rejected with a hint. |
| <img src="docs/screenshots/manual/en/41_recent_detail.png" width="240" alt="Device details"> | **Device details** (`41_recent_detail`)<br>Tap a device in the list: serial number, hardware, operating system and enrollment time from Intune, the **Group Tag** and the assigned user from Autopilot (the Intune primary user if there is none) and the **Groups** the device is a member of. A device outside Autopilot says so. Reading the groups needs `Group.Read.All`; without it the page shows a hint. |

### 3.8 The same screens in German

<details>
<summary>Show all screens with the German interface</summary>

The German screenshots are in [docs/screenshots/manual/de](docs/screenshots/manual/de) and explained in the
[Benutzerhandbuch](docs/BENUTZERHANDBUCH.md).

| | | | |
|:---:|:---:|:---:|:---:|
| <img src="docs/screenshots/manual/de/01_login_browser.png" width="170"><br>01 Browser | <img src="docs/screenshots/manual/de/02_login_code.png" width="170"><br>02 Code (MFA) | <img src="docs/screenshots/manual/de/03_login_password.png" width="170"><br>03 Kennwort | <img src="docs/screenshots/manual/de/04_login_enterprise.png" width="170"><br>04 Unternehmens-App |
| <img src="docs/screenshots/manual/de/06_login_validation.png" width="170"><br>06 Eingabeprüfung | <img src="docs/screenshots/manual/de/07_language_menu.png" width="170"><br>07 Sprachmenü | <img src="docs/screenshots/manual/de/08_settings.png" width="170"><br>08 Einstellungen | <img src="docs/screenshots/manual/de/09_settings_password.png" width="170"><br>09 Anmeldedaten |
| <img src="docs/screenshots/manual/de/10_privacy.png" width="170"><br>10 Datenschutz | <img src="docs/screenshots/manual/de/11_device_code_dialog.png" width="170"><br>11 Code-Dialog | <img src="docs/screenshots/manual/de/12_mfa_fallback_dialog.png" width="170"><br>12 MFA-Ausweichen | <img src="docs/screenshots/manual/de/13_workspace_home.png" width="170"><br>13 Arbeitsbereich |
| <img src="docs/screenshots/manual/de/14_workspace_devices.png" width="170"><br>14 Geräteliste | <img src="docs/screenshots/manual/de/15_workspace_search.png" width="170"><br>15 Suche | <img src="docs/screenshots/manual/de/16_workspace_connection.png" width="170"><br>16 Verbindung | <img src="docs/screenshots/manual/de/18_scanner.png" width="170"><br>18 Scanner |
| <img src="docs/screenshots/manual/de/19_find_device_dialog.png" width="170"><br>19 Gerät finden | <img src="docs/screenshots/manual/de/20_device_detail.png" width="170"><br>20 Gerät konfigurieren | <img src="docs/screenshots/manual/de/21_device_confirm.png" width="170"><br>21 Änderung bestätigen | <img src="docs/screenshots/manual/de/22_user_picker.png" width="170"><br>22 Benutzer wählen |
| <img src="docs/screenshots/manual/de/23_settings_app_lock.png" width="170"><br>23 App-Schutz | <img src="docs/screenshots/manual/de/24_lock_screen.png" width="170"><br>24 Sperrbildschirm | <img src="docs/screenshots/manual/de/25_lock_reset.png" width="170"><br>25 Zurücksetzen | <img src="docs/screenshots/manual/de/26_apps_lookup.png" width="170"><br>26 App-Suche |
| <img src="docs/screenshots/manual/de/27_apps_results.png" width="170"><br>27 App-Ergebnisse | <img src="docs/screenshots/manual/de/28_group_tag_dropdown.png" width="170"><br>28 Gruppentag-Auswahl | <img src="docs/screenshots/manual/de/29_group_tag_confirm.png" width="170"><br>29 Neuer Gruppentag | <img src="docs/screenshots/manual/de/30_enroll_guide.png" width="170"><br>30 Registrieren |
| <img src="docs/screenshots/manual/de/31_hash_scanner.png" width="170"><br>31 Hardware-Hash scannen | <img src="docs/screenshots/manual/de/32_enroll_form.png" width="170"><br>32 Einstellungen | <img src="docs/screenshots/manual/de/33_enroll_queue_card.png" width="170"><br>33 Warteschlange | <img src="docs/screenshots/manual/de/34_enroll_queue.png" width="170"><br>34 Warteschlange öffnen |
| <img src="docs/screenshots/manual/de/35_enroll_start_confirm.png" width="170"><br>35 Start bestätigen | <img src="docs/screenshots/manual/de/36_enroll_queue_running.png" width="170"><br>36 Status je Gerät | <img src="docs/screenshots/manual/de/37_enroll_queue_done.png" width="170"><br>37 Alle bereit | <img src="docs/screenshots/manual/de/38_enroll_queue_remove.png" width="170"><br>38 Entfernen |
| <img src="docs/screenshots/manual/de/39_recent_devices.png" width="170"><br>39 Zuletzt | <img src="docs/screenshots/manual/de/40_recent_custom.png" width="170"><br>40 Benutzerdefiniert | <img src="docs/screenshots/manual/de/41_recent_detail.png" width="170"><br>41 Gerätedetails | |

Desktop layouts (German):

<img src="docs/screenshots/manual/de/05_login_desktop.png" width="420"> <img src="docs/screenshots/manual/de/17_workspace_desktop.png" width="420">

</details>

---

## 4. Sign-in methods

Select the method under **Settings → Authentication method**. All methods use Microsoft’s own sign-in pages or
endpoints; the app never handles a password for the browser and code methods.

| Method | Needs tenant and app ID | MFA | Use when |
|---|:---:|:---:|---|
| **User sign-in (browser)**, authorization code with PKCE | no (own app registration optional) | yes | Recommended. Works with Conditional Access. |
| **User sign-in with code**, device code flow | no | yes | The account requires MFA and you want no app registration. |
| **User name & password**, resource owner password | no | no, falls back to the code flow | Quick start for accounts without MFA. Microsoft discourages this flow. |
| **Enterprise app**, client credentials | yes + client secret | n/a | App-only access without a signed-in user. |

For user name based methods the tenant is derived from the domain of the user name and a built-in public client is
used. Step-by-step instructions for the app registration, redirect URIs and Graph permissions are in
[docs/ENTRA_SETUP.md](docs/ENTRA_SETUP.md).

---

## 5. Security and privacy

- **No ads, no analytics, no tracking.** Camera images are processed on the device and never uploaded.
- **Tokens stay in memory** and are discarded when the app session ends.
- **Credentials are only saved if you switch it on** (off by default), and then only in the operating system store:
  Keychain (iOS), Keystore-backed encryption (Android), Credential Manager (Windows).
- **Tokens are only sent to Microsoft.** The Graph client sends the bearer token only to
  `https://graph.microsoft.com/v1.0`, never follows redirects and checks continuation links.
- **Safe writes**: IDs are validated as GUIDs before they become URL segments, writes are sent once and never
  retried automatically, and a fresh read detects concurrent changes before anything is written.
- **App lock** (optional): the operating system verifies you with fingerprint, face or the device PIN (BiometricPrompt,
  Face ID / Touch ID, Windows Hello). The app never sees biometric data. After a cold start the app content, and with it
  saved credentials, is not even loaded before the unlock. The recovery path **deletes** saved data instead of
  bypassing the lock. The setting protects against casual access, not against a rooted or jailbroken device.
- **Permissions**: camera (only after you tap Start camera) and, on Android, biometrics for the optional lock.
- **Privacy notice** in the app (in all languages), a labelled **offline demo** that never contacts a network service,
  and an open-source license page.

---

## 6. Architecture

The code is split into layers. The UI depends on a repository interface, so the same screens work against Microsoft
Graph and against the offline demo.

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

| Folder | Content |
|---|---|
| [`lib/domain`](lib/domain) | Pure Dart models, validators, QR payload parser and the `MessageCode` catalog of all user messages. No I/O, no Flutter. |
| [`lib/data`](lib/data) | `AuthService` (all sign-in flows), `GraphRepository` and `DemoRepository` behind `DeviceRepository`, `EnrollmentRun` and `EnrollmentQueue` (parallel enrollment), settings and secret storage, app lock controller, biometric wrapper, barcode decoder. |
| [`lib/ui`](lib/ui) | Screens and widgets, theme, app lock gate. |
| [`lib/l10n`](lib/l10n) | ARB files for 30 languages, generated localizations, language controller. |
| [`test`](test) | Unit, widget, golden and layout tests. |
| [`tool`](tool) | Local build script, brand assets, manual screenshot generator. |
| [`docs`](docs) | Manuals, Entra setup guide and all screenshots. |
| `android`, `ios`, `windows` | Platform projects. |
| [`third_party`](third_party) | Local copy of `flutter_secure_storage_windows` without the native part (see [Known limits](#12-known-limits)). |

Conventions: every file has a header with description and history (version, date, author), comments and texts are in
English, and every user-facing message is a `MessageCode` with one entry per language, so nothing is hard-coded in
the UI.

---

## 7. Install

The packages are built into the `dist` folder together with `SHA256SUMS.txt` (see [Build from source](#8-build-from-source)).

| Platform | How |
|---|---|
| **Windows 10/11 (x64)** | Run `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, or unzip `AutopilotCompanion-1.1.0-Windows-x64.zip` and start `autopilot_companion.exe`. |
| **Android 7.0+** | Copy `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` (all current phones) to the phone, open it and allow “Install unknown apps”. Old 32-bit phones need `AutopilotCompanion-1.1.0-Android-armeabi-v7a.apk`, emulators `…-x86_64.apk`. Allow the camera when the scanner asks. |
| **iOS 15+** | Build with Xcode on a Mac and distribute through TestFlight or the App Store. |

The Android APKs are **release builds of about 13 MB** each (one per CPU type; the former debug build had 207 MB). They are
signed with a local key, not with a Play Store key. For Google Play use `AutopilotCompanion-1.1.0-Android.aab` and sign it
with your own upload key. The signing key and `android/key.properties` are git-ignored and must never be committed.

What makes the APK small: R8 removes unused code and resources, one APK per CPU type (`--split-per-abi`), compressed native
libraries, tree-shaken icon font, Dart code obfuscation, and the barcode model comes from Google Play services
(`dev.steenbakker.mobile_scanner.useUnbundled=true` in `android/gradle.properties`; set it to `false` for devices without
Google Play services, at the price of about 2 MB more).

---

## 8. Build from source

**Requirements:** Flutter 3.47 (Dart 3.9 or newer). Android builds also need JDK 21 and the Android SDK; iOS builds
need a Mac with Xcode.

```bash
flutter pub get
flutter gen-l10n          # only needed after editing lib/l10n/*.arb
flutter analyze
flutter test
flutter run -d windows    # or an Android/iOS device or emulator
```

Optional build-time defaults (no secrets):

```bash
flutter run --dart-define=TENANT_ID=<tenant-guid> --dart-define=CLIENT_ID=<app-guid>
flutter run --dart-define=PUBLIC_CLIENT_ID=<guid>   # replaces the built-in public client for the user sign-ins
```

**Release builds**

```bash
flutter build windows --release
flutter build apk --release --split-per-abi --obfuscate --split-debug-info=build/symbols   # needs android/key.properties
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols             # Google Play
flutter build ios --release        # on a Mac
```

**Reproducible local build on Windows** (portable toolchain in `.tooling`, no admin rights, never touches your session):

```powershell
powershell -ExecutionPolicy Bypass -File tool\build_local.ps1 [-SkipTests]
```

The script analyzes, tests, builds the Windows release and the Android APKs (release builds for arm64, armeabi-v7a and x86_64
plus the app bundle when `android/key.properties` exists, else a debug APK), packages an NSIS installer and a ZIP, and writes
everything plus `SHA256SUMS.txt` to `dist/`.

Create a local signing key once (the files are git-ignored):

```powershell
keytool -genkeypair -keystore android\app\local-release.jks -storetype PKCS12 -alias companion -keyalg RSA -keysize 2048 -validity 10000
# android\key.properties: storePassword=…, keyPassword=…, keyAlias=companion, storeFile=local-release.jks
```

The icons are generated from `assets/brand/logo.svg` with `python tool/generate_icons.py` (needs Pillow and Microsoft Edge).

**Continuous integration:** [`.github/workflows/quality.yml`](.github/workflows/quality.yml) analyzes, tests and builds
Windows, builds the Android debug APK and an iOS simulator build on every push.

---

## 9. Tests and quality

The project is developed test first. Over 1000 tests run in a few minutes:

- unit tests for models, validators, the QR/barcode payload parser, authentication flows, the Graph and demo
  repositories, settings and the app lock controller,
- widget tests for every screen, including the confirmation dialogs, error states and the lifecycle of the app lock,
- layout tests that render the screens on a small phone in **all 30 languages** (and check the right-to-left mirroring),
- golden tests (visual baselines) for the main screens in `test/goldens`.

```bash
flutter test                                   # everything
flutter test test/device_screen_test.dart      # one file
flutter test test/app_test.dart --update-goldens   # refresh visual baselines after a UI change
```

The manual screenshots are regenerated with:

```powershell
powershell -ExecutionPolicy Bypass -File tool\generate_manual_screenshots.ps1
```

`flutter analyze` and `dart format` are expected to be clean.

---

## 10. Languages

The app and its documentation are available in **30 languages**, chosen as the most widely spoken languages that
Flutter’s Material components support:

| | | | | | |
|---|---|---|---|---|---|
| English | Deutsch | Français | Español | Italiano | 中文（简体） |
| हिन्दी | العربية (RTL) | বাংলা | Português (Brasil) | Русский | اردو (RTL) |
| Bahasa Indonesia | 日本語 | मराठी | తెలుగు | Türkçe | தமிழ் |
| Tiếng Việt | 한국어 | فارسی (RTL) | ไทย | Kiswahili | Filipino |
| Bahasa Melayu | Polski | Українська | Nederlands | Română | ਪੰਜਾਬੀ |

Examples of the sign-in page in Arabic (mirrored right-to-left), Japanese and Hindi:

<p align="center">
  <img src="docs/screenshots/manual/languages/login_ar.png" width="220" alt="Sign-in page in Arabic">
  <img src="docs/screenshots/manual/languages/login_ja.png" width="220" alt="Sign-in page in Japanese">
  <img src="docs/screenshots/manual/languages/login_hi.png" width="220" alt="Sign-in page in Hindi">
</p>

The app follows the device language, and the language menu on the sign-in page and in the workspace switches it at
once; the choice is remembered. Other device languages show English. Arabic, Persian and Urdu are written right to
left and the whole layout is mirrored. On Android 13+ and iOS the language can also be set per app in the system
settings.

The user manual and the Entra setup guide exist in all 30 languages ([index](docs/translations/README.md)). The
translated manuals use the English screenshots; button and field names in the text follow the wording of the app in
that language. The screenshots of the German interface are in the [German README](README.de.md).

To add a language: create `lib/l10n/app_<code>.arb` with the keys of `app_en.arb`, add it to `supportedLanguages` in
`lib/l10n/locale_controller.dart`, to `ios/Runner/Info.plist` (`CFBundleLocalizations`) and to
`android/app/src/main/res/xml/locales_config.xml`, then run `flutter gen-l10n`. The language must be supported by
Flutter’s Material localizations. A test checks that all ARB files have identical keys and placeholders and that every
`MessageCode` is translated.

**All translations except English and German are AI-generated and have not been reviewed by native speakers.** Check
the wording, especially Microsoft terms such as tenant, group tag and app registration, which Microsoft’s own
localized portals may word differently. Hausa and Traditional Chinese are not included (Flutter has no Material
localization for Hausa, and Traditional Chinese would be a separate locale).

---

## 11. Documentation

| Document | Content |
|---|---|
| [docs/USER_MANUAL.md](docs/USER_MANUAL.md) | User manual in English with a screenshot of every screen. |
| [docs/BENUTZERHANDBUCH.md](docs/BENUTZERHANDBUCH.md) | The same manual in German with the German screenshots. |
| [docs/ENTRA_SETUP.md](docs/ENTRA_SETUP.md) | App registration, permissions per sign-in method, saved credentials and the app lock, error messages. |
| [docs/translations](docs/translations/README.md) | User manual and Entra setup guide in all 30 languages. |
| [README.de.md](README.de.md) | This README in German, with the German screenshots. |

---

## 12. Known limits

- **iOS** is configured (Face ID text, URL scheme, languages, deployment target 15.0) and built by the CI workflow on a
  Mac, but it has not been built or run on a device by the author of this repository.
- **Windows secure storage**: the `flutter_secure_storage_windows` plugin needs the Visual Studio ATL component, which
  could not be installed without administrator rights. `third_party/flutter_secure_storage_windows` is a Dart/FFI-only
  copy used through `dependency_overrides`. Remove the override if ATL is installed on your build machine.
- **Graph behaviour** was verified against mocked responses and the demo mode, not against a production tenant. The app
  name search of the Intune app lookup reads the app list and filters it in the app. The group tag list reads at most
  10,000 devices.
- **User name & password** sign-in does not support MFA (it continues with the code flow), the built-in public client
  may not be allowed in some tenants, and Conditional Access can block the code flow. See the troubleshooting table in
  the [user manual](docs/USER_MANUAL.md#11-troubleshooting).
- The app lock setting is a normal app preference and does not protect a rooted or jailbroken device.
- **Enrolling new devices** was tested against mocked Graph responses and the demo, not against a production tenant. The
  QR codes come from the new `-QRCode` parameter of the community script (pull request
  andrew-s-taylor/WindowsAutopilotInfo#44; until it is published in the PowerShell Gallery, use the script from the
  branch `feature/qrcode-for-companion-app` of `wbaeck/WindowsAutopilotInfo`), or from the CSV of
  `Get-WindowsAutopilotInfo -OutputFile` which the app can import. Reading a series of dense QR codes with a phone
  camera has not been tried on real devices.
- **Fonts and screenshots**: the bundled Inter font covers Latin and Cyrillic. Chinese, Japanese, Korean, Arabic,
  Persian, Urdu and the Indic and Thai scripts use the system fonts of the device, which Android, iOS and Windows
  provide (the theme names Windows families such as Segoe UI, Nirmala UI, Microsoft YaHei and Malgun Gothic as an
  explicit fallback). The manual screenshots exist for English and German only; the translated manuals reuse the English
  ones.

---

## 13. Credits, license and trademarks

The app is released under the [MIT License](LICENSE). Third-party components keep their own licenses.

This is an independent app by Carecon. It is not affiliated with, endorsed or sponsored by Microsoft.
Microsoft, Intune, Windows and Entra are trademarks of the Microsoft group of companies.

It builds on ideas of:

- [microsoft/WindowsAutopilotCompanion](https://github.com/microsoft/WindowsAutopilotCompanion), the Xamarin sample app
  (archived),
- [Autopilot Companion based on Power Apps](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
  by Mike’s MDM Blog.

The bundled **Inter** font is licensed under the SIL Open Font License (see `assets/fonts/OFL.txt`); the licenses of all
Dart and Flutter packages are shown under **Privacy → Open source licenses** in the app.
