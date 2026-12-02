<a id="top"></a>

# Autopilot Companion – 用户手册

| | |
|---|---|
| **产品** | Autopilot Companion 应用（Android、iOS、Windows） |
| **版本** | 1.1.0 |
| **语言** | 30 种语言，参见[语言](#sec-9)和[翻译](../README.md) |
| **英文原版** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **所有语言** | [README.md](../README.md) |

**文档历史**

| 版本 | 日期 | 作者 | 变更 |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | 英文手册 1.4.0 版的翻译。 |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | 已针对“注册”选项卡更新，对应英文手册 1.5.0 版。 |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | 注册队列：扫描多台设备、一起启动、每台设备的状态、跳过等待、移除设备（第 5.2 节，截图 33–38）；新增“最近”选项卡，显示过去 30 分钟至 24 小时或自定义小时数内注册的设备（第 5.3 节，截图 39–40）；演示用户 Peter Parker (peter@contoso.com) 和组标记 Bern_DE。 |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | “最近”选项卡：点击某台设备可查看其组标记、分配的用户和所属的组（第 5.3 节，截图 41）；对应英文手册 1.7.0 版。 |
| 1.8.0 | 2026-12-01 | Wolfgang Bäck                     | 轮换 QR 码的扫描器：部分概览、缺少的部分、一轮所需时间、重新开始、Windows 上自动拍摄（第 5.2 节）；对应英文手册 1.9.0 版。 |
| 1.9.0 | 2026-12-02 | Wolfgang Bäck                     | 浏览器登录只需用户名；自有应用注册为可选部分（第 3.1 节）；对应英文手册 1.11.0 版。 |

除非另有说明，截图显示的是手机上的英文界面。截图由应用本身生成（`tool/generate_manual_screenshots.ps1`），因此与当前版本一致。
截图显示的是英文界面；正文中的按钮和字段名称使用简体中文，与应用中的一致。

---

<a id="contents"></a>

## 目录

1. [应用的功能](#sec-1)
2. [安装](#sec-2)
3. [登录](#sec-3)
4. [设置](#sec-4)
5. [工作区](#sec-5)
6. [扫描代码](#sec-6)
7. [配置设备](#sec-7)
8. [演示模式](#sec-8)
9. [语言](#sec-9)
10. [隐私与安全](#sec-10)
11. [故障排除](#sec-11)

---

<a id="sec-1"></a>

## 1. 应用的功能

Autopilot Companion 帮助 IT 人员在 **Windows Autopilot 预配置（白手套）** 期间准备 Windows 设备。您通过设备的 QR 码、条形码或序列号识别设备，然后在 Microsoft
Intune / Autopilot 中：

- 更改**计划的设备名称**（计算机名称），
- 更改**组标记**，
- **分配或删除 Autopilot 用户**，
- 查看设备的只读 **Intune 和 Entra ID** 状态。

应用绝不会启动部署、重新封装或重启，扫描的代码本身也绝不会更改任何内容。
每项更改都需要您的确认。

**您需要**

- 拥有这些设备的租户中的 Microsoft 工作帐户，并具有可管理 Windows Autopilot 设备的 Intune 角色。
- 对于企业应用登录方式：应用注册的租户 ID 和应用程序（客户端）ID（参见 [ENTRA_SETUP.md](ENTRA_SETUP.md)）。用户登录（浏览器、代码、密码）两者都不需要。

**与本应用所基于的两款应用的比较**

本应用是 Microsoft 已存档的 Xamarin 示例应用
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) 的后续版本，并继承了
Mike’s MDM Blog 的
[Power Apps 配套应用](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
的功能。“–”表示该来源中未描述此功能。

| 功能 | Microsoft 示例应用 | Power Apps 配套应用 | 本应用 |
|---|:---:|:---:|:---:|
| 登录到您自己的租户 | ✔ | ✔ | ✔（4 种方式，MFA） |
| 在其他租户中工作（来宾/合作伙伴） | ✔（租户 ID） | – | ✔ |
| 按序列号搜索设备 | ✔ | ✔ | ✔ |
| 扫描预配置 QR 码 | ✔ | ✔ | ✔ |
| 扫描序列号条形码 | – | ✔ | ✔（也支持设备名称标签） |
| 更改组标记 | ✔ | ✔ | ✔ |
| 从列表中选择组标记 | – | ✔ | ✔（Intune 中已使用标记的下拉列表，新标记需确认，[7.1](#sec-7-1)） |
| 更改计划的设备名称 | ✔ | – | ✔ |
| 分配、更改或删除用户 | ✔ | ✔ | ✔ |
| 显示 Intune / Entra 设备详细信息 | – | ✔ | ✔ |
| 按 ID 查询 Intune 应用（ESP 故障排除） | – | ✔ | ✔（[5.1](#sec-5-1)），也可按名称查询 |
| 注册新设备（硬件哈希），并设置组标记、用户和组 | 仅限 `Get-WindowsAutopilotInfo -Online` 脚本 | – | ✔（[5.2](#sec-5-2)），通过 QR 码，会等待完成 |
| 用同一套代码支持 Android、iOS 和 Windows | Xamarin（不再受支持） | Power Apps | ✔ Flutter |
| 应用锁、30 种语言、离线演示 | – | – | ✔ |

<a id="sec-2"></a>

## 2. 安装

| 平台 | 方法 |
|---|---|
| **Windows 10/11 (x64)** | 运行 `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`，或解压 `AutopilotCompanion-1.1.0-Windows-x64.zip` 并启动 `autopilot_companion.exe`。 |
| **Android 7.0+** | 将 `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` 复制到手机，打开它，并为您的文件管理器允许“安装未知应用”。当扫描器提示时，请允许使用相机。 |
| **iOS** | 在 Mac 上使用 Xcode 构建，并通过 TestFlight 或 App Store 分发。 |

这些文件位于 `dist` 文件夹中，并附有用于验证下载内容的 `SHA256SUMS.txt`。

<a id="sec-3"></a>

## 3. 登录

登录页面会要求输入所选方式的详细信息。**体验离线演示**无需 Microsoft 帐户即可使用（[演示模式](#sec-8)）。右上角的两个按钮用于切换[语言](#sec-9)和打开[设置](#sec-4)。

| 1. 浏览器（推荐） | 2. 代码（MFA） |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. 用户名和密码** | **4. 企业应用** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

**身份验证：…** 一行显示当前的方式。**更改**会打开设置。

卡片以标题 **Microsoft Intune Autopilot 配套应用** 开头。在卡片末尾，**基于**链接到
本应用所基于的 Microsoft 示例应用和 Power Apps 配套应用（它们会在浏览器中打开）。这是
Carecon 开发的独立应用，与 Microsoft 无关联。

<a id="sec-3-1"></a>

### 3.1 用户登录（浏览器）– 推荐

支持 MFA 和条件访问。**无需租户 ID 和应用 ID。**

1. 输入您的**用户名（UPN）**，例如 `alex@contoso.com`。租户取自其域名。
2. 点击**使用 Microsoft 登录**。Microsoft 页面将在浏览器中打开并已填好您的用户名；请输入密码并批准 MFA。
3. 浏览器返回应用，应用随即打开工作区。

在租户中首次登录需要一次管理员同意，参见 [Entra 设置](ENTRA_SETUP.md)。仅当您的组织阻止内置的 Microsoft 客户端时：打开**自有应用注册（可选）**，并输入您的应用注册的**目录（租户）ID** 和**应用程序（客户端）ID**。这些 ID 会记住在此设备上（它们不是机密信息）；**清除配置**会将其删除。

<a id="sec-3-2"></a>

### 3.2 使用代码的用户登录（MFA）

这是使用 MFA 的帐户最简单的方式。**无需租户 ID 和应用 ID。**

1. 输入您的**用户名（UPN）**，例如 `alex@contoso.com`，然后点击**使用代码登录**。
2. 对话框会显示一个短代码和 Microsoft 页面。
3. 点击**打开登录页面**，或在另一台设备（例如您的手机）上打开该页面。输入代码，登录并
   批准 MFA。**复制代码**会将代码放入剪贴板。
4. 完成后，应用会自动登录。**取消**会停止等待。代码的有效期为 15 分钟。

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>

### 3.3 用户名和密码

适用于测试租户和不使用 MFA 的帐户。**无需租户 ID 和应用 ID。**

1. 输入**用户名（UPN）**（`name@company.com`）和**密码**。眼睛图标可显示或隐藏密码。
2. 点击**使用 Microsoft 登录**。

**如果帐户需要 MFA，应用会自动改用代码登录**，并说明原因：

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft 不建议在应用中使用密码。条件访问可能会阻止此方式；此时请使用浏览器登录。

<a id="sec-3-4"></a>

### 3.4 企业应用（客户端密码）

应用以应用注册本身的身份运行，无需已登录的用户。

1. 输入**租户 ID**、**应用程序（客户端）ID** 和**客户端密码值**（而不是密码 ID）。
2. 点击**使用企业应用连接**。

请使用具有最小权限的专用应用注册，并定期轮换密码。

<a id="sec-3-5"></a>

### 3.5 输入错误

缺失或错误的字段会在向 Microsoft 发送任何内容之前被标出。

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

在桌面电脑或平板电脑上，页面会在表单旁边显示一个额外的面板：

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>

## 4. 设置

使用登录页面上的齿轮图标打开设置（或点击*身份验证*一行中的**更改**）。

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**身份验证方法** – 选择四种方式之一。所做选择会立即保存，并由
登录页面使用。某些方式会显示提示，例如 Microsoft 不建议使用密码。使用浏览器登录时，开关**将新设备添加到组**
还会请求权限 `Group.Read.All` 和 `GroupMember.ReadWrite.All`（需要管理员同意；默认关闭，因此现有登录仍可正常使用）。

**凭据**

- **在此设备上保存凭据**默认**关闭**。开启后，在登录成功时，应用
  会将您的用户名、密码或客户端密码加密存储在系统密钥存储中（iOS 上为钥匙串，
  Android 上为 Keystore，Windows 上为凭据管理器）。下次启动时会自动重新填入。
- 使用代码登录时只存储用户名。浏览器登录绝不会存储密码。
- **删除已保存的凭据**会删除所有内容。关闭该选项同样会将其删除。

**语言** – 选择应用语言（参见[语言](#sec-9)）。

<a id="sec-4-1"></a>

### 4.1 应用保护（生物识别解锁）

您可以要求每次打开应用时都使用指纹、面部扫描或设备 PIN。这样，已保存的凭据
会一直锁定在您的设备身份之后，即使其他人拿着已解锁的手机或电脑也无法使用。

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. 打开**设置 → 应用保护**并开启**使用生物识别解锁**。系统会要求您确认一次
   身份。**关闭**锁定同样需要此确认。
2. 选择**锁定应用**：*离开应用时立即锁定*、*1 分钟后*（默认）、*5 分钟后*或
   *15 分钟后*。超过该时间后返回时，应用会再次锁定。
3. 锁定开启时，应用会以**锁定屏幕**启动。系统提示会自动出现；点击**解锁**
   可再次显示。在您解锁之前，应用的任何内容（包括已保存的凭据）都不会被加载。
4. 在 Android 和 iOS 上，应用处于后台或应用切换器中时，其内容会被隐藏。
   在 Windows 上，应用最小化的时间超过所选时间后会锁定。

说明：

- 该锁支持 **Face ID / Touch ID**（iOS）、**指纹 / 面部 / PIN / 图案**（Android）和
  **Windows Hello**（Windows）。设备 PIN 或密码始终可作为备用方式，因此传感器故障绝不会
  将您锁在外面。如果设备未设置屏幕锁定或生物识别，开关处会显示一条消息。
- 应用绝不会看到或存储生物识别数据。验证由操作系统完成。
- 登录、相机权限提示和图像选择器不会触发锁定。
- 如果您无法再解锁应用（例如设备的屏幕锁定已被删除），请在锁定屏幕上点击
  **无法解锁？重置应用**。确认后，这会**删除**已保存的凭据、已保存的
  租户 ID 和应用 ID 以及锁定设置。它绝不会打开这些数据。语言和登录方式会予以保留。
- 该锁可防止随意访问，但无法防护已 root 或已越狱的设备。
- 提示：当您开启**保存凭据**时，设置页面会提醒您同时开启应用锁。

<a id="sec-5"></a>

## 5. 工作区

登录后，工作区会显示您租户的 Autopilot 设备。

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **页眉**：语言菜单、隐私声明和**结束应用会话**（箭头图标）。结束会话
  会从内存中删除令牌。它**不会**让您退出 Windows 或浏览器中的 Microsoft 帐户。
- **扫描设备代码**会启动[扫描器](#sec-6)。
- **Autopilot 设备**：点击某台设备即可[进行配置](#sec-7)。**重新加载设备**（圆形
  箭头）或下拉列表可刷新列表。**加载更多设备**会加载下一页。
- **搜索序列号**：输入序列号的一部分，然后按箭头或 Enter。

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

工作区有五个选项卡：**工作区**（设备）、**注册**（新设备，参见 [5.2](#sec-5-2)）、
**最近**（最近注册的设备，参见 [5.3](#sec-5-3)）、**应用**（应用查询，见下文）和**连接**。

<a id="sec-5-1"></a>

### 5.1 应用：查询 Intune 应用

**应用**选项卡回答“这个 ID 背后是哪个应用？”的问题。Intune 管理扩展日志和
Enrollment Status Page (ESP) 故障排除仅通过 ID 来指代应用，例如在 Autopilot 期间
某个应用安装失败时。

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. 输入或粘贴**应用 ID** (GUID)，或**应用名称**的一部分或发布者。剪贴板图标会粘贴文本
   并立即搜索。如果您粘贴整行日志，则会使用其中的第一个 GUID。
2. 点击箭头或按 Enter。输入 ID 会显示对应的那一个应用。输入名称最多显示 50 个匹配的应用，并按名称排序。
3. 每条结果会显示名称、发布者、类型（例如 `win32LobApp`）、是否已分配、状态、
   应用 ID（选择文本或点击**复制应用 ID**）、日期以及描述的开头部分。

该查询是只读的。它需要读取应用的 Intune 权限
（`DeviceManagementApps.Read.All`，参见 [ENTRA_SETUP.md](ENTRA_SETUP.md)）。演示模式包含三个虚构的应用，
例如 ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`。

**连接**选项卡显示租户、帐户以及应用能做和不能做的事情：

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

在宽屏上，选项卡会移到侧边栏：

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>

### 5.2 注册新设备

**注册**选项卡可将全新设备注册到 Windows Autopilot，类似 `Get-WindowsAutopilotInfo -Online`，但无需在新设备上登录：新设备会以 QR 码形式显示其硬件哈希，应用用
相机读取这些码，将设备导入 Intune，并等待一切完成。

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

该选项卡包含分步说明，以及可复制的命令：

1. **在新设备上打开命令窗口**。在 Windows 安装过程（OOBE）中按 Shift+F10，然后输入
   `powershell`。如果设备已在运行，请以管理员身份打开 Windows PowerShell。
2. **安装脚本**。运行 `Set-ExecutionPolicy Bypass -Scope Process -Force` 和
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`。
3. **生成硬件哈希**。运行
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`。
   脚本会读取哈希，并在窗口中以一系列 QR 码显示。`-GroupTag`、`-AssignedUser`、
   `-AssignedComputerName` 和 `-AddToGroup` 是可选的，并会写入 QR 码；您也可以在
   应用中选择它们。`-QRCode` 参数是社区脚本中的新增参数
   （[QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md)，
   pull request andrew-s-taylor/WindowsAutopilotInfo#44）。在它发布到 PowerShell Gallery 之前，请从
   `wbaeck/WindowsAutopilotInfo` 的 `feature/qrcode-for-companion-app` 分支下载脚本
   `Community Version/get-windowsautopilotinfocommunity.ps1`，并从该文件运行。
4. **扫描硬件哈希**。点击**扫描硬件哈希**，并将相机对准这些码。一个硬件哈希
   无法放入一个 QR 码，因此窗口会依次显示各个部分。顺序无关紧要，重复的码
   会被忽略；进度条显示已有多少个部分。
5. **分配组标记、主要用户和组**（见下文），然后点击**添加到队列**。对其他每台设备重复步骤 3 至 5：
   **队列**会收集所有已扫描的设备。
6. **启动队列并等待完成**。队列中的所有设备会同时导入并注册。
   队列会显示每台设备的状态（见下文）。您可以跳过等待或离开此页面。
7. **重启并继续 Autopilot**。当队列显示某台设备**已就绪**时，重启该设备
   （`Restart-Computer` / `shutdown /r /t 0`）并继续 Autopilot 部署。

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

硬件哈希约有 4,000 个字符或更多，因此脚本会依次显示最多约 11 个 QR 码，默认每个显示 1 秒（`-QRDelay`），并循环播放。请将相机对准屏幕，直到收集完所有部分。扫描器会显示带编号的部分概览（已收集的部分变为绿色），列出仍然缺少的编号，并说明一轮需要多长时间（例如 11 个 QR 码按默认速度约需 11 秒）。可以从任意一个 QR 码开始，顺序无关紧要。在 Windows 上，相机大约每秒自动拍照一次；在手机上，每收到一个新部分会短暂振动确认。**重新开始**会清除已收集的部分（扫描另一台设备的 QR 码时也会自动清除）。

该扫描器的输入方式与[扫描代码](#sec-6)中相同：Android 和 iOS 上为实时相机，Windows 上为拍摄静态图像，
**导入图像**，以及键盘输入或粘贴的文本。此外，**导入 CSV 文件**可读取
`Get-WindowsAutopilotInfo -OutputFile` 写入的文件（有无标题行均可，也支持 **Group Tag** 和 **Assigned User**
列），您也可以粘贴 CSV 文本。

**新设备的设置**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **组标记**：Intune 中已使用标记的下拉列表，与 [7.1](#sec-7-1) 中完全相同。随 QR 码而来、但对租户而言是新的组标记**不会**被
  自动选中：请点击**查看新组标记**并
  确认。
- **主要用户**：**选择用户**会搜索租户。QR 码中的用户会按其 UPN 查找。
- **组**：**添加组**会按名称搜索安全组。设备注册后会被添加到这些组。
  具有动态成员资格的组和 Microsoft 365 组不会提供，因为它们不能直接添加设备。
- 来自 `-AssignedComputerName` 的计划设备名称会显示，并在注册后设置。
- QR 码中在租户里不存在的名称会被列出，您可以重新选择。

点击**添加到队列**。此时尚未向 Microsoft 发送任何内容：设备只是在队列中等待。一条消息会确认
设备已添加，**注册**选项卡会显示队列以及各状态的设备数量。同一个序列号在队列中只能出现一次。

**注册队列**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

您可以扫描任意多台设备并将其添加到队列。**打开队列**会显示所有设备；**全部开始 (n)** 会启动
正在等待的设备。

- **开始**：对话框会要求确认（截图 35）。只有确认后，硬件哈希才会导入租户的 Windows
  Autopilot。设备会**并行**处理，最多同时十台；其余设备等待空位。
- **每台设备的状态**：每台设备都会显示一个状态——*队列中*、*进行中*（并显示当前步骤
  “第 2 步，共 7 步：导入硬件哈希”和进度条）、*已就绪*、*已注册*、*需要关注*、*失败*或
  *已停止*。点击某台设备可查看其组标记、用户、组以及全部七个步骤的状态和问题。
  顶部的摘要会按状态统计设备数量。
- **跳过等待**：**等待部署配置文件**（开关）决定设备是否等待到部署配置文件被分配。
  关闭后，设备在导入并应用您的选择后即为**已注册**。**不再等待**（针对单台设备）和**不再等待（所有设备）**
  会结束当前正在等待的设备对 Entra 对象或配置文件的等待。您也可以离开队列页面继续工作：
  只要应用保持打开，注册就会在后台继续进行。
- **移除**：垃圾桶图标会移除一台设备，**全部移除**会清空队列。两者都会要求确认
  （截图 38）。正在进行的注册会在当前请求之后停止；已导入的设备仍在 Autopilot 中保持
  注册。

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

一台设备的步骤包括：检查序列号是否尚未注册、导入硬件哈希、等待
Autopilot 注册、设置组标记和设备名称、分配用户、将设备添加到组，以及等待
部署配置文件。前三个步骤必须成功；如果某台设备在这里失败，它会被标记为**失败**，其他
设备继续进行。如果之后的某个步骤失败（例如某个组），问题会显示在该步骤，设备最终为
**需要关注**。

当所有设备都已完成且每台都是**已就绪**或**已注册**时，队列会显示**所有设备均已就绪**：
请重启新设备并继续 Autopilot。否则会显示**注册已结束，但有问题**；
请打开需要关注的设备，使用**打开设备页面**更正其余部分，并使用**再次等待配置文件**再次等待
（对于动态组，配置文件可能需要更长时间）。导入和分配在
Microsoft 端是缓慢的过程；耗时数分钟属于正常情况。队列只保存在内存中：结束应用
会话后它会再次变空，硬件哈希绝不会写入磁盘。

权限：导入需要 `DeviceManagementServiceConfig.ReadWrite.All`。要搜索组并加入组，浏览器
登录还需要 `Group.Read.All` 和 `GroupMember.ReadWrite.All`；只有在您开启
**设置 → 将新设备添加到组**时才会请求它们，因为它们需要管理员同意（参见 [ENTRA_SETUP.md](ENTRA_SETUP.md)）。
演示模式提供一个**使用示例硬件哈希（演示）**按钮，可向队列添加一台虚构设备（用户 Peter Parker，
peter@contoso.com，组标记 Bern_DE）；多次点击可将多台设备加入队列。

<a id="sec-5-3"></a>

### 5.3 最近注册的设备

**最近**选项卡会列出在某个时间段内注册到 Intune 的设备，最新的在前。它有助于检查
一批设备是否真的已经到达，例如在您为 Autopilot 重启它们之后。

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- 选择 **30 分钟**、**1 小时**、**4 小时**、**12 小时**或 **24 小时**，或选择**自定义**并输入整数小时数（1 至 720），
  然后点击**显示**。**刷新**（圆形箭头）会重新加载列表。
- 每台设备会显示其名称、序列号、用户、制造商、型号、操作系统版本、注册时间
  （例如“12 分钟前”）以及合规状态（**合规**或**不合规**）。
- 点击某台设备可打开其**设备详情**（截图 41）：来自 Intune 的序列号、硬件、操作系统和注册时间，以及来自 Autopilot 的**组标记**和分配的用户（如果 Autopilot 中没有，则显示 Intune 主要用户），还有该设备所属的**组**。未在 Autopilot 中注册的设备会显示相应说明。读取组需要 Graph 权限 `Group.Read.All`（参见**设置 → 将新设备添加到组**）；没有该权限时，页面会显示提示和其余详情。

<a id="sec-6"></a>

## 6. 扫描代码

扫描器可读取 QR 码（例如 Autopilot 预配置代码）、条形码（序列号）和
设备名称标签。

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| 来源 | 方法 |
|---|---|
| **相机** | 点击**启动相机**并允许使用相机。在 Android 和 iOS 上会自动检测代码。在 Windows 上请点击**拍摄并解码**。**停止相机**会将其关闭。 |
| **图像** | **导入图像**可读取 PNG 或 JPEG（最大 20 MB）。 |
| **硬件扫描器 / 键盘** | USB 和蓝牙扫描器会向**代码内容**输入内容，通常以 Enter 结束。您也可以输入文本并点击**使用文本**。 |

图像在设备上解码，绝不会上传。只有在您点击按钮后，相机才会启动。

**在工作区中扫描后**，应用会显示其找到的内容，并在搜索之前先询问您：

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

点击**查找设备**。包含 Autopilot ID 的代码会打开该设备。序列号会打开具有完全相同
序列号的设备。来自其他租户的代码会被拒绝。代码中的网址绝不会被打开。

<a id="sec-7"></a>

## 7. 配置设备

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **计划的 Windows 设备名称** – 部署期间为设备指定的名称。留空表示由部署
   配置文件为设备命名。1–15 个字母、数字或连字符，不能全为数字。字段中的 QR 图标可从标签读取
   名称。
2. **组标记** – 一个下拉列表。参见下文的[组标记](#sec-7-1)。
3. 点击**检查并保存更改**。摘要会显示旧值和新值。使用**确认更改**进行确认：

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft 会延迟应用 Autopilot 更改。字段保持锁定；请稍等片刻后点击**重新加载云端状态**，
   并检查各值。如果在此期间其他人更改了该设备，应用会停止并要求您重新加载。

<a id="sec-7-1"></a>

### 7.1 组标记

组标记不是手动输入的。**组标记**字段是一个下拉列表，其中列出您租户中的 Autopilot 设备
已在 Intune 中使用的组标记（在页面打开时加载，按名称排序）。列表中还会显示该设备自己的
标记。

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **从列表中选择标记**。只能选择已在使用的标记。
- 使用第一项**无组标记**来**清除标记**。
- 使用**添加新组标记 …**来**添加新标记**。输入名称（最多 128 个字符，不含控制字符），
  然后点击**继续**。随后应用会询问**创建新组标记？**并给出该标记的名称。只有在您使用
  **创建标记**确认之后，它才会被选中。在保存之前，它会显示为*名称（新）*。如果该名称已存在（即使大小写不同），
  则会选中已有的标记，并且不会提出询问。
- 此时尚未写入任何内容。更改（包括新标记）只有通过**检查并保存更改**及其确认后才会应用。
- 列表加载期间，该字段处于禁用状态。如果无法加载，会显示错误及**重新加载组标记**；
  您仍可清除标记，或在确认后添加新标记。

请仔细检查新标记的拼写：动态设备组和 Autopilot 分配依赖于它。
谁可以更改哪些设备，由您帐户的 Intune 角色和范围标记决定，而不是由此列表决定。

**Autopilot 用户** – **选择用户**会按姓名或 UPN 前缀在租户中搜索（最多 25 条结果）。**删除分配**
会清除该用户。两者都会要求确认。

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**标识与当前管理状态**显示 Autopilot ID、序列号（只读），以及（如果可用）
Intune 和 Entra ID 记录。在预配置期间它们可能缺失，这属于正常情况。

此处的更改不会重命名已受管理的 Windows 设备，也不会更改 Intune 主要用户。

<a id="sec-8"></a>

## 8. 演示模式

**体验离线演示**会打开包含两台虚构设备的工作区。不会向 Microsoft 发送任何内容，
更改会保留在内存中，直到您离开演示。可用于试用应用、培训或应用商店审核。
演示界面带有**演示**横幅。

<a id="sec-9"></a>

## 9. 语言

应用会跟随设备语言，并支持 30 种语言：English、Deutsch、Français、Español、Italiano、
中文（简体）、हिन्दी、العربية、বাংলা、Português、Русский、اردو、Bahasa Indonesia、日本語、मराठी、తెలుగు、Türkçe、தமிழ்、
Tiếng Việt、한국어、فارسی、ไทย、Kiswahili、Filipino、Bahasa Melayu、Polski、Українська、Nederlands、Română 和 ਪੰਜਾਬੀ。
其他语言显示英文。阿拉伯语、波斯语和乌尔都语从右向左书写，整个布局会镜像显示。
使用翻译图标（或在设置中）更改语言。列表可以滚动：

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**系统默认**会返回设备语言。所做选择会被记住。在 Android 13+ 和 iOS 上，您也可以
在系统设置中按应用设置语言。

<a id="sec-10"></a>

## 10. 隐私与安全

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- 图像在设备上处理，绝不会上传。没有广告，没有分析。
- 设备数据仅与您登录的租户中的 Microsoft Graph 交换。新设备的硬件哈希仅在您启动注册队列时才会发送到 Microsoft Graph。
- 令牌和设备数据保存在内存中，并在应用会话结束时丢弃。
- 只有租户 ID、应用 ID 和语言以明文存储。只有在您开启**保存凭据**时才会存储密码和客户端密码，
  而且仅存储在操作系统密钥存储中。
- 可选的**应用锁**（[4.1](#sec-4-1)）可让操作系统在应用打开之前通过
  指纹、面部或设备 PIN 验证您的身份。生物识别数据绝不会到达应用。
- 登录使用 Microsoft 的页面（浏览器或代码）。代码页面仅会为 Microsoft HTTPS 地址打开。
- **隐私**可随时显示声明，并附有开源许可证。

<a id="sec-11"></a>

## 11. 故障排除

| 消息 | 处理方法 |
|---|---|
| 用户名或密码无效。 | 检查帐户。尝试使用浏览器或代码登录。 |
| 此帐户需要多重身份验证… | 使用**使用代码的用户登录（MFA）**或浏览器登录。 |
| 条件访问策略阻止了登录。 | 您的组织阻止了此方式。请使用您的应用注册通过浏览器登录。 |
| 此租户中没有可用的登录应用。 | 租户中不允许使用 Microsoft Graph Command Line Tools 应用。请联系您的管理员，或使用浏览器登录。 |
| 缺少对应用权限的同意。 | 必须由管理员授予管理员同意。 |
| 未找到租户。 | 检查用户名的域或租户 ID。 |
| 请按 name@company.com 的格式输入用户名… | 租户取自用户名的域。 |
| 代码在登录完成前已过期… / 登录已被拒绝。 | 重新开始代码登录。 |
| 客户端密码无效 / 已过期。 | 输入密码**值**，而不是密码 ID，或创建新密码。 |
| HTTP 403：缺少权限… | 该帐户缺少 Intune 角色，或缺少管理员同意。 |
| HTTP 404：未找到设备… | 代码错误或租户错误。 |
| HTTP 429：Microsoft 正在限制请求… | 等待所示的秒数后重试。 |
| 此 QR 码属于其他租户。 | 您登录的租户与 QR 码中的租户不同。 |
| 未找到可读取的 QR 码或条形码。 | 靠近一些，避免反光，或输入序列号。 |
| 相机不可用。 | 在系统设置中允许使用相机，或使用**导入图像** / 手动输入。 |
| 无法在此设备上安全地保存或读取凭据。 | 设备密钥存储已锁定或不可用。请关闭**保存凭据**或解锁设备。 |
| 此设备上尚未设置指纹、面部或屏幕锁定… | 在设备设置中设置屏幕锁定或生物识别，然后重新开启应用锁。 |
| 失败尝试次数过多… | 请稍候，或使用设备 PIN 解锁设备，然后再次点击**解锁**。 |
| 无法验证身份。 | 点击**解锁**并重试。如果传感器持续失败，请使用设备 PIN。 |
| 请输入应用 ID (GUID) 或至少两个字符的应用名称。 | 应用查询需要完整的 GUID 或名称中的两个或更多字符。 |
| 未找到应用 / 未找到具有此 ID 的 Intune 应用。 | 检查 ID 和租户。会在应用名称和发布者中搜索名称。 |
| **应用**选项卡中的 HTTP 403。 | 该帐户或应用注册缺少 `DeviceManagementApps.Read.All`，或缺少可读取应用的 Intune 角色。 |
| 无法加载组标记（出现错误并带有**重新加载组标记**）。 | 检查连接和 Intune 权限，然后点击**重新加载组标记**。仍可清除标记或添加新标记。 |
| 我无法再解锁应用。 | 在锁定屏幕上点击**无法解锁？重置应用**（会删除已保存的凭据和 ID）。 |
| 这不是 Get-WindowsAutopilotInfo 的硬件哈希数据。/ 硬件哈希不完整… | 该文本不是脚本的 QR 码部分或 CSV。请扫描 `-QRCode` 显示的 QR 码，或导入 `-OutputFile` 生成的 CSV。 |
| 扫描的各部分不匹配。 | 某个码已损坏或属于另一台设备。请从头重新扫描整个系列。 |
| 序列号为 … 的设备已在 Autopilot 中注册。 | 该设备已存在。请在设备列表中打开它，而不是再次注册。 |
| 设备 … 已在队列中。 | 每个序列号在队列中只能出现一次。请打开队列查看，或先将其移除。 |
| 请输入 1 到 720 之间的整数小时数。 | **最近**选项卡的自定义时间段必须在 1 到 720 小时之间。 |
| Microsoft 拒绝了硬件哈希…（代码 …） | Microsoft 拒绝了导入，例如因为该哈希属于另一个租户。请在 Microsoft 文档中查看该代码。 |
| 耗时过长。导入可能仍会在后台完成… | Microsoft 响应较慢。请几分钟后查看设备列表。 |
| 无法将设备添加到组… | 该组是动态组，或登录缺少 `GroupMember.ReadWrite.All`（请在设置中开启**将新设备添加到组**并重新登录），或您无权更改此组。 |
| Entra 设备对象尚不存在… | 注册尚未完成。请稍后在设备页面或 Entra 中添加组。 |

如果问题仍然存在，请记下 HTTP 错误中显示的**请求 ID**，并将其提供给您的管理员。
应用注册的设置在 [ENTRA_SETUP.md](ENTRA_SETUP.md) 中说明。
