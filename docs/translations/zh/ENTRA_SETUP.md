<a id="top"></a>

# Autopilot Companion 的 Microsoft Entra 设置

[英文原版：ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**文档历史**

| 版本 | 日期 | 作者 | 变更 |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | 初始版本：登录方式、权限、已保存的凭据。 |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | 应用锁、Intune 应用查询权限、组标记权限说明。已翻译为 30 种语言（`translations/`）。 |
| 1.2.0 | 2026-11-30 | Wolfgang Bäck                     | 英文指南 1.1.0 版的翻译。 |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | 已针对英文指南 1.2.0 版更新（注册新设备、组权限）。 |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | 已针对英文指南 1.4.0 版更新（浏览器登录只需用户名；自有应用注册为可选）。 |

应用可以通过四种方式连接到租户。请在**设置 → 身份验证方法**中选择方式。
用户登录（浏览器、代码、密码）使用内置的公共客户端，无需任何 ID，只需用户名。企业应用始终使用您自己的应用注册；浏览器登录可以选择使用一个应用注册。

| 方式 | 授权 | 所需 ID | 权限 | 是否需要密码 | MFA / 条件访问 |
|---|---|---|---|---|---|
| **用户登录（浏览器）** – 推荐 | 授权代码 + PKCE | 无（用户名）；自有应用注册可选 | 委托 | 否 | 支持 |
| **使用代码的用户登录（MFA）** | 设备代码 | 无（用户名） | 委托 | 否 | **支持** |
| **用户名和密码** | 资源所有者密码 (ROPC) | 无（用户名） | 委托 | 否 | 需要 MFA 时改为代码登录 |
| **企业应用（客户端密码）** | 客户端凭据 | 租户 + 应用 ID | 应用程序 | 是 | 不适用（无用户） |

<a id="sec-common"></a>

## 通用步骤（自有应用注册）

仅适用于企业应用，或在您的组织阻止内置客户端时用于浏览器登录。

1. Entra 管理中心 → **应用注册** → **新注册**（单租户）。
2. 将**目录（租户）ID** 和**应用程序（客户端）ID** 复制到登录页面中（浏览器登录：**自有应用注册（可选）**）。

<a id="sec-browser"></a>

## 用户登录（浏览器）

推荐。支持 MFA、通行密钥（passkeys）和条件访问。**无需租户 ID、应用 ID，也无需应用注册**：

1. 输入您的用户名（`alex@contoso.com`）。租户取自其域名；Microsoft 页面打开时已填好用户名。
2. 在 Microsoft 页面上输入密码并完成 MFA（Android/iOS 上为应用内浏览器，Windows 上为系统浏览器）。
3. 应用使用 Microsoft 公共客户端 *Microsoft Graph Command Line Tools*（`14d82eec-204b-4c2f-b7e8-296a70dab67e`）及其已注册的重定向 URI `http://localhost` 登录：应用在随机的本地端口上侦听并在那里接收响应。
4. 下面的委托的权限需要一次**管理员同意**（管理员首次登录时选择*代表你的组织同意*，或在*企业应用程序 → Microsoft Graph Command Line Tools → 权限*中授予）。

### 可选：自有应用注册

仅当您的组织阻止内置客户端时才需要。在登录页面上打开**自有应用注册（可选）**，并输入租户 ID 和应用 ID；它们会记住在此设备上。按如下方式配置该注册：

- **身份验证 → 添加平台 → 移动和桌面应用程序**。添加以下重定向 URI：
  - Android / iOS：`com.carecon.autopilot.companionapp://oauthredirect`
  - Windows：`http://localhost`
- **允许公共客户端流**：不需要。
- **API 权限 → Microsoft Graph → 委托的权限**：`User.Read`、`User.ReadBasic.All`、
  `DeviceManagementServiceConfig.ReadWrite.All`、`DeviceManagementManagedDevices.Read.All`、
  `DeviceManagementApps.Read.All`（仅用于**应用**查询）、`Device.Read.All`。授予管理员同意。
- 已登录的用户需要具有可管理 Windows Autopilot 设备的 Intune 角色。读取组标记时使用相同的角色和
  相同的权限（`DeviceManagementServiceConfig.ReadWrite.All`），设备页面会在其**组标记**下拉列表中提供这些标记
  （租户中所有 Autopilot 设备的标记），并用于**注册新设备**（通过 Autopilot 设备导入来导入硬件哈希）。
- 要在**注册**选项卡中将新设备添加到组（搜索组、添加成员），登录还需要委托的
  权限 `Group.Read.All` 和 `GroupMember.ReadWrite.All`。请将它们添加到应用注册，授予管理员
  同意，并开启**设置 → 将新设备添加到组**。该开关默认关闭，因为缺少
  同意会阻止浏览器登录。已登录的用户必须有权更改这些组的成员资格
  （例如组所有者，或 *Groups Administrator* 等角色）。具有动态成员资格的组无法直接添加设备，
  因此不会提供。

上述权限和 Intune 角色同样适用于内置客户端。

<a id="sec-code"></a>

## 使用代码的用户登录（MFA）

当帐户需要多重身份验证 (MFA) 时使用此方式。这是使用 MFA 登录的最简单方式，
因为它**不需要租户 ID、应用 ID 或应用注册**。

1. 选择**设置 → 身份验证方法 → 使用代码的用户登录（MFA）**并输入您的用户名
   （`alex@contoso.com`）。租户取自其域。
2. 应用会显示一个短代码和 Microsoft 页面（`microsoft.com/devicelogin`）。点击**打开登录页面**，
   或在任何其他设备（例如您的手机）上打开该页面。
3. 输入代码，登录并批准 MFA。应用会自行继续。

说明：

- 应用使用公共的 *Microsoft Graph Command Line Tools* 客户端
  （`14d82eec-204b-4c2f-b7e8-296a70dab67e`）登录，与原版 Windows Autopilot Companion 相同。
  租户必须允许此应用（*企业应用程序 → Microsoft Graph Command Line Tools*）。
  如果它不可用，应用会报告*“此租户中没有可用的登录应用”*；
  此时请使用您自己的应用注册通过浏览器登录。
- 条件访问可能会阻止设备代码流（*身份验证流*条件）。此时应用会显示
  *“条件访问策略阻止了登录”*；请使用浏览器登录。
- 代码的有效期为 15 分钟。取消会关闭对话框并停止等待。
- 仅显示或打开 Microsoft 的 HTTPS 页面。不会在应用中输入密码。
- 使用**保存凭据**时只存储用户名。

<a id="sec-password"></a>

## 用户名和密码

仅适用于测试租户或不使用 MFA 的服务帐户。Microsoft 不建议使用此流程。

**如果帐户需要 MFA，应用会自动改用上述代码登录**，因此使用 MFA 的
帐户仍然可以登录。

**无需应用注册、租户 ID 或应用 ID。**应用的做法与原版 Windows Autopilot
Companion 相同：

- 租户取自用户名的域（`alex@contoso.com` → `contoso.com`）。
- 应用使用公共的 *Microsoft Graph Command Line Tools* 客户端
  （`14d82eec-204b-4c2f-b7e8-296a70dab67e`）登录，并请求已为其同意的权限
  （`https://graph.microsoft.com/.default`）。若要使用其他公共客户端，请使用
  `--dart-define=PUBLIC_CLIENT_ID=<app id>` 进行构建。只有当上述组权限已为该客户端获得同意时，才能将新设备注册并添加到组。
- 租户必须允许该应用（对 Microsoft Graph Command Line Tools 企业应用的用户同意或管理员同意），并且
  用户需要具有可管理 Windows Autopilot 设备的 Intune 角色。
- 帐户不得要求 MFA、通行密钥，也不得受阻止此流程的条件访问策略约束。
  否则应用会显示*“此帐户需要多重身份验证”*或
  *“条件访问策略阻止了登录”*。此时请使用浏览器登录。
- 来宾帐户：请使用浏览器登录，或使用目标租户的用户名登录。

<a id="sec-enterprise"></a>

## 企业应用（客户端密码）

应用以应用注册本身的身份运行，无需已登录的用户。

- **证书和密码 → 新客户端密码**。在应用中输入密码**值**（而不是密码 ID）。
  请设置较短的有效期并定期轮换。
- **API 权限 → Microsoft Graph → 应用程序权限**：`DeviceManagementServiceConfig.ReadWrite.All`、
  `DeviceManagementManagedDevices.Read.All`、`DeviceManagementApps.Read.All`（仅用于**应用**查询）、
  `Device.Read.All`、`User.Read.All`，以及用于将新设备添加到组的 `Group.Read.All` 和
  `GroupMember.ReadWrite.All`。授予管理员同意。
- 请使用具有最小权限的专用注册。持有该密码的任何人
  都将获得租户范围的访问权限。
- 应用请求 `https://graph.microsoft.com/.default` 范围，因此仅适用已授予的应用程序
  权限。

<a id="sec-credentials"></a>

## 保存凭据

默认情况下不会存储任何机密信息。在**设置 → 凭据**中，您可以开启
**在此设备上保存凭据**：

- 成功登录后，用户名、密码和客户端密码会写入操作系统存储：
  钥匙串 (iOS)、基于 Keystore 的加密 (Android)、凭据管理器 (Windows)。
- 它们绝不会存储在首选项、日志或备份中（Android 备份已禁用）。
- 关闭该选项、**删除已保存的凭据**以及登录页面上的**清除配置**
  都会将其删除。令牌始终保存在内存中，并在应用会话结束时丢弃。
- 浏览器登录绝不会存储密码；该会话由 Microsoft 保存。

<a id="sec-app-lock"></a>

### 使用应用锁保护已保存的凭据

已保存的凭据是加密存储的，但任何能在已解锁设备上打开应用的人都可以读取它们。
对于共享设备或移动设备，请开启**设置 → 应用保护 → 使用生物识别解锁**：

- 只有在操作系统通过指纹、面部或设备 PIN 验证用户之后，应用才会打开
  （Android 上为 BiometricPrompt，iOS 上为 Face ID / Touch ID，Windows 上为 Windows Hello）。应用绝不会接收
  生物识别数据。
- 冷启动后，在解锁之前甚至不会加载应用内容及其中已保存的凭据。
- 应用在后台停留所选时间（立即、1、5 或 15 分钟）后会再次锁定。在
  浏览器中登录、相机权限提示和图像选择器不会触发锁定。
- 开启或关闭锁定需要成功通过验证。锁定屏幕上的**无法解锁？重置应用**会删除
  已保存的凭据、已保存的 ID 和锁定设置，而不是绕过锁定。
- 锁定设置是普通的应用首选项：它可防止随意访问，但无法防护已 root 或
  已越狱的设备。对此请使用设备管理（Intune 合规性、设备 PIN 策略）。
- Intune/MDM 提示：设备 PIN 或生物识别策略是先决条件。没有屏幕锁定时，应用会拒绝
  开启锁定。

<a id="sec-errors"></a>

## 错误消息

| 消息 | 典型原因 |
|---|---|
| 用户名或密码无效 | 凭据错误 (AADSTS50126) |
| 需要多重身份验证 | 强制执行 MFA (AADSTS50076/50079)：请使用浏览器登录 |
| 条件访问阻止了登录 | AADSTS53003 及相关错误 |
| 缺少管理员同意 | AADSTS65001：授予管理员同意 |
| 客户端密码无效 / 已过期 | AADSTS7000215 / 7000222：输入密码值或创建新密码 |
| 在此租户中未找到应用程序 ID | AADSTS700016：检查客户端 ID 和租户 |
| 启用“允许公共客户端流” | AADSTS7000218：租户的公共客户端不允许使用用户名和密码 |
| 无法将设备添加到组 | 该组是动态组，或 `GroupMember.ReadWrite.All` 未授予 / 未请求（设置中的开关），或用户无权更改该组 |
