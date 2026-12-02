// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get cancel => 'Hủy';

  @override
  String get tryAgain => 'Thử lại';

  @override
  String get languageTooltip => 'Ngôn ngữ';

  @override
  String get languageSystem => 'Mặc định của hệ thống';

  @override
  String get demoWorkspaceName => 'Không gian làm việc demo';

  @override
  String get noticeDismiss => 'Đóng';

  @override
  String get brandLogoLabel => 'Logo Autopilot Companion';

  @override
  String get privacyButton => 'Quyền riêng tư';

  @override
  String get privacyTitle => 'Quyền riêng tư & dữ liệu ứng dụng';

  @override
  String get privacyBody =>
      'Camera chỉ được sử dụng trong trình quét. Hình ảnh được xử lý trên thiết bị và không bao giờ được tải lên Carecon hoặc Microsoft. Ảnh chụp từ camera trên Windows sẽ bị xóa khỏi thư mục tạm của ứng dụng sau khi giải mã.\n\nMã định danh thiết bị, tên thiết bị và việc gán người dùng được trao đổi trực tiếp với Microsoft Graph trong người thuê đã chọn để thực hiện tác vụ quản lý được yêu cầu. Không có quảng cáo và không có dữ liệu đo từ xa phân tích.\n\nID người thuê và ID ứng dụng khách công khai được lưu cục bộ. Mã thông báo truy nhập và dữ liệu thiết bị chỉ nằm trong bộ nhớ. \"Kết thúc phiên ứng dụng\" sẽ xóa chúng nhưng không đăng xuất bạn khỏi Windows hoặc tài khoản Microsoft trong trình duyệt.\n\nChỉ khi bạn bật \"Lưu thông tin xác thực\" trong Cài đặt, tên người dùng, mật khẩu hoặc bí mật ứng dụng khách của bạn mới được lưu mã hóa trong chuỗi khóa hoặc kho khóa của thiết bị này. Bạn có thể xóa chúng trong Cài đặt bất cứ lúc nào.\n\nNếu bạn bật khóa ứng dụng trong Cài đặt, ứng dụng chỉ mở sau khi hệ điều hành đã xác minh bạn bằng vân tay, khuôn mặt hoặc mã PIN của thiết bị. Ứng dụng không bao giờ nhận hoặc lưu dữ liệu sinh trắc học.\n\nỨng dụng không tạo tài khoản người dùng. Tài khoản cơ quan do tổ chức của bạn quản lý và xóa. Microsoft có thể ghi nhật ký các sự kiện đăng nhập và quản lý theo chính sách người thuê của bạn.';

  @override
  String get privacyLicenses => 'Giấy phép nguồn mở';

  @override
  String get privacyClose => 'Đã hiểu';

  @override
  String get loginHeroChip => 'CUNG CẤP TRƯỚC, ĐƯỢC LÀM MỚI';

  @override
  String get loginHeroTitle => 'Quét.\nCấu hình.\nTriển khai.';

  @override
  String get loginHeroSubtitle =>
      'Từ mã QR white glove đến cấu hình thiết bị phù hợp. Một quy trình rõ ràng cho nhóm CNTT của bạn.';

  @override
  String get chipQrBarcode => 'QR & mã vạch';

  @override
  String get loginTitle => 'Người thuê của bạn.\nKhông gian làm việc của bạn.';

  @override
  String get loginIntro =>
      'Đăng nhập bằng tài khoản cơ quan Microsoft của bạn. An toàn trong trình duyệt hệ thống, có hỗ trợ MFA.';

  @override
  String get tenantIdLabel => 'ID thư mục (người thuê)';

  @override
  String get clientIdLabel => 'ID ứng dụng (ứng dụng khách)';

  @override
  String get clientSecretNote =>
      'Không cần đăng ký ứng dụng: ứng dụng sử dụng ứng dụng khách công khai Microsoft Graph Command Line Tools của Microsoft. Mật khẩu và MFA của bạn chỉ được nhập trên trang của Microsoft. Không bao giờ nhập bí mật ứng dụng khách.';

  @override
  String get signingIn => 'Đang đăng nhập …';

  @override
  String get signInButton => 'Đăng nhập bằng Microsoft';

  @override
  String get exploreDemo => 'Khám phá bản demo ngoại tuyến';

  @override
  String get clearConfig => 'Xóa cấu hình';

  @override
  String get accountFallback => 'Tài khoản Microsoft';

  @override
  String get navWorkspace => 'Không gian làm việc';

  @override
  String get navConnection => 'Kết nối';

  @override
  String get endSessionTooltip =>
      'Kết thúc phiên ứng dụng (không đăng xuất khỏi Windows)';

  @override
  String get demoBanner =>
      'DEMO • Chỉ có dữ liệu giả định. Không kết nối với Microsoft. Các thay đổi chỉ nằm trong bộ nhớ cho đến khi bạn rời khỏi không gian làm việc demo này.';

  @override
  String get metricDevicesLoaded => 'Thiết bị đã tải';

  @override
  String get metricLoadedMore => 'Đã tải • còn nữa';

  @override
  String get metricOnDevice => 'Xử lý trên thiết bị';

  @override
  String get metricOffline => 'Ngoại tuyến';

  @override
  String get metricDelegated => 'Truy nhập được ủy quyền';

  @override
  String get devicesTitle => 'Thiết bị Autopilot';

  @override
  String get reloadDevices => 'Tải lại thiết bị';

  @override
  String get searchSerialHint => 'Tìm kiếm số sê-ri';

  @override
  String get emptyDevicesTitle => 'Không tìm thấy thiết bị';

  @override
  String get emptyDevicesError => 'Không thể tải thiết bị';

  @override
  String get emptyDevicesBody =>
      'Tìm kiếm theo số sê-ri hoặc quét mã QR cung cấp trước (White Glove).';

  @override
  String get noGroupTag => 'Không có thẻ nhóm';

  @override
  String get loadMoreDevices => 'Tải thêm thiết bị';

  @override
  String get heroKicker => 'SẴN SÀNG CHO KHÁCH HÀNG TIẾP THEO';

  @override
  String get heroHeadline => 'Một lần quét.\nMọi thứ đúng vị trí.';

  @override
  String get heroBody =>
      'Nhận dạng thiết bị, xem lại việc gán, điều chỉnh cấu hình.\nQuy trình cung cấp trước của bạn không vòng vèo.';

  @override
  String get scanDeviceCode => 'Quét mã thiết bị';

  @override
  String get connectionTitle => 'Kết nối & tính minh bạch';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Người thuê: $tenant\nTài khoản: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot là nguồn của tên thiết bị dự kiến, thẻ nhóm và người dùng Autopilot. Entra ID và Intune được đọc riêng biệt. Các thay đổi thực hiện tại đây không đổi tên các thiết bị Windows đã được quản lý và không thay đổi người dùng chính trong Intune.\n\nTrong giai đoạn cung cấp trước, các bản ghi Entra và Intune có thể vẫn chưa có. Ứng dụng không bao giờ bắt đầu triển khai, đặt lại hoặc khởi động lại.';

  @override
  String get showPrivacyNotice => 'Hiển thị thông báo quyền riêng tư';

  @override
  String get findDeviceTitle => 'Tìm thiết bị từ mã';

  @override
  String get findDeviceIntro =>
      'Mã không thực hiện bất kỳ thay đổi nào. Tìm kiếm trong người thuê đang đăng nhập:';

  @override
  String findAutopilotId(Object id) {
    return 'ID Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Số sê-ri: $serial';
  }

  @override
  String get notIncluded => 'Không có';

  @override
  String findTenant(Object tenant) {
    return 'Người thuê: $tenant';
  }

  @override
  String get findDeviceAction => 'Tìm thiết bị';

  @override
  String get configureDevice => 'Cấu hình thiết bị';

  @override
  String get reloadState => 'Tải lại trạng thái';

  @override
  String get demoDeviceBanner =>
      'DEMO • Không có thiết bị thật nào bị thay đổi.';

  @override
  String get newClient => 'Khách hàng mới';

  @override
  String serialShort(Object serial) {
    return 'S/N $serial';
  }

  @override
  String get discardDraftTitle => 'Hủy bản nháp?';

  @override
  String get reloadDiscardBody =>
      'Việc tải lại sẽ hủy dữ liệu bạn đã nhập nhưng chưa lưu.';

  @override
  String get leaveDiscardBody =>
      'Dữ liệu đã nhập nhưng chưa lưu sẽ bị hủy khi bạn rời đi.';

  @override
  String get confirmDemo => 'Áp dụng trong demo';

  @override
  String get confirmChange => 'Xác nhận thay đổi';

  @override
  String get reloadedDemo =>
      'Dữ liệu đã được đọc lại từ bản demo. Các thay đổi trên đám mây có thể hiển thị chậm. Vui lòng kiểm tra lại các giá trị đích.';

  @override
  String get reloadedCloud =>
      'Dữ liệu đã được đọc lại từ Microsoft. Các thay đổi trên đám mây có thể hiển thị chậm. Vui lòng kiểm tra lại các giá trị đích.';

  @override
  String get saveConfirmTitle => 'Thay đổi cấu hình Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Thiết bị: $serial\nID Autopilot: $id\n\nTên dự kiến: $oldName → $newName\nThẻ nhóm: $oldTag → $newTag\n\nThao tác này thay đổi cấu hình Autopilot, không phải tên hiện tại của thiết bị Windows đã được quản lý. Việc gán hồ sơ và nhóm có thể thay đổi do thẻ nhóm mới.';
  }

  @override
  String get saveDoneDemo =>
      'Đã áp dụng thay đổi demo. Hãy tải lại để xem trạng thái hiện tại.';

  @override
  String get saveDoneCloud =>
      'Microsoft đã chấp nhận yêu cầu thay đổi (HTTP 204). Điều này chưa xác nhận rằng việc triển khai và các hồ sơ đã tiếp nhận thay đổi. Vui lòng đợi một lúc rồi tải lại.';

  @override
  String get assignRemoveTitle => 'Xóa việc gán Autopilot?';

  @override
  String get assignTitle => 'Gán người dùng Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Thiết bị: $serial\n\nHiện tại: $current\nMới: $next\n\nThao tác này chỉ thay đổi người dùng Autopilot, không thay đổi người dùng chính trong Intune và không thay đổi chủ sở hữu thiết bị trong Entra.';
  }

  @override
  String get notAssignedShort => 'Chưa được gán';

  @override
  String get noAssignmentShort => 'Không có việc gán';

  @override
  String get assignDoneDemo =>
      'Yêu cầu gán đã được lưu trong bản demo. Vui lòng tải lại và kiểm tra trạng thái.';

  @override
  String get assignDoneCloud =>
      'Microsoft đã chấp nhận yêu cầu gán. Vui lòng tải lại và kiểm tra trạng thái.';

  @override
  String get scanNameTitle => 'Quét tên thiết bị';

  @override
  String get useScannedNameTitle => 'Sử dụng tên đã quét?';

  @override
  String useScannedNameBody(Object name) {
    return 'Bản nháp mới: $name\n\nChưa có thay đổi nào trên đám mây.';
  }

  @override
  String get autopilotConfigTitle => 'Cấu hình Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Các giá trị đích cho việc triển khai. Số sê-ri và ID phần cứng được giữ nguyên.';

  @override
  String get plannedNameLabel => 'Tên thiết bị Windows dự kiến';

  @override
  String get plannedNameHelper => 'Để trống = đặt tên theo hồ sơ triển khai';

  @override
  String get scanNameTooltip => 'Đọc tên thiết bị từ mã QR / mã vạch';

  @override
  String get groupTagLabel => 'Thẻ nhóm';

  @override
  String get reviewSave => 'Xem lại & lưu thay đổi';

  @override
  String get reloadCloudState => 'Tải lại trạng thái đám mây';

  @override
  String get autopilotUserTitle => 'Người dùng Autopilot';

  @override
  String get noDisplayName => 'Chưa gán tên hiển thị';

  @override
  String get noUserAssigned => 'Chưa gán người dùng';

  @override
  String get selectUser => 'Chọn người dùng';

  @override
  String get removeAssignment => 'Xóa việc gán';

  @override
  String get identityTitle => 'Danh tính & trạng thái quản lý hiện tại';

  @override
  String get labelAutopilotId => 'ID Autopilot';

  @override
  String get labelSerialReadOnly => 'Số sê-ri (chỉ đọc)';

  @override
  String get labelEnrollmentState => 'Trạng thái đăng ký';

  @override
  String contextNotLoaded(Object error) {
    return 'Dữ liệu Intune/Entra chưa được tải đầy đủ: $error';
  }

  @override
  String get noIntuneRecord =>
      'Chưa có bản ghi Intune, hoặc bản ghi được liên kết đã bị xóa. Điều này có thể bình thường trong giai đoạn cung cấp trước.';

  @override
  String get labelCurrentName => 'Tên hiện tại';

  @override
  String get labelOs => 'Hệ điều hành';

  @override
  String get labelCompliance => 'Tuân thủ';

  @override
  String get labelLastSync => 'Lần đồng bộ cuối';

  @override
  String get labelIntuneUser => 'Người dùng Intune';

  @override
  String get noEntraIdentity => 'Chưa tìm thấy danh tính thiết bị Entra.';

  @override
  String get labelDisplayName => 'Tên hiển thị';

  @override
  String get labelDeviceId => 'ID thiết bị';

  @override
  String get labelJoinType => 'Loại tham gia';

  @override
  String get labelEnabled => 'Đã bật';

  @override
  String get pickerTitle => 'Tìm kiếm người dùng trong người thuê';

  @override
  String get pickerLabel => 'Tên hoặc UPN (phần đầu)';

  @override
  String get pickerLimit => 'Tối đa 25 kết quả. Hãy thu hẹp tìm kiếm nếu cần.';

  @override
  String get pickerSearch => 'Tìm kiếm';

  @override
  String get scanCodeTitle => 'Quét mã';

  @override
  String get scanNotice =>
      'Camera chỉ khởi động sau khi bạn cho phép. Mã QR và mã vạch được giải mã trên thiết bị này. Không có ảnh nào được tải lên và không có thay đổi nào được áp dụng tự động.';

  @override
  String get startCamera => 'Bật camera';

  @override
  String get captureDecode => 'Chụp & giải mã';

  @override
  String get stopCamera => 'Tắt camera';

  @override
  String get importImage => 'Nhập hình ảnh';

  @override
  String get manualTitle => 'Máy quét phần cứng hoặc nhập thủ công';

  @override
  String get manualHint =>
      'Máy quét USB và Bluetooth nhập vào trường này và thường kết thúc bằng Enter.';

  @override
  String get codeContentLabel => 'Nội dung mã';

  @override
  String get codeContentHint => 'Số sê-ri, tên thiết bị hoặc văn bản QR';

  @override
  String get useText => 'Dùng văn bản';

  @override
  String get cameraPreview => 'Xem trước camera';

  @override
  String get cameraOff => 'Camera đang tắt';

  @override
  String get imageTypeLabel => 'Hình ảnh mã';

  @override
  String get statusUnauthorized => 'Phiên đã hết hạn. Vui lòng đăng nhập lại.';

  @override
  String get statusForbidden =>
      'Thiếu quyền. Hãy kiểm tra sự đồng ý của quản trị viên, vai trò Intune và giấy phép.';

  @override
  String get statusNotFound =>
      'Không tìm thấy thiết bị. Hãy kiểm tra mã và người thuê đang hoạt động.';

  @override
  String get statusConflict =>
      'Xung đột với một thay đổi khác. Hãy tải lại thiết bị.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft đang giới hạn số lượng yêu cầu. Thử lại sau $seconds giây.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft đang giới hạn số lượng yêu cầu. Thử lại sau vài giây.';

  @override
  String get statusRejected =>
      'Microsoft Graph đã từ chối yêu cầu. Hãy tải lại trước khi thử lại các thay đổi.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' ID yêu cầu: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Vui lòng nhập GUID hợp lệ.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 ký tự: chữ cái, chữ số, dấu gạch nối; không chỉ gồm chữ số.';

  @override
  String get msgGroupTagTooLong => 'Thẻ nhóm: tối đa 128 ký tự.';

  @override
  String get msgNoControlCharacters => 'Không cho phép ký tự điều khiển.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Không cho phép ký tự điều khiển.';

  @override
  String get msgScanEmpty => 'Vui lòng nhập hoặc quét một mã.';

  @override
  String get msgScanTooLarge => 'Mã quá lớn (tối đa 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Vui lòng nhập ít nhất hai ký tự.';

  @override
  String get msgSearchTooShort => 'Nhập ít nhất hai ký tự để tìm kiếm.';

  @override
  String get msgCodeEmptyOrTooLarge => 'Mã trống hoặc quá lớn (tối đa 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Mã QR nhiều khối không được hỗ trợ. Hãy quét số sê-ri thay thế.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Trường không hợp lệ trong mã thiết bị: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId trong mã QR không phải là GUID hợp lệ.';

  @override
  String get msgTenantIdInvalid =>
      'TenantId trong mã QR không phải là GUID hợp lệ.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Không tìm thấy ZtdId, SerialNumber hoặc DeviceName trong mã QR.';

  @override
  String get msgTextCodeInvalid =>
      'Mã văn bản quá dài hoặc chứa ký tự điều khiển.';

  @override
  String get msgUrlRejected =>
      'Địa chỉ web không phải là mã thiết bị và không bao giờ được mở.';

  @override
  String get msgJsonInvalid => 'Mã QR không chứa JSON hợp lệ.';

  @override
  String get msgJsonObjectRequired =>
      'Mã thiết bị phải chứa một đối tượng JSON.';

  @override
  String get msgTenantMismatch =>
      'Mã QR này thuộc về một người thuê khác. Không có yêu cầu nào được gửi.';

  @override
  String get msgNameOnlyCode =>
      'Mã chỉ chứa tên thiết bị. Vui lòng quét số sê-ri hoặc mã cung cấp trước.';

  @override
  String get msgNoNameInCode =>
      'Mã này không có tên thiết bị. Vui lòng quét nhãn tên.';

  @override
  String get msgGuidsRequired =>
      'ID người thuê và ID ứng dụng khách phải là GUID hợp lệ.';

  @override
  String get msgInvalidCallback => 'Địa chỉ gọi lại đăng nhập không hợp lệ.';

  @override
  String get msgBrowserNotOpened => 'Không thể mở trình duyệt hệ thống.';

  @override
  String get msgSignInExpired => 'Phiên đăng nhập đã hết hạn.';

  @override
  String get msgSignInUnmatched => 'Không thể khớp phản hồi đăng nhập.';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft đã từ chối đăng nhập: $error. Hãy kiểm tra người thuê, quyền và Truy nhập có điều kiện.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft không trả về mã ủy quyền.';

  @override
  String get msgSignInDiscarded => 'Lần đăng nhập này đã bị hủy.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Đăng nhập bị hủy hoặc lỗi trình duyệt ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'Không có kết nối mạng để đăng nhập.';

  @override
  String get msgSignInUnreachable =>
      'Không thể truy cập dịch vụ đăng nhập của Microsoft.';

  @override
  String get msgSignInTimeout => 'Đăng nhập Microsoft đã hết thời gian chờ.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Yêu cầu mã thông báo không thành công (HTTP $status). Hãy đăng nhập lại và kiểm tra sự đồng ý của quản trị viên.';
  }

  @override
  String get msgTokenInvalid =>
      'Phản hồi mã thông báo từ Microsoft không hợp lệ.';

  @override
  String get msgTokenIncomplete =>
      'Phản hồi mã thông báo từ Microsoft không đầy đủ.';

  @override
  String get msgSessionExpired => 'Phiên đã hết hạn. Vui lòng đăng nhập lại.';

  @override
  String get msgSessionEnded => 'Phiên ứng dụng đã kết thúc.';

  @override
  String get msgRenewNoNetwork => 'Không có kết nối để gia hạn đăng nhập.';

  @override
  String get msgRenewUnreachable =>
      'Không thể truy cập dịch vụ đăng nhập. Hãy thử lại.';

  @override
  String get msgRenewTimeout => 'Việc gia hạn phiên đã hết thời gian chờ.';

  @override
  String get msgSignInResponseInvalid =>
      'Phản hồi đăng nhập không hợp lệ. Hãy thử lại.';

  @override
  String get msgConfigLoadFailed =>
      'Không thể tải cấu hình đã lưu. Hãy nhập lại các ID.';

  @override
  String get msgConfigSaveFailed => 'Không thể lưu cấu hình.';

  @override
  String get msgConfigDeleteFailed => 'Không thể xóa cấu hình đã lưu.';

  @override
  String get msgUntrustedEndpoint =>
      'Địa chỉ tiếp tục Graph không đáng tin cậy đã bị chặn.';

  @override
  String get msgInvalidDeviceId =>
      'ID thiết bị không hợp lệ. Không có yêu cầu nào được gửi.';

  @override
  String get msgGraphNoNetwork =>
      'Không có kết nối mạng. Các thay đổi chưa được xác nhận; hãy tải lại trước khi thử lại.';

  @override
  String get msgGraphUnreachable =>
      'Không thể truy cập Graph. Hãy tải lại trước khi lưu lại.';

  @override
  String get msgGraphTimeout =>
      'Hết thời gian chờ. Máy chủ có thể đã áp dụng các thay đổi. Vui lòng tải lại.';

  @override
  String get msgGraphUnreadable => 'Không thể đọc phản hồi của Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Định dạng dữ liệu từ Microsoft Graph không như mong đợi.';

  @override
  String get msgDemoDeviceNotFound => 'Không tìm thấy thiết bị demo.';

  @override
  String get msgConfigChanged =>
      'Cấu hình đã bị thay đổi trong thời gian này. Vui lòng tải lại và xem lại bản nháp của bạn.';

  @override
  String get msgAssignmentChanged =>
      'Việc gán người dùng đã bị thay đổi trong thời gian này. Vui lòng tải lại.';

  @override
  String get msgNoUsersFound => 'Không tìm thấy người dùng.';

  @override
  String get msgImageFormat => 'Vui lòng sử dụng hình ảnh PNG hoặc JPEG.';

  @override
  String get msgImageTooLarge =>
      'Hình ảnh không hợp lệ hoặc quá lớn (tối đa 25 megapixel).';

  @override
  String get msgImageCorrupt => 'Tệp hình ảnh bị hỏng hoặc không được hỗ trợ.';

  @override
  String get msgImageUnreadable => 'Không thể đọc hình ảnh.';

  @override
  String get msgNoCodeFound =>
      'Không tìm thấy mã QR hoặc mã vạch có thể đọc được. Hãy đưa lại gần hơn, tránh ánh sáng chói và thử lại.';

  @override
  String get msgCameraNotFound =>
      'Không tìm thấy camera. Hãy dùng chức năng nhập hình ảnh.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Camera không khả dụng ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'Hình ảnh quá lớn. Tối đa 20 MB.';

  @override
  String get msgImageFileUnopenable => 'Không thể mở tệp hình ảnh.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Chức năng chọn hình ảnh không khả dụng ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Chụp không thành công ($code).';
  }

  @override
  String get msgCaptureProcessFailed => 'Không thể xử lý ảnh chụp tạm thời.';

  @override
  String get msgCaptureDeleteFailed =>
      'Không thể xóa ảnh chụp tạm thời. Hãy kiểm tra bộ nhớ đệm của ứng dụng.';

  @override
  String get msgFieldRequired => 'Trường này là bắt buộc.';

  @override
  String get msgInvalidCredentials =>
      'Tên người dùng hoặc mật khẩu không hợp lệ.';

  @override
  String get msgMfaRequired =>
      'Tài khoản này yêu cầu xác thực đa yếu tố. Hãy dùng \"Đăng nhập người dùng (trình duyệt)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Một chính sách Truy nhập có điều kiện đã chặn đăng nhập. Hãy dùng \"Đăng nhập người dùng (trình duyệt)\" hoặc liên hệ quản trị viên của bạn.';

  @override
  String get msgConsentRequired =>
      'Thiếu sự đồng ý cho các quyền của ứng dụng. Hãy yêu cầu quản trị viên cấp sự đồng ý của quản trị viên.';

  @override
  String get msgClientSecretInvalid =>
      'Bí mật ứng dụng khách không hợp lệ. Hãy nhập giá trị bí mật, không phải ID bí mật.';

  @override
  String get msgClientSecretExpired =>
      'Bí mật ứng dụng khách đã hết hạn. Hãy tạo bí mật mới trong đăng ký ứng dụng.';

  @override
  String get msgAppNotFound =>
      'Ứng dụng đăng nhập không khả dụng trong người thuê này. Hãy yêu cầu quản trị viên cho phép, hoặc dùng đăng nhập bằng trình duyệt với đăng ký ứng dụng của riêng bạn.';

  @override
  String get msgTenantNotFound =>
      'Không tìm thấy người thuê. Hãy kiểm tra ID người thuê hoặc miền của tên người dùng.';

  @override
  String get msgUsernameInvalid =>
      'Hãy nhập tên người dùng dưới dạng name@company.com để có thể tìm thấy người thuê.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Hãy bật \"Cho phép các luồng ứng dụng khách công khai\" trong đăng ký ứng dụng để dùng tên người dùng và mật khẩu.';

  @override
  String get msgCredentialStoreFailed =>
      'Không thể lưu hoặc đọc thông tin xác thực một cách an toàn trên thiết bị này.';

  @override
  String get settingsTitle => 'Cài đặt';

  @override
  String get settingsTooltip => 'Cài đặt';

  @override
  String get authSectionTitle => 'Phương thức xác thực';

  @override
  String get authInteractiveTitle => 'Đăng nhập người dùng (trình duyệt)';

  @override
  String get authInteractiveBody =>
      'Đăng nhập bằng tài khoản cơ quan Microsoft của bạn trong trình duyệt hệ thống. Hỗ trợ MFA và Truy nhập có điều kiện. Khuyến nghị.';

  @override
  String get authPasswordTitle => 'Tên người dùng & mật khẩu';

  @override
  String get authPasswordBody =>
      'Đăng nhập bằng tên người dùng và mật khẩu trực tiếp trong ứng dụng. Không cần ID người thuê hay ID ứng dụng: người thuê được xác định từ tên người dùng của bạn.';

  @override
  String get authPasswordWarning =>
      'Microsoft không khuyến khích luồng này. Nếu tài khoản yêu cầu MFA, ứng dụng sẽ tự động chuyển sang đăng nhập bằng mã. Các chính sách Truy nhập có điều kiện hoặc tổ chức của bạn vẫn có thể chặn, và ứng dụng Microsoft Graph Command Line Tools phải được cho phép. Hãy dùng đăng nhập bằng trình duyệt bất cứ khi nào có thể.';

  @override
  String get authDeviceCodeTitle => 'Đăng nhập người dùng bằng mã (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Đăng nhập bằng tài khoản cơ quan Microsoft của bạn trên bất kỳ thiết bị nào, bao gồm cả xác thực đa yếu tố (MFA). Không cần ID người thuê hay ID ứng dụng: người thuê được xác định từ tên người dùng của bạn.';

  @override
  String get authDeviceCodeShort => 'Đăng nhập bằng mã (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Nhập tên người dùng của bạn. Bạn sẽ nhận được một mã ngắn và đăng nhập trên trang của Microsoft, bao gồm cả xác thực đa yếu tố. Mật khẩu của bạn không bao giờ được nhập trong ứng dụng này.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Sử dụng ứng dụng khách công khai Microsoft Graph Command Line Tools. Hỗ trợ MFA. Một số tổ chức chặn phương thức đăng nhập này bằng Truy nhập có điều kiện.';

  @override
  String get signInDeviceCode => 'Đăng nhập bằng mã';

  @override
  String get deviceCodeDialogTitle => 'Đăng nhập bằng mã';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Mở $url trên bất kỳ thiết bị nào và nhập mã này. Sau đó đăng nhập và xác nhận xác thực đa yếu tố nếu được yêu cầu.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Tài khoản này yêu cầu xác thực đa yếu tố, vì vậy việc đăng nhập tiếp tục bằng mã.';

  @override
  String get deviceCodeOpen => 'Mở trang đăng nhập';

  @override
  String get deviceCodeCopy => 'Sao chép mã';

  @override
  String get deviceCodeCopied => 'Đã sao chép mã.';

  @override
  String get deviceCodeWaiting => 'Đang chờ bạn hoàn tất đăng nhập …';

  @override
  String get deviceCodeCodeLabel => 'Mã đăng nhập';

  @override
  String get msgDeviceCodeExpired =>
      'Mã đã hết hạn trước khi đăng nhập hoàn tất. Hãy thử lại.';

  @override
  String get msgDeviceCodeDeclined => 'Đăng nhập đã bị từ chối.';

  @override
  String get authEnterpriseTitle =>
      'Ứng dụng doanh nghiệp (bí mật ứng dụng khách)';

  @override
  String get authEnterpriseBody =>
      'Kết nối với tư cách chính ứng dụng bằng đăng ký ứng dụng và bí mật ứng dụng khách. Sử dụng quyền ứng dụng mà không cần người dùng đăng nhập.';

  @override
  String get authEnterpriseWarning =>
      'Bí mật ứng dụng khách cấp quyền truy nhập trên toàn ứng dụng. Hãy dùng một đăng ký ứng dụng riêng với đặc quyền tối thiểu, thường xuyên xoay vòng bí mật và cấp sự đồng ý của quản trị viên cho các quyền ứng dụng.';

  @override
  String get credentialsSectionTitle => 'Thông tin xác thực';

  @override
  String get saveCredentialsTitle => 'Lưu thông tin xác thực trên thiết bị này';

  @override
  String get saveCredentialsBody =>
      'Lưu tên người dùng, mật khẩu hoặc bí mật ứng dụng khách được mã hóa trong chuỗi khóa hoặc kho khóa của hệ thống để bạn không phải nhập lại. Mặc định tắt.';

  @override
  String get savedCredentialsPresent =>
      'Thông tin xác thực đã được lưu trên thiết bị này.';

  @override
  String get savedCredentialsNone => 'Chưa có thông tin xác thực nào được lưu.';

  @override
  String get deleteCredentials => 'Xóa thông tin xác thực đã lưu';

  @override
  String get credentialsDeleted => 'Đã xóa thông tin xác thực đã lưu.';

  @override
  String get languageSectionTitle => 'Ngôn ngữ';

  @override
  String authMethodLabel(Object method) {
    return 'Xác thực: $method';
  }

  @override
  String get changeAuth => 'Thay đổi';

  @override
  String get authInteractiveShort => 'Đăng nhập người dùng';

  @override
  String get authPasswordShort => 'Tên người dùng & mật khẩu';

  @override
  String get authEnterpriseShort => 'Ứng dụng doanh nghiệp';

  @override
  String get usernameLabel => 'Tên người dùng (UPN)';

  @override
  String get passwordLabel => 'Mật khẩu';

  @override
  String get clientSecretLabel => 'Giá trị bí mật ứng dụng khách';

  @override
  String get showSecret => 'Hiện';

  @override
  String get hideSecret => 'Ẩn';

  @override
  String get loginIntroPassword =>
      'Đăng nhập bằng tài khoản cơ quan Microsoft của bạn. Người thuê được xác định từ tên người dùng. Mật khẩu được gửi trực tiếp đến Microsoft và chỉ được lưu nếu bạn bật tính năng lưu trong Cài đặt.';

  @override
  String get loginIntroEnterprise =>
      'Kết nối bằng đăng ký ứng dụng doanh nghiệp của bạn. Bí mật ứng dụng khách được gửi trực tiếp đến Microsoft và chỉ được lưu nếu bạn bật tính năng lưu trong Cài đặt.';

  @override
  String get clientSecretNotePassword =>
      'Sử dụng ứng dụng khách công khai Microsoft Graph Command Line Tools của Microsoft, không cần đăng ký ứng dụng. Không hỗ trợ MFA. Ứng dụng chỉ nhận các quyền được ủy quyền.';

  @override
  String get clientSecretNoteEnterprise =>
      'Yêu cầu một đăng ký ứng dụng có quyền ứng dụng và sự đồng ý của quản trị viên. Ứng dụng hoạt động mà không cần người dùng đăng nhập.';

  @override
  String get signInEnterprise => 'Kết nối bằng ứng dụng doanh nghiệp';

  @override
  String enterpriseUser(Object clientId) {
    return 'Ứng dụng doanh nghiệp $clientId';
  }

  @override
  String get rememberNote =>
      'Thông tin xác thực được lưu an toàn sau khi đăng nhập thành công (xem Cài đặt).';

  @override
  String get msgBiometricUnsupported =>
      'Thiết bị này không có vân tay, khuôn mặt hoặc khóa màn hình mà ứng dụng có thể sử dụng.';

  @override
  String get msgBiometricNotEnrolled =>
      'Thiết bị này chưa thiết lập vân tay, khuôn mặt hoặc khóa màn hình. Hãy thiết lập trước trong cài đặt thiết bị.';

  @override
  String get msgBiometricFailed =>
      'Không thể xác minh danh tính. Vui lòng thử lại.';

  @override
  String get msgBiometricLockedOut =>
      'Quá nhiều lần thử không thành công. Hãy đợi một lát hoặc mở khóa thiết bị bằng mã PIN, rồi thử lại.';

  @override
  String get appProtectionSectionTitle => 'Bảo vệ ứng dụng';

  @override
  String get appLockTitle => 'Mở khóa bằng sinh trắc học';

  @override
  String get appLockBody =>
      'Cần vân tay, khuôn mặt hoặc mã PIN của thiết bị để mở ứng dụng. Thông tin xác thực đã lưu vẫn bị khóa cho đến khi bạn mở khóa ứng dụng.';

  @override
  String get appLockEnableReason =>
      'Xác nhận danh tính của bạn để bật khóa ứng dụng';

  @override
  String get appLockDisableReason =>
      'Xác nhận danh tính của bạn để tắt khóa ứng dụng';

  @override
  String get appLockEnabledNote => 'Khóa ứng dụng đang bật.';

  @override
  String get appLockDisabledNote => 'Khóa ứng dụng đang tắt.';

  @override
  String get appLockTimeoutTitle => 'Khóa ứng dụng';

  @override
  String get lockTimeoutImmediately => 'Ngay khi thoát khỏi ứng dụng';

  @override
  String get lockTimeoutOneMinute => 'Sau 1 phút';

  @override
  String get lockTimeoutFiveMinutes => 'Sau 5 phút';

  @override
  String get lockTimeoutFifteenMinutes => 'Sau 15 phút';

  @override
  String get saveCredentialsLockHint =>
      'Mẹo: hãy bật khóa ứng dụng trong \"Bảo vệ ứng dụng\" để thông tin xác thực đã lưu chỉ có thể được sử dụng sau khi bạn mở khóa ứng dụng.';

  @override
  String get lockTitle => 'Ứng dụng đã bị khóa';

  @override
  String get lockBody =>
      'Hãy xác minh danh tính của bạn để mở ứng dụng và thông tin xác thực đã lưu.';

  @override
  String get lockUnlockButton => 'Mở khóa';

  @override
  String get lockUnlockReason => 'Mở khóa Autopilot Companion App';

  @override
  String get lockResetLink => 'Không thể mở khóa? Đặt lại ứng dụng';

  @override
  String get lockResetTitle => 'Đặt lại ứng dụng?';

  @override
  String get lockResetBody =>
      'Thao tác này xóa thông tin xác thực đã lưu cùng ID người thuê và ID ứng dụng đã lưu, đồng thời tắt khóa ứng dụng. Ngôn ngữ và phương thức đăng nhập được giữ lại.';

  @override
  String get lockResetConfirm => 'Xóa dữ liệu và đặt lại';

  @override
  String get loginAppTitle =>
      'Ứng dụng đồng hành cho Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Tìm thiết bị Windows Autopilot bằng mã QR hoặc mã vạch và chuẩn bị chúng cho cung cấp trước (white glove): tên thiết bị, thẻ nhóm và người dùng được gán.';

  @override
  String get loginRefsTitle => 'Dựa trên';

  @override
  String get loginRefsIntro =>
      'Phiên bản kế nhiệm của ứng dụng mẫu Xamarin từ Microsoft, được mở rộng với các ý tưởng từ phiên bản Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (ứng dụng mẫu của Microsoft, đã lưu trữ)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Ứng dụng độc lập của Carecon. Không liên kết, không được Microsoft xác nhận hay tài trợ. Microsoft, Intune, Windows và Entra là nhãn hiệu của nhóm công ty Microsoft.';

  @override
  String get openInBrowser => 'Mở trong trình duyệt';

  @override
  String get navApps => 'Ứng dụng';

  @override
  String get appsTitle => 'Tra cứu ứng dụng Intune';

  @override
  String get appsIntro =>
      'Nhập ID ứng dụng từ nhật ký Intune Management Extension hoặc một phần tên ứng dụng. Chức năng này cho biết ứng dụng nào nằm sau một ID, ví dụ khi Enrollment Status Page (ESP) bị lỗi.';

  @override
  String get appsSearchHint => 'ID hoặc tên ứng dụng';

  @override
  String get appsSearchAction => 'Tìm ứng dụng';

  @override
  String get appsPaste => 'Dán từ bảng nhớ tạm';

  @override
  String appsResultCount(Object count) {
    return 'Kết quả: $count';
  }

  @override
  String get appsEmptyTitle => 'Không tìm thấy ứng dụng';

  @override
  String get appsEmptyBody =>
      'Hãy kiểm tra ID hoặc tên. Tài khoản cần có quyền đọc ứng dụng Intune.';

  @override
  String get appsIdLabel => 'ID ứng dụng';

  @override
  String get appsCopyId => 'Sao chép ID ứng dụng';

  @override
  String get appsIdCopied => 'Đã sao chép ID ứng dụng.';

  @override
  String get appsAssigned => 'Đã gán';

  @override
  String get appsNotAssigned => 'Chưa gán';

  @override
  String appsPublisher(Object publisher) {
    return 'Nhà xuất bản: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Đã tạo: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Đã thay đổi: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Nhập ID ứng dụng (GUID) hoặc ít nhất hai ký tự của tên ứng dụng.';

  @override
  String get msgIntuneAppNotFound =>
      'Không tìm thấy ứng dụng Intune nào có ID này.';

  @override
  String get msgInvalidAppId =>
      'ID ứng dụng không hợp lệ. Không có yêu cầu nào được gửi.';

  @override
  String get groupTagsLoading => 'Đang tải thẻ nhóm từ Intune …';

  @override
  String get groupTagsReload => 'Tải lại thẻ nhóm';

  @override
  String get groupTagHelper =>
      'Chỉ có thể chọn các thẻ nhóm đã được sử dụng trong Intune. Thẻ mới cần bạn xác nhận.';

  @override
  String get groupTagAddNew => 'Thêm thẻ nhóm mới …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (mới)';
  }

  @override
  String get groupTagNewTitle => 'Thẻ nhóm mới';

  @override
  String get groupTagNewLabel => 'Tên của thẻ nhóm mới';

  @override
  String get groupTagNewContinue => 'Tiếp tục';

  @override
  String get groupTagConfirmTitle => 'Tạo thẻ nhóm mới?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” chưa được thiết bị Autopilot nào trong người thuê này sử dụng. Thẻ sẽ được tạo khi bạn lưu các thay đổi. Hãy kiểm tra chính tả, vì các nhóm động và việc gán Autopilot phụ thuộc vào thẻ.';
  }

  @override
  String get groupTagConfirmAction => 'Tạo thẻ';

  @override
  String get navEnroll => 'Đăng ký';

  @override
  String get enrollTitle => 'Đăng ký thiết bị mới';

  @override
  String get enrollIntro =>
      'Đăng ký một thiết bị hoàn toàn mới vào Windows Autopilot bằng mã băm phần cứng của nó, giống như Get-WindowsAutopilotInfo -Online, rồi chờ cho đến khi mọi thứ sẵn sàng.';

  @override
  String get enrollGuideTitle => 'Từng bước';

  @override
  String get enrollStep1Title => 'Mở cửa sổ dòng lệnh trên thiết bị mới';

  @override
  String get enrollStep1Body =>
      'Trong quá trình cài đặt Windows (OOBE), nhấn Shift+F10, rồi nhập powershell và nhấn Enter. Trên thiết bị đang chạy, hãy mở Windows PowerShell với quyền quản trị viên.';

  @override
  String get enrollStep2Title => 'Cài đặt tập lệnh';

  @override
  String get enrollStep2Body =>
      'Chạy lệnh này. Lệnh cài đặt phiên bản cộng đồng của Get-WindowsAutopilotInfo, có thể hiển thị mã băm phần cứng dưới dạng mã QR.';

  @override
  String get enrollStep3Title => 'Tạo mã băm phần cứng';

  @override
  String get enrollStep3Body =>
      'Chạy tập lệnh với -QRCode. Tập lệnh đọc mã băm phần cứng và hiển thị dưới dạng một chuỗi mã QR trên màn hình của thiết bị mới. Thẻ nhóm, người dùng chính, tên thiết bị và các nhóm là tham số tùy chọn; bạn cũng có thể chọn chúng trong ứng dụng.';

  @override
  String get enrollStep4Title => 'Quét mã băm phần cứng';

  @override
  String get enrollStep4Body =>
      'Nhấn “Quét mã băm phần cứng” và hướng camera vào các mã QR. Thứ tự không quan trọng. Bạn cũng có thể nhập tệp CSV của Get-WindowsAutopilotInfo hoặc dán văn bản của tệp đó.';

  @override
  String get enrollStep5Title => 'Gán thẻ nhóm, người dùng chính và các nhóm';

  @override
  String get enrollStep5Body =>
      'Kiểm tra những gì mã QR mang theo rồi chọn thẻ nhóm, người dùng chính và các nhóm cho thiết bị mới. Sau đó thêm thiết bị vào hàng đợi. Lặp lại các bước từ 3 đến 5 cho từng thiết bị khác.';

  @override
  String get enrollStep6Title => 'Bắt đầu hàng đợi và chờ cho đến khi hoàn tất';

  @override
  String get enrollStep6Body =>
      'Bắt đầu hàng đợi. Ứng dụng nhập tất cả thiết bị cùng một lúc, chờ cho đến khi chúng được đăng ký và áp dụng các lựa chọn của bạn. Hàng đợi hiển thị trạng thái của từng thiết bị. Bạn có thể bỏ qua việc chờ hoặc rời khỏi trang; việc đăng ký vẫn tiếp tục khi ứng dụng còn mở. Việc này thường mất vài phút.';

  @override
  String get enrollStep7Title => 'Khởi động lại và tiếp tục với Autopilot';

  @override
  String get enrollStep7Body =>
      'Khi hàng đợi báo một thiết bị đã sẵn sàng, hãy khởi động lại thiết bị đó và tiếp tục triển khai Autopilot.';

  @override
  String get enrollCopy => 'Sao chép';

  @override
  String get enrollCopied => 'Đã sao chép vào bảng nhớ tạm.';

  @override
  String get enrollScanButton => 'Quét mã băm phần cứng';

  @override
  String get enrollDemoSample => 'Dùng mã băm phần cứng mẫu (demo)';

  @override
  String get hashScanTitle => 'Quét mã băm phần cứng';

  @override
  String get hashScanNotice =>
      'Hướng camera vào các mã QR trên thiết bị mới. Mỗi mã là một phần của mã băm phần cứng. Thứ tự không quan trọng và các mã lặp lại sẽ bị bỏ qua.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Phần $received/$total';
  }

  @override
  String get hashWaitingFirst => 'Đang chờ mã đầu tiên …';

  @override
  String get hashImportCsv => 'Nhập tệp CSV';

  @override
  String get hashCsvTypeLabel => 'Tệp CSV hoặc văn bản';

  @override
  String get hashManualHint =>
      'Hoặc dán văn bản CSV của Get-WindowsAutopilotInfo, hoặc văn bản của một mã.';

  @override
  String get hashManualLabel => 'Dữ liệu mã băm phần cứng';

  @override
  String get enrollNewDeviceTitle => 'Thiết bị mới';

  @override
  String get enrollSerialLabel => 'Số sê-ri';

  @override
  String enrollHashLength(Object length) {
    return 'Mã băm phần cứng: $length ký tự';
  }

  @override
  String get enrollSettingsIntro =>
      'Chọn những gì thiết bị sẽ nhận. Tất cả đều tùy chọn. Các giá trị từ mã QR đã được điền sẵn.';

  @override
  String enrollPlannedName(Object name) {
    return 'Tên thiết bị dự kiến: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'Thẻ nhóm “$tag” từ mã QR chưa được dùng trong người thuê này.';
  }

  @override
  String get enrollTagFromCodeAction => 'Xem lại thẻ nhóm mới';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Không tìm thấy trong người thuê này, vui lòng chọn lại: $items';
  }

  @override
  String get enrollUserTitle => 'Người dùng chính';

  @override
  String get enrollUserNone => 'Không có người dùng chính';

  @override
  String get enrollGroupsTitle => 'Nhóm';

  @override
  String get enrollGroupsHelp =>
      'Thiết bị được thêm vào các nhóm bảo mật này sau khi được đăng ký. Các nhóm có tư cách thành viên động sẽ không được đề xuất.';

  @override
  String get enrollNoGroups => 'Chưa chọn nhóm';

  @override
  String get enrollAddGroup => 'Thêm nhóm';

  @override
  String get enrollRemoveGroup => 'Xóa nhóm';

  @override
  String get groupPickerTitle => 'Tìm nhóm trong người thuê';

  @override
  String get groupPickerLabel => 'Tên nhóm (tiền tố)';

  @override
  String get groupPickerLimit =>
      'Tối đa 25 kết quả. Hãy thu hẹp tìm kiếm nếu cần.';

  @override
  String get enrollStart => 'Thêm vào hàng đợi';

  @override
  String get enrollConfirmTitle => 'Bắt đầu đăng ký?';

  @override
  String get enrollConfirmAction => 'Bắt đầu';

  @override
  String get enrollStepCheck => 'Kiểm tra thiết bị chưa được đăng ký';

  @override
  String get enrollStepImport => 'Nhập mã băm phần cứng';

  @override
  String get enrollStepRegister => 'Chờ đăng ký Autopilot';

  @override
  String get enrollStepGroupTag => 'Đặt thẻ nhóm và tên thiết bị dự kiến';

  @override
  String get enrollStepUser => 'Gán người dùng chính';

  @override
  String get enrollStepGroups => 'Thêm thiết bị vào các nhóm';

  @override
  String get enrollStepProfile => 'Chờ hồ sơ triển khai';

  @override
  String get enrollStatusWaiting => 'Đang chờ';

  @override
  String get enrollStatusRunning => 'Đang chạy';

  @override
  String get enrollStatusDone => 'Xong';

  @override
  String get enrollStatusFailed => 'Không thành công';

  @override
  String get enrollStatusSkipped => 'Đã bỏ qua';

  @override
  String get enrollSkipWait => 'Không chờ nữa';

  @override
  String get enrollIncompleteTitle => 'Đăng ký hoàn tất nhưng có sự cố';

  @override
  String get enrollIncompleteBody =>
      'Hãy mở các thiết bị cần chú ý và kiểm tra các bước được đánh dấu không thành công. Thiết bị vẫn có thể đã được đăng ký; bạn có thể hoàn tất phần còn lại trên trang thiết bị của nó.';

  @override
  String get enrollOpenDevice => 'Mở trang thiết bị';

  @override
  String get enrollWaitAgain => 'Chờ hồ sơ lại';

  @override
  String get msgHashFormatInvalid =>
      'Đây không phải dữ liệu mã băm phần cứng từ Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'Số sê-ri trong dữ liệu mã băm phần cứng bị thiếu hoặc không hợp lệ.';

  @override
  String get msgHashDataInvalid =>
      'Mã băm phần cứng không đầy đủ hoặc không phải dữ liệu Base64 hợp lệ.';

  @override
  String get msgHashPartInvalid =>
      'Mã QR này không phải là một phần hợp lệ của mã băm phần cứng.';

  @override
  String get msgHashPartsMismatch =>
      'Các phần đã quét không khớp với nhau. Hãy quét lại chuỗi mã từ đầu.';

  @override
  String get msgNoGroupsFound => 'Không tìm thấy nhóm nào.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'Thiết bị có số sê-ri $serial đã được đăng ký trong Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft đã từ chối mã băm phần cứng: $error (mã $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'Việc này mất quá nhiều thời gian. Quá trình nhập vẫn có thể hoàn tất trong nền; hãy kiểm tra danh sách thiết bị sau.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'Không thể thêm thiết bị vào nhóm “$group”. Nhóm động không thể nhận thành viên trực tiếp.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Đối tượng thiết bị Entra chưa tồn tại nên không thể gán nhóm nào.   Hãy thêm nhóm sau.';

  @override
  String get groupAccessTitle => 'Thêm thiết bị mới vào nhóm';

  @override
  String get groupAccessBody =>
      'Đăng nhập bằng trình duyệt cũng yêu cầu các quyền Group.Read.All và GroupMember.ReadWrite.All. Các quyền này cần được quản trị viên đồng ý; nếu không có sự đồng ý đó, quá trình đăng nhập sẽ bị chặn. Các phương thức đăng nhập khác dùng quyền của đăng ký ứng dụng.';

  @override
  String get navRecent => 'Gần đây';

  @override
  String get enrollQueueTitle => 'Hàng đợi đăng ký';

  @override
  String get enrollQueueIntro =>
      'Quét nhiều thiết bị và thêm chúng vào hàng đợi, rồi bắt đầu tất cả cùng một lúc. Các thiết bị được đăng ký song song và bạn thấy trạng thái của từng thiết bị tại đây.';

  @override
  String get enrollQueueEmpty =>
      'Hàng đợi trống. Hãy quét một thiết bị và thêm vào hàng đợi.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial đã được thêm vào hàng đợi.';
  }

  @override
  String get enrollQueueOpen => 'Mở hàng đợi';

  @override
  String get enrollQueueStartAll => 'Bắt đầu tất cả';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Số thiết bị sẽ bắt đầu: $count.\n\nMã băm phần cứng được nhập vào Windows Autopilot của người thuê này và các thiết bị được đăng ký song song (tối đa $parallel thiết bị cùng lúc). Ứng dụng phải luôn mở cho đến khi việc đăng ký hoàn tất.';
  }

  @override
  String get enrollWaitProfileTitle => 'Chờ hồ sơ triển khai';

  @override
  String get enrollWaitProfileHelp =>
      'Khi tắt, một thiết bị được coi là hoàn tất ngay khi được đăng ký và các lựa chọn của bạn được áp dụng, mà không chờ hồ sơ triển khai. Áp dụng cho các lần đăng ký bắt đầu sau đó.';

  @override
  String get enrollSkipWaitAll => 'Không chờ nữa (tất cả thiết bị)';

  @override
  String get enrollQueueRemove => 'Xóa khỏi hàng đợi';

  @override
  String get enrollQueueRemoveTitle => 'Xóa thiết bị này khỏi hàng đợi?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial sẽ bị xóa khỏi hàng đợi. Quá trình đăng ký đang chạy sẽ bị dừng. Thiết bị đã được nhập vẫn được đăng ký trong Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'Xóa';

  @override
  String get enrollQueueClear => 'Xóa tất cả';

  @override
  String get enrollQueueClearTitle => 'Xóa tất cả thiết bị khỏi hàng đợi?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Số thiết bị trong hàng đợi: $count. Các quá trình đăng ký đang chạy sẽ bị dừng. Các thiết bị đã được nhập vẫn được đăng ký trong Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'Tất cả thiết bị đã sẵn sàng';

  @override
  String get enrollQueueReadyBody =>
      'Hãy khởi động lại các thiết bị mới ngay bây giờ (trong PowerShell: Restart-Computer, trong cửa sổ dòng lệnh: shutdown /r /t 0) và tiếp tục triển khai Autopilot.';

  @override
  String get enrollBackgroundNote =>
      'Bạn có thể rời khỏi trang này. Việc đăng ký vẫn tiếp tục khi ứng dụng còn mở.';

  @override
  String get enrollStateQueued => 'Trong hàng đợi';

  @override
  String get enrollStateRunning => 'Đang thực hiện';

  @override
  String get enrollStateReady => 'Sẵn sàng';

  @override
  String get enrollStateRegistered => 'Đã đăng ký';

  @override
  String get enrollStateAttention => 'Cần chú ý';

  @override
  String get enrollStateFailed => 'Không thành công';

  @override
  String get enrollStateStopped => 'Đã dừng';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Bước $step/$total: $name';
  }

  @override
  String get enrollHintReady =>
      'Hãy khởi động lại thiết bị (PowerShell: Restart-Computer) và tiếp tục với Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Đã đăng ký và cấu hình. Không chờ hồ sơ triển khai.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'Thiết bị $serial đã có trong hàng đợi.';
  }

  @override
  String get msgRecentHoursInvalid => 'Nhập một số nguyên giờ từ 1 đến 720.';

  @override
  String get recentTitle => 'Thiết bị đăng ký gần đây';

  @override
  String get recentIntro =>
      'Các thiết bị đã đăng ký vào Intune trong khoảng thời gian đã chọn, mới nhất trước.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes phút';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours giờ';
  }

  @override
  String get recentCustom => 'Tùy chỉnh';

  @override
  String get recentCustomLabel => 'Số giờ (1–720)';

  @override
  String get recentCustomApply => 'Hiển thị';

  @override
  String get recentRefresh => 'Làm mới';

  @override
  String recentSummary(Object period, Object count) {
    return 'Đã đăng ký trong $period qua: $count';
  }

  @override
  String get recentEmpty =>
      'Không có thiết bị nào đăng ký trong khoảng thời gian này.';

  @override
  String recentTruncated(Object count) {
    return 'Chỉ đọc được $count thiết bị. Hãy chọn khoảng thời gian ngắn hơn để xem tất cả thiết bị.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes phút trước';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours giờ trước';
  }

  @override
  String get recentComplianceOk => 'Tuân thủ';

  @override
  String get recentComplianceNot => 'Không tuân thủ';

  @override
  String get recentComplianceUnknown => 'Chưa rõ tuân thủ';

  @override
  String get recentDetailsTitle => 'Chi tiết thiết bị';

  @override
  String get recentHardwareLabel => 'Phần cứng';

  @override
  String get recentSystemLabel => 'Hệ điều hành';

  @override
  String get recentEnrolledLabel => 'Đã đăng ký';

  @override
  String get recentNoAutopilot =>
      'Thiết bị này chưa được đăng ký trong Windows Autopilot, nên không có thẻ nhóm và người dùng được gán từ Autopilot.';

  @override
  String get recentGroupsFailed =>
      'Không thể đọc các nhóm. Có thể thiếu quyền Group.Read.All (xem Cài đặt → Thêm thiết bị mới vào nhóm).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'Các mã tự động thay đổi, mặc định mỗi giây. Một vòng gồm $total mã mất khoảng $seconds giây ở tốc độ đó. Hãy giữ camera hướng vào màn hình cho đến khi thu thập đủ tất cả các phần.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Vẫn còn thiếu: $parts';
  }

  @override
  String get hashStartOver => 'Bắt đầu lại';

  @override
  String get hashAutoScan =>
      'Đang quét tự động: hãy giữ camera yên trước màn hình. Khoảng mỗi giây có một ảnh được kiểm tra.';

  @override
  String get ownAppRegistration => 'Đăng ký ứng dụng riêng (tùy chọn)';

  @override
  String get ownAppRegistrationHint =>
      'Chỉ cần thiết nếu tổ chức của bạn chặn ứng dụng khách của Microsoft. Để trống để sử dụng ứng dụng khách tích hợp sẵn.';
}
