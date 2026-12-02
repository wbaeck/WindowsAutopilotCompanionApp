// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get cancel => 'キャンセル';

  @override
  String get tryAgain => '再試行';

  @override
  String get languageTooltip => '言語';

  @override
  String get languageSystem => 'システムの既定';

  @override
  String get demoWorkspaceName => 'デモ ワークスペース';

  @override
  String get noticeDismiss => '閉じる';

  @override
  String get brandLogoLabel => 'Autopilot Companion のロゴ';

  @override
  String get privacyButton => 'プライバシー';

  @override
  String get privacyTitle => 'プライバシーとアプリのデータ';

  @override
  String get privacyBody =>
      'カメラはスキャナー内でのみ使用されます。画像はデバイス上で処理され、Carecon や Microsoft にアップロードされることはありません。Windows のカメラ キャプチャは、デコード後にアプリの一時フォルダーから削除されます。\n\nデバイス識別子、デバイス名、ユーザー割り当ては、要求された管理タスクのために、選択したテナント内の Microsoft Graph と直接やり取りされます。広告や分析用テレメトリはありません。\n\nテナント ID とパブリック クライアント ID はローカルに保存されます。アクセス トークンとデバイス データはメモリ内にのみ保持されます。「アプリ セッションを終了」を選ぶとこれらは削除されますが、Windows やブラウザー内の Microsoft アカウントからはサインアウトされません。\n\n設定で「資格情報を保存」をオンにした場合にのみ、ユーザー名、パスワード、またはクライアント シークレットが、このデバイスのキーチェーンまたはキーストアに暗号化して保存されます。設定でいつでも削除できます。\n\n設定でアプリ ロックをオンにすると、お使いのオペレーティング システムが指紋、顔、またはデバイスの PIN で本人確認を行った後にのみ、アプリが開きます。アプリが生体認証データを受け取ったり保存したりすることはありません。\n\nこのアプリはユーザー アカウントを作成しません。職場または学校アカウントは、組織によって管理および削除されます。Microsoft は、テナントのポリシーに従ってサインインおよび管理イベントを記録する場合があります。';

  @override
  String get privacyLicenses => 'オープン ソース ライセンス';

  @override
  String get privacyClose => '了解';

  @override
  String get loginHeroChip => '事前プロビジョニングを刷新';

  @override
  String get loginHeroTitle => 'スキャン。\n構成。\n展開。';

  @override
  String get loginHeroSubtitle =>
      'ホワイト グローブの QR コードから適切なデバイス構成まで。IT チームのための、わかりやすい 1 つのワークフロー。';

  @override
  String get chipQrBarcode => 'QR とバーコード';

  @override
  String get loginTitle => 'あなたのテナント。\nあなたのワークスペース。';

  @override
  String get loginIntro =>
      'Microsoft の職場または学校アカウントでサインインします。システム ブラウザーで安全に、MFA にも対応しています。';

  @override
  String get tenantIdLabel => 'ディレクトリ (テナント) ID';

  @override
  String get clientIdLabel => 'アプリケーション (クライアント) ID';

  @override
  String get clientSecretNote =>
      'アプリの登録は不要です。アプリは Microsoft のパブリックな Microsoft Graph Command Line Tools クライアントを使用します。パスワードと MFA は Microsoft のページでのみ入力します。クライアント シークレットは入力しないでください。';

  @override
  String get signingIn => 'サインインしています …';

  @override
  String get signInButton => 'Microsoft でサインイン';

  @override
  String get exploreDemo => 'オフライン デモを試す';

  @override
  String get clearConfig => '構成をクリア';

  @override
  String get accountFallback => 'Microsoft アカウント';

  @override
  String get navWorkspace => 'ワークスペース';

  @override
  String get navConnection => '接続';

  @override
  String get endSessionTooltip => 'アプリ セッションを終了 (Windows からはサインアウトされません)';

  @override
  String get demoBanner =>
      'デモ • 架空のデータのみです。Microsoft には接続されません。変更は、このデモ ワークスペースを離れるまでメモリ内にのみ保持されます。';

  @override
  String get metricDevicesLoaded => '読み込んだデバイス';

  @override
  String get metricLoadedMore => '読み込み済み • 続きあり';

  @override
  String get metricOnDevice => 'デバイス上で処理';

  @override
  String get metricOffline => 'オフライン';

  @override
  String get metricDelegated => '委任されたアクセス';

  @override
  String get devicesTitle => 'Autopilot デバイス';

  @override
  String get reloadDevices => 'デバイスを再読み込み';

  @override
  String get searchSerialHint => 'シリアル番号を検索';

  @override
  String get emptyDevicesTitle => 'デバイスが見つかりません';

  @override
  String get emptyDevicesError => 'デバイスを読み込めませんでした';

  @override
  String get emptyDevicesBody =>
      'シリアル番号で検索するか、事前プロビジョニング (ホワイト グローブ) の QR コードをスキャンしてください。';

  @override
  String get noGroupTag => 'グループ タグなし';

  @override
  String get loadMoreDevices => 'さらにデバイスを読み込む';

  @override
  String get heroKicker => '次のクライアントの準備完了';

  @override
  String get heroHeadline => '1 回のスキャンで、\nすべてが適切な場所へ。';

  @override
  String get heroBody =>
      'デバイスを特定し、割り当てを確認し、構成を調整します。\n遠回りのない事前プロビジョニング ワークフローです。';

  @override
  String get scanDeviceCode => 'デバイス コードをスキャン';

  @override
  String get connectionTitle => '接続と透明性';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'テナント: $tenant\nアカウント: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot は、計画されたデバイス名、グループ タグ、Autopilot ユーザーの情報元です。Entra ID と Intune は別々に読み取られます。ここでの変更によって、既に管理されている Windows デバイスの名前が変更されたり、Intune のプライマリ ユーザーが変更されたりすることはありません。\n\n事前プロビジョニングの段階では、Entra と Intune のレコードがまだ存在しない場合があります。アプリがデプロイ、リシール、再起動を開始することはありません。';

  @override
  String get showPrivacyNotice => 'プライバシーに関する通知を表示';

  @override
  String get findDeviceTitle => 'コードからデバイスを検索';

  @override
  String get findDeviceIntro => 'コードによって変更が行われることはありません。現在サインインしているテナントで検索します:';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot ID: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'シリアル番号: $serial';
  }

  @override
  String get notIncluded => '含まれていません';

  @override
  String findTenant(Object tenant) {
    return 'テナント: $tenant';
  }

  @override
  String get findDeviceAction => 'デバイスを検索';

  @override
  String get configureDevice => 'デバイスを構成';

  @override
  String get reloadState => '状態を再読み込み';

  @override
  String get demoDeviceBanner => 'デモ • 実際のデバイスは変更されません。';

  @override
  String get newClient => '新しいクライアント';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => '下書きを破棄しますか?';

  @override
  String get reloadDiscardBody => '再読み込みすると、未保存の入力は破棄されます。';

  @override
  String get leaveDiscardBody => '画面を離れると、未保存の入力は破棄されます。';

  @override
  String get confirmDemo => 'デモに適用';

  @override
  String get confirmChange => '変更を確定';

  @override
  String get reloadedDemo =>
      'デモからデータを再取得しました。クラウドでの変更が反映されるまで時間がかかる場合があります。目標値をご確認ください。';

  @override
  String get reloadedCloud =>
      'Microsoft からデータを再取得しました。クラウドでの変更が反映されるまで時間がかかる場合があります。目標値をご確認ください。';

  @override
  String get saveConfirmTitle => 'Autopilot の構成を変更しますか?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'デバイス: $serial\nAutopilot ID: $id\n\n計画された名前: $oldName → $newName\nグループ タグ: $oldTag → $newTag\n\nこの操作は Autopilot の構成を変更するものであり、既に管理されている Windows デバイスの現在の名前は変更されません。新しいグループ タグにより、プロファイルやグループの割り当てが変わる場合があります。';
  }

  @override
  String get saveDoneDemo => 'デモの変更を適用しました。最新の状態を確認するには再読み込みしてください。';

  @override
  String get saveDoneCloud =>
      'Microsoft が変更要求を受け付けました (HTTP 204)。これは、デプロイやプロファイルに反映されたことを示すものではありません。しばらく待ってから再読み込みしてください。';

  @override
  String get assignRemoveTitle => 'Autopilot の割り当てを削除しますか?';

  @override
  String get assignTitle => 'Autopilot ユーザーを割り当てますか?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'デバイス: $serial\n\n現在: $current\n新規: $next\n\nこの操作で変更されるのは Autopilot ユーザーのみです。Intune のプライマリ ユーザーや Entra デバイスの所有者は変更されません。';
  }

  @override
  String get notAssignedShort => '未割り当て';

  @override
  String get noAssignmentShort => '割り当てなし';

  @override
  String get assignDoneDemo => '割り当て要求をデモに保存しました。再読み込みして状態を確認してください。';

  @override
  String get assignDoneCloud =>
      '割り当て要求が Microsoft に受け付けられました。再読み込みして状態を確認してください。';

  @override
  String get scanNameTitle => 'デバイス名をスキャン';

  @override
  String get useScannedNameTitle => 'スキャンした名前を使用しますか?';

  @override
  String useScannedNameBody(Object name) {
    return '新しい下書き: $name\n\nクラウドはまだ変更されません。';
  }

  @override
  String get autopilotConfigTitle => 'Autopilot の構成';

  @override
  String get autopilotConfigIntro => 'デプロイの目標値です。シリアル番号とハードウェア ID は変更されません。';

  @override
  String get plannedNameLabel => '計画された Windows デバイス名';

  @override
  String get plannedNameHelper => '空欄 = デプロイ プロファイルによる命名';

  @override
  String get scanNameTooltip => 'QR コード/バーコードからデバイス名を読み取る';

  @override
  String get groupTagLabel => 'グループ タグ';

  @override
  String get reviewSave => '変更を確認して保存';

  @override
  String get reloadCloudState => 'クラウドの状態を再読み込み';

  @override
  String get autopilotUserTitle => 'Autopilot ユーザー';

  @override
  String get noDisplayName => '表示名が割り当てられていません';

  @override
  String get noUserAssigned => 'ユーザーが割り当てられていません';

  @override
  String get selectUser => 'ユーザーを選択';

  @override
  String get removeAssignment => '割り当てを削除';

  @override
  String get identityTitle => 'ID と現在の管理状態';

  @override
  String get labelAutopilotId => 'Autopilot ID';

  @override
  String get labelSerialReadOnly => 'シリアル番号 (読み取り専用)';

  @override
  String get labelEnrollmentState => '登録状態';

  @override
  String contextNotLoaded(Object error) {
    return 'Intune/Entra のデータを完全には読み込めませんでした: $error';
  }

  @override
  String get noIntuneRecord =>
      'Intune のレコードがまだないか、リンクされたレコードが削除されました。事前プロビジョニング中は正常な場合があります。';

  @override
  String get labelCurrentName => '現在の名前';

  @override
  String get labelOs => 'オペレーティング システム';

  @override
  String get labelCompliance => 'コンプライアンス';

  @override
  String get labelLastSync => '最終同期';

  @override
  String get labelIntuneUser => 'Intune ユーザー';

  @override
  String get noEntraIdentity => 'Entra のデバイス ID がまだ見つかりません。';

  @override
  String get labelDisplayName => '表示名';

  @override
  String get labelDeviceId => 'デバイス ID';

  @override
  String get labelJoinType => '参加の種類';

  @override
  String get labelEnabled => '有効';

  @override
  String get pickerTitle => 'テナント内のユーザーを検索';

  @override
  String get pickerLabel => '名前または UPN (先頭部分)';

  @override
  String get pickerLimit => '最大 25 件まで表示されます。必要に応じて検索条件を絞り込んでください。';

  @override
  String get pickerSearch => '検索';

  @override
  String get scanCodeTitle => 'コードをスキャン';

  @override
  String get scanNotice =>
      'カメラは、許可した後にのみ起動します。QR コードとバーコードはこのデバイス上でデコードされます。写真はアップロードされず、変更が自動的に適用されることもありません。';

  @override
  String get startCamera => 'カメラを開始';

  @override
  String get captureDecode => '撮影してデコード';

  @override
  String get stopCamera => 'カメラを停止';

  @override
  String get importImage => '画像をインポート';

  @override
  String get manualTitle => 'ハードウェア スキャナーまたは手動入力';

  @override
  String get manualHint => 'USB や Bluetooth のスキャナーはこの欄に入力し、通常は Enter で終了します。';

  @override
  String get codeContentLabel => 'コードの内容';

  @override
  String get codeContentHint => 'シリアル番号、デバイス名、または QR のテキスト';

  @override
  String get useText => 'テキストを使用';

  @override
  String get cameraPreview => 'カメラのプレビュー';

  @override
  String get cameraOff => 'カメラはオフです';

  @override
  String get imageTypeLabel => 'コード画像';

  @override
  String get statusUnauthorized => 'セッションの有効期限が切れました。もう一度サインインしてください。';

  @override
  String get statusForbidden =>
      'アクセス許可がありません。管理者の同意、Intune のロール、ライセンスを確認してください。';

  @override
  String get statusNotFound => 'デバイスが見つかりません。コードと現在のテナントを確認してください。';

  @override
  String get statusConflict => '他の変更と競合しています。デバイスを再読み込みしてください。';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft が要求を制限しています。$seconds 秒後に再試行してください。';
  }

  @override
  String get statusThrottledSoon => 'Microsoft が要求を制限しています。数秒後に再試行してください。';

  @override
  String get statusRejected =>
      'Microsoft Graph が要求を拒否しました。変更を再試行する前に再読み込みしてください。';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' 要求 ID: $requestId';
  }

  @override
  String get msgGuidInvalid => '有効な GUID を入力してください。';

  @override
  String get msgDeviceNameInvalid => '1～15 文字: 英字、数字、ハイフン。数字のみは不可。';

  @override
  String get msgGroupTagTooLong => 'グループ タグは最大 128 文字です。';

  @override
  String get msgNoControlCharacters => '制御文字は使用できません。';

  @override
  String get msgControlCharactersNotAllowed => '制御文字は使用できません。';

  @override
  String get msgScanEmpty => 'コードを入力またはスキャンしてください。';

  @override
  String get msgScanTooLarge => 'コードが大きすぎます (最大 16 KB)。';

  @override
  String get msgPickerQueryTooShort => '2 文字以上入力してください。';

  @override
  String get msgSearchTooShort => '検索するには 2 文字以上入力してください。';

  @override
  String get msgCodeEmptyOrTooLarge => 'コードが空か、大きすぎます (最大 16 KB)。';

  @override
  String get msgMultiBlockUnsupported =>
      '複数ブロックの QR コードはサポートされていません。代わりにシリアル番号をスキャンしてください。';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'デバイス コード内のフィールドが無効です: $field。';
  }

  @override
  String get msgZtdIdInvalid => 'QR コード内の ZtdId が有効な GUID ではありません。';

  @override
  String get msgTenantIdInvalid => 'QR コード内の TenantId が有効な GUID ではありません。';

  @override
  String get msgCodeWithoutIdentifier =>
      'QR コード内に ZtdId、SerialNumber、DeviceName が見つかりません。';

  @override
  String get msgTextCodeInvalid => 'テキスト コードが長すぎるか、制御文字が含まれています。';

  @override
  String get msgUrlRejected => 'Web アドレスはデバイス コードではないため、開かれません。';

  @override
  String get msgJsonInvalid => 'QR コードに有効な JSON が含まれていません。';

  @override
  String get msgJsonObjectRequired => 'デバイス コードには JSON オブジェクトが必要です。';

  @override
  String get msgTenantMismatch => 'この QR コードは別のテナントのものです。要求は送信されませんでした。';

  @override
  String get msgNameOnlyCode =>
      'このコードにはデバイス名しか含まれていません。シリアル番号または事前プロビジョニング コードをスキャンしてください。';

  @override
  String get msgNoNameInCode => 'このコードにデバイス名がありません。名前のラベルをスキャンしてください。';

  @override
  String get msgGuidsRequired => 'テナント ID とクライアント ID は有効な GUID である必要があります。';

  @override
  String get msgInvalidCallback => 'サインインのコールバック アドレスが無効です。';

  @override
  String get msgBrowserNotOpened => 'システム ブラウザーを開けませんでした。';

  @override
  String get msgSignInExpired => 'サインインの有効期限が切れました。';

  @override
  String get msgSignInUnmatched => 'サインインの応答を照合できませんでした。';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft のサインインが拒否されました: $error。テナント、アクセス許可、条件付きアクセスを確認してください。';
  }

  @override
  String get msgNoAuthCode => 'Microsoft から承認コードが返されませんでした。';

  @override
  String get msgSignInDiscarded => 'このサインインは破棄されました。';

  @override
  String msgSignInCancelled(Object code) {
    return 'サインインがキャンセルされたか、ブラウザー エラーが発生しました ($code)。';
  }

  @override
  String get msgSignInNoNetwork => 'サインインに必要なネットワーク接続がありません。';

  @override
  String get msgSignInUnreachable => 'Microsoft のサインインに接続できません。';

  @override
  String get msgSignInTimeout => 'Microsoft のサインインがタイムアウトしました。';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'トークン要求に失敗しました (HTTP $status)。もう一度サインインし、管理者の同意を確認してください。';
  }

  @override
  String get msgTokenInvalid => 'Microsoft からのトークン応答が無効です。';

  @override
  String get msgTokenIncomplete => 'Microsoft からのトークン応答が不完全です。';

  @override
  String get msgSessionExpired => 'セッションの有効期限が切れました。もう一度サインインしてください。';

  @override
  String get msgSessionEnded => 'アプリ セッションは既に終了しています。';

  @override
  String get msgRenewNoNetwork => 'サインインを更新するための接続がありません。';

  @override
  String get msgRenewUnreachable => 'サインイン サービスに接続できません。もう一度お試しください。';

  @override
  String get msgRenewTimeout => 'セッションの更新がタイムアウトしました。';

  @override
  String get msgSignInResponseInvalid => 'サインインの応答が無効でした。もう一度お試しください。';

  @override
  String get msgConfigLoadFailed => '保存された構成を読み込めませんでした。ID をもう一度入力してください。';

  @override
  String get msgConfigSaveFailed => '構成を保存できませんでした。';

  @override
  String get msgConfigDeleteFailed => '保存された構成を削除できませんでした。';

  @override
  String get msgUntrustedEndpoint => '信頼されていない Graph の継続アドレスをブロックしました。';

  @override
  String get msgInvalidDeviceId => 'デバイス ID が無効です。要求は送信されませんでした。';

  @override
  String get msgGraphNoNetwork =>
      'ネットワーク接続がありません。変更は確認されていません。再試行する前に再読み込みしてください。';

  @override
  String get msgGraphUnreachable => 'Graph に接続できません。もう一度保存する前に再読み込みしてください。';

  @override
  String get msgGraphTimeout =>
      'タイムアウトしました。サーバーで既に変更が適用された可能性があります。再読み込みしてください。';

  @override
  String get msgGraphUnreadable => 'Graph の応答を読み取れませんでした。';

  @override
  String get msgGraphUnexpectedFormat =>
      'Microsoft Graph から予期しない形式のデータが返されました。';

  @override
  String get msgDemoDeviceNotFound => 'デモ デバイスが見つかりません。';

  @override
  String get msgConfigChanged => 'その間に構成が変更されました。再読み込みして、下書きをもう一度確認してください。';

  @override
  String get msgAssignmentChanged => 'その間にユーザー割り当てが変更されました。再読み込みしてください。';

  @override
  String get msgNoUsersFound => 'ユーザーが見つかりません。';

  @override
  String get msgImageFormat => 'PNG または JPEG の画像を使用してください。';

  @override
  String get msgImageTooLarge => '画像が無効か、大きすぎます (最大 25 メガピクセル)。';

  @override
  String get msgImageCorrupt => '画像ファイルが破損しているか、サポートされていません。';

  @override
  String get msgImageUnreadable => '画像を読み取れませんでした。';

  @override
  String get msgNoCodeFound =>
      '読み取り可能な QR コードまたはバーコードが見つかりません。近づけて、反射を避けてから、もう一度お試しください。';

  @override
  String get msgCameraNotFound => 'カメラが見つかりません。代わりに画像のインポートを使用してください。';

  @override
  String msgCameraUnavailable(Object code) {
    return 'カメラを使用できません ($code)。';
  }

  @override
  String get msgImageFileTooLarge => '画像が大きすぎます。最大 20 MB です。';

  @override
  String get msgImageFileUnopenable => '画像ファイルを開けませんでした。';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return '画像の選択を使用できません ($code)。';
  }

  @override
  String msgCaptureFailed(Object code) {
    return '撮影に失敗しました ($code)。';
  }

  @override
  String get msgCaptureProcessFailed => '一時的なキャプチャを処理できませんでした。';

  @override
  String get msgCaptureDeleteFailed =>
      '一時的なキャプチャを削除できませんでした。アプリのキャッシュを確認してください。';

  @override
  String get msgFieldRequired => 'この項目は必須です。';

  @override
  String get msgInvalidCredentials => 'ユーザー名またはパスワードが正しくありません。';

  @override
  String get msgMfaRequired =>
      'このアカウントには多要素認証が必要です。代わりに「ユーザー サインイン (ブラウザー)」を使用してください。';

  @override
  String get msgConditionalAccessBlocked =>
      '条件付きアクセス ポリシーによりサインインがブロックされました。「ユーザー サインイン (ブラウザー)」を使用するか、管理者にお問い合わせください。';

  @override
  String get msgConsentRequired =>
      'アプリのアクセス許可に対する同意がありません。管理者に、管理者の同意を付与するよう依頼してください。';

  @override
  String get msgClientSecretInvalid =>
      'クライアント シークレットが無効です。シークレット ID ではなく、シークレットの値を入力してください。';

  @override
  String get msgClientSecretExpired =>
      'クライアント シークレットの有効期限が切れています。アプリの登録で新しいシークレットを作成してください。';

  @override
  String get msgAppNotFound =>
      'このサインイン アプリは、このテナントでは利用できません。管理者に許可を依頼するか、ご自身のアプリの登録でブラウザー サインインを使用してください。';

  @override
  String get msgTenantNotFound =>
      'テナントが見つかりません。テナント ID またはユーザー名のドメインを確認してください。';

  @override
  String get msgUsernameInvalid =>
      'テナントを特定できるよう、ユーザー名を name@company.com の形式で入力してください。';

  @override
  String get msgPublicClientFlowDisabled =>
      'ユーザー名とパスワードを使用するには、アプリの登録で「パブリック クライアント フローを許可する」を有効にしてください。';

  @override
  String get msgCredentialStoreFailed => 'このデバイスで資格情報を安全に保存または読み取ることができませんでした。';

  @override
  String get settingsTitle => '設定';

  @override
  String get settingsTooltip => '設定';

  @override
  String get authSectionTitle => '認証方法';

  @override
  String get authInteractiveTitle => 'ユーザー サインイン (ブラウザー)';

  @override
  String get authInteractiveBody =>
      'システム ブラウザーで Microsoft の職場または学校アカウントを使ってサインインします。MFA と条件付きアクセスに対応しています。推奨。';

  @override
  String get authPasswordTitle => 'ユーザー名とパスワード';

  @override
  String get authPasswordBody =>
      'アプリ内でユーザー名とパスワードを使って直接サインインします。テナント ID やアプリ ID は不要です。テナントはユーザー名から特定されます。';

  @override
  String get authPasswordWarning =>
      'Microsoft はこのフローを推奨していません。アカウントで MFA が必要な場合、アプリは自動的にコードによるサインインに切り替わります。条件付きアクセス ポリシーや組織の設定によりブロックされる場合があり、Microsoft Graph Command Line Tools アプリを許可する必要があります。可能な限りブラウザー サインインを使用してください。';

  @override
  String get authDeviceCodeTitle => 'コードによるユーザー サインイン (MFA)';

  @override
  String get authDeviceCodeBody =>
      '任意のデバイスで、多要素認証 (MFA) を含め、Microsoft の職場または学校アカウントでサインインします。テナント ID やアプリ ID は不要です。テナントはユーザー名から特定されます。';

  @override
  String get authDeviceCodeShort => 'コードでサインイン (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'ユーザー名を入力してください。短いコードが表示されるので、Microsoft のページで多要素認証を含めてサインインします。パスワードをこのアプリに入力することはありません。';

  @override
  String get clientSecretNoteDeviceCode =>
      'パブリックな Microsoft Graph Command Line Tools クライアントを使用します。MFA に対応しています。組織によっては、条件付きアクセスでこのサインイン方法をブロックしている場合があります。';

  @override
  String get signInDeviceCode => 'コードでサインイン';

  @override
  String get deviceCodeDialogTitle => 'コードでサインイン';

  @override
  String deviceCodeInstruction(Object url) {
    return '任意のデバイスで $url を開き、このコードを入力してください。その後サインインし、求められた場合は多要素認証を承認してください。';
  }

  @override
  String get deviceCodeMfaNote => 'このアカウントには多要素認証が必要なため、サインインはコードで続行されます。';

  @override
  String get deviceCodeOpen => 'サインイン ページを開く';

  @override
  String get deviceCodeCopy => 'コードをコピー';

  @override
  String get deviceCodeCopied => 'コードをコピーしました。';

  @override
  String get deviceCodeWaiting => 'サインインの完了をお待ちしています …';

  @override
  String get deviceCodeCodeLabel => 'サインイン コード';

  @override
  String get msgDeviceCodeExpired => 'サインインが完了する前にコードの有効期限が切れました。もう一度お試しください。';

  @override
  String get msgDeviceCodeDeclined => 'サインインが拒否されました。';

  @override
  String get authEnterpriseTitle => 'エンタープライズ アプリ (クライアント シークレット)';

  @override
  String get authEnterpriseBody =>
      'アプリの登録とクライアント シークレットを使い、アプリ自体として接続します。サインイン ユーザーなしで、アプリケーションのアクセス許可を使用します。';

  @override
  String get authEnterpriseWarning =>
      'クライアント シークレットは、アプリ全体へのアクセスを許可します。最小限の特権を持つ専用のアプリの登録を使用し、シークレットを定期的にローテーションし、アプリケーションのアクセス許可に対して管理者の同意を付与してください。';

  @override
  String get credentialsSectionTitle => '資格情報';

  @override
  String get saveCredentialsTitle => 'このデバイスに資格情報を保存';

  @override
  String get saveCredentialsBody =>
      'ユーザー名、パスワード、またはクライアント シークレットをシステムのキーチェーンまたはキーストアに暗号化して保存し、再入力を不要にします。既定ではオフです。';

  @override
  String get savedCredentialsPresent => 'このデバイスに資格情報が保存されています。';

  @override
  String get savedCredentialsNone => '保存されている資格情報はありません。';

  @override
  String get deleteCredentials => '保存した資格情報を削除';

  @override
  String get credentialsDeleted => '保存した資格情報を削除しました。';

  @override
  String get languageSectionTitle => '言語';

  @override
  String authMethodLabel(Object method) {
    return '認証: $method';
  }

  @override
  String get changeAuth => '変更';

  @override
  String get authInteractiveShort => 'ユーザー サインイン';

  @override
  String get authPasswordShort => 'ユーザー名とパスワード';

  @override
  String get authEnterpriseShort => 'エンタープライズ アプリ';

  @override
  String get usernameLabel => 'ユーザー名 (UPN)';

  @override
  String get passwordLabel => 'パスワード';

  @override
  String get clientSecretLabel => 'クライアント シークレットの値';

  @override
  String get showSecret => '表示';

  @override
  String get hideSecret => '非表示';

  @override
  String get loginIntroPassword =>
      'Microsoft の職場または学校アカウントでサインインします。テナントはユーザー名から特定されます。パスワードは Microsoft に直接送信され、設定で保存をオンにした場合にのみ保存されます。';

  @override
  String get loginIntroEnterprise =>
      'エンタープライズ アプリの登録で接続します。クライアント シークレットは Microsoft に直接送信され、設定で保存をオンにした場合にのみ保存されます。';

  @override
  String get clientSecretNotePassword =>
      'Microsoft のパブリックな Microsoft Graph Command Line Tools クライアントを使用するため、アプリの登録は不要です。MFA は使用できません。アプリが受け取るのは委任されたアクセス許可のみです。';

  @override
  String get clientSecretNoteEnterprise =>
      'アプリケーションのアクセス許可と管理者の同意を持つアプリの登録が必要です。アプリはサインイン ユーザーなしで動作します。';

  @override
  String get signInEnterprise => 'エンタープライズ アプリで接続';

  @override
  String enterpriseUser(Object clientId) {
    return 'エンタープライズ アプリ $clientId';
  }

  @override
  String get rememberNote => 'サインインに成功すると、資格情報が安全に保存されます (設定を参照)。';

  @override
  String get msgBiometricUnsupported =>
      'このデバイスには、アプリで使用できる指紋、顔、または画面ロックがありません。';

  @override
  String get msgBiometricNotEnrolled =>
      'このデバイスには指紋、顔、または画面ロックが設定されていません。先にデバイスの設定で設定してください。';

  @override
  String get msgBiometricFailed => '本人確認ができませんでした。もう一度お試しください。';

  @override
  String get msgBiometricLockedOut =>
      '失敗した回数が多すぎます。しばらく待つか、デバイスの PIN でロックを解除してから、もう一度お試しください。';

  @override
  String get appProtectionSectionTitle => 'アプリの保護';

  @override
  String get appLockTitle => '生体認証でロック解除';

  @override
  String get appLockBody =>
      'アプリを開くには、指紋、顔、またはデバイスの PIN が必要です。保存された資格情報は、アプリのロックを解除するまでロックされたままです。';

  @override
  String get appLockEnableReason => 'アプリ ロックをオンにするには、本人確認を行ってください';

  @override
  String get appLockDisableReason => 'アプリ ロックをオフにするには、本人確認を行ってください';

  @override
  String get appLockEnabledNote => 'アプリ ロックはオンです。';

  @override
  String get appLockDisabledNote => 'アプリ ロックはオフです。';

  @override
  String get appLockTimeoutTitle => 'アプリをロックするタイミング';

  @override
  String get lockTimeoutImmediately => 'アプリを離れたらすぐに';

  @override
  String get lockTimeoutOneMinute => '1 分後';

  @override
  String get lockTimeoutFiveMinutes => '5 分後';

  @override
  String get lockTimeoutFifteenMinutes => '15 分後';

  @override
  String get saveCredentialsLockHint =>
      'ヒント: 「アプリの保護」でアプリ ロックをオンにすると、保存された資格情報は、アプリのロックを解除した後にのみ使用できるようになります。';

  @override
  String get lockTitle => 'アプリはロックされています';

  @override
  String get lockBody => 'アプリと保存された資格情報を開くには、本人確認を行ってください。';

  @override
  String get lockUnlockButton => 'ロック解除';

  @override
  String get lockUnlockReason => 'Autopilot Companion App のロックを解除';

  @override
  String get lockResetLink => 'ロックを解除できませんか? アプリをリセット';

  @override
  String get lockResetTitle => 'アプリをリセットしますか?';

  @override
  String get lockResetBody =>
      '保存された資格情報、保存されたテナント ID とアプリ ID が削除され、アプリ ロックがオフになります。言語とサインイン方法は保持されます。';

  @override
  String get lockResetConfirm => 'データを削除してリセット';

  @override
  String get loginAppTitle => 'Microsoft Intune Autopilot 用コンパニオン アプリ';

  @override
  String get loginAppSubtitle =>
      'QR コードまたはバーコードで Windows Autopilot デバイスを検索し、事前プロビジョニング (ホワイト グローブ) の準備を行います: デバイス名、グループ タグ、割り当てられたユーザー。';

  @override
  String get loginRefsTitle => '参考元';

  @override
  String get loginRefsIntro =>
      'Microsoft の Xamarin サンプル アプリの後継で、Power Apps 版のアイデアを加えて拡張しています。';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (Microsoft のサンプル アプリ、アーカイブ済み)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Carecon による独立したアプリです。Microsoft との提携、承認、後援関係はありません。Microsoft、Intune、Windows、Entra は Microsoft グループの商標です。';

  @override
  String get openInBrowser => 'ブラウザーで開く';

  @override
  String get navApps => 'アプリ';

  @override
  String get appsTitle => 'Intune アプリの検索';

  @override
  String get appsIntro =>
      'Intune Management Extension のログに記載されているアプリ ID、またはアプリ名の一部を入力します。たとえば Enrollment Status Page (ESP) が失敗した場合に、ID の背後にあるアプリを確認できます。';

  @override
  String get appsSearchHint => 'アプリ ID またはアプリ名';

  @override
  String get appsSearchAction => 'アプリを検索';

  @override
  String get appsPaste => 'クリップボードから貼り付け';

  @override
  String appsResultCount(Object count) {
    return '結果: $count 件';
  }

  @override
  String get appsEmptyTitle => 'アプリが見つかりません';

  @override
  String get appsEmptyBody =>
      'ID または名前を確認してください。アカウントには Intune アプリを読み取るアクセス許可が必要です。';

  @override
  String get appsIdLabel => 'アプリ ID';

  @override
  String get appsCopyId => 'アプリ ID をコピー';

  @override
  String get appsIdCopied => 'アプリ ID をコピーしました。';

  @override
  String get appsAssigned => '割り当て済み';

  @override
  String get appsNotAssigned => '未割り当て';

  @override
  String appsPublisher(Object publisher) {
    return '発行元: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return '作成日: $date';
  }

  @override
  String appsModified(Object date) {
    return '変更日: $date';
  }

  @override
  String get msgAppQueryInvalid => 'アプリ ID (GUID) か、アプリ名の 2 文字以上を入力してください。';

  @override
  String get msgIntuneAppNotFound => 'この ID の Intune アプリが見つかりませんでした。';

  @override
  String get msgInvalidAppId => 'アプリ ID が無効です。要求は送信されませんでした。';

  @override
  String get groupTagsLoading => 'Intune からグループ タグを読み込んでいます …';

  @override
  String get groupTagsReload => 'グループ タグを再読み込み';

  @override
  String get groupTagHelper =>
      '選択できるのは、Intune で既に使用されているグループ タグのみです。新しいタグには確認が必要です。';

  @override
  String get groupTagAddNew => '新しいグループ タグを追加 …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (新規)';
  }

  @override
  String get groupTagNewTitle => '新しいグループ タグ';

  @override
  String get groupTagNewLabel => '新しいグループ タグの名前';

  @override
  String get groupTagNewContinue => '続行';

  @override
  String get groupTagConfirmTitle => '新しいグループ タグを作成しますか?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '「$tag」は、このテナントのどの Autopilot デバイスでもまだ使用されていません。変更を保存すると作成されます。動的グループや Autopilot の割り当てはタグに依存するため、スペルを確認してください。';
  }

  @override
  String get groupTagConfirmAction => 'タグを作成';

  @override
  String get navEnroll => '登録';

  @override
  String get enrollTitle => '新しいデバイスを登録';

  @override
  String get enrollIntro =>
      'Get-WindowsAutopilotInfo -Online と同様に、ハードウェア ハッシュを使って新品のデバイスを Windows Autopilot に登録し、すべての準備が整うまで待ちます。';

  @override
  String get enrollGuideTitle => '手順';

  @override
  String get enrollStep1Title => '新しいデバイスでコマンド ウィンドウを開く';

  @override
  String get enrollStep1Body =>
      'Windows のセットアップ (OOBE) 中に Shift+F10 を押し、powershell と入力して Enter キーを押します。すでに動作しているデバイスでは、Windows PowerShell を管理者として開きます。';

  @override
  String get enrollStep2Title => 'スクリプトをインストールする';

  @override
  String get enrollStep2Body =>
      '次のコマンドを実行します。ハードウェア ハッシュを QR コードとして表示できる、コミュニティ版の Get-WindowsAutopilotInfo がインストールされます。';

  @override
  String get enrollStep3Title => 'ハードウェア ハッシュを生成する';

  @override
  String get enrollStep3Body =>
      '-QRCode を付けてスクリプトを実行します。ハードウェア ハッシュを読み取り、新しいデバイスの画面に一連の QR コードとして表示します。グループ タグ、プライマリ ユーザー、デバイス名、グループは省略可能なパラメーターで、アプリで選ぶこともできます。';

  @override
  String get enrollStep4Title => 'ハードウェア ハッシュをスキャンする';

  @override
  String get enrollStep4Body =>
      '「ハードウェア ハッシュをスキャン」をタップし、カメラを QR コードに向けます。順序は問いません。Get-WindowsAutopilotInfo の CSV ファイルをインポートしたり、そのテキストを貼り付けたりすることもできます。';

  @override
  String get enrollStep5Title => 'グループ タグ、プライマリ ユーザー、グループを割り当てる';

  @override
  String get enrollStep5Body =>
      'QR コードから読み取った内容を確認し、新しいデバイスのグループ タグ、プライマリ ユーザー、グループを選びます。その後、デバイスをキューに追加します。ほかのデバイスについても、手順 3 から 5 を繰り返します。';

  @override
  String get enrollStep6Title => 'キューを開始して完了まで待つ';

  @override
  String get enrollStep6Body =>
      'キューを開始します。アプリがすべてのデバイスを同時にインポートし、登録されるまで待機して、選択内容を適用します。キューには各デバイスの状態が表示されます。待機をスキップしたり、このページを離れたりしても、アプリを開いたままにしておけば登録は続行されます。通常、数分かかります。';

  @override
  String get enrollStep7Title => '再起動して Autopilot を続行する';

  @override
  String get enrollStep7Body =>
      'キューにデバイスの準備完了と表示されたら、そのデバイスを再起動して Autopilot のデプロイを続行します。';

  @override
  String get enrollCopy => 'コピー';

  @override
  String get enrollCopied => 'クリップボードにコピーしました。';

  @override
  String get enrollScanButton => 'ハッシュをスキャン';

  @override
  String get enrollDemoSample => 'サンプルのハードウェア ハッシュを使用 (デモ)';

  @override
  String get hashScanTitle => 'ハードウェア ハッシュをスキャン';

  @override
  String get hashScanNotice =>
      'カメラを新しいデバイスの QR コードに向けてください。各コードはハードウェア ハッシュの一部です。順序は問わず、重複したコードは無視されます。';

  @override
  String hashProgress(Object received, Object total) {
    return '$total 個中 $received 個目';
  }

  @override
  String get hashWaitingFirst => '最初のコードを待っています …';

  @override
  String get hashImportCsv => 'CSV ファイルをインポート';

  @override
  String get hashCsvTypeLabel => 'CSV またはテキスト ファイル';

  @override
  String get hashManualHint =>
      'または、Get-WindowsAutopilotInfo の CSV テキスト、あるいはコードのテキストを貼り付けます。';

  @override
  String get hashManualLabel => 'ハードウェア ハッシュ データ';

  @override
  String get enrollNewDeviceTitle => '新しいデバイス';

  @override
  String get enrollSerialLabel => 'シリアル番号';

  @override
  String enrollHashLength(Object length) {
    return 'ハードウェア ハッシュ: $length 文字';
  }

  @override
  String get enrollSettingsIntro =>
      'デバイスに設定する内容を選びます。すべて省略可能です。QR コードの値は入力済みです。';

  @override
  String enrollPlannedName(Object name) {
    return '計画されたデバイス名: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'QR コードのグループ タグ「$tag」は、このテナントではまだ使用されていません。';
  }

  @override
  String get enrollTagFromCodeAction => '新しいグループ タグを確認';

  @override
  String enrollPrefillMissing(Object items) {
    return 'このテナントに見つかりません。もう一度選んでください: $items';
  }

  @override
  String get enrollUserTitle => 'プライマリ ユーザー';

  @override
  String get enrollUserNone => 'プライマリ ユーザーなし';

  @override
  String get enrollGroupsTitle => 'グループ';

  @override
  String get enrollGroupsHelp =>
      'デバイスは、登録後にこれらのセキュリティ グループに追加されます。動的メンバーシップのグループは表示されません。';

  @override
  String get enrollNoGroups => 'グループが選択されていません';

  @override
  String get enrollAddGroup => 'グループを追加';

  @override
  String get enrollRemoveGroup => 'グループを削除';

  @override
  String get groupPickerTitle => 'テナント内のグループを検索';

  @override
  String get groupPickerLabel => 'グループ名 (先頭の文字)';

  @override
  String get groupPickerLimit => '最大 25 件まで表示します。必要に応じて検索を絞り込んでください。';

  @override
  String get enrollStart => 'キューに追加';

  @override
  String get enrollConfirmTitle => '登録を開始しますか?';

  @override
  String get enrollConfirmAction => '開始';

  @override
  String get enrollStepCheck => 'デバイスが未登録であることを確認';

  @override
  String get enrollStepImport => 'ハードウェア ハッシュをインポート';

  @override
  String get enrollStepRegister => 'Autopilot への登録を待機';

  @override
  String get enrollStepGroupTag => 'グループ タグと計画されたデバイス名を設定';

  @override
  String get enrollStepUser => 'プライマリ ユーザーを割り当て';

  @override
  String get enrollStepGroups => 'デバイスをグループに追加';

  @override
  String get enrollStepProfile => 'デプロイ プロファイルを待機';

  @override
  String get enrollStatusWaiting => '待機中';

  @override
  String get enrollStatusRunning => '実行中';

  @override
  String get enrollStatusDone => '完了';

  @override
  String get enrollStatusFailed => '失敗';

  @override
  String get enrollStatusSkipped => 'スキップ';

  @override
  String get enrollSkipWait => 'これ以上待たない';

  @override
  String get enrollIncompleteTitle => '登録は問題を残して終了しました';

  @override
  String get enrollIncompleteBody =>
      '確認が必要なデバイスを開き、失敗と表示された手順を確認してください。デバイスはそれでも登録されている可能性があります。残りの作業はデバイス ページで完了できます。';

  @override
  String get enrollOpenDevice => 'デバイス ページを開く';

  @override
  String get enrollWaitAgain => 'プロファイルを再度待機';

  @override
  String get msgHashFormatInvalid =>
      'これは Get-WindowsAutopilotInfo のハードウェア ハッシュ データではありません。';

  @override
  String get msgHashSerialInvalid => 'ハードウェア ハッシュ データのシリアル番号がないか、無効です。';

  @override
  String get msgHashDataInvalid => 'ハードウェア ハッシュが不完全か、有効な Base64 データではありません。';

  @override
  String get msgHashPartInvalid => 'この QR コードは、ハードウェア ハッシュの有効な一部ではありません。';

  @override
  String get msgHashPartsMismatch => 'スキャンした部分が一致しません。最初からもう一度スキャンしてください。';

  @override
  String get msgNoGroupsFound => 'グループが見つかりません。';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'シリアル番号 $serial のデバイスは、すでに Autopilot に登録されています。';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft がハードウェア ハッシュを拒否しました: $error (コード $code)。';
  }

  @override
  String get msgEnrollTimeout =>
      '時間がかかりすぎました。インポートはバックグラウンドで完了する可能性があります。後でデバイス一覧を確認してください。';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'デバイスをグループ「$group」に追加できませんでした。動的グループには直接メンバーを追加できません。';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Entra デバイス オブジェクトがまだ存在しないため、グループを割り当てられませんでした。  グループは後で追加してください。';

  @override
  String get groupAccessTitle => '新しいデバイスをグループに追加';

  @override
  String get groupAccessBody =>
      'ブラウザー サインインでは、アクセス許可 Group.Read.All と GroupMember.ReadWrite.All も要求されます。これらには管理者の同意が必要で、同意がないとサインインはブロックされます。その他のサインイン方法は、アプリの登録のアクセス許可を使用します。';

  @override
  String get navRecent => '最近';

  @override
  String get enrollQueueTitle => '登録キュー';

  @override
  String get enrollQueueIntro =>
      '複数のデバイスをスキャンしてキューに追加し、まとめて開始します。デバイスは並列で登録され、各デバイスの状態をここで確認できます。';

  @override
  String get enrollQueueEmpty => 'キューは空です。デバイスをスキャンして、キューに追加してください。';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial をキューに追加しました。';
  }

  @override
  String get enrollQueueOpen => 'キューを開く';

  @override
  String get enrollQueueStartAll => 'すべて開始';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return '開始するデバイス: $count 台。\n\nハードウェア ハッシュがこのテナントの Windows Autopilot にインポートされ、デバイスは並列で登録されます (同時に最大 $parallel 台)。登録が完了するまで、アプリを開いたままにしてください。';
  }

  @override
  String get enrollWaitProfileTitle => 'デプロイ プロファイルを待機';

  @override
  String get enrollWaitProfileHelp =>
      'オフにすると、デバイスは登録されて選択内容が適用された時点で完了し、デプロイ プロファイルを待機しません。この後に開始する登録に適用されます。';

  @override
  String get enrollSkipWaitAll => 'これ以上待たない (すべてのデバイス)';

  @override
  String get enrollQueueRemove => 'キューから削除';

  @override
  String get enrollQueueRemoveTitle => 'このデバイスをキューから削除しますか?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial をキューから削除します。実行中の登録は停止されます。すでにインポートされたデバイスは、Autopilot に登録されたままになります。';
  }

  @override
  String get enrollQueueRemoveAction => '削除';

  @override
  String get enrollQueueClear => 'すべて削除';

  @override
  String get enrollQueueClearTitle => 'すべてのデバイスをキューから削除しますか?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'キュー内のデバイス: $count 台。実行中の登録は停止されます。すでにインポートされたデバイスは、Autopilot に登録されたままになります。';
  }

  @override
  String get enrollQueueReadyTitle => 'すべてのデバイスの準備が完了しました';

  @override
  String get enrollQueueReadyBody =>
      '新しいデバイスを今すぐ再起動し (PowerShell では: Restart-Computer、コマンド ウィンドウでは: shutdown /r /t 0)、Autopilot のデプロイを続行してください。';

  @override
  String get enrollBackgroundNote =>
      'このページは離れても構いません。アプリを開いたままにしておけば、登録は続行されます。';

  @override
  String get enrollStateQueued => 'キュー内';

  @override
  String get enrollStateRunning => '実行中';

  @override
  String get enrollStateReady => '準備完了';

  @override
  String get enrollStateRegistered => '登録済み';

  @override
  String get enrollStateAttention => '要確認';

  @override
  String get enrollStateFailed => '失敗';

  @override
  String get enrollStateStopped => '停止';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return '手順 $step/$total: $name';
  }

  @override
  String get enrollHintReady =>
      'デバイスを再起動して (PowerShell: Restart-Computer)、Autopilot を続行してください。';

  @override
  String get enrollHintRegistered => '登録と構成が完了しました。デプロイ プロファイルは待機していません。';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'デバイス $serial はすでにキューにあります。';
  }

  @override
  String get msgRecentHoursInvalid => '1 から 720 までの整数で時間数を入力してください。';

  @override
  String get recentTitle => '最近登録されたデバイス';

  @override
  String get recentIntro => '選択した期間に Intune に登録されたデバイスを、新しい順に表示します。';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes 分';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours 時間';
  }

  @override
  String get recentCustom => 'カスタム';

  @override
  String get recentCustomLabel => '時間 (1～720)';

  @override
  String get recentCustomApply => '表示';

  @override
  String get recentRefresh => '更新';

  @override
  String recentSummary(Object period, Object count) {
    return '過去 $period に登録: $count 台';
  }

  @override
  String get recentEmpty => 'この期間に登録されたデバイスはありません。';

  @override
  String recentTruncated(Object count) {
    return '読み取ったデバイスは $count 台のみです。すべてのデバイスを表示するには、期間を短くしてください。';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes 分前';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours 時間前';
  }

  @override
  String get recentComplianceOk => '準拠';

  @override
  String get recentComplianceNot => '非準拠';

  @override
  String get recentComplianceUnknown => 'コンプライアンス不明';

  @override
  String get recentDetailsTitle => 'デバイスの詳細';

  @override
  String get recentHardwareLabel => 'ハードウェア';

  @override
  String get recentSystemLabel => 'オペレーティング システム';

  @override
  String get recentEnrolledLabel => '登録済み';

  @override
  String get recentNoAutopilot =>
      'このデバイスは Windows Autopilot に登録されていないため、Autopilot からのグループ タグと割り当て済みユーザーはありません。';

  @override
  String get recentGroupsFailed =>
      'グループを読み取れませんでした。アクセス許可 Group.Read.All が不足している可能性があります (「設定 → 新しいデバイスをグループに追加」を参照)。';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'コードは自動的に切り替わります (既定では 1 秒ごと)。$total 個のコードが一巡するのに、その速度で約 $seconds 秒かかります。すべてのパートを取得するまで、カメラを画面に向けたままにしてください。';
  }

  @override
  String hashMissingParts(Object parts) {
    return '未取得のパート: $parts';
  }

  @override
  String get hashStartOver => '最初からやり直す';

  @override
  String get hashAutoScan =>
      '自動スキャン中: カメラを画面の前で動かさずに保持してください。約 1 秒ごとに画像が確認されます。';

  @override
  String get ownAppRegistration => '独自のアプリの登録 (省略可能)';

  @override
  String get ownAppRegistrationHint =>
      '組織で Microsoft のクライアントがブロックされている場合にのみ必要です。組み込みのクライアントを使用するには、空のままにしてください。';
}
