// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get cancel => '取消';

  @override
  String get tryAgain => '重试';

  @override
  String get languageTooltip => '语言';

  @override
  String get languageSystem => '系统默认';

  @override
  String get demoWorkspaceName => '演示工作区';

  @override
  String get noticeDismiss => '关闭';

  @override
  String get brandLogoLabel => 'Autopilot Companion 徽标';

  @override
  String get privacyButton => '隐私';

  @override
  String get privacyTitle => '隐私与应用数据';

  @override
  String get privacyBody =>
      '相机仅在扫描器内使用。图像在设备上处理，绝不会上传到 Carecon 或 Microsoft。Windows 相机拍摄的图像在解码后会从应用的临时文件夹中删除。\n\n设备标识符、设备名称和用户分配仅为完成所请求的管理任务，直接与所选租户中的 Microsoft Graph 交换。应用不含广告，也不含分析遥测。\n\n租户 ID 和公共客户端 ID 存储在本地。访问令牌和设备数据仅保存在内存中。“结束应用会话”会删除这些数据，但不会让您退出 Windows 或浏览器中的 Microsoft 帐户。\n\n仅当您在“设置”中开启“保存凭据”时，您的用户名、密码或客户端密码才会加密存储在此设备的钥匙串或密钥库中。您可以随时在“设置”中删除它们。\n\n如果您在“设置”中开启应用锁，则只有在操作系统通过指纹、面部或设备 PIN 验证您的身份后，应用才会打开。应用绝不会接收或存储生物识别数据。\n\n应用不会创建用户帐户。工作帐户由您的组织管理和删除。Microsoft 可能会根据您的租户策略记录登录和管理事件。';

  @override
  String get privacyLicenses => '开源许可证';

  @override
  String get privacyClose => '知道了';

  @override
  String get loginHeroChip => '预配置，全新体验';

  @override
  String get loginHeroTitle => '扫描。\n配置。\n部署。';

  @override
  String get loginHeroSubtitle => '从白手套 QR 码到正确的设备配置。为您的 IT 团队提供清晰统一的工作流程。';

  @override
  String get chipQrBarcode => 'QR 码和条形码';

  @override
  String get loginTitle => '您的租户。\n您的工作区。';

  @override
  String get loginIntro => '使用您的 Microsoft 工作帐户登录。在系统浏览器中安全登录，支持 MFA。';

  @override
  String get tenantIdLabel => '目录（租户）ID';

  @override
  String get clientIdLabel => '应用程序（客户端）ID';

  @override
  String get clientSecretNote =>
      '无需应用注册：应用使用 Microsoft 提供的公共 Microsoft Graph Command Line Tools 客户端。密码和 MFA 仅在 Microsoft 页面上输入。切勿输入客户端密码。';

  @override
  String get signingIn => '正在登录 …';

  @override
  String get signInButton => '使用 Microsoft 登录';

  @override
  String get exploreDemo => '体验离线演示';

  @override
  String get clearConfig => '清除配置';

  @override
  String get accountFallback => 'Microsoft 帐户';

  @override
  String get navWorkspace => '工作区';

  @override
  String get navConnection => '连接';

  @override
  String get endSessionTooltip => '结束应用会话（不会退出 Windows）';

  @override
  String get demoBanner => '演示 • 仅含虚构数据。未连接到 Microsoft。在您离开此演示工作区之前，更改仅保留在内存中。';

  @override
  String get metricDevicesLoaded => '已加载设备';

  @override
  String get metricLoadedMore => '已加载 • 还有更多';

  @override
  String get metricOnDevice => '在设备上处理';

  @override
  String get metricOffline => '离线';

  @override
  String get metricDelegated => '委托访问';

  @override
  String get devicesTitle => 'Autopilot 设备';

  @override
  String get reloadDevices => '重新加载设备';

  @override
  String get searchSerialHint => '搜索序列号';

  @override
  String get emptyDevicesTitle => '未找到设备';

  @override
  String get emptyDevicesError => '无法加载设备';

  @override
  String get emptyDevicesBody => '按序列号搜索，或扫描预配置（白手套）QR 码。';

  @override
  String get noGroupTag => '无组标记';

  @override
  String get loadMoreDevices => '加载更多设备';

  @override
  String get heroKicker => '已准备好处理下一台客户端设备';

  @override
  String get heroHeadline => '一次扫描。\n一切就位。';

  @override
  String get heroBody => '识别设备，检查分配，调整配置。\n您的预配置工作流程，直截了当。';

  @override
  String get scanDeviceCode => '扫描设备代码';

  @override
  String get connectionTitle => '连接与透明度';

  @override
  String connectionDetails(Object tenant, Object account) {
    return '租户：$tenant\n帐户：$account';
  }

  @override
  String get connectionBody =>
      'Autopilot 是计划设备名称、组标记和 Autopilot 用户的来源。Entra ID 和 Intune 会单独读取。在此所做的更改不会重命名已受管理的 Windows 设备，也不会更改 Intune 主要用户。\n\n在预配置阶段，Entra 和 Intune 记录可能尚不存在。应用绝不会启动部署、重新封装或重启。';

  @override
  String get showPrivacyNotice => '显示隐私声明';

  @override
  String get findDeviceTitle => '根据代码查找设备';

  @override
  String get findDeviceIntro => '该代码不会执行任何更改。在当前登录的租户中搜索：';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot ID：$id';
  }

  @override
  String findSerial(Object serial) {
    return '序列号：$serial';
  }

  @override
  String get notIncluded => '未包含';

  @override
  String findTenant(Object tenant) {
    return '租户：$tenant';
  }

  @override
  String get findDeviceAction => '查找设备';

  @override
  String get configureDevice => '配置设备';

  @override
  String get reloadState => '重新加载状态';

  @override
  String get demoDeviceBanner => '演示 • 不会更改任何真实设备。';

  @override
  String get newClient => '新客户端';

  @override
  String serialShort(Object serial) {
    return '序列号 $serial';
  }

  @override
  String get discardDraftTitle => '放弃草稿？';

  @override
  String get reloadDiscardBody => '重新加载将丢弃您尚未保存的输入。';

  @override
  String get leaveDiscardBody => '离开时将丢弃未保存的输入。';

  @override
  String get confirmDemo => '在演示中应用';

  @override
  String get confirmChange => '确认更改';

  @override
  String get reloadedDemo => '已从演示重新读取数据。云端更改可能会延迟显示。请核实目标值。';

  @override
  String get reloadedCloud => '已从 Microsoft 重新读取数据。云端更改可能会延迟显示。请核实目标值。';

  @override
  String get saveConfirmTitle => '更改 Autopilot 配置？';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return '设备：$serial\nAutopilot ID：$id\n\n计划名称：$oldName → $newName\n组标记：$oldTag → $newTag\n\n此操作更改的是 Autopilot 配置，而不是已受管理 Windows 设备的当前名称。新的组标记可能会导致配置文件和组分配发生变化。';
  }

  @override
  String get saveDoneDemo => '已应用演示更改。请重新加载以查看当前状态。';

  @override
  String get saveDoneCloud =>
      'Microsoft 已接受更改请求（HTTP 204）。这尚不能确认部署和配置文件已采用该更改。请稍等片刻后重新加载。';

  @override
  String get assignRemoveTitle => '删除 Autopilot 分配？';

  @override
  String get assignTitle => '分配 Autopilot 用户？';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return '设备：$serial\n\n当前：$current\n新：$next\n\n此操作仅更改 Autopilot 用户，不会更改 Intune 主要用户，也不会更改 Entra 设备的所有者。';
  }

  @override
  String get notAssignedShort => '未分配';

  @override
  String get noAssignmentShort => '无分配';

  @override
  String get assignDoneDemo => '分配请求已存储在演示中。请重新加载并核实状态。';

  @override
  String get assignDoneCloud => 'Microsoft 已接受分配请求。请重新加载并核实状态。';

  @override
  String get scanNameTitle => '扫描设备名称';

  @override
  String get useScannedNameTitle => '使用扫描到的名称？';

  @override
  String useScannedNameBody(Object name) {
    return '新草稿：$name\n\n云端尚未更改。';
  }

  @override
  String get autopilotConfigTitle => 'Autopilot 配置';

  @override
  String get autopilotConfigIntro => '部署的目标值。序列号和硬件 ID 保持不变。';

  @override
  String get plannedNameLabel => '计划的 Windows 设备名称';

  @override
  String get plannedNameHelper => '留空 = 按部署配置文件命名';

  @override
  String get scanNameTooltip => '从 QR 码/条形码读取设备名称';

  @override
  String get groupTagLabel => '组标记';

  @override
  String get reviewSave => '检查并保存更改';

  @override
  String get reloadCloudState => '重新加载云端状态';

  @override
  String get autopilotUserTitle => 'Autopilot 用户';

  @override
  String get noDisplayName => '未分配显示名称';

  @override
  String get noUserAssigned => '未分配用户';

  @override
  String get selectUser => '选择用户';

  @override
  String get removeAssignment => '删除分配';

  @override
  String get identityTitle => '标识与当前管理状态';

  @override
  String get labelAutopilotId => 'Autopilot ID';

  @override
  String get labelSerialReadOnly => '序列号（只读）';

  @override
  String get labelEnrollmentState => '注册状态';

  @override
  String contextNotLoaded(Object error) {
    return 'Intune/Entra 数据未完全加载：$error';
  }

  @override
  String get noIntuneRecord => '尚无 Intune 记录，或关联的记录已被删除。这在预配置期间可能属于正常情况。';

  @override
  String get labelCurrentName => '当前名称';

  @override
  String get labelOs => '操作系统';

  @override
  String get labelCompliance => '符合性';

  @override
  String get labelLastSync => '上次同步';

  @override
  String get labelIntuneUser => 'Intune 用户';

  @override
  String get noEntraIdentity => '尚未找到 Entra 设备标识。';

  @override
  String get labelDisplayName => '显示名称';

  @override
  String get labelDeviceId => '设备 ID';

  @override
  String get labelJoinType => '加入类型';

  @override
  String get labelEnabled => '已启用';

  @override
  String get pickerTitle => '在租户中搜索用户';

  @override
  String get pickerLabel => '姓名或 UPN（前缀）';

  @override
  String get pickerLimit => '最多显示 25 个结果。如有需要，请缩小搜索范围。';

  @override
  String get pickerSearch => '搜索';

  @override
  String get scanCodeTitle => '扫描代码';

  @override
  String get scanNotice =>
      '只有在您允许后，相机才会启动。QR 码和条形码在此设备上解码。不会上传任何照片，也不会自动应用任何更改。';

  @override
  String get startCamera => '启动相机';

  @override
  String get captureDecode => '拍摄并解码';

  @override
  String get stopCamera => '停止相机';

  @override
  String get importImage => '导入图像';

  @override
  String get manualTitle => '硬件扫描器或手动输入';

  @override
  String get manualHint => 'USB 和蓝牙扫描器会向此字段输入内容，通常以 Enter 结束。';

  @override
  String get codeContentLabel => '代码内容';

  @override
  String get codeContentHint => '序列号、设备名称或 QR 文本';

  @override
  String get useText => '使用文本';

  @override
  String get cameraPreview => '相机预览';

  @override
  String get cameraOff => '相机已关闭';

  @override
  String get imageTypeLabel => '代码图像';

  @override
  String get statusUnauthorized => '会话已过期。请重新登录。';

  @override
  String get statusForbidden => '缺少权限。请检查管理员同意、Intune 角色和许可证。';

  @override
  String get statusNotFound => '未找到设备。请检查代码和当前租户。';

  @override
  String get statusConflict => '与另一项更改冲突。请重新加载设备。';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft 正在限制请求。请在 $seconds 秒后重试。';
  }

  @override
  String get statusThrottledSoon => 'Microsoft 正在限制请求。请在几秒后重试。';

  @override
  String get statusRejected => 'Microsoft Graph 拒绝了该请求。请在重试更改之前重新加载。';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status：$detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' 请求 ID：$requestId';
  }

  @override
  String get msgGuidInvalid => '请输入有效的 GUID。';

  @override
  String get msgDeviceNameInvalid => '1–15 个字符：字母、数字、连字符；不能全为数字。';

  @override
  String get msgGroupTagTooLong => '组标记：最多 128 个字符。';

  @override
  String get msgNoControlCharacters => '不允许使用控制字符。';

  @override
  String get msgControlCharactersNotAllowed => '不允许使用控制字符。';

  @override
  String get msgScanEmpty => '请输入或扫描代码。';

  @override
  String get msgScanTooLarge => '代码过大（最大 16 KB）。';

  @override
  String get msgPickerQueryTooShort => '请至少输入两个字符。';

  @override
  String get msgSearchTooShort => '请至少输入两个字符进行搜索。';

  @override
  String get msgCodeEmptyOrTooLarge => '代码为空或过大（最大 16 KB）。';

  @override
  String get msgMultiBlockUnsupported => '不支持多块 QR 码。请改为扫描序列号。';

  @override
  String msgCodeFieldInvalid(Object field) {
    return '设备代码中的字段无效：$field。';
  }

  @override
  String get msgZtdIdInvalid => 'QR 码中的 ZtdId 不是有效的 GUID。';

  @override
  String get msgTenantIdInvalid => 'QR 码中的 TenantId 不是有效的 GUID。';

  @override
  String get msgCodeWithoutIdentifier =>
      '在 QR 码中未找到 ZtdId、SerialNumber 或 DeviceName。';

  @override
  String get msgTextCodeInvalid => '文本代码过长或包含控制字符。';

  @override
  String get msgUrlRejected => '网址不是设备代码，绝不会被打开。';

  @override
  String get msgJsonInvalid => '该 QR 码不包含有效的 JSON。';

  @override
  String get msgJsonObjectRequired => '设备代码必须包含 JSON 对象。';

  @override
  String get msgTenantMismatch => '此 QR 码属于其他租户。未发送任何请求。';

  @override
  String get msgNameOnlyCode => '该代码仅包含设备名称。请扫描序列号或预配置代码。';

  @override
  String get msgNoNameInCode => '此代码中没有设备名称。请扫描名称标签。';

  @override
  String get msgGuidsRequired => '租户 ID 和客户端 ID 必须是有效的 GUID。';

  @override
  String get msgInvalidCallback => '登录回调地址无效。';

  @override
  String get msgBrowserNotOpened => '无法打开系统浏览器。';

  @override
  String get msgSignInExpired => '登录已过期。';

  @override
  String get msgSignInUnmatched => '无法匹配登录响应。';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft 登录被拒绝：$error。请检查租户、权限和条件访问。';
  }

  @override
  String get msgNoAuthCode => 'Microsoft 未返回授权代码。';

  @override
  String get msgSignInDiscarded => '此次登录已被丢弃。';

  @override
  String msgSignInCancelled(Object code) {
    return '登录已取消或浏览器出错（$code）。';
  }

  @override
  String get msgSignInNoNetwork => '无网络连接，无法登录。';

  @override
  String get msgSignInUnreachable => '无法访问 Microsoft 登录服务。';

  @override
  String get msgSignInTimeout => 'Microsoft 登录超时。';

  @override
  String msgTokenRequestFailed(Object status) {
    return '令牌请求失败（HTTP $status）。请重新登录并检查管理员同意。';
  }

  @override
  String get msgTokenInvalid => '来自 Microsoft 的令牌响应无效。';

  @override
  String get msgTokenIncomplete => '来自 Microsoft 的令牌响应不完整。';

  @override
  String get msgSessionExpired => '会话已过期。请重新登录。';

  @override
  String get msgSessionEnded => '应用会话已结束。';

  @override
  String get msgRenewNoNetwork => '无连接，无法续订登录。';

  @override
  String get msgRenewUnreachable => '无法访问登录服务。请重试。';

  @override
  String get msgRenewTimeout => '续订会话超时。';

  @override
  String get msgSignInResponseInvalid => '登录响应无效。请重试。';

  @override
  String get msgConfigLoadFailed => '无法加载已保存的配置。请重新输入 ID。';

  @override
  String get msgConfigSaveFailed => '无法保存配置。';

  @override
  String get msgConfigDeleteFailed => '无法删除已保存的配置。';

  @override
  String get msgUntrustedEndpoint => '已阻止不受信任的 Graph 延续地址。';

  @override
  String get msgInvalidDeviceId => '设备 ID 无效。未发送任何请求。';

  @override
  String get msgGraphNoNetwork => '无网络连接。更改未得到确认；请在重试之前重新加载。';

  @override
  String get msgGraphUnreachable => '无法访问 Graph。请在再次保存之前重新加载。';

  @override
  String get msgGraphTimeout => '超时。服务器可能已应用更改。请重新加载。';

  @override
  String get msgGraphUnreadable => '无法读取 Graph 响应。';

  @override
  String get msgGraphUnexpectedFormat => '来自 Microsoft Graph 的数据格式意外。';

  @override
  String get msgDemoDeviceNotFound => '未找到演示设备。';

  @override
  String get msgConfigChanged => '配置在此期间已被更改。请重新加载并再次检查您的草稿。';

  @override
  String get msgAssignmentChanged => '用户分配在此期间已被更改。请重新加载。';

  @override
  String get msgNoUsersFound => '未找到用户。';

  @override
  String get msgImageFormat => '请使用 PNG 或 JPEG 图像。';

  @override
  String get msgImageTooLarge => '图像无效或过大（最大 2500 万像素）。';

  @override
  String get msgImageCorrupt => '图像文件已损坏或不受支持。';

  @override
  String get msgImageUnreadable => '无法读取图像。';

  @override
  String get msgNoCodeFound => '未找到可读取的 QR 码或条形码。请靠近一些，避免反光，然后重试。';

  @override
  String get msgCameraNotFound => '未找到相机。请改用图像导入。';

  @override
  String msgCameraUnavailable(Object code) {
    return '相机不可用（$code）。';
  }

  @override
  String get msgImageFileTooLarge => '图像过大。最大 20 MB。';

  @override
  String get msgImageFileUnopenable => '无法打开图像文件。';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return '图像选择不可用（$code）。';
  }

  @override
  String msgCaptureFailed(Object code) {
    return '拍摄失败（$code）。';
  }

  @override
  String get msgCaptureProcessFailed => '无法处理临时拍摄内容。';

  @override
  String get msgCaptureDeleteFailed => '无法删除临时拍摄内容。请检查应用缓存。';

  @override
  String get msgFieldRequired => '此字段为必填项。';

  @override
  String get msgInvalidCredentials => '用户名或密码无效。';

  @override
  String get msgMfaRequired => '此帐户需要多重身份验证。请改用\"用户登录（浏览器）\"。';

  @override
  String get msgConditionalAccessBlocked =>
      '条件访问策略阻止了登录。请使用\"用户登录（浏览器）\"，或联系您的管理员。';

  @override
  String get msgConsentRequired => '缺少对应用权限的同意。请联系您的管理员授予管理员同意。';

  @override
  String get msgClientSecretInvalid => '客户端密码无效。请输入密码值，而不是密码 ID。';

  @override
  String get msgClientSecretExpired => '客户端密码已过期。请在应用注册中创建新密码。';

  @override
  String get msgAppNotFound =>
      '此租户中没有可用的登录应用。请联系您的管理员允许该应用，或使用您自己的应用注册通过浏览器登录。';

  @override
  String get msgTenantNotFound => '未找到租户。请检查租户 ID 或用户名的域。';

  @override
  String get msgUsernameInvalid => '请按 name@company.com 的格式输入用户名，以便找到租户。';

  @override
  String get msgPublicClientFlowDisabled => '请在应用注册中启用\"允许公共客户端流\"，以使用用户名和密码。';

  @override
  String get msgCredentialStoreFailed => '无法在此设备上安全地保存或读取凭据。';

  @override
  String get settingsTitle => '设置';

  @override
  String get settingsTooltip => '设置';

  @override
  String get authSectionTitle => '身份验证方法';

  @override
  String get authInteractiveTitle => '用户登录（浏览器）';

  @override
  String get authInteractiveBody =>
      '在系统浏览器中使用您的 Microsoft 工作帐户登录。支持 MFA 和条件访问。推荐使用。';

  @override
  String get authPasswordTitle => '用户名和密码';

  @override
  String get authPasswordBody =>
      '直接在应用中使用用户名和密码登录。无需租户 ID 或应用 ID：系统会根据您的用户名查找租户。';

  @override
  String get authPasswordWarning =>
      'Microsoft 不建议使用此流程。如果帐户需要 MFA，应用会自动改用代码登录。条件访问策略或您的组织仍可能阻止此方式，并且必须允许 Microsoft Graph Command Line Tools 应用。请尽可能使用浏览器登录。';

  @override
  String get authDeviceCodeTitle => '使用代码的用户登录（MFA）';

  @override
  String get authDeviceCodeBody =>
      '在任意设备上使用您的 Microsoft 工作帐户登录，包括多重身份验证（MFA）。无需租户 ID 或应用 ID：系统会根据您的用户名查找租户。';

  @override
  String get authDeviceCodeShort => '代码登录（MFA）';

  @override
  String get loginIntroDeviceCode =>
      '请输入您的用户名。您将获得一个短代码，并在 Microsoft 页面上登录，包括多重身份验证。您的密码绝不会在此应用中输入。';

  @override
  String get clientSecretNoteDeviceCode =>
      '使用公共 Microsoft Graph Command Line Tools 客户端。支持 MFA。部分组织会通过条件访问阻止此登录方式。';

  @override
  String get signInDeviceCode => '使用代码登录';

  @override
  String get deviceCodeDialogTitle => '使用代码登录';

  @override
  String deviceCodeInstruction(Object url) {
    return '在任意设备上打开 $url 并输入此代码。然后登录，并在系统要求时确认多重身份验证。';
  }

  @override
  String get deviceCodeMfaNote => '此帐户需要多重身份验证，因此将继续使用代码登录。';

  @override
  String get deviceCodeOpen => '打开登录页面';

  @override
  String get deviceCodeCopy => '复制代码';

  @override
  String get deviceCodeCopied => '代码已复制。';

  @override
  String get deviceCodeWaiting => '正在等待您完成登录 …';

  @override
  String get deviceCodeCodeLabel => '登录代码';

  @override
  String get msgDeviceCodeExpired => '代码在登录完成前已过期。请重试。';

  @override
  String get msgDeviceCodeDeclined => '登录已被拒绝。';

  @override
  String get authEnterpriseTitle => '企业应用（客户端密码）';

  @override
  String get authEnterpriseBody => '通过应用注册和客户端密码，以应用本身的身份连接。使用应用程序权限，无需已登录的用户。';

  @override
  String get authEnterpriseWarning =>
      '客户端密码授予整个应用范围的访问权限。请使用具有最小权限的专用应用注册，定期轮换密码，并为应用程序权限授予管理员同意。';

  @override
  String get credentialsSectionTitle => '凭据';

  @override
  String get saveCredentialsTitle => '在此设备上保存凭据';

  @override
  String get saveCredentialsBody =>
      '将用户名、密码或客户端密码加密存储在系统钥匙串或密钥库中，这样您无需再次输入。默认关闭。';

  @override
  String get savedCredentialsPresent => '凭据已保存在此设备上。';

  @override
  String get savedCredentialsNone => '未保存任何凭据。';

  @override
  String get deleteCredentials => '删除已保存的凭据';

  @override
  String get credentialsDeleted => '已保存的凭据已删除。';

  @override
  String get languageSectionTitle => '语言';

  @override
  String authMethodLabel(Object method) {
    return '身份验证：$method';
  }

  @override
  String get changeAuth => '更改';

  @override
  String get authInteractiveShort => '用户登录';

  @override
  String get authPasswordShort => '用户名和密码';

  @override
  String get authEnterpriseShort => '企业应用';

  @override
  String get usernameLabel => '用户名（UPN）';

  @override
  String get passwordLabel => '密码';

  @override
  String get clientSecretLabel => '客户端密码值';

  @override
  String get showSecret => '显示';

  @override
  String get hideSecret => '隐藏';

  @override
  String get loginIntroPassword =>
      '使用您的 Microsoft 工作帐户登录。系统会根据您的用户名查找租户。密码直接发送给 Microsoft，仅在您于“设置”中开启保存时才会存储。';

  @override
  String get loginIntroEnterprise =>
      '使用您的企业应用注册进行连接。客户端密码直接发送给 Microsoft，仅在您于“设置”中开启保存时才会存储。';

  @override
  String get clientSecretNotePassword =>
      '使用 Microsoft 提供的公共 Microsoft Graph Command Line Tools 客户端，无需应用注册。不支持 MFA。应用仅获得委托权限。';

  @override
  String get clientSecretNoteEnterprise =>
      '需要具有应用程序权限和管理员同意的应用注册。应用在没有已登录用户的情况下运行。';

  @override
  String get signInEnterprise => '使用企业应用连接';

  @override
  String enterpriseUser(Object clientId) {
    return '企业应用 $clientId';
  }

  @override
  String get rememberNote => '成功登录后，凭据将被安全保存（参见“设置”）。';

  @override
  String get msgBiometricUnsupported => '此设备没有应用可使用的指纹、面部或屏幕锁定。';

  @override
  String get msgBiometricNotEnrolled => '此设备上尚未设置指纹、面部或屏幕锁定。请先在设备设置中进行设置。';

  @override
  String get msgBiometricFailed => '无法验证身份。请重试。';

  @override
  String get msgBiometricLockedOut => '失败尝试次数过多。请稍候，或使用设备 PIN 解锁设备，然后重试。';

  @override
  String get appProtectionSectionTitle => '应用保护';

  @override
  String get appLockTitle => '使用生物识别解锁';

  @override
  String get appLockBody => '打开应用需要指纹、面部或设备 PIN。在您解锁应用之前，已保存的凭据保持锁定。';

  @override
  String get appLockEnableReason => '请确认您的身份以开启应用锁';

  @override
  String get appLockDisableReason => '请确认您的身份以关闭应用锁';

  @override
  String get appLockEnabledNote => '应用锁已开启。';

  @override
  String get appLockDisabledNote => '应用锁已关闭。';

  @override
  String get appLockTimeoutTitle => '锁定应用';

  @override
  String get lockTimeoutImmediately => '离开应用时立即锁定';

  @override
  String get lockTimeoutOneMinute => '1 分钟后';

  @override
  String get lockTimeoutFiveMinutes => '5 分钟后';

  @override
  String get lockTimeoutFifteenMinutes => '15 分钟后';

  @override
  String get saveCredentialsLockHint =>
      '提示：请在“应用保护”下开启应用锁，这样只有在您解锁应用后才能使用已保存的凭据。';

  @override
  String get lockTitle => '应用已锁定';

  @override
  String get lockBody => '请验证您的身份以打开应用和您已保存的凭据。';

  @override
  String get lockUnlockButton => '解锁';

  @override
  String get lockUnlockReason => '解锁 Autopilot Companion 应用';

  @override
  String get lockResetLink => '无法解锁？重置应用';

  @override
  String get lockResetTitle => '重置应用？';

  @override
  String get lockResetBody =>
      '此操作将删除已保存的凭据以及已保存的租户 ID 和应用 ID，并关闭应用锁。语言和登录方式将予以保留。';

  @override
  String get lockResetConfirm => '删除数据并重置';

  @override
  String get loginAppTitle => 'Microsoft Intune Autopilot 配套应用';

  @override
  String get loginAppSubtitle =>
      '通过 QR 码或条形码查找 Windows Autopilot 设备，并为预配置（白手套）做好准备：设备名称、组标记和分配的用户。';

  @override
  String get loginRefsTitle => '基于';

  @override
  String get loginRefsIntro =>
      'Microsoft Xamarin 示例应用的后续版本，并借鉴了 Power Apps 版本的理念。';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion（Microsoft 示例应用，已存档）';

  @override
  String get loginRefMike => 'Autopilot Companion Power App（Mike’s MDM Blog）';

  @override
  String get loginDisclaimer =>
      'Carecon 开发的独立应用。与 Microsoft 无关联，亦未获得 Microsoft 的认可或赞助。Microsoft、Intune、Windows 和 Entra 是 Microsoft 公司集团的商标。';

  @override
  String get openInBrowser => '在浏览器中打开';

  @override
  String get navApps => '应用';

  @override
  String get appsTitle => 'Intune 应用查询';

  @override
  String get appsIntro =>
      '输入 Intune 管理扩展日志中的应用 ID 或应用名称的一部分。这将显示 ID 对应的应用，例如在 Enrollment Status Page (ESP) 失败时。';

  @override
  String get appsSearchHint => '应用 ID 或应用名称';

  @override
  String get appsSearchAction => '搜索应用';

  @override
  String get appsPaste => '从剪贴板粘贴';

  @override
  String appsResultCount(Object count) {
    return '结果：$count';
  }

  @override
  String get appsEmptyTitle => '未找到应用';

  @override
  String get appsEmptyBody => '请检查 ID 或名称。该帐户需要具有读取 Intune 应用的权限。';

  @override
  String get appsIdLabel => '应用 ID';

  @override
  String get appsCopyId => '复制应用 ID';

  @override
  String get appsIdCopied => '应用 ID 已复制。';

  @override
  String get appsAssigned => '已分配';

  @override
  String get appsNotAssigned => '未分配';

  @override
  String appsPublisher(Object publisher) {
    return '发布者：$publisher';
  }

  @override
  String appsCreated(Object date) {
    return '创建时间：$date';
  }

  @override
  String appsModified(Object date) {
    return '修改时间：$date';
  }

  @override
  String get msgAppQueryInvalid => '请输入应用 ID (GUID) 或至少两个字符的应用名称。';

  @override
  String get msgIntuneAppNotFound => '未找到具有此 ID 的 Intune 应用。';

  @override
  String get msgInvalidAppId => '应用 ID 无效。未发送任何请求。';

  @override
  String get groupTagsLoading => '正在从 Intune 加载组标记 …';

  @override
  String get groupTagsReload => '重新加载组标记';

  @override
  String get groupTagHelper => '只能选择 Intune 中已使用的组标记。新标记需要您的确认。';

  @override
  String get groupTagAddNew => '添加新组标记 …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag（新）';
  }

  @override
  String get groupTagNewTitle => '新组标记';

  @override
  String get groupTagNewLabel => '新组标记的名称';

  @override
  String get groupTagNewContinue => '继续';

  @override
  String get groupTagConfirmTitle => '创建新组标记？';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag”尚未被此租户中的任何 Autopilot 设备使用。它将在您保存更改时创建。请检查拼写，因为动态组和 Autopilot 分配依赖于该标记。';
  }

  @override
  String get groupTagConfirmAction => '创建标记';

  @override
  String get navEnroll => '注册';

  @override
  String get enrollTitle => '注册新设备';

  @override
  String get enrollIntro =>
      '使用硬件哈希将全新设备注册到 Windows Autopilot（类似 Get-WindowsAutopilotInfo -Online），并等待一切就绪。';

  @override
  String get enrollGuideTitle => '分步指南';

  @override
  String get enrollStep1Title => '在新设备上打开命令窗口';

  @override
  String get enrollStep1Body =>
      '在 Windows 安装过程（OOBE）中按 Shift+F10，然后输入 powershell 并按 Enter。如果设备已在运行，请以管理员身份打开 Windows PowerShell。';

  @override
  String get enrollStep2Title => '安装脚本';

  @override
  String get enrollStep2Body =>
      '运行此命令。它会安装 Get-WindowsAutopilotInfo 的社区版本，该版本可以将硬件哈希显示为 QR 码。';

  @override
  String get enrollStep3Title => '生成硬件哈希';

  @override
  String get enrollStep3Body =>
      '使用 -QRCode 运行脚本。它会读取硬件哈希，并在新设备的屏幕上以一系列 QR 码显示。组标记、主要用户、设备名称和组均为可选参数；您也可以在应用中选择。';

  @override
  String get enrollStep4Title => '扫描硬件哈希';

  @override
  String get enrollStep4Body =>
      '点击“扫描硬件哈希”，将相机对准 QR 码。顺序无关紧要。您也可以导入 Get-WindowsAutopilotInfo 的 CSV 文件或粘贴其文本。';

  @override
  String get enrollStep5Title => '分配组标记、主要用户和组';

  @override
  String get enrollStep5Body =>
      '检查 QR 码带来的信息，并为新设备选择组标记、主要用户和组。然后将设备添加到队列。对其他每台设备重复步骤 3 至 5。';

  @override
  String get enrollStep6Title => '启动队列并等待完成';

  @override
  String get enrollStep6Body =>
      '启动队列。应用会同时导入所有设备，等待它们注册完成，并应用您的选择。队列会显示每台设备的状态。您可以跳过等待或离开此页面；只要应用保持打开，注册就会继续。这通常需要几分钟。';

  @override
  String get enrollStep7Title => '重启并继续 Autopilot';

  @override
  String get enrollStep7Body => '当队列提示某台设备已就绪时，请重启该设备并继续 Autopilot 部署。';

  @override
  String get enrollCopy => '复制';

  @override
  String get enrollCopied => '已复制到剪贴板。';

  @override
  String get enrollScanButton => '扫描硬件哈希';

  @override
  String get enrollDemoSample => '使用示例硬件哈希（演示）';

  @override
  String get hashScanTitle => '扫描硬件哈希';

  @override
  String get hashScanNotice => '将相机对准新设备上的 QR 码。每个码是硬件哈希的一部分。顺序无关紧要，重复的码会被忽略。';

  @override
  String hashProgress(Object received, Object total) {
    return '第 $received 部分，共 $total 部分';
  }

  @override
  String get hashWaitingFirst => '正在等待第一个码 …';

  @override
  String get hashImportCsv => '导入 CSV 文件';

  @override
  String get hashCsvTypeLabel => 'CSV 或文本文件';

  @override
  String get hashManualHint => '或粘贴 Get-WindowsAutopilotInfo 的 CSV 文本，或某个码的文本。';

  @override
  String get hashManualLabel => '硬件哈希数据';

  @override
  String get enrollNewDeviceTitle => '新设备';

  @override
  String get enrollSerialLabel => '序列号';

  @override
  String enrollHashLength(Object length) {
    return '硬件哈希：$length 个字符';
  }

  @override
  String get enrollSettingsIntro => '选择设备要获得的内容。以下全部为可选。QR 码中的值已填入。';

  @override
  String enrollPlannedName(Object name) {
    return '计划的设备名称：$name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'QR 码中的组标记“$tag”尚未在此租户中使用。';
  }

  @override
  String get enrollTagFromCodeAction => '查看新组标记';

  @override
  String enrollPrefillMissing(Object items) {
    return '在此租户中未找到，请重新选择：$items';
  }

  @override
  String get enrollUserTitle => '主要用户';

  @override
  String get enrollUserNone => '无主要用户';

  @override
  String get enrollGroupsTitle => '组';

  @override
  String get enrollGroupsHelp => '设备注册后会被添加到这些安全组。不提供具有动态成员资格的组。';

  @override
  String get enrollNoGroups => '未选择组';

  @override
  String get enrollAddGroup => '添加组';

  @override
  String get enrollRemoveGroup => '移除组';

  @override
  String get groupPickerTitle => '在租户中搜索组';

  @override
  String get groupPickerLabel => '组名称（前缀）';

  @override
  String get groupPickerLimit => '最多显示 25 个结果。如有需要，请缩小搜索范围。';

  @override
  String get enrollStart => '添加到队列';

  @override
  String get enrollConfirmTitle => '开始注册？';

  @override
  String get enrollConfirmAction => '开始';

  @override
  String get enrollStepCheck => '检查设备是否尚未注册';

  @override
  String get enrollStepImport => '导入硬件哈希';

  @override
  String get enrollStepRegister => '等待 Autopilot 注册';

  @override
  String get enrollStepGroupTag => '设置组标记和计划的设备名称';

  @override
  String get enrollStepUser => '分配主要用户';

  @override
  String get enrollStepGroups => '将设备添加到组';

  @override
  String get enrollStepProfile => '等待部署配置文件';

  @override
  String get enrollStatusWaiting => '等待中';

  @override
  String get enrollStatusRunning => '进行中';

  @override
  String get enrollStatusDone => '已完成';

  @override
  String get enrollStatusFailed => '失败';

  @override
  String get enrollStatusSkipped => '已跳过';

  @override
  String get enrollSkipWait => '不再等待';

  @override
  String get enrollIncompleteTitle => '注册已结束，但有问题';

  @override
  String get enrollIncompleteBody =>
      '请打开需要关注的设备，并检查标记为失败的步骤。设备可能仍已注册；您可以在其设备页面上完成其余部分。';

  @override
  String get enrollOpenDevice => '打开设备页面';

  @override
  String get enrollWaitAgain => '再次等待配置文件';

  @override
  String get msgHashFormatInvalid => '这不是 Get-WindowsAutopilotInfo 的硬件哈希数据。';

  @override
  String get msgHashSerialInvalid => '硬件哈希数据中的序列号缺失或无效。';

  @override
  String get msgHashDataInvalid => '硬件哈希不完整，或不是有效的 Base64 数据。';

  @override
  String get msgHashPartInvalid => '此 QR 码不是有效的硬件哈希部分。';

  @override
  String get msgHashPartsMismatch => '扫描的各部分不匹配。请从头重新扫描整个系列。';

  @override
  String get msgNoGroupsFound => '未找到组。';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return '序列号为 $serial 的设备已在 Autopilot 中注册。';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft 拒绝了硬件哈希：$error（代码 $code）。';
  }

  @override
  String get msgEnrollTimeout => '耗时过长。导入可能仍会在后台完成；请稍后查看设备列表。';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return '无法将设备添加到组“$group”。动态组不能直接添加成员。';
  }

  @override
  String get msgEnrollEntraObjectMissing => 'Entra 设备对象尚不存在，因此无法分配任何组。请稍后再添加组。';

  @override
  String get groupAccessTitle => '将新设备添加到组';

  @override
  String get groupAccessBody =>
      '浏览器登录还会请求权限 Group.Read.All 和 GroupMember.ReadWrite.All。这些权限需要管理员同意；否则登录会被阻止。其他登录方式使用应用注册的权限。';

  @override
  String get navRecent => '最近';

  @override
  String get enrollQueueTitle => '注册队列';

  @override
  String get enrollQueueIntro =>
      '扫描多台设备并将其添加到队列，然后一次性全部启动。设备将并行注册，您可以在此处看到每台设备的状态。';

  @override
  String get enrollQueueEmpty => '队列为空。请扫描设备并将其添加到队列。';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial 已添加到队列。';
  }

  @override
  String get enrollQueueOpen => '打开队列';

  @override
  String get enrollQueueStartAll => '全部开始';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return '要启动的设备：$count 台。\n\n硬件哈希将导入此租户的 Windows Autopilot，设备将并行注册（最多同时 $parallel 台）。在注册完成之前，应用必须保持打开。';
  }

  @override
  String get enrollWaitProfileTitle => '等待部署配置文件';

  @override
  String get enrollWaitProfileHelp =>
      '关闭后，设备在注册完成并应用您的选择后即视为完成，无需等待部署配置文件。适用于之后开始的注册。';

  @override
  String get enrollSkipWaitAll => '不再等待（所有设备）';

  @override
  String get enrollQueueRemove => '从队列中移除';

  @override
  String get enrollQueueRemoveTitle => '从队列中移除此设备？';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial 将从队列中移除。正在进行的注册将停止。已导入的设备仍在 Autopilot 中保持注册。';
  }

  @override
  String get enrollQueueRemoveAction => '移除';

  @override
  String get enrollQueueClear => '全部移除';

  @override
  String get enrollQueueClearTitle => '从队列中移除所有设备？';

  @override
  String enrollQueueClearBody(Object count) {
    return '队列中的设备：$count 台。正在进行的注册将停止。已导入的设备仍在 Autopilot 中保持注册。';
  }

  @override
  String get enrollQueueReadyTitle => '所有设备均已就绪';

  @override
  String get enrollQueueReadyBody =>
      '现在请重启新设备（在 PowerShell 中：Restart-Computer，在命令窗口中：shutdown /r /t 0），并继续 Autopilot 部署。';

  @override
  String get enrollBackgroundNote => '您可以离开此页面。只要应用保持打开，注册就会继续。';

  @override
  String get enrollStateQueued => '队列中';

  @override
  String get enrollStateRunning => '进行中';

  @override
  String get enrollStateReady => '已就绪';

  @override
  String get enrollStateRegistered => '已注册';

  @override
  String get enrollStateAttention => '需要关注';

  @override
  String get enrollStateFailed => '失败';

  @override
  String get enrollStateStopped => '已停止';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return '第 $step 步，共 $total 步：$name';
  }

  @override
  String get enrollHintReady =>
      '请重启设备（PowerShell：Restart-Computer）并继续 Autopilot。';

  @override
  String get enrollHintRegistered => '已注册并配置。未等待部署配置文件。';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return '设备 $serial 已在队列中。';
  }

  @override
  String get msgRecentHoursInvalid => '请输入 1 到 720 之间的整数小时数。';

  @override
  String get recentTitle => '最近注册的设备';

  @override
  String get recentIntro => '在所选时间段内注册到 Intune 的设备，最新的在前。';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes 分钟';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours 小时';
  }

  @override
  String get recentCustom => '自定义';

  @override
  String get recentCustomLabel => '小时数（1–720）';

  @override
  String get recentCustomApply => '显示';

  @override
  String get recentRefresh => '刷新';

  @override
  String recentSummary(Object period, Object count) {
    return '过去 $period内已注册：$count';
  }

  @override
  String get recentEmpty => '此时间段内没有设备注册。';

  @override
  String recentTruncated(Object count) {
    return '仅读取了 $count 台设备。请选择更短的时间段以查看所有设备。';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes 分钟前';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours 小时前';
  }

  @override
  String get recentComplianceOk => '合规';

  @override
  String get recentComplianceNot => '不合规';

  @override
  String get recentComplianceUnknown => '合规性未知';

  @override
  String get recentDetailsTitle => '设备详情';

  @override
  String get recentHardwareLabel => '硬件';

  @override
  String get recentSystemLabel => '操作系统';

  @override
  String get recentEnrolledLabel => '注册时间';

  @override
  String get recentNoAutopilot =>
      '此设备未在 Windows Autopilot 中注册，因此没有来自 Autopilot 的组标记和分配的用户。';

  @override
  String get recentGroupsFailed =>
      '无法读取组。可能缺少 Group.Read.All 权限（请参阅 设置 → 将新设备添加到组）。';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return '这些码会自动变化，默认每秒一次。按此速度，完整一轮 $total 个码大约需要 $seconds 秒。请一直将相机对准屏幕，直到收集完所有部分。';
  }

  @override
  String hashMissingParts(Object parts) {
    return '仍缺少：$parts';
  }

  @override
  String get hashStartOver => '重新开始';

  @override
  String get hashAutoScan => '正在自动扫描：请将相机稳定地对准屏幕。大约每秒检查一张图像。';

  @override
  String get ownAppRegistration => '自有应用注册（可选）';

  @override
  String get ownAppRegistrationHint => '仅当您的组织阻止 Microsoft 客户端时才需要。留空则使用内置客户端。';
}
