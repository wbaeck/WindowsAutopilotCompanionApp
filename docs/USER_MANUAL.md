# Autopilot Companion – User Manual

| | |
|---|---|
| **Product** | Autopilot Companion App (Android, iOS, Windows) |
| **Version** | 1.1.0 |
| **Languages** | 30 languages, see [Language](#9-language) and the [translations](translations/README.md) |
| **German version** | [BENUTZERHANDBUCH.md](BENUTZERHANDBUCH.md) |

**Document history**

| Version | Date | Author | Change |
|---|---|---|---|
| 1.0.0 | 2026-11-21 | Carecon Engineering (AI-assisted) | Initial version. |
| 1.1.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Added section 4.1 App protection (biometric unlock), privacy and troubleshooting entries, screenshots 23–25. |
| 1.2.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Product title and reference links on the sign-in page, comparison with the Microsoft sample and the Power Apps companion, section 5.1 Apps (Intune app lookup), screenshots 26–27. |
| 1.3.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Group tag is a drop-down of the tags used in Intune with a clear entry and confirmed new tags (section 7.1, screenshots 28–29); the Settings group tag list was removed. |
| 1.4.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | The app and its documentation are available in 30 languages (section 9); translations of this manual in `translations/`. |

The screenshots show the English interface on a phone unless noted. They are generated from the app itself
(`tool/generate_manual_screenshots.ps1`), so they match the current version.

---

## Contents

1. [What the app does](#1-what-the-app-does)
2. [Install](#2-install)
3. [Sign in](#3-sign-in)
4. [Settings](#4-settings)
5. [Workspace](#5-workspace)
6. [Scan a code](#6-scan-a-code)
7. [Configure a device](#7-configure-a-device)
8. [Demo mode](#8-demo-mode)
9. [Language](#9-language)
10. [Privacy and security](#10-privacy-and-security)
11. [Troubleshooting](#11-troubleshooting)

---

## 1. What the app does

Autopilot Companion helps IT staff prepare Windows devices during **Windows Autopilot pre-provisioning
(White Glove)**. You identify a device by its QR code, barcode or serial number and then, in Microsoft
Intune / Autopilot:

- change the **planned device name** (computer name),
- change the **group tag**,
- **assign or remove the Autopilot user**,
- look at the read-only **Intune and Entra ID** state of the device.

The app never starts a deployment, reseal or restart, and a scanned code never changes anything by itself.
Every change needs your confirmation.

**You need**

- A Microsoft work account in the tenant that owns the devices, with an Intune role that may manage
  Windows Autopilot devices.
- For the browser and enterprise app sign-in methods: the tenant ID and the application (client) ID of an
  app registration (see [ENTRA_SETUP.md](ENTRA_SETUP.md)). The other methods need neither.

**Compared with the two apps this one builds on**

The app is the successor of the archived Xamarin sample
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) from Microsoft and takes over
the functions of the
[Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
by Mike’s MDM Blog. “–” means the function is not described in that source.

| Function | Microsoft sample | Power Apps companion | This app |
|---|:---:|:---:|:---:|
| Sign in to your own tenant | ✔ | ✔ | ✔ (4 methods, MFA) |
| Work in another tenant (guest / partner) | ✔ (tenant ID) | – | ✔ |
| Search devices by serial number | ✔ | ✔ | ✔ |
| Scan the pre-provisioning QR code | ✔ | ✔ | ✔ |
| Scan a serial number barcode | – | ✔ | ✔ (also device name labels) |
| Change the group tag | ✔ | ✔ | ✔ |
| Pick the group tag from a list | – | ✔ | ✔ (drop-down of the tags used in Intune, new tags with confirmation, [7.1](#71-group-tag)) |
| Change the planned device name | ✔ | – | ✔ |
| Assign, change or remove the user | ✔ | ✔ | ✔ |
| Show Intune / Entra device details | – | ✔ | ✔ |
| Look up an Intune app by ID (ESP troubleshooting) | – | ✔ | ✔ ([5.1](#51-apps-look-up-an-intune-app)), also by name |
| Android, iOS and Windows from one code base | Xamarin (no longer supported) | Power Apps | ✔ Flutter |
| App lock, 30 languages, offline demo | – | – | ✔ |

## 2. Install

| Platform | How |
|---|---|
| **Windows 10/11 (x64)** | Run `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, or unzip `AutopilotCompanion-1.1.0-Windows-x64.zip` and start `autopilot_companion.exe`. |
| **Android 7.0+** | Copy `AutopilotCompanion-1.1.0-Android-debug.apk` to the phone, open it and allow “Install unknown apps” for your file manager. Allow the camera when the scanner asks. |
| **iOS** | Built with Xcode on a Mac and distributed through TestFlight or the App Store. |

The files are in the `dist` folder together with `SHA256SUMS.txt` to verify the downloads.

## 3. Sign in

The sign-in page asks for the details of the selected method. **Explore offline demo** works without a
Microsoft account ([demo mode](#8-demo-mode)). The two buttons at the top right switch the
[language](#9-language) and open the [settings](#4-settings).

| 1. Browser (recommended) | 2. Code (MFA) |
|:---:|:---:|
| <img src="screenshots/manual/en/01_login_browser.png" width="280"> | <img src="screenshots/manual/en/02_login_code.png" width="280"> |
| **3. User name & password** | **4. Enterprise app** |
| <img src="screenshots/manual/en/03_login_password.png" width="280"> | <img src="screenshots/manual/en/04_login_enterprise.png" width="280"> |

The line **Authentication: …** shows the current method. **Change** opens the settings.

The card starts with the title **Companion app for Microsoft Intune Autopilot**. At its end, **Based on** links to the
Microsoft sample app and to the Power Apps companion this app builds on (they open in the browser). This is an
independent app by Carecon and is not affiliated with Microsoft.

### 3.1 User sign-in (browser) – recommended

Supports MFA and Conditional Access.

1. Enter the **Directory (tenant) ID** and the **Application (client) ID** of your app registration.
2. Tap **Sign in with Microsoft**. The system browser opens; sign in and approve MFA.
3. The browser returns to the app, which opens the workspace.

The two IDs are remembered on this device (they are not secret). **Clear configuration** removes them.

### 3.2 User sign-in with code (MFA)

The easiest way for accounts with MFA. **No tenant ID and no app ID are needed.**

1. Enter your **User name (UPN)**, for example `alex@contoso.com`, and tap **Sign in with code**.
2. A dialog shows a short code and the Microsoft page.
3. Tap **Open sign-in page**, or open the page on another device, for example your phone. Enter the code, sign in and
   approve MFA. **Copy code** puts the code on the clipboard.
4. The app signs in by itself as soon as you finish. **Cancel** stops waiting. The code is valid for 15 minutes.

<img src="screenshots/manual/en/11_device_code_dialog.png" width="280">

### 3.3 User name & password

For test tenants and accounts without MFA. **No tenant ID and no app ID are needed.**

1. Enter **User name (UPN)** (`name@company.com`) and **Password**. The eye icon shows or hides the password.
2. Tap **Sign in with Microsoft**.

**If the account requires MFA, the app continues automatically with the code sign-in** and explains why:

<img src="screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft discourages passwords in apps. Conditional Access can block this method; use the browser sign-in then.

### 3.4 Enterprise app (client secret)

The app acts as the app registration itself, without a signed-in user.

1. Enter the **tenant ID**, the **application (client) ID** and the **client secret value** (not the secret ID).
2. Tap **Connect with enterprise app**.

Use a dedicated registration with least privilege and rotate the secret regularly.

### 3.5 Input errors

Missing or wrong fields are marked before anything is sent to Microsoft.

<img src="screenshots/manual/en/06_login_validation.png" width="280">

On a desktop or tablet the page shows an extra panel next to the form:

<img src="screenshots/manual/en/05_login_desktop.png" width="640">

## 4. Settings

Open the settings with the gear icon on the sign-in page (or **Change** in the *Authentication* line).

<img src="screenshots/manual/en/08_settings.png" width="280"> <img src="screenshots/manual/en/09_settings_password.png" width="280">

**Authentication method** – select one of the four methods. The choice is saved at once and used by the
sign-in page. Some methods show a hint, for example that Microsoft discourages passwords.

**Credentials**

- **Save credentials on this device** is **off by default**. When it is on and a sign-in succeeded, the app
  stores your user name, password or client secret encrypted in the system key store (Keychain on iOS,
  Keystore on Android, Credential Manager on Windows). They are filled in again at the next start.
- With the code sign-in only the user name is stored. The browser sign-in never stores a password.
- **Delete saved credentials** removes everything. Switching the option off also deletes it.

**Language** – choose the app language (see [Language](#9-language)).

### 4.1 App protection (biometric unlock)

You can require a fingerprint, face scan or the device PIN every time the app is opened. Saved credentials
therefore stay locked behind your device identity, even if someone else holds the unlocked phone or PC.

<img src="screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="screenshots/manual/en/24_lock_screen.png" width="280"> <img src="screenshots/manual/en/25_lock_reset.png" width="280">

1. Open **Settings → App protection** and switch on **Unlock with biometrics**. The system asks you to confirm
   your identity once. Switching the lock **off** needs the same confirmation.
2. Choose **Lock the app**: *Immediately when leaving the app*, *After 1 minute* (default), *After 5 minutes* or
   *After 15 minutes*. The app locks again when you return after this time.
3. When the lock is on, the app starts with the **lock screen**. The system prompt appears by itself; tap **Unlock**
   to show it again. Nothing of the app, including saved credentials, is loaded before you unlock.
4. On Android and iOS the app content is hidden while the app is in the background or in the app switcher.
   On Windows the app locks when it is minimized for longer than the chosen time.

Notes:

- The lock works with **Face ID / Touch ID** (iOS), **fingerprint / face / PIN / pattern** (Android) and
  **Windows Hello** (Windows). The device PIN or password is always accepted as fallback, so a failing sensor never
  locks you out. If the device has no screen lock or biometrics set up, the switch shows a message instead.
- The app never sees or stores biometric data. The operating system does the check.
- Signing in, the camera permission prompt and the image picker do not trigger the lock.
- If you can no longer unlock the app (for example the device screen lock was removed), tap
  **Can’t unlock? Reset the app** on the lock screen. After a confirmation this **deletes** the saved credentials, the saved
  tenant and app IDs and the lock setting. It never opens them. Language and sign-in method are kept.
- The lock protects against casual access. It does not protect against a rooted or jailbroken device.
- Tip: when you switch on **Save credentials**, the settings page reminds you to turn on the app lock as well.

## 5. Workspace

After sign-in the workspace shows the Autopilot devices of your tenant.

<img src="screenshots/manual/en/13_workspace_home.png" width="280"> <img src="screenshots/manual/en/14_workspace_devices.png" width="280">

- **Header**: language menu, privacy notice and **End app session** (the arrow icon). Ending the session
  deletes the tokens from memory. It does **not** sign you out of Windows or of your Microsoft account in the browser.
- **Scan device code** starts the [scanner](#6-scan-a-code).
- **Autopilot devices**: tap a device to [configure it](#7-configure-a-device). **Reload devices** (circular
  arrow) or pull the list down to refresh it. **Load more devices** loads the next page.
- **Search serial number**: type part of the serial number and press the arrow or Enter.

<img src="screenshots/manual/en/15_workspace_search.png" width="280">

The workspace has three tabs: **Workspace** (devices), **Apps** (app lookup, see below) and **Connection**.

### 5.1 Apps: look up an Intune app

The **Apps** tab answers the question “which app is behind this ID?”. The Intune Management Extension log and the
Enrollment Status Page (ESP) troubleshooting name apps by their ID only, for example when an app fails to install
during Autopilot.

<img src="screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="screenshots/manual/en/27_apps_results.png" width="280">

1. Type or paste an **app ID** (GUID) or part of the **app name** or publisher. The clipboard icon pastes the text
   and searches at once. If you paste a whole log line, the first GUID in it is used.
2. Tap the arrow or press Enter. An ID shows that one app. A name shows up to 50 matching apps, sorted by name.
3. Each result shows the name, publisher, type (for example `win32LobApp`), whether it is assigned, its state, the
   app ID (select the text or tap **Copy app ID**), the dates and the start of the description.

The lookup is read-only. It needs the Intune permission to read apps
(`DeviceManagementApps.Read.All`, see [ENTRA_SETUP.md](ENTRA_SETUP.md)). The demo mode has three fictitious apps,
for example the ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

The **Connection** tab shows tenant, account and what the app can and cannot do:

<img src="screenshots/manual/en/16_workspace_connection.png" width="280">

On a wide screen the tabs move to a side rail:

<img src="screenshots/manual/en/17_workspace_desktop.png" width="640">

## 6. Scan a code

The scanner reads QR codes (for example the Autopilot pre-provisioning code), barcodes (serial number) and
device name labels.

<img src="screenshots/manual/en/18_scanner.png" width="280">

| Source | How |
|---|---|
| **Camera** | Tap **Start camera** and allow the camera. On Android and iOS the code is detected automatically. On Windows tap **Capture & decode**. **Stop camera** switches it off. |
| **Image** | **Import image** reads a PNG or JPEG (up to 20 MB). |
| **Hardware scanner / keyboard** | USB and Bluetooth scanners type into **Code content** and usually finish with Enter. You can also type the text and tap **Use text**. |

Images are decoded on the device and never uploaded. The camera only starts after you tap the button.

**After a scan from the workspace**, the app shows what it found and asks before it searches:

<img src="screenshots/manual/en/19_find_device_dialog.png" width="280">

Tap **Find device**. A code with an Autopilot ID opens that device. A serial number opens the device with exactly
that serial number. A code of another tenant is rejected. Web addresses in codes are never opened.

## 7. Configure a device

<img src="screenshots/manual/en/20_device_detail.png" width="280">

1. **Planned Windows device name** – the name given to the device during deployment. Empty means the deployment
   profile names the device. 1–15 letters, digits or hyphens, not digits only. The QR icon in the field reads the
   name from a label.
2. **Group Tag** – a drop-down list. See [Group tag](#71-group-tag) below.
3. Tap **Review & save changes**. A summary shows old and new values. Confirm with **Confirm change**:

<img src="screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft applies Autopilot changes with a delay. The fields stay locked; tap **Reload cloud state** after a
   short wait and check the values. If someone else changed the device in the meantime, the app stops and asks you to reload.

### 7.1 Group tag

The group tag is not typed in. The **Group Tag** field is a drop-down list with the group tags that Autopilot devices
of your tenant already use in Intune (loaded when the page opens, sorted by name). The list also shows the device’s own
tag.

<img src="screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Select a tag** from the list. Only tags that are already in use can be selected.
- **Clear the tag** with the first entry, **No group tag**.
- **Add a new tag** with **Add new group tag …**. Enter the name (up to 128 characters, no control characters)
  and tap **Continue**. The app then asks **Create new group tag?** and names the tag. Only after you confirm with
  **Create tag** is it selected. It appears as *name (new)* until it is saved. If the name already exists (even in a different
  letter case), the existing tag is selected and no question is asked.
- Nothing is written yet. The change, including a new tag, is only applied with **Review & save changes** and its confirmation.
- While the list loads, the field is disabled. If it cannot be loaded, the error is shown with **Reload group tags**;
  you can still clear the tag or add a new one with confirmation.

Check the spelling of a new tag carefully: dynamic device groups and Autopilot assignments depend on it.
Who may change which devices is decided by the Intune roles and scope tags of your account, not by this list.

**Autopilot user** – **Select user** searches the tenant by name or UPN prefix (at most 25 hits). **Remove assignment**
clears the user. Both ask for confirmation.

<img src="screenshots/manual/en/22_user_picker.png" width="280">

**Identity & current management state** shows the Autopilot ID, serial number (read-only) and, when available,
the Intune and Entra ID records. They can be missing during pre-provisioning, which is normal.

Changes here do not rename an already managed Windows device and do not change the Intune primary user.

## 8. Demo mode

**Explore offline demo** opens the workspace with two fictional devices. Nothing is sent to Microsoft and
changes stay in memory until you leave the demo. Use it to try the app, for training or for store review.
Demo screens carry a **DEMO** banner.

## 9. Language

The app follows the device language and supports 30 languages: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română and ਪੰਜਾਬੀ.
Other languages show English. Arabic, Persian and Urdu are written from right to left and the whole layout is mirrored.
Change the language with the translate icon (or in the settings). The list scrolls:

<img src="screenshots/manual/en/07_language_menu.png" width="280">

**System default** returns to the device language. The choice is remembered. On Android 13+ and iOS you can also
set the language per app in the system settings.

## 10. Privacy and security

<img src="screenshots/manual/en/10_privacy.png" width="280">

- Images are processed on the device and never uploaded. No ads, no analytics.
- Device data is exchanged only with Microsoft Graph in the tenant you signed in to.
- Tokens and device data stay in memory and are discarded when the app session ends.
- Only the tenant ID, the app ID and the language are stored in clear text. Passwords and client secrets are stored
  only if you switch on **Save credentials**, and then only in the operating system key store.
- The optional **app lock** ([4.1](#41-app-protection-biometric-unlock)) lets the operating system verify you with
  fingerprint, face or the device PIN before the app opens. Biometric data never reaches the app.
- Sign-in uses Microsoft’s pages (browser or code). The code page is only opened for Microsoft HTTPS addresses.
- **Privacy** shows the notice at any time, with the open source licenses.

## 11. Troubleshooting

| Message | What to do |
|---|---|
| Invalid user name or password. | Check the account. Try the browser or code sign-in. |
| This account requires multi-factor authentication… | Use **User sign-in with code (MFA)** or the browser sign-in. |
| A Conditional Access policy blocked the sign-in. | Your organisation blocks this method. Use the browser sign-in with your app registration. |
| The sign-in app is not available in this tenant. | The Microsoft Intune PowerShell app is not allowed in the tenant. Ask your administrator or use the browser sign-in. |
| Consent for the app permissions is missing. | An administrator must grant admin consent. |
| The tenant was not found. | Check the domain of the user name or the tenant ID. |
| Enter the user name as name@company.com… | The tenant is taken from the domain of the user name. |
| The code expired… / The sign-in was declined. | Start the code sign-in again. |
| The client secret is invalid / has expired. | Enter the secret **value**, not the secret ID, or create a new secret. |
| HTTP 403: Permission missing… | The account lacks an Intune role, or admin consent is missing. |
| HTTP 404: Device not found… | Wrong code or wrong tenant. |
| HTTP 429: Microsoft is throttling requests… | Wait the shown number of seconds and retry. |
| This QR code belongs to a different tenant. | You are signed in to another tenant than the one in the QR code. |
| No readable QR code or barcode found. | Move closer, avoid glare, or type the serial number. |
| Camera not available. | Allow the camera in the system settings or use **Import image** / manual input. |
| Credentials could not be saved or read securely on this device. | The device key store is locked or unavailable. Switch off **Save credentials** or unlock the device. |
| No fingerprint, face or screen lock is set up on this device… | Set up a screen lock or biometrics in the device settings, then switch on the app lock again. |
| Too many failed attempts… | Wait a moment or unlock the device with its PIN, then tap **Unlock** again. |
| The identity could not be verified. | Tap **Unlock** and try again. Use the device PIN if the sensor keeps failing. |
| Enter an app ID (GUID) or at least two characters of the app name. | The app lookup needs a full GUID or two or more characters of the name. |
| No app found / No Intune app with this ID was found. | Check the ID and the tenant. Names are searched in the app name and the publisher. |
| HTTP 403 in the **Apps** tab. | The account or the app registration lacks `DeviceManagementApps.Read.All` or an Intune role that may read apps. |
| Group tags could not be loaded (error with **Reload group tags**). | Check the connection and the Intune permission, then tap **Reload group tags**. Clearing the tag or adding a new one still works. |
| I can no longer unlock the app. | Tap **Can’t unlock? Reset the app** on the lock screen (deletes saved credentials and IDs). |

If a problem remains, note the **Request ID** shown with HTTP errors and give it to your administrator.
The setup of the app registration is described in [ENTRA_SETUP.md](ENTRA_SETUP.md).
