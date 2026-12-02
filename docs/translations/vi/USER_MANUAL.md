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
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Bản dịch của hướng dẫn sử dụng tiếng Anh, phiên bản 1.4.0. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Cập nhật cho tab Đăng ký, hướng dẫn sử dụng tiếng Anh phiên bản 1.5.0. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Hàng đợi đăng ký: quét nhiều thiết bị, bắt đầu chúng cùng lúc, trạng thái của từng thiết bị, bỏ qua việc chờ, xóa thiết bị (mục 5.2, ảnh chụp màn hình 33–38); tab Gần đây mới với các thiết bị đã đăng ký trong 30 phút đến 24 giờ qua hoặc số giờ tùy chỉnh (mục 5.3, ảnh chụp màn hình 39–40); người dùng demo Peter Parker (peter@contoso.com) và thẻ nhóm Bern_DE. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Tab Gần đây: nhấn vào một thiết bị để xem thẻ nhóm, người dùng được gán và các nhóm của thiết bị (mục 5.3, ảnh chụp màn hình 41); hướng dẫn sử dụng tiếng Anh phiên bản 1.7.0. |
| 1.8.0 | 2026-12-01 | Wolfgang Bäck                     | Trình quét cho các mã QR xoay vòng: tổng quan các phần, các phần còn thiếu, thời gian của một vòng, bắt đầu lại, tự động chụp trên Windows (mục 5.2); hướng dẫn sử dụng tiếng Anh phiên bản 1.9.0. |
| 1.9.0 | 2026-12-02 | Wolfgang Bäck                     | Đăng nhập bằng trình duyệt chỉ cần tên người dùng; đăng ký ứng dụng riêng là một phần tùy chọn (mục 3.1); hướng dẫn sử dụng tiếng Anh phiên bản 1.11.0. |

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
- Đối với phương thức đăng nhập bằng ứng dụng doanh nghiệp: ID người thuê và ID ứng dụng (ứng dụng khách) của một đăng
  ký ứng dụng (xem [ENTRA_SETUP.md](ENTRA_SETUP.md)). Các phương thức đăng nhập người dùng (trình duyệt, mã, mật khẩu)
  không cần cả hai.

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
| Đăng ký thiết bị mới (mã băm phần cứng) kèm thẻ nhóm, người dùng và các nhóm | chỉ có tập lệnh `Get-WindowsAutopilotInfo -Online` | – | ✔ ([5.2](#sec-5-2)), bằng mã QR, chờ đến khi hoàn tất |
| Android, iOS và Windows từ một cơ sở mã | Xamarin (không còn được hỗ trợ) | Power Apps | ✔ Flutter |
| Khóa ứng dụng, 30 ngôn ngữ, bản demo ngoại tuyến | – | – | ✔ |

<a id="sec-2"></a>
## 2. Cài đặt phần mềm

| Nền tảng | Cách thực hiện |
|---|---|
| **Windows 10/11 (x64)** | Chạy `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, hoặc giải nén `AutopilotCompanion-1.1.0-Windows-x64.zip` và khởi động `autopilot_companion.exe`. |
| **Android 7.0+** | Sao chép `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` vào điện thoại, mở tệp và cho phép “Cài đặt ứng dụng không rõ nguồn gốc” cho trình quản lý tệp của bạn. Cho phép camera khi trình quét yêu cầu. |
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

Hỗ trợ MFA và Truy nhập có điều kiện. **Không cần ID người thuê và ID ứng dụng.**

1. Nhập **Tên người dùng (UPN)** của bạn, ví dụ `alex@contoso.com`. Người thuê được xác định từ tên miền của nó.
2. Nhấn **Đăng nhập bằng Microsoft**. Trang Microsoft mở ra trong trình duyệt với tên của bạn đã được điền; hãy nhập mật
   khẩu và phê duyệt MFA.
3. Trình duyệt quay lại ứng dụng, và ứng dụng mở không gian làm việc.

Lần đăng nhập đầu tiên trong một người thuê cần sự đồng ý của quản trị viên một lần, xem
[Thiết lập Entra](ENTRA_SETUP.md). Chỉ khi tổ chức của bạn chặn ứng dụng khách Microsoft tích hợp sẵn: mở **Đăng ký ứng
dụng riêng (tùy chọn)** và nhập **ID thư mục (người thuê)** và **ID ứng dụng (ứng dụng khách)** của đăng ký ứng dụng của
bạn. Các ID này được ghi nhớ trên thiết bị này (chúng không phải là bí mật); **Xóa cấu hình** sẽ xóa chúng.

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
đăng nhập sử dụng. Một số phương thức hiển thị gợi ý, ví dụ rằng Microsoft không khuyến khích dùng mật khẩu. Với đăng nhập bằng trình duyệt,
công tắc **Thêm thiết bị mới vào nhóm** cũng yêu cầu các quyền `Group.Read.All` và
`GroupMember.ReadWrite.All` (cần sự đồng ý của quản trị viên; tắt theo mặc định để các lần đăng nhập hiện có vẫn hoạt động).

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

Không gian làm việc có năm tab: **Không gian làm việc** (thiết bị), **Đăng ký** (thiết bị mới, xem [5.2](#sec-5-2)),
**Gần đây** (thiết bị đăng ký gần đây, xem [5.3](#sec-5-3)), **Ứng dụng** (tra cứu ứng dụng, xem bên dưới) và **Kết nối**.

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

<a id="sec-5-2"></a>

### 5.2 Đăng ký thiết bị mới

Tab **Đăng ký** đăng ký một thiết bị hoàn toàn mới vào Windows Autopilot, giống như `Get-WindowsAutopilotInfo -Online`, nhưng
không cần đăng nhập trên thiết bị mới: thiết bị hiển thị mã băm phần cứng dưới dạng mã QR, ứng dụng đọc chúng bằng
camera, nhập thiết bị vào Intune và chờ đến khi mọi thứ hoàn tất.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

Tab này chứa hướng dẫn từng bước, kèm các lệnh có thể sao chép:

1. **Mở cửa sổ dòng lệnh trên thiết bị mới**. Trong quá trình thiết lập Windows (OOBE), nhấn Shift+F10, rồi gõ
   `powershell`. Trên thiết bị đang chạy, hãy mở Windows PowerShell với quyền quản trị viên.
2. **Cài đặt tập lệnh**. Chạy `Set-ExecutionPolicy Bypass -Scope Process -Force` và
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Tạo mã băm phần cứng**. Chạy
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   Tập lệnh đọc mã băm và hiển thị nó dưới dạng một chuỗi mã QR trong một cửa sổ. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` và `-AddToGroup` là tùy chọn và được đưa vào các mã QR; bạn cũng có thể chọn chúng
   trong ứng dụng. Tham số `-QRCode` là mới trong tập lệnh cộng đồng
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Cho đến khi nó được xuất bản trên PowerShell Gallery, hãy tải
   tập lệnh `Community Version/get-windowsautopilotinfocommunity.ps1` từ nhánh `feature/qrcode-for-companion-app`
   của `wbaeck/WindowsAutopilotInfo` và chạy nó từ tệp.
4. **Quét mã băm phần cứng**. Nhấn **Quét mã băm phần cứng** và hướng camera vào các mã. Một mã băm phần cứng
   không vừa trong một mã QR, vì vậy cửa sổ hiển thị lần lượt các phần. Thứ tự không quan trọng và các mã lặp lại
   bị bỏ qua; một thanh tiến trình cho biết đã có bao nhiêu phần.
5. **Gán thẻ nhóm, người dùng chính và các nhóm** (xem bên dưới) và nhấn **Thêm vào hàng đợi**. Lặp lại các bước từ 3 đến 5
   cho từng thiết bị khác: **hàng đợi** tập hợp tất cả thiết bị đã quét.
6. **Bắt đầu hàng đợi và chờ cho đến khi hoàn tất**. Tất cả thiết bị trong hàng đợi được nhập và đăng ký cùng một lúc.
   Hàng đợi hiển thị trạng thái của từng thiết bị (xem bên dưới). Bạn có thể bỏ qua việc chờ hoặc rời khỏi trang.
7. **Khởi động lại và tiếp tục với Autopilot**. Khi hàng đợi báo **Sẵn sàng** cho một thiết bị, hãy khởi động lại thiết bị đó
   (`Restart-Computer` / `shutdown /r /t 0`) và tiếp tục với việc triển khai Autopilot.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Mã băm phần cứng có khoảng 4.000 ký tự trở lên, vì vậy tập lệnh hiển thị tối đa khoảng mười một mã QR lần lượt, mỗi mã trong 1 giây theo mặc định (`-QRDelay`), theo vòng lặp. Hãy giữ camera hướng vào màn hình cho đến khi thu thập đủ tất cả các phần. Trình quét hiển thị tổng quan có đánh số của các phần (các phần đã thu thập chuyển sang màu xanh lá), liệt kê các số còn thiếu và cho biết một vòng mất bao lâu (ví dụ 11 mã mất khoảng 11 giây ở tốc độ mặc định). Bạn có thể bắt đầu từ bất kỳ mã nào, thứ tự không quan trọng. Trên Windows, camera tự chụp ảnh khoảng mỗi giây; trên điện thoại, một lần rung ngắn xác nhận mỗi phần mới. **Bắt đầu lại** sẽ xóa các phần đã thu thập (điều này cũng tự động xảy ra khi bạn quét mã của một thiết bị khác).

Trình quét có các đầu vào giống như trong [Quét mã](#sec-6): camera trực tiếp trên Android và iOS, chụp ảnh tĩnh trên
Windows, **Nhập hình ảnh**, và văn bản gõ bằng bàn phím hoặc dán vào. Ngoài ra, **Nhập tệp CSV** đọc tệp mà
`Get-WindowsAutopilotInfo -OutputFile` ghi ra (có hoặc không có hàng tiêu đề, cả các cột **Group Tag** và
**Assigned User**), và bạn có thể dán văn bản CSV.

**Cài đặt của thiết bị mới**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Thẻ nhóm**: danh sách thả xuống các thẻ đã dùng trong Intune, giống hệt như trong [7.1](#sec-7-1). Một thẻ nhóm đến
  cùng các mã QR và còn mới đối với người thuê sẽ **không** được chọn tự động: nhấn **Xem lại thẻ nhóm mới** và
  xác nhận nó.
- **Người dùng chính**: **Chọn người dùng** tìm kiếm trong người thuê. Người dùng từ các mã QR được tra cứu theo UPN.
- **Nhóm**: **Thêm nhóm** tìm các nhóm bảo mật theo tên. Thiết bị được thêm vào chúng sau khi được đăng ký.
  Các nhóm có tư cách thành viên động và nhóm Microsoft 365 không được đề xuất vì chúng không thể nhận thiết bị trực tiếp.
- Tên thiết bị dự kiến từ `-AssignedComputerName` được hiển thị và được đặt sau khi đăng ký.
- Các tên từ mã QR không tồn tại trong người thuê được liệt kê, và bạn có thể chọn lại.

Nhấn **Thêm vào hàng đợi**. Chưa có gì được gửi đến Microsoft: thiết bị chỉ chờ trong hàng đợi. Một thông báo xác nhận
thiết bị đã được thêm, và tab **Đăng ký** hiển thị hàng đợi cùng số thiết bị theo từng trạng thái. Một số sê-ri chỉ có thể
có trong hàng đợi một lần.

**Hàng đợi đăng ký**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Hãy quét bao nhiêu thiết bị tùy ý và thêm chúng vào hàng đợi. **Mở hàng đợi** hiển thị tất cả thiết bị; **Bắt đầu tất cả (n)**
bắt đầu các thiết bị đang chờ.

- **Bắt đầu**: một hộp thoại yêu cầu xác nhận (ảnh chụp màn hình 35). Chỉ sau đó mã băm phần cứng mới được nhập vào Windows
  Autopilot của người thuê. Các thiết bị được xử lý **song song**, tối đa mười thiết bị cùng lúc; những thiết bị còn lại chờ
  có chỗ trống.
- **Trạng thái của từng thiết bị**: mỗi thiết bị hiển thị một trạng thái – *Trong hàng đợi*, *Đang thực hiện* kèm bước hiện tại
  (“Bước 2/7: Nhập mã băm phần cứng” và một thanh tiến trình), *Sẵn sàng*, *Đã đăng ký*, *Cần chú ý*, *Không thành công* hoặc
  *Đã dừng*. Nhấn vào một thiết bị để xem thẻ nhóm, người dùng, các nhóm và cả bảy bước cùng trạng thái và sự cố của chúng.
  Một bản tóm tắt ở trên cùng đếm số thiết bị theo từng trạng thái.
- **Bỏ qua việc chờ**: **Chờ hồ sơ triển khai** (công tắc) quyết định xem một thiết bị có chờ cho đến khi hồ sơ triển khai
  được gán hay không. Khi tắt, thiết bị được coi là **Đã đăng ký** ngay khi được nhập và các lựa chọn của bạn được áp dụng.
  **Không chờ nữa** (cho từng thiết bị) và **Không chờ nữa (tất cả thiết bị)** kết thúc việc chờ đối tượng Entra hoặc hồ sơ
  của các thiết bị đang chờ vào lúc đó. Bạn cũng có thể rời khỏi trang hàng đợi và làm việc tiếp: việc đăng ký vẫn tiếp tục
  ở chế độ nền khi ứng dụng còn mở.
- **Xóa**: biểu tượng thùng rác xóa một thiết bị, **Xóa tất cả** làm trống hàng đợi. Cả hai đều yêu cầu xác nhận
  (ảnh chụp màn hình 38). Quá trình đăng ký đang chạy sẽ dừng sau yêu cầu hiện tại; một thiết bị đã được nhập vẫn
  được đăng ký trong Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

Các bước của một thiết bị là: kiểm tra số sê-ri chưa được đăng ký, nhập mã băm phần cứng, chờ việc đăng ký
Autopilot, đặt thẻ nhóm và tên thiết bị, gán người dùng, thêm thiết bị vào các nhóm và chờ hồ sơ triển khai.
Ba bước đầu phải thành công; nếu một thiết bị thất bại ở đó, nó được đánh dấu **Không thành công** và các thiết bị khác
vẫn tiếp tục. Nếu một bước sau đó thất bại (ví dụ một nhóm), sự cố được hiển thị ở bước đó và thiết bị kết thúc với trạng thái
**Cần chú ý**.

Khi tất cả thiết bị đã xong và mỗi thiết bị là **Sẵn sàng** hoặc **Đã đăng ký**, hàng đợi báo **Tất cả thiết bị đã sẵn sàng**:
hãy khởi động lại các thiết bị mới và tiếp tục với Autopilot. Nếu không, hàng đợi báo **Đăng ký hoàn tất nhưng có sự cố**;
hãy mở các thiết bị cần chú ý, dùng **Mở trang thiết bị** để sửa phần còn lại và **Chờ hồ sơ lại** để chờ thêm lần nữa
(hồ sơ có thể mất nhiều thời gian hơn với các nhóm động). Việc nhập và các phép gán là những quy trình chậm
tại Microsoft; thời gian vài phút là bình thường. Hàng đợi chỉ được giữ trong bộ nhớ: nó trống trở lại sau khi bạn kết thúc
phiên làm việc của ứng dụng, và mã băm phần cứng không bao giờ được ghi vào đĩa.

Quyền: việc nhập cần `DeviceManagementServiceConfig.ReadWrite.All`. Để tìm kiếm và tham gia các nhóm, đăng nhập bằng
trình duyệt còn cần `Group.Read.All` và `GroupMember.ReadWrite.All`; các quyền này chỉ được yêu cầu khi bạn bật
**Cài đặt → Thêm thiết bị mới vào nhóm**, vì chúng cần sự đồng ý của quản trị viên (xem [ENTRA_SETUP.md](ENTRA_SETUP.md)).
Chế độ demo có nút **Dùng mã băm phần cứng mẫu (demo)** thêm một thiết bị giả định (người dùng Peter Parker,
peter@contoso.com, thẻ nhóm Bern_DE) vào hàng đợi; hãy nhấn nhiều lần để đưa nhiều thiết bị vào hàng đợi.

<a id="sec-5-3"></a>

### 5.3 Các thiết bị đã đăng ký gần đây

Tab **Gần đây** liệt kê các thiết bị đã đăng ký vào Intune trong một khoảng thời gian, mới nhất trước. Tab này giúp kiểm tra
xem các thiết bị của một lô có thực sự đã xuất hiện hay không, ví dụ sau khi bạn khởi động lại chúng cho Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Chọn **30 phút**, **1 giờ**, **4 giờ**, **12 giờ** hoặc **24 giờ**, hoặc **Tùy chỉnh**, nhập một số nguyên giờ (từ 1 đến 720)
  rồi nhấn **Hiển thị**. **Làm mới** (mũi tên tròn) tải lại danh sách.
- Mỗi thiết bị hiển thị tên, số sê-ri, người dùng, nhà sản xuất, kiểu máy, phiên bản hệ điều hành, thời gian đăng ký
  (ví dụ “12 phút trước”) và trạng thái tuân thủ (**Tuân thủ** hoặc **Không tuân thủ**).
- Nhấn vào một thiết bị để mở **Chi tiết thiết bị** (ảnh chụp màn hình 41): số sê-ri, phần cứng, hệ điều hành và thời gian đăng ký từ Intune, cùng **Thẻ nhóm** và người dùng được gán từ Autopilot (người dùng chính của Intune nếu Autopilot không có), cộng với các **Nhóm** mà thiết bị là thành viên. Thiết bị chưa đăng ký trong Autopilot sẽ cho biết điều đó. Việc đọc nhóm cần quyền Graph `Group.Read.All` (xem **Cài đặt → Thêm thiết bị mới vào nhóm**); nếu thiếu, trang hiển thị một gợi ý và phần chi tiết còn lại.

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
- Dữ liệu thiết bị chỉ được trao đổi với Microsoft Graph trong người thuê mà bạn đã đăng nhập. Mã băm phần cứng của
  một thiết bị mới chỉ được gửi đến Microsoft Graph khi bạn bắt đầu hàng đợi đăng ký.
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
| Ứng dụng đăng nhập không khả dụng trong người thuê này. | Ứng dụng Microsoft Graph Command Line Tools không được cho phép trong người thuê. Hãy liên hệ quản trị viên hoặc dùng đăng nhập bằng trình duyệt. |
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
| Đây không phải dữ liệu mã băm phần cứng từ Get-WindowsAutopilotInfo. / Mã băm phần cứng không đầy đủ hoặc không phải dữ liệu Base64 hợp lệ… | Văn bản không phải một phần mã QR hay CSV của tập lệnh. Hãy quét các mã QR do `-QRCode` hiển thị hoặc nhập CSV của `-OutputFile`. |
| Các phần đã quét không khớp với nhau. | Một mã bị hỏng hoặc thuộc về thiết bị khác. Hãy quét lại chuỗi mã từ đầu. |
| Thiết bị có số sê-ri … đã được đăng ký trong Autopilot. | Thiết bị đã tồn tại. Hãy mở thiết bị trong danh sách thiết bị thay vì đăng ký lại. |
| Thiết bị … đã có trong hàng đợi. | Mỗi số sê-ri chỉ có thể có trong hàng đợi một lần. Hãy mở hàng đợi để xem, hoặc xóa nó trước. |
| Nhập một số nguyên giờ từ 1 đến 720. | Khoảng thời gian tùy chỉnh của tab **Gần đây** phải nằm trong khoảng từ 1 đến 720 giờ. |
| Microsoft đã từ chối mã băm phần cứng… (mã …) | Microsoft đã từ chối việc nhập, ví dụ vì mã băm thuộc về một người thuê khác. Hãy kiểm tra mã trong tài liệu của Microsoft. |
| Việc này mất quá nhiều thời gian. Quá trình nhập vẫn có thể hoàn tất trong nền… | Microsoft xử lý chậm. Hãy kiểm tra danh sách thiết bị sau vài phút. |
| Không thể thêm thiết bị vào nhóm… | Nhóm là nhóm động, hoặc quá trình đăng nhập thiếu `GroupMember.ReadWrite.All` (hãy bật **Thêm thiết bị mới vào nhóm** trong cài đặt và đăng nhập lại), hoặc bạn không được phép thay đổi nhóm này. |
| Đối tượng thiết bị Entra chưa tồn tại… | Việc đăng ký chưa hoàn tất. Hãy thêm nhóm sau, trên trang thiết bị hoặc trong Entra. |

Nếu sự cố vẫn còn, hãy ghi lại **ID yêu cầu** được hiển thị cùng với các lỗi HTTP và gửi cho quản trị viên của bạn.
Việc thiết lập đăng ký ứng dụng được mô tả trong [ENTRA_SETUP.md](ENTRA_SETUP.md).
