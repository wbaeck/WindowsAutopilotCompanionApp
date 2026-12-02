<a id="top"></a>
# Thiết lập Microsoft Entra cho Autopilot Companion

Bản gốc tiếng Anh: [ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Lịch sử tài liệu**

| Phiên bản | Ngày | Tác giả | Thay đổi |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Phiên bản đầu tiên: các phương thức đăng nhập, quyền, thông tin xác thực đã lưu. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Khóa ứng dụng, quyền tra cứu ứng dụng Intune, ghi chú về quyền thẻ nhóm. Được dịch sang 30 ngôn ngữ (`translations/`). |
| 1.1.0-vi | 2026-11-30 | Wolfgang Bäck                     | Bản dịch của hướng dẫn tiếng Anh, phiên bản 1.1.0. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Cập nhật theo hướng dẫn tiếng Anh phiên bản 1.2.0 (đăng ký thiết bị mới, quyền nhóm). |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | Cập nhật theo hướng dẫn tiếng Anh phiên bản 1.4.0 (đăng nhập bằng trình duyệt chỉ cần tên người dùng; đăng ký ứng dụng riêng là tùy chọn). |

Ứng dụng có thể kết nối với một người thuê theo bốn cách. Hãy chọn phương thức trong **Cài đặt → Phương thức xác thực**.
Các phương thức đăng nhập người dùng (trình duyệt, mã, mật khẩu) dùng ứng dụng khách công khai tích hợp sẵn và không cần
ID nào, chỉ cần tên người dùng. Ứng dụng doanh nghiệp luôn dùng đăng ký ứng dụng của riêng bạn; đăng nhập bằng trình
duyệt có thể tùy chọn dùng một đăng ký.

| Phương thức | Cấp quyền | ID cần thiết | Quyền | Cần bí mật | MFA / Truy nhập có điều kiện |
|---|---|---|---|---|---|
| **Đăng nhập người dùng (trình duyệt)** – khuyến nghị | Mã ủy quyền + PKCE | Không (tên người dùng); đăng ký ứng dụng riêng là tùy chọn | Được ủy quyền | Không | Được hỗ trợ |
| **Đăng nhập người dùng bằng mã (MFA)** | Mã thiết bị | Không có (tên người dùng) | Được ủy quyền | Không | **Được hỗ trợ** |
| **Tên người dùng & mật khẩu** | Mật khẩu chủ sở hữu tài nguyên (ROPC) | Không có (tên người dùng) | Được ủy quyền | Không | Tiếp tục bằng đăng nhập bằng mã khi cần MFA |
| **Ứng dụng doanh nghiệp (bí mật ứng dụng khách)** | Thông tin xác thực của ứng dụng khách | Người thuê + ID ứng dụng | Ứng dụng | Có | Không áp dụng (không có người dùng) |

<a id="common-steps"></a>
## Các bước chung (đăng ký ứng dụng riêng)

Chỉ dành cho ứng dụng doanh nghiệp, hoặc cho đăng nhập bằng trình duyệt khi tổ chức của bạn chặn ứng dụng khách tích hợp sẵn.

1. Trung tâm quản trị Entra → **Đăng ký ứng dụng (App registrations)** → **Đăng ký mới (New registration)** (một người thuê).
2. Sao chép **ID thư mục (người thuê)** và **ID ứng dụng (ứng dụng khách)** vào trang đăng nhập
   (đăng nhập bằng trình duyệt: **Đăng ký ứng dụng riêng (tùy chọn)**).

<a id="browser-signin"></a>
## Đăng nhập người dùng (trình duyệt)

Khuyến nghị. Hỗ trợ MFA, khóa truy cập (passkeys) và Truy nhập có điều kiện. **Không cần ID người thuê, ID ứng dụng hay
đăng ký ứng dụng**:

1. Nhập tên người dùng của bạn (`alex@contoso.com`). Người thuê được xác định từ tên miền của nó; trang Microsoft mở ra
   với tên đã được điền sẵn.
2. Nhập mật khẩu và MFA trên trang Microsoft (trình duyệt trong ứng dụng trên Android/iOS, trình duyệt hệ thống trên
   Windows).
3. Ứng dụng đăng nhập bằng ứng dụng khách công khai của Microsoft *Microsoft Graph Command Line Tools*
   (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) và URI chuyển hướng đã đăng ký của nó `http://localhost`: ứng dụng lắng nghe
   trên một cổng cục bộ ngẫu nhiên và nhận phản hồi tại đó.
4. Các quyền được ủy quyền bên dưới cần **sự đồng ý của quản trị viên** một lần (*Đồng ý thay mặt tổ chức của bạn
   (Consent on behalf of your organization)* trong lần đăng nhập đầu tiên của quản trị viên, hoặc *Ứng dụng doanh nghiệp
   (Enterprise applications) → Microsoft Graph Command Line Tools → Quyền (Permissions)*).

### Tùy chọn: đăng ký ứng dụng riêng

Chỉ cần khi tổ chức của bạn chặn ứng dụng khách tích hợp sẵn. Mở **Đăng ký ứng dụng riêng (tùy chọn)** trên trang đăng
nhập và nhập ID người thuê và ID ứng dụng; chúng được ghi nhớ trên thiết bị này. Cấu hình đăng ký:

- **Xác thực (Authentication) → Thêm một nền tảng (Add a platform) → Ứng dụng di động và máy tính để bàn (Mobile and desktop applications)**. Thêm các URI chuyển hướng sau:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Cho phép các luồng ứng dụng khách công khai (Allow public client flows)**: không bắt buộc.
- **Quyền API (API permissions) → Microsoft Graph → Được ủy quyền (Delegated)**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (chỉ cho việc tra cứu **Ứng dụng**), `Device.Read.All`. Cấp sự đồng ý của quản trị viên.
- Người dùng đăng nhập cần có vai trò Intune được phép quản lý thiết bị Windows Autopilot. Cùng vai trò đó và cùng
  quyền đó (`DeviceManagementServiceConfig.ReadWrite.All`) được dùng để đọc các thẻ nhóm mà
  trang thiết bị đưa ra trong danh sách thả xuống **Thẻ nhóm** (các thẻ của tất cả thiết bị Autopilot trong người thuê) và để
  **đăng ký thiết bị mới** (nhập mã băm phần cứng bằng thao tác nhập thiết bị Autopilot).
- Để thêm thiết bị mới vào các nhóm trong tab **Đăng ký** (tìm kiếm nhóm, thêm thành viên), quá trình đăng nhập còn cần các
  quyền được ủy quyền `Group.Read.All` và `GroupMember.ReadWrite.All`. Hãy thêm chúng vào đăng ký ứng dụng, cấp sự đồng ý của
  quản trị viên và bật **Cài đặt → Thêm thiết bị mới vào nhóm**. Công tắc này tắt theo mặc định vì thiếu sự đồng ý sẽ
  chặn đăng nhập bằng trình duyệt. Người dùng đăng nhập phải được phép thay đổi tư cách thành viên của các nhóm
  (ví dụ chủ sở hữu nhóm hoặc một vai trò như *Groups Administrator*). Các nhóm có tư cách thành viên động không thể nhận thiết bị
  trực tiếp và không được đề xuất.

Các quyền và vai trò Intune ở trên cũng áp dụng cho ứng dụng khách tích hợp sẵn.

<a id="code-signin"></a>
## Đăng nhập người dùng bằng mã (MFA)

Dùng cách này khi tài khoản yêu cầu xác thực đa yếu tố (MFA). Đây là cách dễ nhất để đăng nhập
với MFA vì **không cần ID người thuê, ID ứng dụng và đăng ký ứng dụng**.

1. Chọn **Cài đặt → Phương thức xác thực → Đăng nhập người dùng bằng mã (MFA)** và nhập tên người dùng của bạn
   (`alex@contoso.com`). Người thuê được lấy từ miền của tên đó.
2. Ứng dụng hiển thị một mã ngắn và trang của Microsoft (`microsoft.com/devicelogin`). Nhấn **Mở trang
   đăng nhập**, hoặc mở trang trên thiết bị khác (ví dụ điện thoại của bạn).
3. Nhập mã, đăng nhập và phê duyệt MFA. Ứng dụng tự tiếp tục.

Ghi chú:

- Ứng dụng đăng nhập bằng ứng dụng khách công khai *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`), như Windows Autopilot Companion gốc đã làm.
  Người thuê phải cho phép ứng dụng này (*Ứng dụng doanh nghiệp (Enterprise applications) → Microsoft Graph Command Line Tools*).
  Nếu không khả dụng, ứng dụng báo *“Ứng dụng đăng nhập không khả dụng trong người thuê này”*;
  khi đó hãy dùng đăng nhập bằng trình duyệt với đăng ký ứng dụng của riêng bạn.
- Truy nhập có điều kiện có thể chặn luồng mã thiết bị (điều kiện *Luồng xác thực (Authentication flows)*). Khi đó ứng dụng hiển thị
  *“Một chính sách Truy nhập có điều kiện đã chặn đăng nhập”*; hãy dùng đăng nhập bằng trình duyệt.
- Mã có hiệu lực trong 15 phút. Hủy sẽ đóng hộp thoại và dừng việc chờ.
- Chỉ các trang HTTPS của Microsoft được hiển thị hoặc mở. Không có mật khẩu nào được nhập trong ứng dụng.
- Với **Lưu thông tin xác thực**, chỉ tên người dùng được lưu.

<a id="password-signin"></a>
## Tên người dùng & mật khẩu

Chỉ dành cho người thuê thử nghiệm hoặc tài khoản dịch vụ được miễn MFA. Microsoft không khuyến khích luồng này.

**Nếu tài khoản yêu cầu MFA, ứng dụng tự động tiếp tục bằng đăng nhập bằng mã ở trên**, nên các tài khoản
MFA vẫn có thể đăng nhập.

**Không cần đăng ký ứng dụng, ID người thuê hay ID ứng dụng.** Ứng dụng làm giống như Windows Autopilot
Companion gốc:

- Người thuê được lấy từ miền của tên người dùng (`alex@contoso.com` → `contoso.com`).
- Ứng dụng đăng nhập bằng ứng dụng khách công khai *Microsoft Graph Command Line Tools*
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) và yêu cầu các quyền đã được đồng ý cho ứng dụng đó
  (`https://graph.microsoft.com/.default`). Để dùng ứng dụng khách công khai khác, hãy xây dựng với
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. Việc đăng ký thiết bị mới vào các nhóm chỉ hoạt động khi các quyền nhóm
  ở trên đã được đồng ý cho ứng dụng khách đó.
- Người thuê phải cho phép ứng dụng đó (sự đồng ý của người dùng hoặc quản trị viên cho ứng dụng doanh nghiệp Microsoft Graph Command Line Tools) và
  người dùng cần có vai trò Intune được phép quản lý thiết bị Windows Autopilot.
- Tài khoản không được yêu cầu MFA, khóa truy nhập (passkey) hoặc chính sách Truy nhập có điều kiện chặn luồng này.
  Nếu không, ứng dụng hiển thị *“Tài khoản này yêu cầu xác thực đa yếu tố”* hoặc
  *“Một chính sách Truy nhập có điều kiện đã chặn đăng nhập”*. Khi đó hãy dùng đăng nhập bằng trình duyệt.
- Tài khoản khách: dùng đăng nhập bằng trình duyệt, hoặc đăng nhập bằng tên người dùng của người thuê đích.

<a id="enterprise-signin"></a>
## Ứng dụng doanh nghiệp (bí mật ứng dụng khách)

Ứng dụng hoạt động với tư cách chính đăng ký ứng dụng, không có người dùng đăng nhập.

- **Chứng chỉ và bí mật (Certificates & secrets) → Bí mật ứng dụng khách mới (New client secret)**. Nhập **giá trị** bí mật (không phải ID bí mật) trong ứng dụng.
  Đặt thời hạn ngắn và thường xuyên xoay vòng bí mật.
- **Quyền API (API permissions) → Microsoft Graph → Ứng dụng (Application)**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (chỉ cho việc tra cứu **Ứng dụng**),
  `Device.Read.All`, `User.Read.All`, và để thêm thiết bị mới vào các nhóm là `Group.Read.All` và
  `GroupMember.ReadWrite.All`. Cấp sự đồng ý của quản trị viên.
- Dùng một đăng ký riêng với đặc quyền tối thiểu. Bí mật cấp quyền truy nhập trên toàn người thuê cho
  bất kỳ ai nắm giữ nó.
- Ứng dụng yêu cầu phạm vi `https://graph.microsoft.com/.default`, nên chính xác các quyền ứng dụng
  đã được cấp sẽ được áp dụng.

<a id="saving-credentials"></a>
## Lưu thông tin xác thực

Theo mặc định không có gì bí mật được lưu. Trong **Cài đặt → Thông tin xác thực** bạn có thể bật
**Lưu thông tin xác thực trên thiết bị này**:

- Tên người dùng, mật khẩu và bí mật ứng dụng khách được ghi vào kho của hệ điều hành sau khi đăng nhập
  thành công: Keychain (iOS), mã hóa dựa trên Keystore (Android), Credential Manager (Windows).
- Chúng không bao giờ được lưu trong tùy chọn, nhật ký hoặc bản sao lưu (sao lưu Android bị tắt).
- Tắt tùy chọn này, **Xóa thông tin xác thực đã lưu** và **Xóa cấu hình** trên trang đăng nhập
  sẽ xóa chúng. Mã thông báo luôn nằm trong bộ nhớ và bị hủy khi phiên ứng dụng kết thúc.
- Đăng nhập bằng trình duyệt không bao giờ lưu mật khẩu; Microsoft giữ phiên đó.

<a id="app-lock"></a>
### Bảo vệ thông tin xác thực đã lưu bằng khóa ứng dụng

Thông tin xác thực đã lưu được mã hóa, nhưng bất kỳ ai có thể mở ứng dụng trên thiết bị đang mở khóa đều đọc được chúng.
Đối với thiết bị dùng chung hoặc thiết bị di động, hãy bật **Cài đặt → Bảo vệ ứng dụng → Mở khóa bằng sinh trắc học**:

- Ứng dụng chỉ mở sau khi hệ điều hành xác minh người dùng bằng vân tay, khuôn mặt hoặc mã PIN của thiết bị
  (BiometricPrompt trên Android, Face ID / Touch ID trên iOS, Windows Hello trên Windows). Ứng dụng không bao giờ nhận
  dữ liệu sinh trắc học.
- Sau khi khởi động nguội, nội dung ứng dụng, và cùng với nó là thông tin xác thực đã lưu, thậm chí không được tải trước khi mở khóa.
- Khóa được kích hoạt lại sau khoảng thời gian đã chọn ở chế độ nền (ngay lập tức, 1, 5 hoặc 15 phút). Việc đăng nhập bằng
  trình duyệt, lời nhắc cấp quyền camera và bộ chọn hình ảnh không kích hoạt khóa.
- Việc bật hoặc tắt khóa cần một lần kiểm tra thành công. **Không thể mở khóa? Đặt lại ứng dụng** trên màn hình khóa xóa
  thông tin xác thực đã lưu, các ID đã lưu và cài đặt khóa thay vì vượt qua khóa.
- Cài đặt khóa là một tùy chọn ứng dụng thông thường: nó bảo vệ trước việc truy nhập thông thường, không bảo vệ trước thiết bị đã root hoặc
  jailbreak. Hãy dùng quản lý thiết bị (tuân thủ Intune, chính sách mã PIN thiết bị) cho việc đó.
- Mẹo Intune/MDM: chính sách mã PIN thiết bị hoặc sinh trắc học là điều kiện tiên quyết. Nếu không có khóa màn hình, ứng dụng từ chối
  bật khóa.

<a id="error-messages"></a>
## Thông báo lỗi

| Thông báo | Nguyên nhân thường gặp |
|---|---|
| Tên người dùng hoặc mật khẩu không hợp lệ | Sai thông tin xác thực (AADSTS50126) |
| Yêu cầu xác thực đa yếu tố | MFA bị bắt buộc (AADSTS50076/50079): hãy dùng đăng nhập bằng trình duyệt |
| Truy nhập có điều kiện đã chặn đăng nhập | AADSTS53003 và các lỗi liên quan |
| Thiếu sự đồng ý của quản trị viên | AADSTS65001: cấp sự đồng ý của quản trị viên |
| Bí mật ứng dụng khách không hợp lệ / đã hết hạn | AADSTS7000215 / 7000222: nhập giá trị bí mật hoặc tạo bí mật mới |
| Không tìm thấy ID ứng dụng trong người thuê này | AADSTS700016: kiểm tra ID ứng dụng khách và người thuê |
| Bật "Cho phép các luồng ứng dụng khách công khai" | AADSTS7000218: ứng dụng khách công khai của người thuê không cho phép tên người dùng và mật khẩu |
| Không thể thêm thiết bị vào nhóm | Nhóm là nhóm động, hoặc `GroupMember.ReadWrite.All` chưa được cấp / chưa được yêu cầu (công tắc trong cài đặt), hoặc người dùng không được phép thay đổi nhóm |
