<a id="top"></a>
# Autopilot Companion – Hướng dẫn sử dụng

| | |
|---|---|
| **Sản phẩm** | Autopilot Companion App (Android, iOS, Windows) |
| **Phiên bản** | 1.1.0 |
| **Ngôn ngữ** | 30 ngôn ngữ, xem [Ngôn ngữ](#sec-9) và [các bản dịch](../README.md) |
| **Bản gốc tiếng Anh** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Tất cả ngôn ngữ** | [README.md](../README.md) |

**Lịch sử tài liệu**

| Phiên bản | Ngày | Tác giả | Thay đổi |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Bản dịch của hướng dẫn sử dụng tiếng Anh, phiên bản 1.4.0. |

Ảnh chụp màn hình hiển thị giao diện tiếng Anh trên điện thoại, trừ khi có ghi chú khác. Chúng được tạo từ chính ứng dụng
(`tool/generate_manual_screenshots.ps1`), nên khớp với phiên bản hiện tại.

Ảnh chụp màn hình hiển thị giao diện tiếng Anh; tên nút và trường trong văn bản được ghi bằng tiếng Việt, như trong ứng dụng.

---

<a id="contents"></a>
## Mục lục

1. [Ứng dụng làm gì](#sec-1)
2. [Cài đặt phần mềm](#sec-2)
3. [Đăng nhập](#sec-3)
4. [Cài đặt](#sec-4)
5. [Không gian làm việc](#sec-5)
6. [Quét mã](#sec-6)
7. [Cấu hình thiết bị](#sec-7)
8. [Chế độ demo](#sec-8)
9. [Ngôn ngữ](#sec-9)
10. [Quyền riêng tư và bảo mật](#sec-10)
11. [Khắc phục sự cố](#sec-11)

---

<a id="sec-1"></a>
## 1. Ứng dụng làm gì

Autopilot Companion giúp nhân viên CNTT chuẩn bị các thiết bị Windows trong quá trình **cung cấp trước Windows Autopilot
(White Glove)**. Bạn nhận dạng thiết bị bằng mã QR, mã vạch hoặc số sê-ri, sau đó, trong Microsoft
Intune / Autopilot:

- thay đổi **tên thiết bị dự kiến** (tên máy tính),
- thay đổi **thẻ nhóm**,
- **gán hoặc xóa người dùng Autopilot**,
- xem trạng thái **Intune và Entra ID** của thiết bị ở chế độ chỉ đọc.

Ứng dụng không bao giờ bắt đầu triển khai, đặt lại hoặc khởi động lại, và một mã đã quét không bao giờ tự thay đổi bất kỳ điều gì.
Mọi thay đổi đều cần bạn xác nhận.

**Bạn cần**

- Một tài khoản cơ quan Microsoft trong người thuê sở hữu các thiết bị, với vai trò Intune được phép quản lý
  thiết bị Windows Autopilot.
- Đối với các phương thức đăng nhập bằng trình duyệt và ứng dụng doanh nghiệp: ID người thuê và ID ứng dụng (ứng dụng khách) của một
  đăng ký ứng dụng (xem [ENTRA_SETUP.md](ENTRA_SETUP.md)). Các phương thức khác không cần cả hai.

**So sánh với hai ứng dụng mà ứng dụng này dựa trên**

Ứng dụng này là phiên bản kế nhiệm của ứng dụng mẫu Xamarin đã lưu trữ
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) từ Microsoft và tiếp nhận
các chức năng của
[Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
của Mike’s MDM Blog. Dấu “–” nghĩa là chức năng không được mô tả trong nguồn đó.

| Chức năng | Ứng dụng mẫu của Microsoft | Power Apps companion | Ứng dụng này |
|---|:---:|:---:|:---:|
| Đăng nhập vào người thuê của chính bạn | ✔ | ✔ | ✔ (4 phương thức, MFA) |
| Làm việc trong người thuê khác (khách / đối tác) | ✔ (ID người thuê) | – | ✔ |
| Tìm kiếm thiết bị theo số sê-ri | ✔ | ✔ | ✔ |
| Quét mã QR cung cấp trước | ✔ | ✔ | ✔ |
| Quét mã vạch số sê-ri | – | ✔ | ✔ (cả nhãn tên thiết bị) |
| Thay đổi thẻ nhóm | ✔ | ✔ | ✔ |
| Chọn thẻ nhóm từ danh sách | – | ✔ | ✔ (danh sách thả xuống các thẻ đã dùng trong Intune, thẻ mới cần xác nhận, [7.1](#sec-7-1)) |
| Thay đổi tên thiết bị dự kiến | ✔ | – | ✔ |
| Gán, thay đổi hoặc xóa người dùng | ✔ | ✔ | ✔ |
| Hiển thị chi tiết thiết bị Intune / Entra | – | ✔ | ✔ |
| Tra cứu ứng dụng Intune theo ID (khắc phục sự cố ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), cả theo tên |
| Android, iOS và Windows từ một cơ sở mã | Xamarin (không còn được hỗ trợ) | Power Apps | ✔ Flutter |
| Khóa ứng dụng, 30 ngôn ngữ, bản demo ngoại tuyến | – | – | ✔ |

<a id="sec-2"></a>
## 2. Cài đặt phần mềm

| Nền tảng | Cách thực hiện |
|---|---|
| **Windows 10/11 (x64)** | Chạy `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, hoặc giải nén `AutopilotCompanion-1.1.0-Windows-x64.zip` và khởi động `autopilot_companion.exe`. |
| **Android 7.0+** | Sao chép `AutopilotCompanion-1.1.0-Android-debug.apk` vào điện thoại, mở tệp và cho phép “Cài đặt ứng dụng không rõ nguồn gốc” cho trình quản lý tệp của bạn. Cho phép camera khi trình quét yêu cầu. |
| **iOS** | Được xây dựng bằng Xcode trên máy Mac và phân phối qua TestFlight hoặc App Store. |

Các tệp nằm trong thư mục `dist` cùng với `SHA256SUMS.txt` để kiểm tra các tệp tải xuống.

<a id="sec-3"></a>
## 3. Đăng nhập

Trang đăng nhập yêu cầu các thông tin của phương thức đã chọn. **Khám phá bản demo ngoại tuyến** hoạt động mà không cần
tài khoản Microsoft ([chế độ demo](#sec-8)). Hai nút ở góc trên bên phải dùng để chuyển
[ngôn ngữ](#sec-9) và mở [cài đặt](#sec-4).

| 1. Trình duyệt (khuyến nghị) | 2. Mã (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Tên người dùng & mật khẩu** | **4. Ứng dụng doanh nghiệp** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

Dòng **Xác thực: …** hiển thị phương thức hiện tại. **Thay đổi** mở phần cài đặt.

Thẻ bắt đầu bằng tiêu đề **Ứng dụng đồng hành cho Microsoft Intune Autopilot**. Ở cuối thẻ, **Dựa trên** liên kết đến
ứng dụng mẫu của Microsoft và Power Apps companion mà ứng dụng này dựa trên (chúng mở trong trình duyệt). Đây là một
ứng dụng độc lập của Carecon và không liên kết với Microsoft.

<a id="sec-3-1"></a>
### 3.1 Đăng nhập người dùng (trình duyệt) – khuyến nghị

Hỗ trợ MFA và Truy nhập có điều kiện.

1. Nhập **ID thư mục (người thuê)** và **ID ứng dụng (ứng dụng khách)** của đăng ký ứng dụng của bạn.
2. Nhấn **Đăng nhập bằng Microsoft**. Trình duyệt hệ thống mở ra; hãy đăng nhập và phê duyệt MFA.
3. Trình duyệt quay lại ứng dụng, và ứng dụng mở không gian làm việc.

Hai ID này được ghi nhớ trên thiết bị này (chúng không phải là bí mật). **Xóa cấu hình** sẽ xóa chúng.

<a id="sec-3-2"></a>
### 3.2 Đăng nhập người dùng bằng mã (MFA)

Cách dễ nhất cho các tài khoản có MFA. **Không cần ID người thuê và ID ứng dụng.**

1. Nhập **Tên người dùng (UPN)** của bạn, ví dụ `alex@contoso.com`, và nhấn **Đăng nhập bằng mã**.
2. Một hộp thoại hiển thị một mã ngắn và trang của Microsoft.
3. Nhấn **Mở trang đăng nhập**, hoặc mở trang trên thiết bị khác, ví dụ điện thoại của bạn. Nhập mã, đăng nhập và
   phê duyệt MFA. **Sao chép mã** đưa mã vào bảng nhớ tạm.
4. Ứng dụng tự đăng nhập ngay khi bạn hoàn tất. **Hủy** dừng việc chờ. Mã có hiệu lực trong 15 phút.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>
### 3.3 Tên người dùng & mật khẩu

Dành cho người thuê thử nghiệm và các tài khoản không có MFA. **Không cần ID người thuê và ID ứng dụng.**

1. Nhập **Tên người dùng (UPN)** (`name@company.com`) và **Mật khẩu**. Biểu tượng con mắt hiện hoặc ẩn mật khẩu.
2. Nhấn **Đăng nhập bằng Microsoft**.

**Nếu tài khoản yêu cầu MFA, ứng dụng tự động tiếp tục bằng đăng nhập bằng mã** và giải thích lý do:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft không khuyến khích dùng mật khẩu trong ứng dụng. Truy nhập có điều kiện có thể chặn phương thức này; khi đó hãy dùng đăng nhập bằng trình duyệt.

<a id="sec-3-4"></a>
### 3.4 Ứng dụng doanh nghiệp (bí mật ứng dụng khách)

Ứng dụng hoạt động với tư cách chính đăng ký ứng dụng, không có người dùng đăng nhập.

1. Nhập **ID người thuê**, **ID ứng dụng (ứng dụng khách)** và **giá trị bí mật ứng dụng khách** (không phải ID bí mật).
2. Nhấn **Kết nối bằng ứng dụng doanh nghiệp**.

Hãy dùng một đăng ký riêng với đặc quyền tối thiểu và thường xuyên xoay vòng bí mật.

<a id="sec-3-5"></a>
### 3.5 Lỗi nhập liệu

Các trường bị thiếu hoặc sai được đánh dấu trước khi bất kỳ điều gì được gửi đến Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Trên máy tính để bàn hoặc máy tính bảng, trang hiển thị thêm một bảng bên cạnh biểu mẫu:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>
## 4. Cài đặt

Mở phần cài đặt bằng biểu tượng bánh răng trên trang đăng nhập (hoặc **Thay đổi** trong dòng *Xác thực*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Phương thức xác thực** – chọn một trong bốn phương thức. Lựa chọn được lưu ngay và được trang
đăng nhập sử dụng. Một số phương thức hiển thị gợi ý, ví dụ rằng Microsoft không khuyến khích dùng mật khẩu.

**Thông tin xác thực**

- **Lưu thông tin xác thực trên thiết bị này** **tắt theo mặc định**. Khi bật và đăng nhập thành công, ứng dụng
  lưu tên người dùng, mật khẩu hoặc bí mật ứng dụng khách của bạn được mã hóa trong kho khóa của hệ thống (Keychain trên iOS,
  Keystore trên Android, Credential Manager trên Windows). Chúng được điền lại ở lần khởi động tiếp theo.
- Với đăng nhập bằng mã, chỉ tên người dùng được lưu. Đăng nhập bằng trình duyệt không bao giờ lưu mật khẩu.
- **Xóa thông tin xác thực đã lưu** xóa mọi thứ. Tắt tùy chọn này cũng xóa chúng.

**Ngôn ngữ** – chọn ngôn ngữ của ứng dụng (xem [Ngôn ngữ](#sec-9)).

<a id="sec-4-1"></a>
### 4.1 Bảo vệ ứng dụng (mở khóa bằng sinh trắc học)

Bạn có thể yêu cầu vân tay, quét khuôn mặt hoặc mã PIN của thiết bị mỗi lần mở ứng dụng. Nhờ đó, thông tin xác thực đã lưu
luôn bị khóa sau danh tính thiết bị của bạn, ngay cả khi người khác cầm điện thoại hoặc PC đang được mở khóa.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Mở **Cài đặt → Bảo vệ ứng dụng** và bật **Mở khóa bằng sinh trắc học**. Hệ thống yêu cầu bạn xác nhận
   danh tính một lần. Việc **tắt** khóa cũng cần xác nhận tương tự.
2. Chọn **Khóa ứng dụng**: *Ngay khi thoát khỏi ứng dụng*, *Sau 1 phút* (mặc định), *Sau 5 phút* hoặc
   *Sau 15 phút*. Ứng dụng khóa lại khi bạn quay lại sau khoảng thời gian này.
3. Khi khóa được bật, ứng dụng khởi động với **màn hình khóa**. Lời nhắc của hệ thống tự xuất hiện; nhấn **Mở khóa**
   để hiển thị lại. Không có gì của ứng dụng, kể cả thông tin xác thực đã lưu, được tải trước khi bạn mở khóa.
4. Trên Android và iOS, nội dung ứng dụng bị ẩn khi ứng dụng ở chế độ nền hoặc trong trình chuyển ứng dụng.
   Trên Windows, ứng dụng khóa khi bị thu nhỏ lâu hơn khoảng thời gian đã chọn.

Ghi chú:

- Khóa hoạt động với **Face ID / Touch ID** (iOS), **vân tay / khuôn mặt / PIN / hình mở khóa** (Android) và
  **Windows Hello** (Windows). Mã PIN hoặc mật khẩu của thiết bị luôn được chấp nhận làm phương án dự phòng, nên cảm biến hỏng không bao giờ
  khiến bạn bị khóa ngoài. Nếu thiết bị chưa thiết lập khóa màn hình hoặc sinh trắc học, công tắc sẽ hiển thị một thông báo.
- Ứng dụng không bao giờ nhìn thấy hoặc lưu dữ liệu sinh trắc học. Hệ điều hành thực hiện việc kiểm tra.
- Việc đăng nhập, lời nhắc cấp quyền camera và bộ chọn hình ảnh không kích hoạt khóa.
- Nếu bạn không thể mở khóa ứng dụng nữa (ví dụ khóa màn hình của thiết bị đã bị gỡ), hãy nhấn
  **Không thể mở khóa? Đặt lại ứng dụng** trên màn hình khóa. Sau khi xác nhận, thao tác này **xóa** thông tin xác thực đã lưu, các
  ID người thuê và ID ứng dụng đã lưu cùng cài đặt khóa. Nó không bao giờ mở chúng. Ngôn ngữ và phương thức đăng nhập được giữ lại.
- Khóa bảo vệ trước việc truy nhập thông thường. Nó không bảo vệ trước thiết bị đã root hoặc jailbreak.
- Mẹo: khi bạn bật **Lưu thông tin xác thực**, trang cài đặt nhắc bạn bật cả khóa ứng dụng.

<a id="sec-5"></a>
## 5. Không gian làm việc

Sau khi đăng nhập, không gian làm việc hiển thị các thiết bị Autopilot của người thuê của bạn.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Phần đầu trang**: menu ngôn ngữ, thông báo quyền riêng tư và **Kết thúc phiên ứng dụng** (biểu tượng mũi tên). Kết thúc phiên
  sẽ xóa các mã thông báo khỏi bộ nhớ. Nó **không** đăng xuất bạn khỏi Windows hoặc tài khoản Microsoft của bạn trong trình duyệt.
- **Quét mã thiết bị** khởi động [trình quét](#sec-6).
- **Thiết bị Autopilot**: nhấn vào một thiết bị để [cấu hình](#sec-7). **Tải lại thiết bị** (mũi tên
  tròn) hoặc kéo danh sách xuống để làm mới. **Tải thêm thiết bị** tải trang tiếp theo.
- **Tìm kiếm số sê-ri**: nhập một phần số sê-ri và nhấn mũi tên hoặc Enter.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

Không gian làm việc có ba tab: **Không gian làm việc** (thiết bị), **Ứng dụng** (tra cứu ứng dụng, xem bên dưới) và **Kết nối**.

<a id="sec-5-1"></a>
### 5.1 Ứng dụng: tra cứu một ứng dụng Intune

Tab **Ứng dụng** trả lời câu hỏi “ứng dụng nào nằm sau ID này?”. Nhật ký Intune Management Extension và việc khắc phục sự cố
Enrollment Status Page (ESP) chỉ nêu tên các ứng dụng bằng ID, ví dụ khi một ứng dụng không cài đặt được
trong quá trình Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Nhập hoặc dán một **ID ứng dụng** (GUID) hoặc một phần của **tên ứng dụng** hoặc nhà xuất bản. Biểu tượng bảng nhớ tạm dán văn bản
   và tìm kiếm ngay. Nếu bạn dán cả một dòng nhật ký, GUID đầu tiên trong dòng sẽ được sử dụng.
2. Nhấn mũi tên hoặc Enter. Một ID hiển thị đúng ứng dụng đó. Một tên hiển thị tối đa 50 ứng dụng khớp, sắp xếp theo tên.
3. Mỗi kết quả hiển thị tên, nhà xuất bản, loại (ví dụ `win32LobApp`), việc đã gán hay chưa, trạng thái, ID
   ứng dụng (chọn văn bản hoặc nhấn **Sao chép ID ứng dụng**), các ngày và phần đầu của mô tả.

Việc tra cứu chỉ đọc. Nó cần quyền Intune để đọc ứng dụng
(`DeviceManagementApps.Read.All`, xem [ENTRA_SETUP.md](ENTRA_SETUP.md)). Chế độ demo có ba ứng dụng giả định,
ví dụ ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

Tab **Kết nối** hiển thị người thuê, tài khoản và những gì ứng dụng có thể và không thể làm:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Trên màn hình rộng, các tab chuyển sang thanh bên:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-6"></a>
## 6. Quét mã

Trình quét đọc mã QR (ví dụ mã cung cấp trước Autopilot), mã vạch (số sê-ri) và
nhãn tên thiết bị.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Nguồn | Cách thực hiện |
|---|---|
| **Camera** | Nhấn **Bật camera** và cho phép camera. Trên Android và iOS, mã được phát hiện tự động. Trên Windows nhấn **Chụp & giải mã**. **Tắt camera** để tắt camera. |
| **Hình ảnh** | **Nhập hình ảnh** đọc một tệp PNG hoặc JPEG (tối đa 20 MB). |
| **Máy quét phần cứng / bàn phím** | Máy quét USB và Bluetooth nhập vào **Nội dung mã** và thường kết thúc bằng Enter. Bạn cũng có thể nhập văn bản và nhấn **Dùng văn bản**. |

Hình ảnh được giải mã trên thiết bị và không bao giờ được tải lên. Camera chỉ khởi động sau khi bạn nhấn nút.

**Sau khi quét từ không gian làm việc**, ứng dụng hiển thị những gì đã tìm thấy và hỏi trước khi tìm kiếm:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Nhấn **Tìm thiết bị**. Một mã có ID Autopilot sẽ mở thiết bị đó. Một số sê-ri mở thiết bị có đúng
số sê-ri đó. Mã của người thuê khác bị từ chối. Địa chỉ web trong mã không bao giờ được mở.

<a id="sec-7"></a>
## 7. Cấu hình thiết bị

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Tên thiết bị Windows dự kiến** – tên được đặt cho thiết bị trong quá trình triển khai. Để trống nghĩa là hồ sơ
   triển khai đặt tên cho thiết bị. 1–15 chữ cái, chữ số hoặc dấu gạch nối, không chỉ gồm chữ số. Biểu tượng QR trong trường đọc
   tên từ một nhãn.
2. **Thẻ nhóm** – một danh sách thả xuống. Xem [Thẻ nhóm](#sec-7-1) bên dưới.
3. Nhấn **Xem lại & lưu thay đổi**. Một bản tóm tắt hiển thị giá trị cũ và mới. Xác nhận bằng **Xác nhận thay đổi**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft áp dụng các thay đổi Autopilot với độ trễ. Các trường vẫn bị khóa; hãy nhấn **Tải lại trạng thái đám mây** sau một
   lúc chờ ngắn và kiểm tra các giá trị. Nếu người khác đã thay đổi thiết bị trong thời gian này, ứng dụng dừng lại và yêu cầu bạn tải lại.

<a id="sec-7-1"></a>
### 7.1 Thẻ nhóm

Thẻ nhóm không được gõ vào. Trường **Thẻ nhóm** là một danh sách thả xuống với các thẻ nhóm mà các thiết bị Autopilot
của người thuê của bạn đã sử dụng trong Intune (được tải khi trang mở ra, sắp xếp theo tên). Danh sách cũng hiển thị thẻ
riêng của thiết bị.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Chọn một thẻ** từ danh sách. Chỉ những thẻ đã được sử dụng mới có thể được chọn.
- **Xóa thẻ** bằng mục đầu tiên, **Không có thẻ nhóm**.
- **Thêm thẻ mới** bằng **Thêm thẻ nhóm mới**. Nhập tên (tối đa 128 ký tự, không có ký tự điều khiển)
  và nhấn **Tiếp tục**. Sau đó ứng dụng hỏi **Tạo thẻ nhóm mới?** và nêu tên thẻ. Chỉ sau khi bạn xác nhận bằng
  **Tạo thẻ** thì thẻ mới được chọn. Thẻ hiển thị dưới dạng *tên (mới)* cho đến khi được lưu. Nếu tên đã tồn tại (kể cả khác
  chữ hoa chữ thường), thẻ hiện có được chọn và không có câu hỏi nào được đặt ra.
- Chưa có gì được ghi. Thay đổi, kể cả thẻ mới, chỉ được áp dụng bằng **Xem lại & lưu thay đổi** và bước xác nhận của nó.
- Trong khi danh sách đang tải, trường bị vô hiệu hóa. Nếu không thể tải, lỗi được hiển thị cùng với **Tải lại thẻ nhóm**;
  bạn vẫn có thể xóa thẻ hoặc thêm thẻ mới kèm xác nhận.

Hãy kiểm tra kỹ chính tả của thẻ mới: các nhóm thiết bị động và việc gán Autopilot phụ thuộc vào thẻ.
Ai được thay đổi thiết bị nào do các vai trò Intune và thẻ phạm vi của tài khoản bạn quyết định, không phải do danh sách này.

**Người dùng Autopilot** – **Chọn người dùng** tìm kiếm trong người thuê theo tên hoặc phần đầu của UPN (tối đa 25 kết quả). **Xóa việc gán**
xóa người dùng. Cả hai đều yêu cầu xác nhận.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Danh tính & trạng thái quản lý hiện tại** hiển thị ID Autopilot, số sê-ri (chỉ đọc) và, khi có,
các bản ghi Intune và Entra ID. Chúng có thể bị thiếu trong giai đoạn cung cấp trước, điều này là bình thường.

Các thay đổi tại đây không đổi tên thiết bị Windows đã được quản lý và không thay đổi người dùng chính trong Intune.

<a id="sec-8"></a>
## 8. Chế độ demo

**Khám phá bản demo ngoại tuyến** mở không gian làm việc với hai thiết bị giả định. Không có gì được gửi đến Microsoft và
các thay đổi chỉ nằm trong bộ nhớ cho đến khi bạn rời khỏi bản demo. Hãy dùng nó để thử ứng dụng, để đào tạo hoặc để xét duyệt trên cửa hàng ứng dụng.
Các màn hình demo có biểu ngữ **DEMO**.

<a id="sec-9"></a>
## 9. Ngôn ngữ

Ứng dụng theo ngôn ngữ của thiết bị và hỗ trợ 30 ngôn ngữ: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română và ਪੰਜਾਬੀ.
Các ngôn ngữ khác hiển thị tiếng Anh. Tiếng Ả Rập, tiếng Ba Tư và tiếng Urdu được viết từ phải sang trái và toàn bộ bố cục được lật gương.
Đổi ngôn ngữ bằng biểu tượng dịch (hoặc trong phần cài đặt). Danh sách có thể cuộn:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Mặc định của hệ thống** quay lại ngôn ngữ của thiết bị. Lựa chọn được ghi nhớ. Trên Android 13+ và iOS, bạn cũng có thể
đặt ngôn ngữ cho từng ứng dụng trong cài đặt hệ thống.

<a id="sec-10"></a>
## 10. Quyền riêng tư và bảo mật

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Hình ảnh được xử lý trên thiết bị và không bao giờ được tải lên. Không có quảng cáo, không có phân tích.
- Dữ liệu thiết bị chỉ được trao đổi với Microsoft Graph trong người thuê mà bạn đã đăng nhập.
- Mã thông báo và dữ liệu thiết bị chỉ nằm trong bộ nhớ và bị hủy khi phiên ứng dụng kết thúc.
- Chỉ ID người thuê, ID ứng dụng và ngôn ngữ được lưu dưới dạng văn bản thường. Mật khẩu và bí mật ứng dụng khách chỉ được lưu
  nếu bạn bật **Lưu thông tin xác thực**, và khi đó chỉ trong kho khóa của hệ điều hành.
- **Khóa ứng dụng** tùy chọn ([4.1](#sec-4-1)) cho phép hệ điều hành xác minh bạn bằng
  vân tay, khuôn mặt hoặc mã PIN của thiết bị trước khi ứng dụng mở. Dữ liệu sinh trắc học không bao giờ đến được ứng dụng.
- Việc đăng nhập sử dụng các trang của Microsoft (trình duyệt hoặc mã). Trang mã chỉ được mở với các địa chỉ HTTPS của Microsoft.
- **Quyền riêng tư** hiển thị thông báo bất cứ lúc nào, cùng với các giấy phép nguồn mở.

<a id="sec-11"></a>
## 11. Khắc phục sự cố

| Thông báo | Cần làm gì |
|---|---|
| Tên người dùng hoặc mật khẩu không hợp lệ. | Kiểm tra tài khoản. Thử đăng nhập bằng trình duyệt hoặc bằng mã. |
| Tài khoản này yêu cầu xác thực đa yếu tố… | Dùng **Đăng nhập người dùng bằng mã (MFA)** hoặc đăng nhập bằng trình duyệt. |
| Một chính sách Truy nhập có điều kiện đã chặn đăng nhập. | Tổ chức của bạn chặn phương thức này. Dùng đăng nhập bằng trình duyệt với đăng ký ứng dụng của bạn. |
| Ứng dụng đăng nhập không khả dụng trong người thuê này. | Ứng dụng Microsoft Intune PowerShell không được cho phép trong người thuê. Hãy liên hệ quản trị viên hoặc dùng đăng nhập bằng trình duyệt. |
| Thiếu sự đồng ý cho các quyền của ứng dụng. | Quản trị viên phải cấp sự đồng ý của quản trị viên. |
| Không tìm thấy người thuê. | Kiểm tra miền của tên người dùng hoặc ID người thuê. |
| Hãy nhập tên người dùng dưới dạng name@company.com… | Người thuê được lấy từ miền của tên người dùng. |
| Mã đã hết hạn… / Đăng nhập đã bị từ chối. | Bắt đầu lại đăng nhập bằng mã. |
| Bí mật ứng dụng khách không hợp lệ / đã hết hạn. | Nhập **giá trị** bí mật, không phải ID bí mật, hoặc tạo bí mật mới. |
| HTTP 403: Thiếu quyền… | Tài khoản thiếu vai trò Intune, hoặc thiếu sự đồng ý của quản trị viên. |
| HTTP 404: Không tìm thấy thiết bị… | Sai mã hoặc sai người thuê. |
| HTTP 429: Microsoft đang giới hạn số lượng yêu cầu… | Đợi số giây được hiển thị rồi thử lại. |
| Mã QR này thuộc về một người thuê khác. | Bạn đang đăng nhập vào người thuê khác với người thuê trong mã QR. |
| Không tìm thấy mã QR hoặc mã vạch có thể đọc được. | Đưa lại gần hơn, tránh ánh sáng chói, hoặc nhập số sê-ri. |
| Camera không khả dụng. | Cho phép camera trong cài đặt hệ thống hoặc dùng **Nhập hình ảnh** / nhập thủ công. |
| Không thể lưu hoặc đọc thông tin xác thực một cách an toàn trên thiết bị này. | Kho khóa của thiết bị bị khóa hoặc không khả dụng. Tắt **Lưu thông tin xác thực** hoặc mở khóa thiết bị. |
| Thiết bị này chưa thiết lập vân tay, khuôn mặt hoặc khóa màn hình… | Thiết lập khóa màn hình hoặc sinh trắc học trong cài đặt thiết bị, rồi bật lại khóa ứng dụng. |
| Quá nhiều lần thử không thành công… | Đợi một lát hoặc mở khóa thiết bị bằng mã PIN, rồi nhấn **Mở khóa** lần nữa. |
| Không thể xác minh danh tính. | Nhấn **Mở khóa** và thử lại. Dùng mã PIN của thiết bị nếu cảm biến liên tục không hoạt động. |
| Nhập ID ứng dụng (GUID) hoặc ít nhất hai ký tự của tên ứng dụng. | Việc tra cứu ứng dụng cần một GUID đầy đủ hoặc từ hai ký tự trở lên của tên. |
| Không tìm thấy ứng dụng / Không tìm thấy ứng dụng Intune nào có ID này. | Kiểm tra ID và người thuê. Tên được tìm trong tên ứng dụng và nhà xuất bản. |
| HTTP 403 trong tab **Ứng dụng**. | Tài khoản hoặc đăng ký ứng dụng thiếu `DeviceManagementApps.Read.All` hoặc vai trò Intune được phép đọc ứng dụng. |
| Không thể tải thẻ nhóm (lỗi kèm **Tải lại thẻ nhóm**). | Kiểm tra kết nối và quyền Intune, rồi nhấn **Tải lại thẻ nhóm**. Việc xóa thẻ hoặc thêm thẻ mới vẫn hoạt động. |
| Tôi không thể mở khóa ứng dụng nữa. | Nhấn **Không thể mở khóa? Đặt lại ứng dụng** trên màn hình khóa (xóa thông tin xác thực và ID đã lưu). |

Nếu sự cố vẫn còn, hãy ghi lại **ID yêu cầu** được hiển thị cùng với các lỗi HTTP và gửi cho quản trị viên của bạn.
Việc thiết lập đăng ký ứng dụng được mô tả trong [ENTRA_SETUP.md](ENTRA_SETUP.md).
