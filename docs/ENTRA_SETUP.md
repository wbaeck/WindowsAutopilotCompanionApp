# Microsoft Entra setup for Autopilot Companion

**Document history**

| Version | Date | Author | Change |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Initial version: sign-in methods, permissions, saved credentials. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | App lock, Intune app lookup permission, group tag permission note. Translated into 30 languages (`translations/`). |
| 1.2.0 | 2026-12-01 | Wolfgang Bäck                     | Permissions for enrolling new devices (hardware hash import, groups) and the settings switch for the group permissions. |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | Code and password sign-in use *Microsoft Graph Command Line Tools*; the retired *Microsoft Intune PowerShell* client failed with AADSTS700016. Explicit scopes and consent. |
| 1.4.0 | 2026-12-02 | Wolfgang Bäck                     | Browser sign-in needs only the user name (built-in client, redirect `http://localhost`); the own app registration is optional. |

The app can connect to a tenant in four ways. Choose the method in **Settings → Authentication method**.
The user sign-ins (browser, code, password) use the built-in public client and need no IDs: only the user
name. The enterprise app always uses your own app registration; the browser sign-in can use one optionally.

| Method | Grant | IDs needed | Permissions | Needs a secret | MFA / Conditional Access |
|---|---|---|---|---|---|
| **User sign-in (browser)** – recommended | Authorization code + PKCE | None (user name); own app registration optional | Delegated | No | Supported |
| **User sign-in with code (MFA)** | Device code | None (user name) | Delegated | No | **Supported** |
| **User name & password** | Resource owner password (ROPC) | None (user name) | Delegated | No | Continues as code sign-in when MFA is required |
| **Enterprise app (client secret)** | Client credentials | Tenant + app ID | Application | Yes | n/a (no user) |

## Common steps (own app registration)

Only for the enterprise app, or for the browser sign-in when your organisation blocks the built-in client.

1. Entra admin center → **App registrations** → **New registration** (single tenant).
2. Copy **Directory (tenant) ID** and **Application (client) ID** into the sign-in page (browser sign-in:
   **Own app registration (optional)**).

## User sign-in (browser)

Recommended. Supports MFA, passkeys and Conditional Access. **No tenant ID, no app ID and no app registration are
needed**:

1. Enter your user name (`alex@contoso.com`). The tenant is taken from its domain; the Microsoft page opens
   with the name already filled in.
2. Enter password and MFA on the Microsoft page (in-app browser on Android/iOS, system browser on Windows).
3. The app signs in with the public Microsoft client *Microsoft Graph Command Line Tools*
   (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) and its registered redirect URI `http://localhost`: the app
   listens on a random local port and receives the answer there.
4. The delegated permissions below need **admin consent** once (*Consent on behalf of your organization* at
   the first sign-in of an administrator, or *Enterprise applications → Microsoft Graph Command Line Tools →
   Permissions*).

### Optional: own app registration

Only needed if your organisation blocks the built-in client. Open **Own app registration (optional)** on the
sign-in page and enter the tenant and app ID; they are remembered on this device. Configure the registration:

- **Authentication → Add a platform → Mobile and desktop applications**. Add these redirect URIs:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Allow public client flows**: not required.
- **API permissions → Microsoft Graph → Delegated**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (only for the **Apps** lookup), `Device.Read.All`. Grant admin consent.
- The signed-in user needs an Intune role that may manage Windows Autopilot devices. The same role and the
  same permission (`DeviceManagementServiceConfig.ReadWrite.All`) are used to read the group tags that the
  device page offers in its **Group Tag** drop-down (the tags of all Autopilot devices of the tenant) and to
  **enroll new devices** (importing the hardware hash with the Autopilot device import).
- To add new devices to groups in the **Enroll** tab (search groups, add members) the sign-in also needs the delegated
  permissions `Group.Read.All` and `GroupMember.ReadWrite.All`. Add them to the app registration, grant admin
  consent, and switch on **Settings → Add new devices to groups**. The switch is off by default because a missing
  consent blocks the browser sign-in. The signed-in user must be allowed to change the membership of the groups
  (for example group owner or a role such as *Groups Administrator*). Groups with dynamic membership cannot take devices
  directly and are not offered.

The permissions and the Intune role above apply to the built-in client as well.

## User sign-in with code (MFA)

Use this when the account requires multi-factor authentication (MFA). It is the easiest way to sign in
with MFA because it needs **no tenant ID, no app ID and no app registration**.

1. Choose **Settings → Authentication method → User sign-in with code (MFA)** and enter your user name
   (`alex@contoso.com`). The tenant is taken from its domain.
2. The app shows a short code and the Microsoft page (`microsoft.com/devicelogin`). Tap **Open sign-in
   page**, or open the page on any other device (for example your phone).
3. Enter the code, sign in and approve MFA. The app continues by itself.

Notes:

- The app signs in with the public Microsoft client *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`, the client of `Connect-MgGraph`). It is available in every tenant.
  The former *Microsoft Intune PowerShell* client (`d1ddf0e4-…`) used by the original Windows Autopilot
  Companion was retired by Microsoft and is rejected with AADSTS700016 (*"The sign-in app is not available
  in this tenant"*); app versions before this change must be updated.
- The app asks for the delegated permissions listed under the browser sign-in (plus the group permissions when
  **Settings → Add new devices to groups** is on). They need **admin consent**: at the first sign-in an
  administrator approves them on the Microsoft page (*Consent on behalf of your organization*), or grants them in
  *Enterprise applications → Microsoft Graph Command Line Tools → Permissions*. Without consent the app reports
  *"Consent for the app permissions is missing"*.
- If your tenant blocks this app (*Enabled for users to sign in?* = No, or *Assignment required*), allow it
  or use the browser sign-in with your own app registration.
- Conditional Access can block the device code flow (*Authentication flows* condition). The app then shows
  *"A Conditional Access policy blocked the sign-in"*; use the browser sign-in.
- The code is valid for 15 minutes. Cancel closes the dialog and stops waiting.
- Only Microsoft HTTPS pages are shown or opened. No password is entered in the app.
- With **Save credentials** only the user name is stored.

## User name & password

Only for test tenants or service accounts that are exempt from MFA. Microsoft discourages this flow.

**If the account requires MFA, the app continues automatically with the code sign-in above**, so MFA
accounts can still sign in.

**No app registration, tenant ID or app ID is needed:**

- The tenant is taken from the domain of the user name (`alex@contoso.com` → `contoso.com`).
- The app signs in with the same public client as the code sign-in (*Microsoft Graph Command Line Tools*,
  `14d82eec-204b-4c2f-b7e8-296a70dab67e`) and requests the same delegated permissions. To use another public client, build with
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`.
- The permissions need admin consent beforehand (the password flow cannot show a consent page; use the code
  sign-in once as administrator) and the user needs an Intune role that may manage Windows Autopilot devices.
- The account must not require MFA, a passkey or a Conditional Access policy that blocks this flow.
  Otherwise the app shows *"This account requires multi-factor authentication"* or
  *"A Conditional Access policy blocked the sign-in"*. Use the browser sign-in then.
- Guest accounts: use the browser sign-in, or sign in with the user name of the target tenant.

## Enterprise app (client secret)

The app acts as the app registration itself, without a signed-in user.

- **Certificates & secrets → New client secret**. Enter the secret **value** (not the secret ID) in the app.
  Set a short expiry and rotate it regularly.
- **API permissions → Microsoft Graph → Application**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (only for the **Apps** lookup),
  `Device.Read.All`, `User.Read.All`, and for adding new devices to groups `Group.Read.All` and
  `GroupMember.ReadWrite.All`. Grant admin consent.
- Use a dedicated registration with the least privilege. The secret grants tenant-wide access to
  everyone who holds it.
- The app requests the `https://graph.microsoft.com/.default` scope, so exactly the granted application
  permissions apply.

## Saving credentials

By default nothing secret is stored. In **Settings → Credentials** you can switch on
**Save credentials on this device**:

- User name, password and client secret are written to the operating system store after a successful
  sign-in: Keychain (iOS), Keystore-backed encryption (Android), Credential Manager (Windows).
- They are never stored in preferences, logs or backups (Android backup is disabled).
- Switching the option off, **Delete saved credentials** and **Clear configuration** on the sign-in page
  delete them. Tokens always stay in memory and are discarded when the app session ends.
- The browser sign-in never stores a password; Microsoft keeps that session.

### Protect saved credentials with the app lock

Saved credentials are stored encrypted, but they are readable by anyone who can open the app on an unlocked device.
For shared or mobile devices switch on **Settings → App protection → Unlock with biometrics**:

- The app opens only after the operating system verified the user with fingerprint, face or the device PIN
  (BiometricPrompt on Android, Face ID / Touch ID on iOS, Windows Hello on Windows). The app never receives
  biometric data.
- After a cold start the app content, and with it the saved credentials, is not even loaded before the unlock.
- The lock engages again after the chosen time in the background (immediately, 1, 5 or 15 minutes). Sign-in in the
  browser, the camera permission prompt and the image picker do not trigger it.
- Turning the lock on or off requires a successful check. **Can’t unlock? Reset the app** on the lock screen deletes
  saved credentials, saved IDs and the lock setting instead of bypassing the lock.
- The lock setting is a normal app preference: it protects against casual access, not against a rooted or
  jailbroken device. Use device management (Intune compliance, device PIN policy) for that.
- Intune/MDM tip: a device PIN or biometric policy is a prerequisite. Without a screen lock the app refuses to
  switch the lock on.

## Error messages

| Message | Typical cause |
|---|---|
| Invalid user name or password | Wrong credentials (AADSTS50126) |
| Requires multi-factor authentication | MFA enforced (AADSTS50076/50079): use the browser sign-in |
| Conditional Access blocked the sign-in | AADSTS53003 and related |
| Administrator consent is missing | AADSTS65001: grant admin consent |
| Client secret is invalid / expired | AADSTS7000215 / 7000222: enter the secret value or create a new one |
| Application ID not found in this tenant | AADSTS700016: check the client ID and tenant |
| Enable "Allow public client flows" | AADSTS7000218: the public client of the tenant does not allow user name and password |
| The device could not be added to the group | Group is dynamic, or `GroupMember.ReadWrite.All` is not granted / not requested (settings switch), or the user may not change the group |
