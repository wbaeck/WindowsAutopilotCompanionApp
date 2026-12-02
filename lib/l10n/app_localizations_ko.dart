// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get cancel => '취소';

  @override
  String get tryAgain => '다시 시도';

  @override
  String get languageTooltip => '언어';

  @override
  String get languageSystem => '시스템 기본값';

  @override
  String get demoWorkspaceName => '데모 작업 영역';

  @override
  String get noticeDismiss => '닫기';

  @override
  String get brandLogoLabel => 'Autopilot Companion 로고';

  @override
  String get privacyButton => '개인정보 보호';

  @override
  String get privacyTitle => '개인정보 보호 및 앱 데이터';

  @override
  String get privacyBody =>
      '카메라는 스캐너 내에서만 사용됩니다. 이미지는 디바이스에서 처리되며 Carecon 또는 Microsoft로 업로드되지 않습니다. Windows 카메라 캡처는 디코딩 후 임시 앱 폴더에서 삭제됩니다.\n\n디바이스 식별자, 디바이스 이름 및 사용자 할당은 요청하신 관리 작업을 위해 선택한 테넌트의 Microsoft Graph와 직접 교환됩니다. 광고와 분석 원격 분석은 없습니다.\n\n테넌트 ID와 퍼블릭 클라이언트 ID는 로컬에 저장됩니다. 액세스 토큰과 디바이스 데이터는 메모리에만 유지됩니다. \"앱 세션 종료\"를 선택하면 이 정보가 삭제되지만, Windows 또는 브라우저의 Microsoft 계정에서 로그아웃되지는 않습니다.\n\n설정에서 \"자격 증명 저장\"을 켠 경우에만 사용자 이름, 암호 또는 클라이언트 암호가 이 디바이스의 키 체인 또는 키 저장소에 암호화되어 저장됩니다. 설정에서 언제든지 삭제할 수 있습니다.\n\n설정에서 앱 잠금을 켜면 운영 체제가 지문, 얼굴 또는 디바이스 PIN으로 본인을 확인한 후에만 앱이 열립니다. 앱은 생체 인식 데이터를 수신하거나 저장하지 않습니다.\n\n앱은 사용자 계정을 만들지 않습니다. 회사 계정은 소속 조직에서 관리하고 삭제합니다. Microsoft는 테넌트 정책에 따라 로그인 및 관리 이벤트를 기록할 수 있습니다.';

  @override
  String get privacyLicenses => '오픈 소스 라이선스';

  @override
  String get privacyClose => '확인';

  @override
  String get loginHeroChip => '사전 프로비저닝, 새로운 방식';

  @override
  String get loginHeroTitle => '스캔.\n구성.\n배포.';

  @override
  String get loginHeroSubtitle =>
      '화이트 글러브 QR 코드부터 올바른 디바이스 구성까지. IT 팀을 위한 명확한 하나의 워크플로입니다.';

  @override
  String get chipQrBarcode => 'QR 및 바코드';

  @override
  String get loginTitle => '나의 테넌트.\n나의 작업 영역.';

  @override
  String get loginIntro =>
      'Microsoft 회사 계정으로 로그인하십시오. 시스템 브라우저에서 안전하게 로그인하며 MFA를 지원합니다.';

  @override
  String get tenantIdLabel => '디렉터리(테넌트) ID';

  @override
  String get clientIdLabel => '애플리케이션(클라이언트) ID';

  @override
  String get clientSecretNote =>
      '앱 등록이 필요하지 않습니다. 앱은 Microsoft의 퍼블릭 Microsoft Graph Command Line Tools 클라이언트를 사용합니다. 암호와 MFA는 Microsoft 페이지에서만 입력합니다. 클라이언트 암호는 절대 입력하지 마십시오.';

  @override
  String get signingIn => '로그인 중 …';

  @override
  String get signInButton => 'Microsoft로 로그인';

  @override
  String get exploreDemo => '오프라인 데모 체험';

  @override
  String get clearConfig => '구성 지우기';

  @override
  String get accountFallback => 'Microsoft 계정';

  @override
  String get navWorkspace => '작업 영역';

  @override
  String get navConnection => '연결';

  @override
  String get endSessionTooltip => '앱 세션 종료(Windows에서 로그아웃되지 않음)';

  @override
  String get demoBanner =>
      '데모 • 가상 데이터만 사용됩니다. Microsoft에 연결되지 않습니다. 변경 내용은 이 데모 작업 영역을 나갈 때까지 메모리에만 유지됩니다.';

  @override
  String get metricDevicesLoaded => '로드된 디바이스';

  @override
  String get metricLoadedMore => '로드됨 • 더 있음';

  @override
  String get metricOnDevice => '디바이스에서 처리';

  @override
  String get metricOffline => '오프라인';

  @override
  String get metricDelegated => '위임된 액세스';

  @override
  String get devicesTitle => 'Autopilot 디바이스';

  @override
  String get reloadDevices => '디바이스 새로 고침';

  @override
  String get searchSerialHint => '일련 번호 검색';

  @override
  String get emptyDevicesTitle => '디바이스를 찾을 수 없습니다';

  @override
  String get emptyDevicesError => '디바이스를 로드할 수 없습니다';

  @override
  String get emptyDevicesBody =>
      '일련 번호로 검색하거나 사전 프로비저닝(White Glove) QR 코드를 스캔하십시오.';

  @override
  String get noGroupTag => '그룹 태그 없음';

  @override
  String get loadMoreDevices => '디바이스 더 보기';

  @override
  String get heroKicker => '다음 클라이언트 준비 완료';

  @override
  String get heroHeadline => '한 번의 스캔.\n모든 것이 제자리에.';

  @override
  String get heroBody =>
      '디바이스를 식별하고, 할당을 검토하고, 구성을 조정하십시오.\n우회 없는 사전 프로비저닝 워크플로입니다.';

  @override
  String get scanDeviceCode => '디바이스 코드 스캔';

  @override
  String get connectionTitle => '연결 및 투명성';

  @override
  String connectionDetails(Object tenant, Object account) {
    return '테넌트: $tenant\n계정: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot은 계획된 디바이스 이름, 그룹 태그 및 Autopilot 사용자의 원본입니다. Entra ID와 Intune은 별도로 읽습니다. 여기서 변경해도 이미 관리 중인 Windows 디바이스의 이름은 바뀌지 않으며 Intune 주 사용자도 변경되지 않습니다.\n\n사전 프로비저닝 단계에서는 Entra 및 Intune 레코드가 아직 없을 수 있습니다. 앱은 배포, 다시 봉인 또는 다시 시작을 절대 시작하지 않습니다.';

  @override
  String get showPrivacyNotice => '개인정보 보호 정책 보기';

  @override
  String get findDeviceTitle => '코드로 디바이스 찾기';

  @override
  String get findDeviceIntro => '코드로는 어떠한 변경도 수행되지 않습니다. 현재 로그인한 테넌트에서 검색합니다.';

  @override
  String findAutopilotId(Object id) {
    return 'Autopilot ID: $id';
  }

  @override
  String findSerial(Object serial) {
    return '일련 번호: $serial';
  }

  @override
  String get notIncluded => '포함되지 않음';

  @override
  String findTenant(Object tenant) {
    return '테넌트: $tenant';
  }

  @override
  String get findDeviceAction => '디바이스 찾기';

  @override
  String get configureDevice => '디바이스 구성';

  @override
  String get reloadState => '상태 새로 고침';

  @override
  String get demoDeviceBanner => '데모 • 실제 디바이스는 변경되지 않습니다.';

  @override
  String get newClient => '새 클라이언트';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => '초안을 취소하시겠습니까?';

  @override
  String get reloadDiscardBody => '새로 고치면 저장하지 않은 입력 내용이 취소됩니다.';

  @override
  String get leaveDiscardBody => '나가면 저장하지 않은 입력 내용이 취소됩니다.';

  @override
  String get confirmDemo => '데모에 적용';

  @override
  String get confirmChange => '변경 확인';

  @override
  String get reloadedDemo =>
      '데모에서 데이터를 다시 읽었습니다. 클라우드 변경 내용은 지연되어 표시될 수 있습니다. 대상 값을 확인하십시오.';

  @override
  String get reloadedCloud =>
      'Microsoft에서 데이터를 다시 읽었습니다. 클라우드 변경 내용은 지연되어 표시될 수 있습니다. 대상 값을 확인하십시오.';

  @override
  String get saveConfirmTitle => 'Autopilot 구성을 변경하시겠습니까?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return '디바이스: $serial\nAutopilot ID: $id\n\n계획된 이름: $oldName → $newName\n그룹 태그: $oldTag → $newTag\n\n이 작업은 Autopilot 구성을 변경하며, 이미 관리 중인 Windows 디바이스의 현재 이름은 변경하지 않습니다. 새 그룹 태그로 인해 프로파일 및 그룹 할당이 변경될 수 있습니다.';
  }

  @override
  String get saveDoneDemo => '데모 변경이 적용되었습니다. 현재 상태를 보려면 새로 고치십시오.';

  @override
  String get saveDoneCloud =>
      'Microsoft가 변경 요청을 수락했습니다(HTTP 204). 이것이 배포 및 프로파일에 반영되었다는 의미는 아닙니다. 잠시 기다린 후 새로 고치십시오.';

  @override
  String get assignRemoveTitle => 'Autopilot 할당을 제거하시겠습니까?';

  @override
  String get assignTitle => 'Autopilot 사용자를 할당하시겠습니까?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return '디바이스: $serial\n\n현재: $current\n새로운 값: $next\n\n이 작업은 Autopilot 사용자만 변경하며, Intune 주 사용자와 Entra 디바이스 소유자는 변경하지 않습니다.';
  }

  @override
  String get notAssignedShort => '할당되지 않음';

  @override
  String get noAssignmentShort => '할당 없음';

  @override
  String get assignDoneDemo => '할당 요청이 데모에 저장되었습니다. 새로 고쳐 상태를 확인하십시오.';

  @override
  String get assignDoneCloud => 'Microsoft가 할당 요청을 수락했습니다. 새로 고쳐 상태를 확인하십시오.';

  @override
  String get scanNameTitle => '디바이스 이름 스캔';

  @override
  String get useScannedNameTitle => '스캔한 이름을 사용하시겠습니까?';

  @override
  String useScannedNameBody(Object name) {
    return '새 초안: $name\n\n아직 클라우드 변경은 없습니다.';
  }

  @override
  String get autopilotConfigTitle => 'Autopilot 구성';

  @override
  String get autopilotConfigIntro =>
      '배포를 위한 대상 값입니다. 일련 번호와 하드웨어 ID는 변경되지 않습니다.';

  @override
  String get plannedNameLabel => '계획된 Windows 디바이스 이름';

  @override
  String get plannedNameHelper => '비어 있음 = 배포 프로파일에 따라 이름 지정';

  @override
  String get scanNameTooltip => 'QR 코드 / 바코드에서 디바이스 이름 읽기';

  @override
  String get groupTagLabel => '그룹 태그';

  @override
  String get reviewSave => '변경 내용 검토 및 저장';

  @override
  String get reloadCloudState => '클라우드 상태 새로 고침';

  @override
  String get autopilotUserTitle => 'Autopilot 사용자';

  @override
  String get noDisplayName => '할당된 표시 이름 없음';

  @override
  String get noUserAssigned => '할당된 사용자 없음';

  @override
  String get selectUser => '사용자 선택';

  @override
  String get removeAssignment => '할당 제거';

  @override
  String get identityTitle => 'ID 및 현재 관리 상태';

  @override
  String get labelAutopilotId => 'Autopilot ID';

  @override
  String get labelSerialReadOnly => '일련 번호(읽기 전용)';

  @override
  String get labelEnrollmentState => '등록 상태';

  @override
  String contextNotLoaded(Object error) {
    return 'Intune/Entra 데이터를 완전히 로드하지 못했습니다: $error';
  }

  @override
  String get noIntuneRecord =>
      '아직 Intune 레코드가 없거나 연결된 레코드가 삭제되었습니다. 사전 프로비저닝 중에는 정상일 수 있습니다.';

  @override
  String get labelCurrentName => '현재 이름';

  @override
  String get labelOs => '운영 체제';

  @override
  String get labelCompliance => '규정 준수';

  @override
  String get labelLastSync => '마지막 동기화';

  @override
  String get labelIntuneUser => 'Intune 사용자';

  @override
  String get noEntraIdentity => '아직 Entra 디바이스 ID를 찾을 수 없습니다.';

  @override
  String get labelDisplayName => '표시 이름';

  @override
  String get labelDeviceId => '디바이스 ID';

  @override
  String get labelJoinType => '조인 유형';

  @override
  String get labelEnabled => '사용';

  @override
  String get pickerTitle => '테넌트에서 사용자 검색';

  @override
  String get pickerLabel => '이름 또는 UPN(앞부분)';

  @override
  String get pickerLimit => '최대 25개의 결과가 표시됩니다. 필요한 경우 검색 조건을 좁히십시오.';

  @override
  String get pickerSearch => '검색';

  @override
  String get scanCodeTitle => '코드 스캔';

  @override
  String get scanNotice =>
      '카메라는 사용자가 허용한 후에만 시작됩니다. QR 코드와 바코드는 이 디바이스에서 디코딩됩니다. 사진은 업로드되지 않으며 변경 내용은 자동으로 적용되지 않습니다.';

  @override
  String get startCamera => '카메라 시작';

  @override
  String get captureDecode => '캡처 및 디코딩';

  @override
  String get stopCamera => '카메라 중지';

  @override
  String get importImage => '이미지 가져오기';

  @override
  String get manualTitle => '하드웨어 스캐너 또는 수동 입력';

  @override
  String get manualHint => 'USB 및 Bluetooth 스캐너는 이 필드에 입력하며 보통 Enter로 끝납니다.';

  @override
  String get codeContentLabel => '코드 내용';

  @override
  String get codeContentHint => '일련 번호, 디바이스 이름 또는 QR 텍스트';

  @override
  String get useText => '텍스트 사용';

  @override
  String get cameraPreview => '카메라 미리 보기';

  @override
  String get cameraOff => '카메라가 꺼져 있습니다';

  @override
  String get imageTypeLabel => '코드 이미지';

  @override
  String get statusUnauthorized => '세션이 만료되었습니다. 다시 로그인하십시오.';

  @override
  String get statusForbidden => '권한이 없습니다. 관리자 동의, Intune 역할 및 라이선스를 확인하십시오.';

  @override
  String get statusNotFound => '디바이스를 찾을 수 없습니다. 코드와 활성 테넌트를 확인하십시오.';

  @override
  String get statusConflict => '다른 변경 내용과 충돌합니다. 디바이스를 새로 고치십시오.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft가 요청을 제한하고 있습니다. $seconds초 후에 다시 시도하십시오.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft가 요청을 제한하고 있습니다. 잠시 후에 다시 시도하십시오.';

  @override
  String get statusRejected =>
      'Microsoft Graph가 요청을 거부했습니다. 변경을 다시 시도하기 전에 새로 고치십시오.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' 요청 ID: $requestId';
  }

  @override
  String get msgGuidInvalid => '올바른 GUID를 입력하십시오.';

  @override
  String get msgDeviceNameInvalid =>
      '1~15자: 문자, 숫자, 하이픈 사용 가능. 숫자만으로는 구성할 수 없습니다.';

  @override
  String get msgGroupTagTooLong => '그룹 태그는 최대 128자입니다.';

  @override
  String get msgNoControlCharacters => '제어 문자는 사용할 수 없습니다.';

  @override
  String get msgControlCharactersNotAllowed => '제어 문자는 허용되지 않습니다.';

  @override
  String get msgScanEmpty => '코드를 입력하거나 스캔하십시오.';

  @override
  String get msgScanTooLarge => '코드가 너무 큽니다(최대 16KB).';

  @override
  String get msgPickerQueryTooShort => '두 글자 이상 입력하십시오.';

  @override
  String get msgSearchTooShort => '검색하려면 두 글자 이상 입력하십시오.';

  @override
  String get msgCodeEmptyOrTooLarge => '코드가 비어 있거나 너무 큽니다(최대 16KB).';

  @override
  String get msgMultiBlockUnsupported =>
      '여러 블록으로 구성된 QR 코드는 지원되지 않습니다. 대신 일련 번호를 스캔하십시오.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return '디바이스 코드에 잘못된 필드가 있습니다: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'QR 코드의 ZtdId가 올바른 GUID가 아닙니다.';

  @override
  String get msgTenantIdInvalid => 'QR 코드의 TenantId가 올바른 GUID가 아닙니다.';

  @override
  String get msgCodeWithoutIdentifier =>
      'QR 코드에서 ZtdId, SerialNumber 또는 DeviceName을 찾을 수 없습니다.';

  @override
  String get msgTextCodeInvalid => '텍스트 코드가 너무 길거나 제어 문자를 포함하고 있습니다.';

  @override
  String get msgUrlRejected => '웹 주소는 디바이스 코드가 아니므로 열지 않습니다.';

  @override
  String get msgJsonInvalid => 'QR 코드에 올바른 JSON이 없습니다.';

  @override
  String get msgJsonObjectRequired => '디바이스 코드에는 JSON 개체가 있어야 합니다.';

  @override
  String get msgTenantMismatch => '이 QR 코드는 다른 테넌트에 속합니다. 요청이 전송되지 않았습니다.';

  @override
  String get msgNameOnlyCode =>
      '코드에 디바이스 이름만 있습니다. 일련 번호 또는 사전 프로비저닝 코드를 스캔하십시오.';

  @override
  String get msgNoNameInCode => '이 코드에는 디바이스 이름이 없습니다. 이름 레이블을 스캔하십시오.';

  @override
  String get msgGuidsRequired => '테넌트 ID와 클라이언트 ID는 올바른 GUID여야 합니다.';

  @override
  String get msgInvalidCallback => '로그인 콜백 주소가 올바르지 않습니다.';

  @override
  String get msgBrowserNotOpened => '시스템 브라우저를 열 수 없습니다.';

  @override
  String get msgSignInExpired => '로그인이 만료되었습니다.';

  @override
  String get msgSignInUnmatched => '로그인 응답을 일치시킬 수 없습니다.';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft 로그인이 거부되었습니다: $error. 테넌트, 권한 및 조건부 액세스를 확인하십시오.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft가 권한 부여 코드를 반환하지 않았습니다.';

  @override
  String get msgSignInDiscarded => '이 로그인은 취소되었습니다.';

  @override
  String msgSignInCancelled(Object code) {
    return '로그인이 취소되었거나 브라우저 오류가 발생했습니다($code).';
  }

  @override
  String get msgSignInNoNetwork => '로그인을 위한 네트워크 연결이 없습니다.';

  @override
  String get msgSignInUnreachable => 'Microsoft 로그인에 연결할 수 없습니다.';

  @override
  String get msgSignInTimeout => 'Microsoft 로그인 시간이 초과되었습니다.';

  @override
  String msgTokenRequestFailed(Object status) {
    return '토큰 요청에 실패했습니다(HTTP $status). 다시 로그인하고 관리자 동의를 확인하십시오.';
  }

  @override
  String get msgTokenInvalid => 'Microsoft의 토큰 응답이 올바르지 않습니다.';

  @override
  String get msgTokenIncomplete => 'Microsoft의 토큰 응답이 불완전합니다.';

  @override
  String get msgSessionExpired => '세션이 만료되었습니다. 다시 로그인하십시오.';

  @override
  String get msgSessionEnded => '앱 세션이 이미 종료되었습니다.';

  @override
  String get msgRenewNoNetwork => '로그인을 갱신할 연결이 없습니다.';

  @override
  String get msgRenewUnreachable => '로그인 서비스에 연결할 수 없습니다. 다시 시도하십시오.';

  @override
  String get msgRenewTimeout => '세션 갱신 시간이 초과되었습니다.';

  @override
  String get msgSignInResponseInvalid => '로그인 응답이 올바르지 않습니다. 다시 시도하십시오.';

  @override
  String get msgConfigLoadFailed => '저장된 구성을 로드할 수 없습니다. ID를 다시 입력하십시오.';

  @override
  String get msgConfigSaveFailed => '구성을 저장할 수 없습니다.';

  @override
  String get msgConfigDeleteFailed => '저장된 구성을 삭제할 수 없습니다.';

  @override
  String get msgUntrustedEndpoint => '신뢰할 수 없는 Graph 연속 주소를 차단했습니다.';

  @override
  String get msgInvalidDeviceId => '디바이스 ID가 올바르지 않습니다. 요청이 전송되지 않았습니다.';

  @override
  String get msgGraphNoNetwork =>
      '네트워크 연결이 없습니다. 변경 내용이 확인되지 않았습니다. 다시 시도하기 전에 새로 고치십시오.';

  @override
  String get msgGraphUnreachable => 'Graph에 연결할 수 없습니다. 다시 저장하기 전에 새로 고치십시오.';

  @override
  String get msgGraphTimeout =>
      '시간이 초과되었습니다. 서버에서 이미 변경 내용을 적용했을 수 있습니다. 새로 고치십시오.';

  @override
  String get msgGraphUnreadable => 'Graph 응답을 읽을 수 없습니다.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Microsoft Graph에서 예기치 않은 데이터 형식을 받았습니다.';

  @override
  String get msgDemoDeviceNotFound => '데모 디바이스를 찾을 수 없습니다.';

  @override
  String get msgConfigChanged => '그 사이에 구성이 변경되었습니다. 새로 고친 후 초안을 다시 검토하십시오.';

  @override
  String get msgAssignmentChanged => '그 사이에 사용자 할당이 변경되었습니다. 새로 고치십시오.';

  @override
  String get msgNoUsersFound => '사용자를 찾을 수 없습니다.';

  @override
  String get msgImageFormat => 'PNG 또는 JPEG 이미지를 사용하십시오.';

  @override
  String get msgImageTooLarge => '이미지가 올바르지 않거나 너무 큽니다(최대 25메가픽셀).';

  @override
  String get msgImageCorrupt => '이미지 파일이 손상되었거나 지원되지 않습니다.';

  @override
  String get msgImageUnreadable => '이미지를 읽을 수 없습니다.';

  @override
  String get msgNoCodeFound =>
      '읽을 수 있는 QR 코드 또는 바코드를 찾을 수 없습니다. 더 가까이에서 빛 반사를 피해 다시 시도하십시오.';

  @override
  String get msgCameraNotFound => '카메라를 찾을 수 없습니다. 대신 이미지 가져오기를 사용하십시오.';

  @override
  String msgCameraUnavailable(Object code) {
    return '카메라를 사용할 수 없습니다($code).';
  }

  @override
  String get msgImageFileTooLarge => '이미지가 너무 큽니다. 최대 20MB입니다.';

  @override
  String get msgImageFileUnopenable => '이미지 파일을 열 수 없습니다.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return '이미지 선택을 사용할 수 없습니다($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return '캡처에 실패했습니다($code).';
  }

  @override
  String get msgCaptureProcessFailed => '임시 캡처를 처리할 수 없습니다.';

  @override
  String get msgCaptureDeleteFailed => '임시 캡처를 삭제할 수 없습니다. 앱 캐시를 확인하십시오.';

  @override
  String get msgFieldRequired => '이 필드는 필수입니다.';

  @override
  String get msgInvalidCredentials => '사용자 이름 또는 암호가 올바르지 않습니다.';

  @override
  String get msgMfaRequired =>
      '이 계정은 다단계 인증이 필요합니다. 대신 \"사용자 로그인(브라우저)\"을 사용하십시오.';

  @override
  String get msgConditionalAccessBlocked =>
      '조건부 액세스 정책이 로그인을 차단했습니다. \"사용자 로그인(브라우저)\"을 사용하거나 관리자에게 문의하십시오.';

  @override
  String get msgConsentRequired =>
      '앱 권한에 대한 동의가 없습니다. 관리자에게 관리자 동의를 부여하도록 요청하십시오.';

  @override
  String get msgClientSecretInvalid =>
      '클라이언트 암호가 올바르지 않습니다. 암호 ID가 아니라 암호 값을 입력하십시오.';

  @override
  String get msgClientSecretExpired => '클라이언트 암호가 만료되었습니다. 앱 등록에서 새 암호를 만드십시오.';

  @override
  String get msgAppNotFound =>
      '이 테넌트에서 로그인 앱을 사용할 수 없습니다. 관리자에게 허용하도록 요청하거나 자체 앱 등록으로 브라우저 로그인을 사용하십시오.';

  @override
  String get msgTenantNotFound =>
      '테넌트를 찾을 수 없습니다. 테넌트 ID 또는 사용자 이름의 도메인을 확인하십시오.';

  @override
  String get msgUsernameInvalid =>
      '테넌트를 찾을 수 있도록 사용자 이름을 name@company.com 형식으로 입력하십시오.';

  @override
  String get msgPublicClientFlowDisabled =>
      '사용자 이름과 암호를 사용하려면 앱 등록에서 \"퍼블릭 클라이언트 흐름 허용\"을 사용하도록 설정하십시오.';

  @override
  String get msgCredentialStoreFailed =>
      '이 디바이스에서 자격 증명을 안전하게 저장하거나 읽을 수 없습니다.';

  @override
  String get settingsTitle => '설정';

  @override
  String get settingsTooltip => '설정';

  @override
  String get authSectionTitle => '인증 방법';

  @override
  String get authInteractiveTitle => '사용자 로그인(브라우저)';

  @override
  String get authInteractiveBody =>
      '시스템 브라우저에서 Microsoft 회사 계정으로 로그인합니다. MFA와 조건부 액세스를 지원합니다. 권장됩니다.';

  @override
  String get authPasswordTitle => '사용자 이름 및 암호';

  @override
  String get authPasswordBody =>
      '앱에서 사용자 이름과 암호로 직접 로그인합니다. 테넌트 ID나 앱 ID는 필요하지 않습니다. 테넌트는 사용자 이름에서 확인됩니다.';

  @override
  String get authPasswordWarning =>
      'Microsoft는 이 흐름을 권장하지 않습니다. 계정에 MFA가 필요한 경우 앱은 자동으로 코드 로그인으로 이어서 진행합니다. 조건부 액세스 정책이나 조직에서 차단할 수 있으며, Microsoft Graph Command Line Tools 앱이 허용되어야 합니다. 가능하면 브라우저 로그인을 사용하십시오.';

  @override
  String get authDeviceCodeTitle => '코드를 사용한 사용자 로그인(MFA)';

  @override
  String get authDeviceCodeBody =>
      '다단계 인증(MFA)을 포함하여 어떤 디바이스에서든 Microsoft 회사 계정으로 로그인합니다. 테넌트 ID나 앱 ID는 필요하지 않습니다. 테넌트는 사용자 이름에서 확인됩니다.';

  @override
  String get authDeviceCodeShort => '코드로 로그인(MFA)';

  @override
  String get loginIntroDeviceCode =>
      '사용자 이름을 입력하십시오. 짧은 코드가 표시되며, Microsoft 페이지에서 다단계 인증을 포함하여 로그인합니다. 암호는 이 앱에 입력하지 않습니다.';

  @override
  String get clientSecretNoteDeviceCode =>
      '퍼블릭 Microsoft Graph Command Line Tools 클라이언트를 사용합니다. MFA를 지원합니다. 일부 조직에서는 조건부 액세스로 이 로그인 방법을 차단합니다.';

  @override
  String get signInDeviceCode => '코드로 로그인';

  @override
  String get deviceCodeDialogTitle => '코드로 로그인';

  @override
  String deviceCodeInstruction(Object url) {
    return '아무 디바이스에서 $url을(를) 열고 이 코드를 입력하십시오. 그런 다음 로그인하고 요청 시 다단계 인증을 승인하십시오.';
  }

  @override
  String get deviceCodeMfaNote => '이 계정은 다단계 인증이 필요하므로 코드로 로그인을 계속합니다.';

  @override
  String get deviceCodeOpen => '로그인 페이지 열기';

  @override
  String get deviceCodeCopy => '코드 복사';

  @override
  String get deviceCodeCopied => '코드를 복사했습니다.';

  @override
  String get deviceCodeWaiting => '로그인이 완료되기를 기다리는 중 …';

  @override
  String get deviceCodeCodeLabel => '로그인 코드';

  @override
  String get msgDeviceCodeExpired => '로그인을 완료하기 전에 코드가 만료되었습니다. 다시 시도하십시오.';

  @override
  String get msgDeviceCodeDeclined => '로그인이 거부되었습니다.';

  @override
  String get authEnterpriseTitle => '엔터프라이즈 앱(클라이언트 암호)';

  @override
  String get authEnterpriseBody =>
      '앱 등록과 클라이언트 암호로 앱 자체로 연결합니다. 로그인한 사용자 없이 애플리케이션 권한을 사용합니다.';

  @override
  String get authEnterpriseWarning =>
      '클라이언트 암호는 앱 전체에 대한 액세스 권한을 부여합니다. 최소 권한이 부여된 전용 앱 등록을 사용하고, 암호를 정기적으로 교체하며, 애플리케이션 권한에 대해 관리자 동의를 부여하십시오.';

  @override
  String get credentialsSectionTitle => '자격 증명';

  @override
  String get saveCredentialsTitle => '이 디바이스에 자격 증명 저장';

  @override
  String get saveCredentialsBody =>
      '다시 입력하지 않아도 되도록 사용자 이름, 암호 또는 클라이언트 암호를 시스템 키 체인 또는 키 저장소에 암호화하여 저장합니다. 기본적으로 꺼져 있습니다.';

  @override
  String get savedCredentialsPresent => '이 디바이스에 자격 증명이 저장되어 있습니다.';

  @override
  String get savedCredentialsNone => '저장된 자격 증명이 없습니다.';

  @override
  String get deleteCredentials => '저장된 자격 증명 삭제';

  @override
  String get credentialsDeleted => '저장된 자격 증명을 삭제했습니다.';

  @override
  String get languageSectionTitle => '언어';

  @override
  String authMethodLabel(Object method) {
    return '인증: $method';
  }

  @override
  String get changeAuth => '변경';

  @override
  String get authInteractiveShort => '사용자 로그인';

  @override
  String get authPasswordShort => '사용자 이름 및 암호';

  @override
  String get authEnterpriseShort => '엔터프라이즈 앱';

  @override
  String get usernameLabel => '사용자 이름(UPN)';

  @override
  String get passwordLabel => '암호';

  @override
  String get clientSecretLabel => '클라이언트 암호 값';

  @override
  String get showSecret => '표시';

  @override
  String get hideSecret => '숨기기';

  @override
  String get loginIntroPassword =>
      'Microsoft 회사 계정으로 로그인하십시오. 테넌트는 사용자 이름에서 확인됩니다. 암호는 Microsoft로 직접 전송되며, 설정에서 저장을 켠 경우에만 저장됩니다.';

  @override
  String get loginIntroEnterprise =>
      '엔터프라이즈 앱 등록으로 연결하십시오. 클라이언트 암호는 Microsoft로 직접 전송되며, 설정에서 저장을 켠 경우에만 저장됩니다.';

  @override
  String get clientSecretNotePassword =>
      'Microsoft의 퍼블릭 Microsoft Graph Command Line Tools 클라이언트를 사용하므로 앱 등록이 필요하지 않습니다. MFA는 지원되지 않습니다. 앱은 위임된 권한만 받습니다.';

  @override
  String get clientSecretNoteEnterprise =>
      '애플리케이션 권한과 관리자 동의가 있는 앱 등록이 필요합니다. 앱은 로그인한 사용자 없이 작동합니다.';

  @override
  String get signInEnterprise => '엔터프라이즈 앱으로 연결';

  @override
  String enterpriseUser(Object clientId) {
    return '엔터프라이즈 앱 $clientId';
  }

  @override
  String get rememberNote => '로그인에 성공하면 자격 증명이 안전하게 저장됩니다(설정 참조).';

  @override
  String get msgBiometricUnsupported =>
      '이 디바이스에는 앱에서 사용할 수 있는 지문, 얼굴 또는 화면 잠금이 없습니다.';

  @override
  String get msgBiometricNotEnrolled =>
      '이 디바이스에 지문, 얼굴 또는 화면 잠금이 설정되어 있지 않습니다. 먼저 디바이스 설정에서 설정하십시오.';

  @override
  String get msgBiometricFailed => '본인 확인에 실패했습니다. 다시 시도하십시오.';

  @override
  String get msgBiometricLockedOut =>
      '실패한 시도가 너무 많습니다. 잠시 기다리거나 디바이스 PIN으로 잠금을 해제한 후 다시 시도하십시오.';

  @override
  String get appProtectionSectionTitle => '앱 보호';

  @override
  String get appLockTitle => '생체 인식으로 잠금 해제';

  @override
  String get appLockBody =>
      '앱을 열려면 지문, 얼굴 또는 디바이스 PIN이 필요합니다. 저장된 자격 증명은 앱 잠금을 해제할 때까지 잠겨 있습니다.';

  @override
  String get appLockEnableReason => '앱 잠금을 켜려면 본인을 확인하십시오';

  @override
  String get appLockDisableReason => '앱 잠금을 끄려면 본인을 확인하십시오';

  @override
  String get appLockEnabledNote => '앱 잠금이 켜져 있습니다.';

  @override
  String get appLockDisabledNote => '앱 잠금이 꺼져 있습니다.';

  @override
  String get appLockTimeoutTitle => '앱 잠금';

  @override
  String get lockTimeoutImmediately => '앱을 나가면 즉시';

  @override
  String get lockTimeoutOneMinute => '1분 후';

  @override
  String get lockTimeoutFiveMinutes => '5분 후';

  @override
  String get lockTimeoutFifteenMinutes => '15분 후';

  @override
  String get saveCredentialsLockHint =>
      '팁: 저장된 자격 증명을 앱 잠금 해제 후에만 사용할 수 있도록 \"앱 보호\"에서 앱 잠금을 켜십시오.';

  @override
  String get lockTitle => '앱이 잠겨 있습니다';

  @override
  String get lockBody => '앱과 저장된 자격 증명을 열려면 본인을 확인하십시오.';

  @override
  String get lockUnlockButton => '잠금 해제';

  @override
  String get lockUnlockReason => 'Autopilot Companion 앱 잠금 해제';

  @override
  String get lockResetLink => '잠금을 해제할 수 없나요? 앱 초기화';

  @override
  String get lockResetTitle => '앱을 초기화하시겠습니까?';

  @override
  String get lockResetBody =>
      '저장된 자격 증명과 저장된 테넌트 및 앱 ID가 삭제되고 앱 잠금이 꺼집니다. 언어와 로그인 방법은 유지됩니다.';

  @override
  String get lockResetConfirm => '데이터 삭제 및 초기화';

  @override
  String get loginAppTitle => 'Microsoft Intune Autopilot용 컴패니언 앱';

  @override
  String get loginAppSubtitle =>
      'QR 코드 또는 바코드로 Windows Autopilot 디바이스를 찾고 사전 프로비저닝(화이트 글러브)을 준비합니다: 디바이스 이름, 그룹 태그 및 할당된 사용자.';

  @override
  String get loginRefsTitle => '참고 자료';

  @override
  String get loginRefsIntro =>
      'Microsoft의 Xamarin 샘플 앱의 후속 앱이며 Power Apps 버전의 아이디어로 확장되었습니다.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion(Microsoft 샘플 앱, 보관됨)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App(Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Carecon의 독립 앱입니다. Microsoft와 제휴, 보증 또는 후원 관계가 없습니다. Microsoft, Intune, Windows 및 Entra는 Microsoft 그룹 회사의 상표입니다.';

  @override
  String get openInBrowser => '브라우저에서 열기';

  @override
  String get navApps => '앱';

  @override
  String get appsTitle => 'Intune 앱 조회';

  @override
  String get appsIntro =>
      'Intune Management Extension 로그의 앱 ID 또는 앱 이름의 일부를 입력하십시오. 예를 들어 Enrollment Status Page(ESP)가 실패할 때 ID에 해당하는 앱을 확인할 수 있습니다.';

  @override
  String get appsSearchHint => '앱 ID 또는 앱 이름';

  @override
  String get appsSearchAction => '앱 검색';

  @override
  String get appsPaste => '클립보드에서 붙여넣기';

  @override
  String appsResultCount(Object count) {
    return '결과: $count';
  }

  @override
  String get appsEmptyTitle => '앱을 찾을 수 없습니다';

  @override
  String get appsEmptyBody =>
      'ID 또는 이름을 확인하십시오. 계정에 Intune 앱을 읽을 수 있는 권한이 필요합니다.';

  @override
  String get appsIdLabel => '앱 ID';

  @override
  String get appsCopyId => '앱 ID 복사';

  @override
  String get appsIdCopied => '앱 ID를 복사했습니다.';

  @override
  String get appsAssigned => '할당됨';

  @override
  String get appsNotAssigned => '할당되지 않음';

  @override
  String appsPublisher(Object publisher) {
    return '게시자: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return '생성: $date';
  }

  @override
  String appsModified(Object date) {
    return '수정: $date';
  }

  @override
  String get msgAppQueryInvalid => '앱 ID(GUID) 또는 앱 이름의 두 글자 이상을 입력하십시오.';

  @override
  String get msgIntuneAppNotFound => '이 ID의 Intune 앱을 찾을 수 없습니다.';

  @override
  String get msgInvalidAppId => '앱 ID가 올바르지 않습니다. 요청이 전송되지 않았습니다.';

  @override
  String get groupTagsLoading => 'Intune에서 그룹 태그를 로드하는 중 …';

  @override
  String get groupTagsReload => '그룹 태그 새로 고침';

  @override
  String get groupTagHelper =>
      'Intune에서 이미 사용 중인 그룹 태그만 선택할 수 있습니다. 새 태그는 확인이 필요합니다.';

  @override
  String get groupTagAddNew => '새 그룹 태그 추가 …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag(새로 만들기)';
  }

  @override
  String get groupTagNewTitle => '새 그룹 태그';

  @override
  String get groupTagNewLabel => '새 그룹 태그 이름';

  @override
  String get groupTagNewContinue => '계속';

  @override
  String get groupTagConfirmTitle => '새 그룹 태그를 만드시겠습니까?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag”은(는) 이 테넌트의 어떤 Autopilot 디바이스에서도 아직 사용되지 않습니다. 변경 내용을 저장할 때 만들어집니다. 동적 그룹과 Autopilot 할당이 태그에 따라 달라지므로 철자를 확인하십시오.';
  }

  @override
  String get groupTagConfirmAction => '태그 만들기';

  @override
  String get navEnroll => '등록';

  @override
  String get enrollTitle => '새 디바이스 등록';

  @override
  String get enrollIntro =>
      'Get-WindowsAutopilotInfo -Online처럼 하드웨어 해시를 사용하여 새 디바이스를 Windows Autopilot에 등록하고, 모든 준비가 끝날 때까지 기다립니다.';

  @override
  String get enrollGuideTitle => '단계별 안내';

  @override
  String get enrollStep1Title => '새 디바이스에서 명령 창 열기';

  @override
  String get enrollStep1Body =>
      'Windows 설정(OOBE) 중에 Shift+F10을 누른 다음 powershell을 입력하고 Enter를 누릅니다. 이미 실행 중인 디바이스에서는 Windows PowerShell을 관리자 권한으로 엽니다.';

  @override
  String get enrollStep2Title => '스크립트 설치';

  @override
  String get enrollStep2Body =>
      '이 명령을 실행합니다. 하드웨어 해시를 QR 코드로 표시할 수 있는 Get-WindowsAutopilotInfo의 커뮤니티 버전이 설치됩니다.';

  @override
  String get enrollStep3Title => '하드웨어 해시 생성';

  @override
  String get enrollStep3Body =>
      '-QRCode 옵션으로 스크립트를 실행합니다. 하드웨어 해시를 읽어 새 디바이스 화면에 일련의 QR 코드로 표시합니다. 그룹 태그, 주 사용자, 디바이스 이름 및 그룹은 선택적 매개 변수이며 앱에서 선택할 수도 있습니다.';

  @override
  String get enrollStep4Title => '하드웨어 해시 스캔';

  @override
  String get enrollStep4Body =>
      '“하드웨어 해시 스캔”을 누르고 카메라를 QR 코드에 향하게 합니다. 순서는 상관없습니다. Get-WindowsAutopilotInfo의 CSV 파일을 가져오거나 해당 텍스트를 붙여넣을 수도 있습니다.';

  @override
  String get enrollStep5Title => '그룹 태그, 주 사용자 및 그룹 할당';

  @override
  String get enrollStep5Body =>
      'QR 코드에서 읽어 온 내용을 확인하고 새 디바이스의 그룹 태그, 주 사용자 및 그룹을 선택합니다. 그런 다음 디바이스를 대기열에 추가합니다. 다른 디바이스도 3~5단계를 반복합니다.';

  @override
  String get enrollStep6Title => '대기열을 시작하고 완료될 때까지 대기';

  @override
  String get enrollStep6Body =>
      '대기열을 시작합니다. 앱이 모든 디바이스를 동시에 가져오고, 등록될 때까지 기다린 다음 선택한 내용을 적용합니다. 대기열에서 각 디바이스의 상태를 확인할 수 있습니다. 대기를 건너뛰거나 페이지를 나가도 앱이 열려 있는 동안에는 등록이 계속됩니다. 보통 몇 분 정도 걸립니다.';

  @override
  String get enrollStep7Title => '다시 시작하고 Autopilot 계속 진행';

  @override
  String get enrollStep7Body =>
      '대기열에 디바이스가 준비되었다고 표시되면 해당 디바이스를 다시 시작하고 Autopilot 배포를 계속 진행합니다.';

  @override
  String get enrollCopy => '복사';

  @override
  String get enrollCopied => '클립보드에 복사했습니다.';

  @override
  String get enrollScanButton => '하드웨어 해시 스캔';

  @override
  String get enrollDemoSample => '샘플 하드웨어 해시 사용(데모)';

  @override
  String get hashScanTitle => '하드웨어 해시 스캔';

  @override
  String get hashScanNotice =>
      '카메라를 새 디바이스의 QR 코드에 향하게 하십시오. 각 코드는 하드웨어 해시의 일부입니다. 순서는 상관없으며 반복된 코드는 무시됩니다.';

  @override
  String hashProgress(Object received, Object total) {
    return '$total개 중 $received번째 부분';
  }

  @override
  String get hashWaitingFirst => '첫 번째 코드를 기다리는 중 …';

  @override
  String get hashImportCsv => 'CSV 파일 가져오기';

  @override
  String get hashCsvTypeLabel => 'CSV 또는 텍스트 파일';

  @override
  String get hashManualHint =>
      '또는 Get-WindowsAutopilotInfo의 CSV 텍스트나 코드의 텍스트를 붙여넣으십시오.';

  @override
  String get hashManualLabel => '하드웨어 해시 데이터';

  @override
  String get enrollNewDeviceTitle => '새 디바이스';

  @override
  String get enrollSerialLabel => '일련 번호';

  @override
  String enrollHashLength(Object length) {
    return '하드웨어 해시: $length자';
  }

  @override
  String get enrollSettingsIntro =>
      '디바이스에 적용할 항목을 선택하십시오. 모두 선택 사항입니다. QR 코드의 값은 이미 입력되어 있습니다.';

  @override
  String enrollPlannedName(Object name) {
    return '계획된 디바이스 이름: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'QR 코드의 그룹 태그 “$tag”은(는) 이 테넌트에서 아직 사용되지 않습니다.';
  }

  @override
  String get enrollTagFromCodeAction => '새 그룹 태그 검토';

  @override
  String enrollPrefillMissing(Object items) {
    return '이 테넌트에서 찾을 수 없습니다. 다시 선택하십시오: $items';
  }

  @override
  String get enrollUserTitle => '주 사용자';

  @override
  String get enrollUserNone => '주 사용자 없음';

  @override
  String get enrollGroupsTitle => '그룹';

  @override
  String get enrollGroupsHelp =>
      '디바이스가 등록되면 이 보안 그룹에 추가됩니다. 동적 멤버십 그룹은 제공되지 않습니다.';

  @override
  String get enrollNoGroups => '선택한 그룹 없음';

  @override
  String get enrollAddGroup => '그룹 추가';

  @override
  String get enrollRemoveGroup => '그룹 제거';

  @override
  String get groupPickerTitle => '테넌트에서 그룹 검색';

  @override
  String get groupPickerLabel => '그룹 이름(접두사)';

  @override
  String get groupPickerLimit => '최대 25개 결과입니다. 필요하면 검색 범위를 좁히십시오.';

  @override
  String get enrollStart => '대기열에 추가';

  @override
  String get enrollConfirmTitle => '등록을 시작하시겠습니까?';

  @override
  String get enrollConfirmAction => '시작';

  @override
  String get enrollStepCheck => '디바이스가 아직 등록되지 않았는지 확인';

  @override
  String get enrollStepImport => '하드웨어 해시 가져오기';

  @override
  String get enrollStepRegister => 'Autopilot 등록 대기';

  @override
  String get enrollStepGroupTag => '그룹 태그 및 계획된 디바이스 이름 설정';

  @override
  String get enrollStepUser => '주 사용자 할당';

  @override
  String get enrollStepGroups => '디바이스를 그룹에 추가';

  @override
  String get enrollStepProfile => '배포 프로파일 대기';

  @override
  String get enrollStatusWaiting => '대기 중';

  @override
  String get enrollStatusRunning => '실행 중';

  @override
  String get enrollStatusDone => '완료';

  @override
  String get enrollStatusFailed => '실패';

  @override
  String get enrollStatusSkipped => '건너뜀';

  @override
  String get enrollSkipWait => '더 이상 기다리지 않기';

  @override
  String get enrollIncompleteTitle => '문제와 함께 등록이 끝났습니다';

  @override
  String get enrollIncompleteBody =>
      '주의가 필요한 디바이스를 열고 실패로 표시된 단계를 확인하십시오. 디바이스가 이미 등록되었을 수도 있으며, 나머지는 디바이스 페이지에서 마칠 수 있습니다.';

  @override
  String get enrollOpenDevice => '디바이스 페이지 열기';

  @override
  String get enrollWaitAgain => '프로파일 다시 대기';

  @override
  String get msgHashFormatInvalid =>
      'Get-WindowsAutopilotInfo의 하드웨어 해시 데이터가 아닙니다.';

  @override
  String get msgHashSerialInvalid => '하드웨어 해시 데이터의 일련 번호가 없거나 올바르지 않습니다.';

  @override
  String get msgHashDataInvalid => '하드웨어 해시가 불완전하거나 올바른 Base64 데이터가 아닙니다.';

  @override
  String get msgHashPartInvalid => '이 QR 코드는 하드웨어 해시의 올바른 일부가 아닙니다.';

  @override
  String get msgHashPartsMismatch => '스캔한 부분이 서로 맞지 않습니다. 처음부터 다시 스캔하십시오.';

  @override
  String get msgNoGroupsFound => '그룹을 찾을 수 없습니다.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return '일련 번호가 $serial인 디바이스가 이미 Autopilot에 등록되어 있습니다.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft가 하드웨어 해시를 거부했습니다: $error(코드 $code).';
  }

  @override
  String get msgEnrollTimeout =>
      '시간이 너무 오래 걸렸습니다. 가져오기가 백그라운드에서 계속 완료될 수 있으니 나중에 디바이스 목록을 확인하십시오.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return '디바이스를 “$group” 그룹에 추가할 수 없습니다. 동적 그룹에는 멤버를 직접 추가할 수 없습니다.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Entra 디바이스 개체가 아직 없으므로 그룹을 할당할 수 없습니다.   나중에 그룹을 추가하십시오.';

  @override
  String get groupAccessTitle => '새 디바이스를 그룹에 추가';

  @override
  String get groupAccessBody =>
      '브라우저 로그인에서는 Group.Read.All 및 GroupMember.ReadWrite.All 권한도 요청합니다. 이 권한에는 관리자 동의가 필요하며, 동의가 없으면 로그인이 차단됩니다. 다른 로그인 방법은 앱 등록의 권한을 사용합니다.';

  @override
  String get navRecent => '최근';

  @override
  String get enrollQueueTitle => '등록 대기열';

  @override
  String get enrollQueueIntro =>
      '여러 디바이스를 스캔하여 대기열에 추가한 다음 한꺼번에 시작합니다. 디바이스는 병렬로 등록되며 각 디바이스의 상태를 여기에서 확인할 수 있습니다.';

  @override
  String get enrollQueueEmpty => '대기열이 비어 있습니다. 디바이스를 스캔하여 대기열에 추가하십시오.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial을(를) 대기열에 추가했습니다.';
  }

  @override
  String get enrollQueueOpen => '대기열 열기';

  @override
  String get enrollQueueStartAll => '모두 시작';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return '시작할 디바이스: $count대\n\n하드웨어 해시를 이 테넌트의 Windows Autopilot으로 가져오고 디바이스를 병렬로 등록합니다(동시에 최대 $parallel대). 등록이 끝날 때까지 앱을 열어 두어야 합니다.';
  }

  @override
  String get enrollWaitProfileTitle => '배포 프로파일 대기';

  @override
  String get enrollWaitProfileHelp =>
      '끄면 디바이스가 등록되고 선택한 내용이 적용되는 즉시 배포 프로파일을 기다리지 않고 완료됩니다. 이후에 시작하는 등록에 적용됩니다.';

  @override
  String get enrollSkipWaitAll => '더 이상 기다리지 않기(모든 디바이스)';

  @override
  String get enrollQueueRemove => '대기열에서 제거';

  @override
  String get enrollQueueRemoveTitle => '이 디바이스를 대기열에서 제거하시겠습니까?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial을(를) 대기열에서 제거합니다. 진행 중인 등록은 중지됩니다. 이미 가져온 디바이스는 Autopilot에 등록된 상태로 남습니다.';
  }

  @override
  String get enrollQueueRemoveAction => '제거';

  @override
  String get enrollQueueClear => '모두 제거';

  @override
  String get enrollQueueClearTitle => '모든 디바이스를 대기열에서 제거하시겠습니까?';

  @override
  String enrollQueueClearBody(Object count) {
    return '대기열의 디바이스: $count대. 진행 중인 등록은 중지됩니다. 이미 가져온 디바이스는 Autopilot에 등록된 상태로 남습니다.';
  }

  @override
  String get enrollQueueReadyTitle => '모든 디바이스가 준비되었습니다';

  @override
  String get enrollQueueReadyBody =>
      '이제 새 디바이스를 다시 시작하고(PowerShell에서: Restart-Computer, 명령 창에서: shutdown /r /t 0) Autopilot 배포를 계속 진행하십시오.';

  @override
  String get enrollBackgroundNote => '이 페이지를 나가도 됩니다. 앱이 열려 있는 동안에는 등록이 계속됩니다.';

  @override
  String get enrollStateQueued => '대기열에 있음';

  @override
  String get enrollStateRunning => '진행 중';

  @override
  String get enrollStateReady => '준비됨';

  @override
  String get enrollStateRegistered => '등록됨';

  @override
  String get enrollStateAttention => '주의 필요';

  @override
  String get enrollStateFailed => '실패';

  @override
  String get enrollStateStopped => '중지됨';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return '$total단계 중 $step단계: $name';
  }

  @override
  String get enrollHintReady =>
      '디바이스를 다시 시작하고(PowerShell: Restart-Computer) Autopilot을 계속 진행하십시오.';

  @override
  String get enrollHintRegistered => '등록 및 구성이 완료되었습니다. 배포 프로파일은 기다리지 않았습니다.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return '디바이스 $serial은(는) 이미 대기열에 있습니다.';
  }

  @override
  String get msgRecentHoursInvalid => '1에서 720 사이의 정수로 시간을 입력하십시오.';

  @override
  String get recentTitle => '최근 등록된 디바이스';

  @override
  String get recentIntro => '선택한 기간에 Intune에 등록된 디바이스를 최신순으로 표시합니다.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes분';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours시간';
  }

  @override
  String get recentCustom => '사용자 지정';

  @override
  String get recentCustomLabel => '시간(1~720)';

  @override
  String get recentCustomApply => '표시';

  @override
  String get recentRefresh => '새로 고침';

  @override
  String recentSummary(Object period, Object count) {
    return '최근 $period 동안 등록: $count대';
  }

  @override
  String get recentEmpty => '이 기간에 등록된 디바이스가 없습니다.';

  @override
  String recentTruncated(Object count) {
    return '디바이스 $count대만 읽었습니다. 모든 디바이스를 보려면 더 짧은 기간을 선택하십시오.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes분 전';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours시간 전';
  }

  @override
  String get recentComplianceOk => '규정 준수';

  @override
  String get recentComplianceNot => '규정 미준수';

  @override
  String get recentComplianceUnknown => '규정 준수 여부 알 수 없음';

  @override
  String get recentDetailsTitle => '디바이스 세부 정보';

  @override
  String get recentHardwareLabel => '하드웨어';

  @override
  String get recentSystemLabel => '운영 체제';

  @override
  String get recentEnrolledLabel => '등록됨';

  @override
  String get recentNoAutopilot =>
      '이 디바이스는 Windows Autopilot에 등록되어 있지 않으므로 Autopilot의 그룹 태그와 할당된 사용자가 없습니다.';

  @override
  String get recentGroupsFailed =>
      '그룹을 읽을 수 없습니다. Group.Read.All 권한이 없을 가능성이 높습니다(설정 → 새 디바이스를 그룹에 추가 참조).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return '코드는 저절로 바뀌며 기본값은 1초마다입니다. 코드 $total개를 한 바퀴 도는 데 그 속도에서는 약 $seconds초가 걸립니다. 모든 부분을 수집할 때까지 카메라를 화면에 향한 상태로 유지하십시오.';
  }

  @override
  String hashMissingParts(Object parts) {
    return '아직 없는 부분: $parts';
  }

  @override
  String get hashStartOver => '처음부터 다시';

  @override
  String get hashAutoScan =>
      '자동 스캔 중: 카메라를 화면 앞에서 움직이지 말고 고정하십시오. 약 1초마다 이미지를 확인합니다.';

  @override
  String get ownAppRegistration => '자체 앱 등록(선택 사항)';

  @override
  String get ownAppRegistrationHint =>
      '조직에서 Microsoft 클라이언트를 차단하는 경우에만 필요합니다. 기본 제공 클라이언트를 사용하려면 비워 두십시오.';
}
