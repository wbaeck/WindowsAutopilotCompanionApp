<a id="top"></a>
# Autopilot Companion – Kullanım Kılavuzu

| | |
|---|---|
| **Ürün** | Autopilot Companion uygulaması (Android, iOS, Windows) |
| **Sürüm** | 1.1.0 |
| **Diller** | 30 dil, bkz. [Dil](#sec-9) ve [çeviriler](../README.md) |
| **İngilizce özgün sürüm** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Tüm diller** | [README.md](../README.md) |

**Belge geçmişi**

| Sürüm | Tarih | Yazar | Değişiklik |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | İngilizce kılavuzun 1.4.0 sürümünün çevirisi. |
| 1.1.0 | 2026-12-01 | Wolfgang Bäck                     | Kayıt sekmesi için güncellendi, İngilizce kılavuzun 1.5.0 sürümü. |
| 1.2.0 | 2026-12-01 | Wolfgang Bäck                     | Kayıt kuyruğu: birkaç cihazı tarama, birlikte başlatma, cihaz başına durum, beklemeyi atlama, cihazları kaldırma (bölüm 5.2, ekran görüntüleri 33–38); son 30 dakika ile 24 saat arasında veya özel saat sayısında kaydolan cihazları gösteren yeni Son sekmesi (bölüm 5.3, ekran görüntüleri 39–40); demo kullanıcısı Peter Parker (peter@contoso.com) ve grup etiketi Bern_DE; İngilizce kılavuzun 1.6.0 sürümü. |
| 1.3.0 | 2026-12-01 | Wolfgang Bäck                     | Son sekmesi: bir cihaza dokunarak grup etiketini, atanan kullanıcıyı ve gruplarını görme (bölüm 5.3, ekran görüntüsü 41); İngilizce kılavuzun 1.7.0 sürümü. |
| 1.4.0 | 2026-12-01 | Wolfgang Bäck                     | Dönen QR kodları için tarayıcı: parçaların genel görünümü, eksik parçalar, bir turun süresi, baştan başlama, Windows’ta otomatik yakalama (bölüm 5.2); İngilizce kılavuzun 1.9.0 sürümü. |
| 1.5.0 | 2026-12-02 | Wolfgang Bäck                     | Tarayıcıyla oturum açma yalnızca kullanıcı adı gerektirir; kendi uygulama kaydınız isteğe bağlı bir bölümdür (bölüm 3.1); İngilizce kılavuzun 1.11.0 sürümü. |

Ekran görüntüleri, aksi belirtilmedikçe telefondaki İngilizce arayüzü gösterir. Ekran görüntüleri uygulamanın kendisinden
oluşturulur (`tool/generate_manual_screenshots.ps1`), bu nedenle geçerli sürümle eşleşir.

Ekran görüntüleri İngilizce arayüzü gösterir; metindeki düğme ve alan adları uygulamadaki gibi Türkçe verilmiştir.

---

<a id="contents"></a>
## İçindekiler

1. [Uygulama ne yapar](#sec-1)
2. [Kurulum](#sec-2)
3. [Oturum açma](#sec-3)
4. [Ayarlar](#sec-4)
5. [Çalışma alanı](#sec-5)
6. [Kod tarama](#sec-6)
7. [Cihazı yapılandırma](#sec-7)
8. [Demo modu](#sec-8)
9. [Dil](#sec-9)
10. [Gizlilik ve güvenlik](#sec-10)
11. [Sorun giderme](#sec-11)

---

<a id="sec-1"></a>
## 1. Uygulama ne yapar

Autopilot Companion, BT personelinin **Windows Autopilot ön sağlama (White Glove)** sırasında Windows cihazlarını
hazırlamasına yardımcı olur. Bir cihazı QR koduyla, barkoduyla veya seri numarasıyla tanımlarsınız ve ardından
Microsoft Intune / Autopilot içinde şunları yaparsınız:

- **planlanan cihaz adını** (bilgisayar adı) değiştirmek,
- **grup etiketini** değiştirmek,
- **Autopilot kullanıcısını atamak veya kaldırmak**,
- cihazın salt okunur **Intune ve Entra ID** durumuna bakmak.

Uygulama hiçbir zaman dağıtım, sıfırlama veya yeniden başlatma başlatmaz ve taranan bir kod kendi başına hiçbir şeyi değiştirmez.
Her değişiklik sizin onayınızı gerektirir.

**Gerekenler**

- Cihazlara sahip olan kiracıda, Windows Autopilot cihazlarını yönetebilen bir Intune rolüne sahip
  bir Microsoft iş hesabı.
- Kurumsal uygulama oturum açma yöntemi için: bir uygulama kaydının kiracı kimliği ve uygulama (istemci) kimliği
  ([ENTRA_SETUP.md](ENTRA_SETUP.md) belgesine bakın). Kullanıcı oturumlarının (tarayıcı, kod, parola) ikisine de
  ihtiyacı yoktur.

**Bu uygulamanın dayandığı iki uygulamayla karşılaştırma**

Uygulama, Microsoft’un arşivlenmiş Xamarin örnek uygulaması
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion)’ın halefidir ve Mike’s MDM Blog’un
[Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
uygulamasının işlevlerini devralır. “–” işareti, işlevin o kaynakta açıklanmadığı anlamına gelir.

| İşlev | Microsoft örneği | Power Apps companion | Bu uygulama |
|---|:---:|:---:|:---:|
| Kendi kiracınızda oturum açma | ✔ | ✔ | ✔ (4 yöntem, MFA) |
| Başka bir kiracıda çalışma (konuk / iş ortağı) | ✔ (kiracı kimliği) | – | ✔ |
| Cihazları seri numarasına göre arama | ✔ | ✔ | ✔ |
| Ön sağlama QR kodunu tarama | ✔ | ✔ | ✔ |
| Seri numarası barkodunu tarama | – | ✔ | ✔ (cihaz adı etiketleri de) |
| Grup etiketini değiştirme | ✔ | ✔ | ✔ |
| Grup etiketini listeden seçme | – | ✔ | ✔ (Intune’da kullanılan etiketlerin açılır listesi, yeni etiketler onayla, [7.1](#sec-7-1)) |
| Planlanan cihaz adını değiştirme | ✔ | – | ✔ |
| Kullanıcıyı atama, değiştirme veya kaldırma | ✔ | ✔ | ✔ |
| Intune / Entra cihaz ayrıntılarını gösterme | – | ✔ | ✔ |
| Bir Intune uygulamasını kimliğiyle arama (ESP sorun giderme) | – | ✔ | ✔ ([5.1](#sec-5-1)), ayrıca ada göre |
| Yeni bir cihazı (donanım karması) grup etiketi, kullanıcı ve gruplarla kaydetme | yalnızca `Get-WindowsAutopilotInfo -Online` betiği | – | ✔ ([5.2](#sec-5-2)), QR kodlarıyla, tamamlanana kadar bekler |
| Tek kod tabanından Android, iOS ve Windows | Xamarin (artık desteklenmiyor) | Power Apps | ✔ Flutter |
| Uygulama kilidi, 30 dil, çevrimdışı demo | – | – | ✔ |

<a id="sec-2"></a>
## 2. Kurulum

| Platform | Nasıl |
|---|---|
| **Windows 10/11 (x64)** | `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` dosyasını çalıştırın veya `AutopilotCompanion-1.1.0-Windows-x64.zip` dosyasını açıp `autopilot_companion.exe` dosyasını başlatın. |
| **Android 7.0+** | `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` dosyasını telefona kopyalayın, açın ve dosya yöneticiniz için “Bilinmeyen uygulamaları yükle” iznini verin. Tarayıcı istediğinde kameraya izin verin. |
| **iOS** | Mac üzerinde Xcode ile derlenir ve TestFlight veya App Store üzerinden dağıtılır. |

Dosyalar, indirmeleri doğrulamak için `SHA256SUMS.txt` ile birlikte `dist` klasöründedir.

<a id="sec-3"></a>
## 3. Oturum açma

Oturum açma sayfası, seçilen yöntemin ayrıntılarını ister. **Çevrimdışı demoyu keşfet** seçeneği Microsoft hesabı olmadan
çalışır ([demo modu](#sec-8)). Sağ üstteki iki düğme [dili](#sec-9) değiştirir ve
[ayarları](#sec-4) açar.

| 1. Tarayıcı (önerilir) | 2. Kod (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Kullanıcı adı ve parola** | **4. Kurumsal uygulama** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

**Kimlik doğrulama: …** satırı geçerli yöntemi gösterir. **Değiştir** ayarları açar.

Kart, **Microsoft Intune Autopilot için Companion uygulaması** başlığıyla başlar. Sonunda **Dayanak** bölümü,
bu uygulamanın dayandığı Microsoft örnek uygulamasına ve Power Apps companion uygulamasına bağlantı verir (tarayıcıda açılırlar). Bu,
Carecon’un bağımsız bir uygulamasıdır ve Microsoft ile bağlantılı değildir.

<a id="sec-3-1"></a>
### 3.1 Kullanıcı oturumu (tarayıcı) – önerilir

MFA ve Koşullu Erişim desteklenir. **Kiracı kimliği ve uygulama kimliği gerekmez.**

1. **Kullanıcı adı (UPN)** alanına kullanıcı adınızı girin, örneğin `alex@contoso.com`. Kiracı, etki alanından
   belirlenir.
2. **Microsoft ile oturum aç** düğmesine dokunun. Microsoft sayfası tarayıcıda adınız doldurulmuş olarak açılır;
   parolanızı girin ve MFA’yı onaylayın.
3. Tarayıcı uygulamaya döner ve uygulama çalışma alanını açar.

Bir kiracıdaki ilk oturum açma bir kez yönetici onayı gerektirir, bkz. [Entra kurulumu](ENTRA_SETUP.md). Yalnızca
kuruluşunuz yerleşik Microsoft istemcisini engelliyorsa: **Kendi uygulama kaydınız (isteğe bağlı)** bölümünü açın ve
uygulama kaydınızın **Dizin (kiracı) kimliği** ve **Uygulama (istemci) kimliği** değerlerini girin. Bu kimlikler bu
cihazda hatırlanır (gizli değildirler); **Yapılandırmayı temizle** bunları kaldırır.

<a id="sec-3-2"></a>
### 3.2 Kodla kullanıcı oturumu (MFA)

MFA’lı hesaplar için en kolay yol. **Kiracı kimliği ve uygulama kimliği gerekmez.**

1. **Kullanıcı adı (UPN)** alanına, örneğin `alex@contoso.com`, kullanıcı adınızı girin ve **Kodla oturum aç** düğmesine dokunun.
2. Bir iletişim kutusu kısa bir kod ve Microsoft sayfasını gösterir.
3. **Oturum açma sayfasını aç** düğmesine dokunun veya sayfayı başka bir cihazda, örneğin telefonunuzda açın. Kodu girin, oturum açın ve
   MFA’yı onaylayın. **Kodu kopyala** kodu panoya koyar.
4. İşlemi bitirdiğiniz anda uygulama kendiliğinden oturum açar. **İptal** beklemeyi durdurur. Kod 15 dakika geçerlidir.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>
### 3.3 Kullanıcı adı ve parola

Test kiracıları ve MFA’sız hesaplar için. **Kiracı kimliği ve uygulama kimliği gerekmez.**

1. **Kullanıcı adı (UPN)** (`name@company.com`) ve **Parola** değerlerini girin. Göz simgesi parolayı gösterir veya gizler.
2. **Microsoft ile oturum aç** düğmesine dokunun.

**Hesap MFA gerektiriyorsa uygulama otomatik olarak kodla oturum açma yöntemiyle devam eder** ve nedenini açıklar:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft, uygulamalarda parola kullanımını önermez. Koşullu Erişim bu yöntemi engelleyebilir; bu durumda tarayıcı oturumunu kullanın.

<a id="sec-3-4"></a>
### 3.4 Kurumsal uygulama (istemci gizli anahtarı)

Uygulama, oturum açmış bir kullanıcı olmadan uygulama kaydının kendisi olarak çalışır.

1. **Kiracı kimliğini**, **uygulama (istemci) kimliğini** ve **istemci gizli anahtarı değerini** (gizli anahtar kimliğini değil) girin.
2. **Kurumsal uygulamayla bağlan** düğmesine dokunun.

En az ayrıcalıklı, ayrılmış bir kayıt kullanın ve gizli anahtarı düzenli olarak yenileyin.

<a id="sec-3-5"></a>
### 3.5 Giriş hataları

Eksik veya yanlış alanlar, Microsoft’a herhangi bir şey gönderilmeden önce işaretlenir.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Masaüstünde veya tablette sayfa, formun yanında ek bir panel gösterir:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>
## 4. Ayarlar

Ayarları, oturum açma sayfasındaki dişli simgesiyle (veya *Kimlik doğrulama* satırındaki **Değiştir** ile) açın.

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Kimlik doğrulama yöntemi** – dört yöntemden birini seçin. Seçim hemen kaydedilir ve oturum açma
sayfasında kullanılır. Bazı yöntemler, örneğin Microsoft’un parolaları önermediği gibi, bir ipucu gösterir. Tarayıcı ile oturum açmada
**Yeni cihazları gruplara ekle** anahtarı ayrıca `Group.Read.All` ve
`GroupMember.ReadWrite.All` izinlerini ister (yönetici onayı gerekir; varsayılan olarak kapalıdır, böylece mevcut oturum açmalar çalışmaya devam eder).

**Kimlik bilgileri**

- **Kimlik bilgilerini bu cihaza kaydet** **varsayılan olarak kapalıdır**. Açıkken ve oturum açma başarılı olduğunda uygulama
  kullanıcı adınızı, parolanızı veya istemci gizli anahtarınızı sistem anahtar deposunda şifrelenmiş olarak saklar (iOS’ta Anahtar Zinciri,
  Android’de Keystore, Windows’ta Kimlik Bilgileri Yöneticisi). Bir sonraki başlatmada yeniden doldurulurlar.
- Kodla oturum açmada yalnızca kullanıcı adı saklanır. Tarayıcı oturumu hiçbir zaman parola saklamaz.
- **Kayıtlı kimlik bilgilerini sil** her şeyi kaldırır. Seçeneği kapatmak da bunları siler.

**Dil** – uygulama dilini seçin ([Dil](#sec-9) bölümüne bakın).

<a id="sec-4-1"></a>
### 4.1 Uygulama koruması (biyometrik kilit açma)

Uygulama her açıldığında parmak izi, yüz taraması veya cihaz PIN’i istenmesini sağlayabilirsiniz. Böylece kayıtlı kimlik bilgileri,
kilidi açık telefonu veya bilgisayarı başka biri elinde tutsa bile cihaz kimliğinizin arkasında kilitli kalır.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. **Ayarlar → Uygulama koruması** bölümünü açın ve **Biyometri ile kilidi aç** seçeneğini açın. Sistem kimliğinizi bir kez
   onaylamanızı ister. Kilidi **kapatmak** için de aynı onay gerekir.
2. **Uygulamayı kilitle** seçeneğini belirleyin: *Uygulamadan çıkınca hemen*, *1 dakika sonra* (varsayılan), *5 dakika sonra* veya
   *15 dakika sonra*. Bu süreden sonra uygulamaya döndüğünüzde uygulama yeniden kilitlenir.
3. Kilit açıkken uygulama **kilit ekranıyla** başlar. Sistem istemi kendiliğinden görünür; yeniden göstermek için **Kilidi aç**
   düğmesine dokunun. Kilidi açmadan önce uygulamanın hiçbir bölümü, kayıtlı kimlik bilgileri dahil, yüklenmez.
4. Android ve iOS’ta uygulama içeriği, uygulama arka plandayken veya uygulama değiştiricide gizlenir.
   Windows’ta uygulama, seçilen süreden uzun süre simge durumuna küçültüldüğünde kilitlenir.

Notlar:

- Kilit, **Face ID / Touch ID** (iOS), **parmak izi / yüz / PIN / desen** (Android) ve
  **Windows Hello** (Windows) ile çalışır. Cihaz PIN’i veya parolası her zaman yedek olarak kabul edilir; bu nedenle arızalı bir sensör sizi
  asla dışarıda bırakmaz. Cihazda ekran kilidi veya biyometri ayarlı değilse anahtar bunun yerine bir ileti gösterir.
- Uygulama biyometrik verileri asla görmez veya saklamaz. Kontrolü işletim sistemi yapar.
- Oturum açma, kamera izni istemi ve görüntü seçici kilidi tetiklemez.
- Uygulamanın kilidini artık açamıyorsanız (örneğin cihazın ekran kilidi kaldırıldıysa) kilit ekranında
  **Kilit açılamıyor mu? Uygulamayı sıfırla** düğmesine dokunun. Onaydan sonra bu işlem kayıtlı kimlik bilgilerini, kayıtlı
  kiracı ve uygulama kimliklerini ve kilit ayarını **siler**. Bunları asla açmaz. Dil ve oturum açma yöntemi korunur.
- Kilit, gelişigüzel erişime karşı korur. Root’lanmış veya jailbreak yapılmış bir cihaza karşı korumaz.
- İpucu: **Kimlik bilgilerini kaydet** seçeneğini açtığınızda ayarlar sayfası, uygulama kilidini de açmanızı hatırlatır.

<a id="sec-5"></a>
## 5. Çalışma alanı

Oturum açtıktan sonra çalışma alanı, kiracınızın Autopilot cihazlarını gösterir.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Üst bilgi**: dil menüsü, gizlilik bildirimi ve **Uygulama oturumunu sonlandır** (ok simgesi). Oturumu sonlandırmak,
  belirteçleri bellekten siler. Windows oturumunuzu veya tarayıcıdaki Microsoft hesabınızı **kapatmaz**.
- **Cihaz kodunu tara** [tarayıcıyı](#sec-6) başlatır.
- **Autopilot cihazları**: [yapılandırmak](#sec-7) için bir cihaza dokunun. Listeyi yenilemek için **Cihazları yeniden yükle** (dairesel
  ok) düğmesine dokunun veya listeyi aşağı çekin. **Daha fazla cihaz yükle** sonraki sayfayı yükler.
- **Seri numarası ara**: seri numarasının bir bölümünü yazın ve oka veya Enter tuşuna basın.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

Çalışma alanının beş sekmesi vardır: **Çalışma alanı** (cihazlar), **Kayıt** (yeni cihazlar, bkz. [5.2](#sec-5-2)),
**Son** (yakın zamanda kaydolan cihazlar, bkz. [5.3](#sec-5-3)), **Uygulamalar** (uygulama araması, aşağıya bakın) ve **Bağlantı**.

<a id="sec-5-1"></a>
### 5.1 Uygulamalar: bir Intune uygulamasını arama

**Uygulamalar** sekmesi “Bu kimliğin arkasındaki uygulama hangisi?” sorusunu yanıtlar. Intune Management Extension günlüğü ve
Enrollment Status Page (ESP) sorun giderme, uygulamaları yalnızca kimlikleriyle anar; örneğin Autopilot sırasında
bir uygulama yüklenemediğinde.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Bir **uygulama kimliği** (GUID) veya **uygulama adının** ya da yayımcının bir bölümünü yazın veya yapıştırın. Pano simgesi metni yapıştırır
   ve hemen arar. Bir günlük satırının tamamını yapıştırırsanız içindeki ilk GUID kullanılır.
2. Oka dokunun veya Enter tuşuna basın. Bir kimlik, yalnızca o uygulamayı gösterir. Bir ad, ada göre sıralanmış en fazla 50 eşleşen uygulamayı gösterir.
3. Her sonuç adı, yayımcıyı, türü (örneğin `win32LobApp`), atanıp atanmadığını, durumunu, uygulama
   kimliğini (metni seçin veya **Uygulama kimliğini kopyala** düğmesine dokunun), tarihleri ve açıklamanın başlangıcını gösterir.

Arama salt okunurdur. Uygulamaları okumak için Intune izni gerekir
(`DeviceManagementApps.Read.All`, bkz. [ENTRA_SETUP.md](ENTRA_SETUP.md)). Demo modunda üç kurgusal uygulama vardır,
örneğin `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa` kimliği.

**Bağlantı** sekmesi kiracıyı, hesabı ve uygulamanın neler yapıp yapamayacağını gösterir:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Geniş ekranda sekmeler bir yan çubuğa taşınır:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>

### 5.2 Yeni cihazları kaydetme

**Kayıt** sekmesi, tamamen yeni bir cihazı `Get-WindowsAutopilotInfo -Online` gibi Windows Autopilot’a kaydeder, ancak
yeni cihazda oturum açmadan: cihaz donanım karmasını QR kodları olarak gösterir, uygulama bunları kamerayla okur,
cihazı Intune’a aktarır ve her şey bitene kadar bekler.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

Sekme, kopyalanabilir komutlarla adım adım yönergeleri içerir:

1. **Yeni cihazda bir komut penceresi açın**. Windows kurulumu (OOBE) sırasında Shift+F10 tuşlarına basın, ardından
   `powershell` yazın. Çalışan bir cihazda Windows PowerShell’i yönetici olarak açın.
2. **Betiği yükleyin**. `Set-ExecutionPolicy Bypass -Scope Process -Force` ve
   `Install-Script -Name get-windowsautopilotinfocommunity -Force` komutlarını çalıştırın.
3. **Donanım karmasını oluşturun**. Şu komutu çalıştırın:
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   Betik karmayı okur ve bir pencerede bir dizi QR kodu olarak gösterir. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` ve `-AddToGroup` isteğe bağlıdır ve QR kodlarına eklenir; bunları uygulamada da
   seçebilirsiniz. `-QRCode` parametresi topluluk betiğinde yenidir
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). PowerShell Gallery’de yayımlanana kadar
   `Community Version/get-windowsautopilotinfocommunity.ps1` betiğini `wbaeck/WindowsAutopilotInfo` deposunun
   `feature/qrcode-for-companion-app` dalından indirin ve dosyadan çalıştırın.
4. **Donanım karmasını tarayın**. **Donanım karmasını tara** düğmesine dokunun ve kamerayı kodlara doğrultun. Bir donanım karması
   tek bir QR koduna sığmaz, bu nedenle pencere parçaları art arda gösterir. Sıranın önemi yoktur ve tekrarlanan
   kodlar yok sayılır; bir ilerleme çubuğu kaç parçanın alındığını gösterir.
5. **Grup etiketini, birincil kullanıcıyı ve grupları atayın** (aşağıya bakın) ve **Kuyruğa ekle** düğmesine dokunun. 3. ila 5. adımları her
   yeni cihaz için tekrarlayın: **kuyruk** taranan tüm cihazları toplar.
6. **Kuyruğu başlatın ve tamamlanmasını bekleyin**. Kuyruktaki tüm cihazlar aynı anda içe aktarılır ve kaydedilir.
   Kuyruk her cihazın durumunu gösterir (aşağıya bakın). Beklemeyi atlayabilir veya sayfadan ayrılabilirsiniz.
7. **Yeniden başlatın ve Autopilot ile devam edin**. Kuyruk bir cihaz için **Hazır** dediğinde o cihazı yeniden başlatın
   (`Restart-Computer` / `shutdown /r /t 0`) ve Autopilot dağıtımıyla devam edin.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Bir donanım karması yaklaşık 4.000 karakter veya daha fazladır; bu nedenle betik, her biri varsayılan olarak 1 saniye (`-QRDelay`) boyunca olmak üzere en fazla yaklaşık on bir QR kodunu art arda, döngü hâlinde gösterir. Tüm parçalar toplanana kadar kamerayı ekrana doğru tutun. Tarayıcı, parçaların numaralı bir genel görünümünü gösterir (toplanan parçalar yeşile döner), hâlâ eksik olan numaraları listeler ve bir turun ne kadar sürdüğünü söyler (örneğin 11 kod varsayılan hızda yaklaşık 11 saniye sürer). Herhangi bir koddan başlayabilirsiniz, sıra önemli değildir. Windows’ta kamera yaklaşık her saniye kendiliğinden fotoğraf çeker; telefonlarda kısa bir titreşim her yeni parçayı onaylar. **Baştan başla** toplanan parçaları unutturur (başka bir cihazın kodlarını taradığınızda bu otomatik olarak da olur).

Tarayıcının girişleri [Kod tarama](#sec-6) bölümündekiyle aynıdır: Android ve iOS’ta canlı kamera, Windows’ta
fotoğraf çekme, **Görüntü içe aktar** ve klavye ya da yapıştırılmış metin. Ek olarak **CSV dosyasını içe aktar**,
`Get-WindowsAutopilotInfo -OutputFile` komutunun yazdığı dosyayı okur (başlıklı veya başlıksız, ayrıca **Group Tag** ve
**Assigned User** sütunları) ve CSV metnini yapıştırabilirsiniz.

**Yeni cihazın ayarları**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Grup etiketi**: [7.1](#sec-7-1) bölümündeki gibi Intune’da kullanılan etiketlerin açılır listesi. QR kodlarıyla gelen ve
  kiracı için yeni olan bir grup etiketi otomatik olarak seçilmez: **Yeni grup etiketini incele** düğmesine dokunun ve
  onaylayın.
- **Birincil kullanıcı**: **Kullanıcı seç** kiracıda arama yapar. QR kodlarındaki bir kullanıcı UPN’siyle aranır.
- **Gruplar**: **Grup ekle** güvenlik gruplarını ada göre arar. Cihaz, kaydedildikten sonra bunlara eklenir.
  Dinamik üyeliği olan gruplar ve Microsoft 365 grupları, cihazları doğrudan alamadıkları için sunulmaz.
- `-AssignedComputerName` ile planlanan cihaz adı gösterilir ve kayıttan sonra ayarlanır.
- QR kodlarındaki ve kiracıda bulunmayan adlar listelenir ve yeniden seçebilirsiniz.

**Kuyruğa ekle** düğmesine dokunun. Henüz Microsoft’a hiçbir şey gönderilmez: cihaz yalnızca kuyrukta bekler. Bir ileti cihazın
eklendiğini onaylar ve **Kayıt** sekmesi kuyruğu, durum başına cihaz sayısıyla gösterir. Bir seri numarası kuyrukta yalnızca bir kez bulunabilir.

**Kayıt kuyruğu**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

İstediğiniz kadar cihaz tarayın ve kuyruğa ekleyin. **Kuyruğu aç** tüm cihazları gösterir; **Tümünü başlat (n)** bekleyen cihazları
başlatır.

- **Başlat**: bir iletişim kutusu onay ister (ekran görüntüsü 35). Donanım karmaları ancak bundan sonra kiracının Windows
  Autopilot’una aktarılır. Cihazlar **paralel** işlenir, aynı anda en fazla on tane; diğerleri boş bir yer için bekler.
- **Cihaz başına durum**: her cihaz durumunu gösterir – *Kuyrukta*, geçerli adımla birlikte *Devam ediyor*
  (“Adım 2 / 7: Donanım karmasını içe aktar” ve bir ilerleme çubuğu), *Hazır*, *Kayıtlı*, *Dikkat gerekiyor*, *Başarısız* veya
  *Durduruldu*. Bir cihaza dokunarak grup etiketini, kullanıcıyı, grupları ve yedi adımın tümünü durumları ve sorunlarıyla görebilirsiniz.
  Üstteki bir özet, cihazları durum başına sayar.
- **Beklemeyi atlama**: **Dağıtım profilini bekle** (anahtar), bir cihazın dağıtım profili atanana kadar bekleyip beklemeyeceğini belirler.
  Kapalıyken bir cihaz, içe aktarılıp seçimleriniz uygulanır uygulanmaz **Kayıtlı** olur.
  **Daha fazla bekleme** (cihaz başına) ve **Daha fazla bekleme (tüm cihazlar)**, şu anda bekleyen cihazların Entra nesnesini veya
  profilini bekleme işlemini sonlandırır. Kuyruk sayfasından ayrılıp çalışmaya devam da edebilirsiniz:
  uygulama açık kaldığı sürece kayıtlar arka planda devam eder.
- **Kaldırma**: çöp kutusu simgesi bir cihazı kaldırır, **Tümünü kaldır** kuyruğu boşaltır. İkisi de onay ister
  (ekran görüntüsü 38). Çalışan bir kayıt, geçerli isteğinden sonra durdurulur; zaten içe aktarılmış bir cihaz
  Autopilot’ta kayıtlı kalır.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

Bir cihazın adımları şunlardır: seri numarasının henüz kayıtlı olmadığını denetleme, donanım karmasını içe aktarma,
Autopilot kaydını bekleme, grup etiketini ve cihaz adını ayarlama, kullanıcıyı atama, cihazı gruplara ekleme ve
dağıtım profilini bekleme. İlk üç adım başarılı olmalıdır; bir cihaz burada başarısız olursa **Başarısız** olarak işaretlenir ve diğer
cihazlar devam eder. Sonraki bir adım başarısız olursa (örneğin bir grup), sorun o adımda gösterilir ve cihaz
**Dikkat gerekiyor** durumuyla biter.

Tüm cihazlar tamamlandığında ve her biri **Hazır** veya **Kayıtlı** olduğunda kuyruk **Tüm cihazlar hazır** der: yeni cihazları yeniden
başlatın ve Autopilot ile devam edin. Aksi halde **Kayıt sorunlarla tamamlandı** der; dikkat gerektiren cihazları açın,
kalanı düzeltmek için **Cihaz sayfasını aç**, yeniden beklemek için **Profili yeniden bekle** düğmesini kullanın
(profil dinamik gruplarda daha uzun sürebilir). İçe aktarma ve atamalar Microsoft’ta yavaş süreçlerdir;
birkaç dakikalık süreler normaldir. Kuyruk yalnızca bellekte tutulur: uygulama oturumunu bitirdiğinizde yeniden boşalır ve
donanım karmaları hiçbir zaman diske yazılmaz.

İzinler: içe aktarma için `DeviceManagementServiceConfig.ReadWrite.All` gerekir. Grupları aramak ve gruplara katılmak için tarayıcı
ile oturum açma ayrıca `Group.Read.All` ve `GroupMember.ReadWrite.All` izinlerine ihtiyaç duyar; bunlar yönetici onayı gerektirdiğinden
yalnızca **Ayarlar → Yeni cihazları gruplara ekle** anahtarını açtığınızda istenir (bkz. [ENTRA_SETUP.md](ENTRA_SETUP.md)).
Demo modunda kuyruğa kurgusal bir cihaz (kullanıcı Peter Parker, peter@contoso.com, grup etiketi Bern_DE) ekleyen bir
**Örnek donanım karması kullan (demo)** düğmesi vardır; birkaç cihazı kuyruğa almak için düğmeye birkaç kez basın.

<a id="sec-5-3"></a>

### 5.3 Son kaydedilen cihazlar

**Son** sekmesi, bir dönemde Intune’a kaydolan cihazları en yenisi başta olacak şekilde listeler. Bir partideki cihazların gerçekten
ulaşıp ulaşmadığını denetlemeye yardımcı olur, örneğin onları Autopilot için yeniden başlattıktan sonra.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- **30 dk**, **1 sa**, **4 sa**, **12 sa** veya **24 sa** seçin ya da **Özel** seçip bir tam saat sayısı (1 ila 720) yazın ve
  **Göster** düğmesine dokunun. **Yenile** (dairesel ok) listeyi yeniden yükler.
- Her cihaz adını, seri numarasını, kullanıcıyı, üreticiyi, modeli, işletim sistemi sürümünü, kayıt zamanını (örneğin “12 dk önce”) ve
  uyumluluk durumunu gösterir.
- Bir cihaza dokunarak **Cihaz ayrıntıları** sayfasını açın (ekran görüntüsü 41): Intune'dan seri numarası, donanım, işletim sistemi ve kayıt zamanı; Autopilot'tan **Grup etiketi** ve atanan kullanıcı (Autopilot'ta yoksa Intune birincil kullanıcısı) ile cihazın üyesi olduğu **Gruplar**. Autopilot'ta kayıtlı olmayan bir cihaz bunu belirtir. Grupları okumak için `Group.Read.All` Graph izni gerekir (bkz. **Ayarlar → Yeni cihazları gruplara ekle**); bu izin yoksa sayfa bir ipucu ve diğer ayrıntıları gösterir.

<a id="sec-6"></a>
## 6. Kod tarama

Tarayıcı QR kodlarını (örneğin Autopilot ön sağlama kodu), barkodları (seri numarası) ve
cihaz adı etiketlerini okur.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Kaynak | Nasıl |
|---|---|
| **Kamera** | **Kamerayı başlat** düğmesine dokunun ve kameraya izin verin. Android ve iOS’ta kod otomatik algılanır. Windows’ta **Yakala ve çöz** düğmesine dokunun. **Kamerayı durdur** kamerayı kapatır. |
| **Görüntü** | **Görüntü içe aktar** bir PNG veya JPEG dosyasını okur (en fazla 20 MB). |
| **Donanım tarayıcı / klavye** | USB ve Bluetooth tarayıcılar **Kod içeriği** alanına yazar ve genellikle Enter ile bitirir. Metni kendiniz de yazıp **Metni kullan** düğmesine dokunabilirsiniz. |

Görüntüler cihazda çözülür ve hiçbir zaman yüklenmez. Kamera yalnızca düğmeye dokunduktan sonra başlar.

**Çalışma alanından bir tarama sonrasında** uygulama, bulduğunu gösterir ve aramadan önce sorar:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

**Cihaz bul** düğmesine dokunun. Autopilot kimliği içeren bir kod, o cihazı açar. Bir seri numarası, tam olarak
o seri numarasına sahip cihazı açar. Başka bir kiracıya ait kod reddedilir. Kodlardaki web adresleri hiçbir zaman açılmaz.

<a id="sec-7"></a>
## 7. Cihazı yapılandırma

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Planlanan Windows cihaz adı** – dağıtım sırasında cihaza verilen ad. Boş bırakılırsa dağıtım
   profili cihazı adlandırır. 1–15 harf, rakam veya kısa çizgi; yalnızca rakam olamaz. Alandaki QR simgesi adı bir etiketten
   okur.
2. **Grup etiketi** – açılır bir liste. Aşağıdaki [Grup etiketi](#sec-7-1) bölümüne bakın.
3. **Değişiklikleri gözden geçir ve kaydet** düğmesine dokunun. Bir özet eski ve yeni değerleri gösterir. **Değişikliği onayla** ile onaylayın:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft, Autopilot değişikliklerini gecikmeyle uygular. Alanlar kilitli kalır; kısa bir bekleyişten sonra **Bulut durumunu yeniden yükle** düğmesine
   dokunun ve değerleri kontrol edin. Bu arada cihazı başka biri değiştirdiyse uygulama durur ve yeniden yüklemenizi ister.

<a id="sec-7-1"></a>
### 7.1 Grup etiketi

Grup etiketi elle yazılmaz. **Grup etiketi** alanı, kiracınızdaki Autopilot cihazlarının Intune’da zaten kullandığı
grup etiketlerini içeren açılır bir listedir (sayfa açıldığında yüklenir, ada göre sıralanır). Liste, cihazın kendi
etiketini de gösterir.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- Listeden **bir etiket seçin**. Yalnızca zaten kullanımda olan etiketler seçilebilir.
- İlk girdi olan **Grup etiketi yok** ile **etiketi temizleyin**.
- **Yeni grup etiketi ekle …** ile **yeni bir etiket ekleyin**. Adı girin (en fazla 128 karakter, denetim karakteri olmadan)
  ve **Devam** düğmesine dokunun. Uygulama ardından **Yeni grup etiketi oluşturulsun mu?** diye sorar ve etiketi belirtir. Yalnızca
  **Etiket oluştur** ile onayladıktan sonra seçilir. Kaydedilene kadar *ad (yeni)* olarak görünür. Ad zaten varsa (farklı bir
  büyük/küçük harfle bile olsa) mevcut etiket seçilir ve soru sorulmaz.
- Henüz hiçbir şey yazılmaz. Yeni etiket dahil değişiklik yalnızca **Değişiklikleri gözden geçir ve kaydet** ve onayıyla uygulanır.
- Liste yüklenirken alan devre dışıdır. Yüklenemezse hata **Grup etiketlerini yeniden yükle** ile gösterilir;
  yine de etiketi temizleyebilir veya onayla yeni bir etiket ekleyebilirsiniz.

Yeni bir etiketin yazımını dikkatle kontrol edin: dinamik cihaz grupları ve Autopilot atamaları ona bağlıdır.
Hangi cihazları kimin değiştirebileceğine bu liste değil, hesabınızın Intune rolleri ve kapsam etiketleri karar verir.

**Autopilot kullanıcısı** – **Kullanıcı seç**, kiracıda ada veya UPN önekine göre arama yapar (en fazla 25 sonuç). **Atamayı kaldır**
kullanıcıyı temizler. İkisi de onay ister.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Kimlik ve geçerli yönetim durumu**, Autopilot kimliğini, seri numarasını (salt okunur) ve varsa
Intune ve Entra ID kayıtlarını gösterir. Ön sağlama sırasında bunlar eksik olabilir; bu normaldir.

Buradaki değişiklikler, zaten yönetilen bir Windows cihazının adını değiştirmez ve Intune birincil kullanıcısını değiştirmez.

<a id="sec-8"></a>
## 8. Demo modu

**Çevrimdışı demoyu keşfet**, çalışma alanını iki kurgusal cihazla açar. Microsoft’a hiçbir şey gönderilmez ve
değişiklikler demodan çıkana kadar bellekte kalır. Uygulamayı denemek, eğitim veya mağaza incelemesi için kullanın.
Demo ekranlarında **DEMO** başlığı bulunur.

<a id="sec-9"></a>
## 9. Dil

Uygulama cihaz dilini izler ve 30 dili destekler: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română ve ਪੰਜਾਬੀ.
Diğer diller İngilizce gösterir. Arapça, Farsça ve Urduca sağdan sola yazılır ve tüm düzen yansıtılır.
Dili çeviri simgesiyle (veya ayarlardan) değiştirin. Liste kaydırılır:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Sistem varsayılanı** cihaz diline döner. Seçim hatırlanır. Android 13+ ve iOS’ta dili sistem ayarlarında
uygulama bazında da ayarlayabilirsiniz.

<a id="sec-10"></a>
## 10. Gizlilik ve güvenlik

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Görüntüler cihazda işlenir ve hiçbir zaman yüklenmez. Reklam yok, analiz yok.
- Cihaz verileri yalnızca oturum açtığınız kiracıdaki Microsoft Graph ile paylaşılır. Yeni bir cihazın donanım karması
  yalnızca kayıt kuyruğunu başlattığınızda Microsoft Graph’a gönderilir.
- Belirteçler ve cihaz verileri bellekte kalır ve uygulama oturumu sona erdiğinde silinir.
- Yalnızca kiracı kimliği, uygulama kimliği ve dil düz metin olarak saklanır. Parolalar ve istemci gizli anahtarları yalnızca
  **Kimlik bilgilerini kaydet** seçeneğini açarsanız ve o zaman da yalnızca işletim sistemi anahtar deposunda saklanır.
- İsteğe bağlı **uygulama kilidi** ([4.1](#sec-4-1)), uygulama açılmadan önce işletim sisteminin sizi
  parmak izi, yüz veya cihaz PIN’i ile doğrulamasını sağlar. Biyometrik veriler uygulamaya hiçbir zaman ulaşmaz.
- Oturum açma Microsoft’un sayfalarını kullanır (tarayıcı veya kod). Kod sayfası yalnızca Microsoft HTTPS adresleri için açılır.
- **Gizlilik**, bildirimi açık kaynak lisanslarıyla birlikte istediğiniz zaman gösterir.

<a id="sec-11"></a>
## 11. Sorun giderme

| İleti | Ne yapmalı |
|---|---|
| Geçersiz kullanıcı adı veya parola. | Hesabı kontrol edin. Tarayıcı veya kodla oturum açmayı deneyin. |
| Bu hesap çok faktörlü kimlik doğrulaması gerektiriyor… | **Kodla kullanıcı oturumu (MFA)** veya tarayıcı oturumunu kullanın. |
| Bir Koşullu Erişim ilkesi oturum açmayı engelledi. | Kuruluşunuz bu yöntemi engelliyor. Uygulama kaydınızla tarayıcı oturumunu kullanın. |
| Oturum açma uygulaması bu kiracıda kullanılamıyor. | Microsoft Graph Command Line Tools uygulamasına kiracıda izin verilmemiş. Yöneticinize başvurun veya tarayıcı oturumunu kullanın. |
| Uygulama izinleri için onay eksik. | Bir yönetici, yönetici onayı vermelidir. |
| Kiracı bulunamadı. | Kullanıcı adının etki alanını veya kiracı kimliğini kontrol edin. |
| Kullanıcı adını ad@sirket.com biçiminde girin… | Kiracı, kullanıcı adının etki alanından alınır. |
| Kodun süresi… / Oturum açma reddedildi. | Kodla oturum açmayı yeniden başlatın. |
| İstemci gizli anahtarı geçersiz / süresi doldu. | Gizli anahtar kimliğini değil, gizli anahtar **değerini** girin veya yeni bir gizli anahtar oluşturun. |
| HTTP 403: İzin eksik… | Hesapta bir Intune rolü yok veya yönetici onayı eksik. |
| HTTP 404: Cihaz bulunamadı… | Yanlış kod veya yanlış kiracı. |
| HTTP 429: Microsoft istekleri kısıtlıyor… | Gösterilen saniye kadar bekleyin ve yeniden deneyin. |
| Bu QR kod farklı bir kiracıya ait. | QR koddaki kiracıdan farklı bir kiracıda oturum açtınız. |
| Okunabilir QR kod veya barkod bulunamadı. | Yaklaşın, yansımadan kaçının veya seri numarasını yazın. |
| Kamera kullanılamıyor. | Sistem ayarlarında kameraya izin verin veya **Görüntü içe aktar** / elle girişi kullanın. |
| Kimlik bilgileri bu cihazda güvenli şekilde kaydedilemedi veya okunamadı. | Cihaz anahtar deposu kilitli veya kullanılamıyor. **Kimlik bilgilerini kaydet** seçeneğini kapatın veya cihazın kilidini açın. |
| Bu cihazda parmak izi, yüz veya ekran kilidi ayarlanmamış… | Cihaz ayarlarında bir ekran kilidi veya biyometri ayarlayın, ardından uygulama kilidini yeniden açın. |
| Çok fazla başarısız deneme… | Biraz bekleyin veya cihazın kilidini PIN ile açın, ardından **Kilidi aç** düğmesine yeniden dokunun. |
| Kimlik doğrulanamadı. | **Kilidi aç** düğmesine dokunun ve yeniden deneyin. Sensör başarısız olmaya devam ederse cihaz PIN’ini kullanın. |
| Bir uygulama kimliği (GUID) veya uygulama adının en az iki karakterini girin. | Uygulama araması tam bir GUID veya adın iki ya da daha fazla karakterini gerektirir. |
| Uygulama bulunamadı / Bu kimliğe sahip Intune uygulaması bulunamadı. | Kimliği ve kiracıyı kontrol edin. Adlar, uygulama adında ve yayımcıda aranır. |
| **Uygulamalar** sekmesinde HTTP 403. | Hesapta veya uygulama kaydında `DeviceManagementApps.Read.All` ya da uygulamaları okuyabilen bir Intune rolü yok. |
| Grup etiketleri yüklenemedi (**Grup etiketlerini yeniden yükle** içeren hata). | Bağlantıyı ve Intune iznini kontrol edin, ardından **Grup etiketlerini yeniden yükle** düğmesine dokunun. Etiketi temizleme veya yeni etiket ekleme yine de çalışır. |
| Uygulamanın kilidini artık açamıyorum. | Kilit ekranında **Kilit açılamıyor mu? Uygulamayı sıfırla** düğmesine dokunun (kayıtlı kimlik bilgilerini ve kimlikleri siler). |
| Bu, Get-WindowsAutopilotInfo’dan gelen donanım karması verisi değil. / Donanım karması eksik veya geçerli bir Base64 verisi değil… | Metin, betiğin bir QR parçası veya CSV’si değil. `-QRCode` ile gösterilen QR kodlarını tarayın veya `-OutputFile` CSV’sini içe aktarın. |
| Taranan parçalar birbirine uymuyor. | Bir kod hasarlıydı veya başka bir cihaza ait. Diziyi baştan yeniden tarayın. |
| … seri numaralı bir cihaz Autopilot’ta zaten kayıtlı. | Cihaz zaten var. Yeniden kaydetmek yerine cihaz listesinde açın. |
| … cihazı zaten kuyrukta. | Her seri numarası kuyrukta yalnızca bir kez bulunabilir. Görmek için kuyruğu açın veya önce kaldırın. |
| 1 ile 720 arasında bir tam sayı girin. | **Son** sekmesinin özel dönemi 1 ile 720 saat arasında olmalıdır. |
| Microsoft donanım karmasını reddetti… (kod …) | Microsoft içe aktarmayı reddetti, örneğin karma başka bir kiracıya ait olduğu için. Kodu Microsoft belgelerinde kontrol edin. |
| Bu çok uzun sürdü. İçe aktarma arka planda yine de tamamlanabilir… | Microsoft yavaş. Birkaç dakika sonra cihaz listesini kontrol edin. |
| Cihaz … grubuna eklenemedi… | Grup dinamik, ya da oturum açmada `GroupMember.ReadWrite.All` yok (ayarlarda **Yeni cihazları gruplara ekle** anahtarını açın ve yeniden oturum açın), ya da bu grubu değiştirme yetkiniz yok. |
| Entra cihaz nesnesi henüz yok… | Kayıt henüz tamamlanmadı. Grupları daha sonra cihaz sayfasında veya Entra’da ekleyin. |

Sorun devam ederse HTTP hatalarıyla birlikte gösterilen **İstek kimliğini** not edin ve yöneticinize iletin.
Uygulama kaydının kurulumu [ENTRA_SETUP.md](ENTRA_SETUP.md) belgesinde açıklanmıştır.
