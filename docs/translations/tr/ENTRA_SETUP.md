<a id="top"></a>
# Autopilot Companion için Microsoft Entra kurulumu

[İngilizce özgün sürüm](../../ENTRA_SETUP.md)

**Belge geçmişi**

| Sürüm | Tarih | Yazar | Değişiklik |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | İlk sürüm: oturum açma yöntemleri, izinler, kayıtlı kimlik bilgileri. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Uygulama kilidi, Intune uygulama araması izni, grup etiketi izni notu. 30 dile çevrildi (`translations/`). |
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | İngilizce kılavuzun 1.1.0 sürümünün çevirisi. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | İngilizce kılavuzun 1.2.0 sürümüne göre güncellendi (yeni cihazları kaydetme, grup izinleri). |
| 1.3.0 | 2026-12-02 | Wolfgang Bäck                     | İngilizce kılavuzun 1.4.0 sürümüne göre güncellendi (tarayıcıyla oturum açma yalnızca kullanıcı adı gerektirir; kendi uygulama kaydınız isteğe bağlıdır). |

Uygulama bir kiracıya dört yolla bağlanabilir. Yöntemi **Ayarlar → Kimlik doğrulama yöntemi** bölümünden seçin.
Kullanıcı oturumları (tarayıcı, kod, parola) yerleşik genel istemciyi kullanır ve kimlik gerektirmez, yalnızca kullanıcı
adı gerekir. Kurumsal uygulama her zaman kendi uygulama kaydınızı kullanır; tarayıcıyla oturum açma isteğe bağlı olarak
bir kayıt kullanabilir.

| Yöntem | Akış | Gerekli kimlikler | İzinler | Gizli anahtar gerekir | MFA / Koşullu Erişim |
|---|---|---|---|---|---|
| **Kullanıcı oturumu (tarayıcı)** – önerilir | Yetkilendirme kodu + PKCE | Yok (kullanıcı adı); kendi uygulama kaydınız isteğe bağlı | Temsilci | Hayır | Desteklenir |
| **Kodla kullanıcı oturumu (MFA)** | Cihaz kodu | Yok (kullanıcı adı) | Temsilci | Hayır | **Desteklenir** |
| **Kullanıcı adı ve parola** | Kaynak sahibi parolası (ROPC) | Yok (kullanıcı adı) | Temsilci | Hayır | MFA gerekiyorsa kodla oturum açma olarak devam eder |
| **Kurumsal uygulama (istemci gizli anahtarı)** | İstemci kimlik bilgileri | Kiracı + uygulama kimliği | Uygulama | Evet | yok (kullanıcı yok) |

<a id="common-steps"></a>
## Ortak adımlar (kendi uygulama kaydınız)

Yalnızca kurumsal uygulama için veya kuruluşunuz yerleşik istemciyi engellediğinde tarayıcıyla oturum açma için.

1. Entra yönetim merkezi → **Uygulama kayıtları** → **Yeni kayıt** (tek kiracı).
2. **Dizin (kiracı) kimliği** ve **Uygulama (istemci) kimliği** değerlerini kopyalayıp oturum açma sayfasına girin
   (tarayıcıyla oturum açma: **Kendi uygulama kaydınız (isteğe bağlı)**).

<a id="sign-in-browser"></a>
## Kullanıcı oturumu (tarayıcı)

Önerilir. MFA, geçiş anahtarları (passkeys) ve Koşullu Erişim desteklenir. **Kiracı kimliği, uygulama kimliği veya
uygulama kaydı gerekmez**:

1. Kullanıcı adınızı girin (`alex@contoso.com`). Kiracı, etki alanından belirlenir; Microsoft sayfası ad önceden
   doldurulmuş olarak açılır.
2. Parolayı ve MFA’yı Microsoft sayfasında girin (Android/iOS’ta uygulama içi tarayıcı, Windows’ta sistem tarayıcısı).
3. Uygulama, genel Microsoft istemcisi *Microsoft Graph Command Line Tools* (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) ve
   onun kayıtlı yeniden yönlendirme URI’si `http://localhost` ile oturum açar: uygulama rastgele bir yerel bağlantı
   noktasını dinler ve yanıtı orada alır.
4. Aşağıdaki temsilci izinleri bir kez **yönetici onayı** gerektirir (bir yöneticinin ilk oturum açışında *Kuruluşunuz
   adına onay verin* veya *Kurumsal uygulamalar → Microsoft Graph Command Line Tools → İzinler*).

### İsteğe bağlı: kendi uygulama kaydınız

Yalnızca kuruluşunuz yerleşik istemciyi engelliyorsa gereklidir. Oturum açma sayfasında **Kendi uygulama kaydınız
(isteğe bağlı)** bölümünü açın ve kiracı kimliğini ve uygulama kimliğini girin; bunlar bu cihazda hatırlanır. Kaydı
yapılandırın:

- **Kimlik doğrulama → Platform ekle → Mobil ve masaüstü uygulamaları**. Şu yeniden yönlendirme URI’lerini ekleyin:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Genel istemci akışlarına izin ver**: gerekli değil.
- **API izinleri → Microsoft Graph → Temsilci izinleri**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (yalnızca **Uygulamalar** araması için), `Device.Read.All`. Yönetici onayı verin.
- Oturum açan kullanıcının Windows Autopilot cihazlarını yönetebilen bir Intune rolüne sahip olması gerekir. Cihaz sayfasının
  **Grup etiketi** açılır listesinde sunulan grup etiketlerini (kiracıdaki tüm Autopilot cihazlarının etiketleri) okumak için de
  aynı rol ve aynı izin (`DeviceManagementServiceConfig.ReadWrite.All`) kullanılır ve **yeni cihazları kaydetmek** için
  (donanım karmasını Autopilot cihaz içe aktarmasıyla içe aktarmak) de.
- **Kayıt** sekmesinde yeni cihazları gruplara eklemek (grupları aramak, üye eklemek) için oturum açma ayrıca
  `Group.Read.All` ve `GroupMember.ReadWrite.All` temsilci izinlerine ihtiyaç duyar. Bunları uygulama kaydına ekleyin, yönetici
  onayı verin ve **Ayarlar → Yeni cihazları gruplara ekle** anahtarını açın. Eksik bir onay tarayıcı ile oturum açmayı
  engelleyeceği için anahtar varsayılan olarak kapalıdır. Oturum açan kullanıcının grupların üyeliğini değiştirebilmesi gerekir
  (örneğin grup sahibi veya *Groups Administrator* gibi bir rol). Dinamik üyeliği olan gruplar cihazları
  doğrudan alamaz ve sunulmaz.

Yukarıdaki izinler ve Intune rolü yerleşik istemci için de geçerlidir.

<a id="sign-in-code"></a>
## Kodla kullanıcı oturumu (MFA)

Hesap çok faktörlü kimlik doğrulama (MFA) gerektiriyorsa bunu kullanın. **Kiracı kimliği, uygulama kimliği ve uygulama kaydı
gerektirmediği** için MFA ile oturum açmanın en kolay yoludur.

1. **Ayarlar → Kimlik doğrulama yöntemi → Kodla kullanıcı oturumu (MFA)** seçeneğini belirleyin ve kullanıcı adınızı girin
   (`alex@contoso.com`). Kiracı, kullanıcı adının etki alanından alınır.
2. Uygulama kısa bir kod ve Microsoft sayfasını (`microsoft.com/devicelogin`) gösterir. **Oturum açma sayfasını aç** düğmesine
   dokunun veya sayfayı başka bir cihazda (örneğin telefonunuzda) açın.
3. Kodu girin, oturum açın ve MFA’yı onaylayın. Uygulama kendiliğinden devam eder.

Notlar:

- Uygulama, orijinal Windows Autopilot Companion’ın yaptığı gibi genel *Microsoft Graph Command Line Tools* istemcisiyle
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) oturum açar.
  Kiracının bu uygulamaya izin vermesi gerekir (*Kurumsal uygulamalar → Microsoft Graph Command Line Tools*).
  Uygulama kullanılamıyorsa "Oturum açma uygulaması bu kiracıda kullanılamıyor" iletisi gösterilir;
  bu durumda kendi uygulama kaydınızla tarayıcı oturumunu kullanın.
- Koşullu Erişim, cihaz kodu akışını engelleyebilir (*Kimlik doğrulama akışları* koşulu). Uygulama bu durumda
  *"Bir Koşullu Erişim ilkesi oturum açmayı engelledi"* iletisini gösterir; tarayıcı oturumunu kullanın.
- Kod 15 dakika geçerlidir. İptal, iletişim kutusunu kapatır ve beklemeyi durdurur.
- Yalnızca Microsoft HTTPS sayfaları gösterilir veya açılır. Uygulamaya parola girilmez.
- **Kimlik bilgilerini kaydet** ile yalnızca kullanıcı adı saklanır.

<a id="password"></a>
## Kullanıcı adı ve parola

Yalnızca test kiracıları veya MFA’dan muaf hizmet hesapları için. Microsoft bu akışı önermez.

**Hesap MFA gerektiriyorsa uygulama yukarıdaki kodla oturum açma yöntemiyle otomatik olarak devam eder**; böylece MFA
gerektiren hesaplar da oturum açabilir.

**Uygulama kaydı, kiracı kimliği veya uygulama kimliği gerekmez.** Uygulama, orijinal Windows Autopilot
Companion’ın yaptığını yapar:

- Kiracı, kullanıcı adının etki alanından alınır (`alex@contoso.com` → `contoso.com`).
- Uygulama genel *Microsoft Graph Command Line Tools* istemcisiyle
  (`14d82eec-204b-4c2f-b7e8-296a70dab67e`) oturum açar ve bu istemci için onaylanmış izinleri ister
  (`https://graph.microsoft.com/.default`). Başka bir genel istemci kullanmak için
  `--dart-define=PUBLIC_CLIENT_ID=<app id>` ile derleyin. Yeni cihazları gruplara kaydetme, yalnızca yukarıdaki grup izinleri
  o istemci için onaylanmışsa çalışır.
- Kiracının bu uygulamaya izin vermesi (Microsoft Graph Command Line Tools kurumsal uygulaması için kullanıcı veya yönetici onayı) ve
  kullanıcının Windows Autopilot cihazlarını yönetebilen bir Intune rolüne sahip olması gerekir.
- Hesap MFA, geçiş anahtarı (passkey) veya bu akışı engelleyen bir Koşullu Erişim ilkesi gerektirmemelidir.
  Aksi halde uygulama *"Bu hesap çok faktörlü kimlik doğrulaması gerektiriyor"* veya
  *"Bir Koşullu Erişim ilkesi oturum açmayı engelledi"* iletisini gösterir. Bu durumda tarayıcı oturumunu kullanın.
- Konuk hesaplar: tarayıcı oturumunu kullanın veya hedef kiracının kullanıcı adıyla oturum açın.

<a id="enterprise-app"></a>
## Kurumsal uygulama (istemci gizli anahtarı)

Uygulama, oturum açmış bir kullanıcı olmadan uygulama kaydının kendisi olarak çalışır.

- **Sertifikalar ve gizli diziler → Yeni istemci gizli anahtarı**. Uygulamaya gizli anahtar **değerini** (gizli anahtar kimliğini değil) girin.
  Kısa bir son kullanma süresi belirleyin ve düzenli olarak yenileyin.
- **API izinleri → Microsoft Graph → Uygulama izinleri**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (yalnızca **Uygulamalar** araması için),
  `Device.Read.All`, `User.Read.All` ve yeni cihazları gruplara eklemek için `Group.Read.All` ile
  `GroupMember.ReadWrite.All`. Yönetici onayı verin.
- En az ayrıcalıklı, ayrılmış bir kayıt kullanın. Gizli anahtar, ona sahip olan herkese kiracı genelinde
  erişim sağlar.
- Uygulama `https://graph.microsoft.com/.default` kapsamını ister; bu nedenle tam olarak verilen uygulama
  izinleri geçerli olur.

<a id="saving-credentials"></a>
## Kimlik bilgilerini kaydetme

Varsayılan olarak gizli hiçbir şey saklanmaz. **Ayarlar → Kimlik bilgileri** bölümünde
**Kimlik bilgilerini bu cihaza kaydet** seçeneğini açabilirsiniz:

- Kullanıcı adı, parola ve istemci gizli anahtarı, başarılı oturum açmadan sonra işletim sistemi deposuna yazılır:
  Anahtar Zinciri (iOS), Keystore destekli şifreleme (Android), Kimlik Bilgileri Yöneticisi (Windows).
- Tercihlerde, günlüklerde veya yedeklerde hiçbir zaman saklanmazlar (Android yedeklemesi devre dışıdır).
- Seçeneği kapatmak, **Kayıtlı kimlik bilgilerini sil** ve oturum açma sayfasındaki **Yapılandırmayı temizle**
  bunları siler. Belirteçler her zaman bellekte kalır ve uygulama oturumu sona erdiğinde silinir.
- Tarayıcı oturumu hiçbir zaman parola saklamaz; bu oturumu Microsoft tutar.

<a id="app-lock"></a>
### Kayıtlı kimlik bilgilerini uygulama kilidiyle koruma

Kayıtlı kimlik bilgileri şifrelenmiş olarak saklanır, ancak kilidi açık bir cihazda uygulamayı açabilen herkes tarafından okunabilir.
Paylaşılan veya mobil cihazlarda **Ayarlar → Uygulama koruması → Biyometri ile kilidi aç** seçeneğini açın:

- Uygulama yalnızca işletim sistemi kullanıcıyı parmak izi, yüz veya cihaz PIN’i ile doğruladıktan sonra açılır
  (Android’de BiometricPrompt, iOS’ta Face ID / Touch ID, Windows’ta Windows Hello). Uygulama biyometrik verileri
  hiçbir zaman almaz.
- Soğuk başlatmadan sonra uygulama içeriği ve onunla birlikte kayıtlı kimlik bilgileri, kilit açılmadan önce hiç yüklenmez.
- Kilit, arka planda geçen seçilen süreden sonra yeniden devreye girer (hemen, 1, 5 veya 15 dakika). Tarayıcıda oturum açma,
  kamera izni istemi ve görüntü seçici kilidi tetiklemez.
- Kilidi açmak veya kapatmak için başarılı bir doğrulama gerekir. Kilit ekranındaki **Kilit açılamıyor mu? Uygulamayı sıfırla** seçeneği, kilidi
  atlamak yerine kayıtlı kimlik bilgilerini, kayıtlı kimlikleri ve kilit ayarını siler.
- Kilit ayarı normal bir uygulama tercihidir: gelişigüzel erişime karşı korur, root’lanmış veya jailbreak yapılmış bir cihaza karşı korumaz.
  Bunun için cihaz yönetimini (Intune uyumluluğu, cihaz PIN ilkesi) kullanın.
- Intune/MDM ipucu: cihaz PIN’i veya biyometri ilkesi ön koşuldur. Ekran kilidi yoksa uygulama kilidin
  açılmasını reddeder.

<a id="errors"></a>
## Hata iletileri

| İleti | Tipik neden |
|---|---|
| Geçersiz kullanıcı adı veya parola | Yanlış kimlik bilgileri (AADSTS50126) |
| Çok faktörlü kimlik doğrulaması gerekiyor | MFA zorunlu (AADSTS50076/50079): tarayıcı oturumunu kullanın |
| Koşullu Erişim oturum açmayı engelledi | AADSTS53003 ve ilgili kodlar |
| Yönetici onayı eksik | AADSTS65001: yönetici onayı verin |
| İstemci gizli anahtarı geçersiz / süresi dolmuş | AADSTS7000215 / 7000222: gizli anahtar değerini girin veya yenisini oluşturun |
| Uygulama kimliği bu kiracıda bulunamadı | AADSTS700016: istemci kimliğini ve kiracıyı kontrol edin |
| "Genel istemci akışlarına izin ver" seçeneğini etkinleştirin | AADSTS7000218: kiracının genel istemcisi kullanıcı adı ve paroladan oturum açmaya izin vermiyor |
| Cihaz gruba eklenemedi | Grup dinamik, ya da `GroupMember.ReadWrite.All` verilmemiş / istenmemiş (ayarlar anahtarı), ya da kullanıcı grubu değiştirme yetkisine sahip değil |
