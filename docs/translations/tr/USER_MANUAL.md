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
| 1.0.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | İngilizce kılavuzun 1.4.0 sürümünün çevirisi. |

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
- Tarayıcı ve kurumsal uygulama oturum açma yöntemleri için: bir uygulama kaydının kiracı kimliği ve uygulama (istemci) kimliği
  ([ENTRA_SETUP.md](ENTRA_SETUP.md) belgesine bakın). Diğer yöntemlerin ikisine de ihtiyacı yoktur.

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
| Tek kod tabanından Android, iOS ve Windows | Xamarin (artık desteklenmiyor) | Power Apps | ✔ Flutter |
| Uygulama kilidi, 30 dil, çevrimdışı demo | – | – | ✔ |

<a id="sec-2"></a>
## 2. Kurulum

| Platform | Nasıl |
|---|---|
| **Windows 10/11 (x64)** | `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` dosyasını çalıştırın veya `AutopilotCompanion-1.1.0-Windows-x64.zip` dosyasını açıp `autopilot_companion.exe` dosyasını başlatın. |
| **Android 7.0+** | `AutopilotCompanion-1.1.0-Android-debug.apk` dosyasını telefona kopyalayın, açın ve dosya yöneticiniz için “Bilinmeyen uygulamaları yükle” iznini verin. Tarayıcı istediğinde kameraya izin verin. |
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

MFA ve Koşullu Erişim desteklenir.

1. Uygulama kaydınızın **Dizin (kiracı) kimliği** ve **Uygulama (istemci) kimliği** değerlerini girin.
2. **Microsoft ile oturum aç** düğmesine dokunun. Sistem tarayıcısı açılır; oturum açın ve MFA’yı onaylayın.
3. Tarayıcı uygulamaya döner ve uygulama çalışma alanını açar.

İki kimlik bu cihazda hatırlanır (gizli değildirler). **Yapılandırmayı temizle** bunları kaldırır.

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
sayfasında kullanılır. Bazı yöntemler, örneğin Microsoft’un parolaları önermediği gibi, bir ipucu gösterir.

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

Çalışma alanının üç sekmesi vardır: **Çalışma alanı** (cihazlar), **Uygulamalar** (uygulama araması, aşağıya bakın) ve **Bağlantı**.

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
- Cihaz verileri yalnızca oturum açtığınız kiracıdaki Microsoft Graph ile paylaşılır.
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
| Oturum açma uygulaması bu kiracıda kullanılamıyor. | Microsoft Intune PowerShell uygulamasına kiracıda izin verilmemiş. Yöneticinize başvurun veya tarayıcı oturumunu kullanın. |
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

Sorun devam ederse HTTP hatalarıyla birlikte gösterilen **İstek kimliğini** not edin ve yöneticinize iletin.
Uygulama kaydının kurulumu [ENTRA_SETUP.md](ENTRA_SETUP.md) belgesinde açıklanmıştır.
