// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Ukrainian (`uk`).
class AppLocalizationsUk extends AppLocalizations {
  AppLocalizationsUk([String locale = 'uk']) : super(locale);

  @override
  String get cancel => 'Скасувати';

  @override
  String get tryAgain => 'Повторити';

  @override
  String get languageTooltip => 'Мова';

  @override
  String get languageSystem => 'Системна';

  @override
  String get demoWorkspaceName => 'Демонстраційний робочий простір';

  @override
  String get noticeDismiss => 'Закрити';

  @override
  String get brandLogoLabel => 'Логотип Autopilot Companion';

  @override
  String get privacyButton => 'Конфіденційність';

  @override
  String get privacyTitle => 'Конфіденційність і дані програми';

  @override
  String get privacyBody =>
      'Камера використовується лише в сканері. Зображення обробляються на пристрої й ніколи не передаються до Carecon або Microsoft. Знімки камери Windows видаляються з тимчасової папки програми після розпізнавання.\n\nІдентифікатори пристроїв, імена пристроїв і призначення користувачів обмінюються безпосередньо з Microsoft Graph у вибраному орендарі для виконання запитаного завдання керування. Реклами та аналітичної телеметрії немає.\n\nІдентифікатор орендаря та публічний ідентифікатор клієнта зберігаються локально. Маркери доступу та дані пристроїв залишаються лише в пам’яті. Функція \"Завершити сеанс програми\" видаляє їх, але не виконує вихід із Windows або облікового запису Microsoft у браузері.\n\nЛише якщо ви ввімкнете \"Зберігати облікові дані\" в налаштуваннях, ваше ім’я користувача, пароль або секрет клієнта зберігатимуться в зашифрованому вигляді у сховищі ключів цього пристрою. Ви можете видалити їх у налаштуваннях у будь-який час.\n\nЯкщо ви ввімкнете блокування програми в налаштуваннях, програма відкриватиметься лише після того, як операційна система підтвердить вашу особу за відбитком пальця, обличчям або PIN-кодом пристрою. Програма ніколи не отримує і не зберігає біометричні дані.\n\nПрограма не створює облікових записів користувачів. Робочими обліковими записами керує та видаляє їх ваша організація. Microsoft може реєструвати події входу та керування відповідно до політик вашого орендаря.';

  @override
  String get privacyLicenses => 'Ліцензії відкритого коду';

  @override
  String get privacyClose => 'Зрозуміло';

  @override
  String get loginHeroChip => 'ПОПЕРЕДНЄ НАДАННЯ ПО-НОВОМУ';

  @override
  String get loginHeroTitle => 'Скануйте.\nНалаштовуйте.\nРозгортайте.';

  @override
  String get loginHeroSubtitle =>
      'Від QR-коду white glove до правильної конфігурації пристрою. Єдиний зрозумілий робочий процес для вашої ІТ-команди.';

  @override
  String get chipQrBarcode => 'QR і штрихкод';

  @override
  String get loginTitle => 'Ваш орендар.\nВаш робочий простір.';

  @override
  String get loginIntro =>
      'Увійдіть за допомогою робочого облікового запису Microsoft. Безпечно в системному браузері, з підтримкою MFA.';

  @override
  String get tenantIdLabel => 'Ідентифікатор каталогу (орендаря)';

  @override
  String get clientIdLabel => 'Ідентифікатор програми (клієнта)';

  @override
  String get clientSecretNote =>
      'Реєстрація програми не потрібна: програма використовує публічний клієнт Microsoft Graph Command Line Tools від Microsoft. Пароль і MFA вводяться лише на сторінці Microsoft. Ніколи не вводьте секрет клієнта.';

  @override
  String get signingIn => 'Виконується вхід …';

  @override
  String get signInButton => 'Увійти через Microsoft';

  @override
  String get exploreDemo => 'Переглянути автономну демонстрацію';

  @override
  String get clearConfig => 'Очистити конфігурацію';

  @override
  String get accountFallback => 'Обліковий запис Microsoft';

  @override
  String get navWorkspace => 'Робочий простір';

  @override
  String get navConnection => 'Підключення';

  @override
  String get endSessionTooltip =>
      'Завершити сеанс програми (вихід із Windows не виконується)';

  @override
  String get demoBanner =>
      'ДЕМО • Лише вигадані дані. Без підключення до Microsoft. Зміни зберігаються в пам’яті, доки ви не залишите цей демонстраційний робочий простір.';

  @override
  String get metricDevicesLoaded => 'Завантажено пристроїв';

  @override
  String get metricLoadedMore => 'Завантажено • є ще';

  @override
  String get metricOnDevice => 'Обробка на пристрої';

  @override
  String get metricOffline => 'Автономно';

  @override
  String get metricDelegated => 'Делегований доступ';

  @override
  String get devicesTitle => 'Пристрої Autopilot';

  @override
  String get reloadDevices => 'Оновити пристрої';

  @override
  String get searchSerialHint => 'Пошук за серійним номером';

  @override
  String get emptyDevicesTitle => 'Пристроїв не знайдено';

  @override
  String get emptyDevicesError => 'Не вдалося завантажити пристрої';

  @override
  String get emptyDevicesBody =>
      'Шукайте за серійним номером або скануйте QR-код попереднього надання (White Glove).';

  @override
  String get noGroupTag => 'Без тегу групи';

  @override
  String get loadMoreDevices => 'Завантажити ще пристрої';

  @override
  String get heroKicker => 'ГОТОВО ДО НАСТУПНОГО КЛІЄНТА';

  @override
  String get heroHeadline => 'Одне сканування.\nУсе на своєму місці.';

  @override
  String get heroBody =>
      'Визначте пристрій, перевірте призначення, змініть конфігурацію.\nВаш процес попереднього надання без зайвих кроків.';

  @override
  String get scanDeviceCode => 'Сканувати код пристрою';

  @override
  String get connectionTitle => 'Підключення та прозорість';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Орендар: $tenant\nОбліковий запис: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot є джерелом запланованого імені пристрою, тегу групи та користувача Autopilot. Entra ID та Intune зчитуються окремо. Зміни, внесені тут, не перейменовують пристрої Windows, які вже перебувають під керуванням, і не змінюють основного користувача в Intune.\n\nПід час попереднього надання записи Entra та Intune можуть ще бути відсутніми. Програма ніколи не запускає розгортання, повторне запечатування чи перезапуск.';

  @override
  String get showPrivacyNotice => 'Показати примітку про конфіденційність';

  @override
  String get findDeviceTitle => 'Знайти пристрій за кодом';

  @override
  String get findDeviceIntro =>
      'Код не виконує жодних змін. Пошук у поточному орендарі, в якому виконано вхід:';

  @override
  String findAutopilotId(Object id) {
    return 'Ідентифікатор Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Серійний номер: $serial';
  }

  @override
  String get notIncluded => 'Не вказано';

  @override
  String findTenant(Object tenant) {
    return 'Орендар: $tenant';
  }

  @override
  String get findDeviceAction => 'Знайти пристрій';

  @override
  String get configureDevice => 'Налаштувати пристрій';

  @override
  String get reloadState => 'Оновити стан';

  @override
  String get demoDeviceBanner => 'ДЕМО • Жодні реальні пристрої не змінюються.';

  @override
  String get newClient => 'Новий клієнт';

  @override
  String serialShort(Object serial) {
    return 'С/Н $serial';
  }

  @override
  String get discardDraftTitle => 'Відхилити чернетку?';

  @override
  String get reloadDiscardBody =>
      'Під час оновлення введені, але не збережені дані буде втрачено.';

  @override
  String get leaveDiscardBody =>
      'Під час виходу введені, але не збережені дані буде втрачено.';

  @override
  String get confirmDemo => 'Застосувати в демо';

  @override
  String get confirmChange => 'Підтвердити зміну';

  @override
  String get reloadedDemo =>
      'Дані повторно зчитано з демо. Зміни в хмарі можуть з’являтися із затримкою. Перевірте цільові значення.';

  @override
  String get reloadedCloud =>
      'Дані повторно зчитано з Microsoft. Зміни в хмарі можуть з’являтися із затримкою. Перевірте цільові значення.';

  @override
  String get saveConfirmTitle => 'Змінити конфігурацію Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Пристрій: $serial\nІдентифікатор Autopilot: $id\n\nПланове ім’я: $oldName → $newName\nТег групи: $oldTag → $newTag\n\nЦе змінює конфігурацію Autopilot, а не поточне ім’я пристрою Windows, який уже перебуває під керуванням. Через новий тег групи профілі та призначення груп можуть змінитися.';
  }

  @override
  String get saveDoneDemo =>
      'Демонстраційну зміну застосовано. Оновіть, щоб побачити поточний стан.';

  @override
  String get saveDoneCloud =>
      'Microsoft прийняла запит на зміну (HTTP 204). Це ще не підтверджує, що розгортання та профілі його опрацювали. Оновіть після короткого очікування.';

  @override
  String get assignRemoveTitle => 'Видалити призначення Autopilot?';

  @override
  String get assignTitle => 'Призначити користувача Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Пристрій: $serial\n\nПоточне: $current\nНове: $next\n\nЦя дія змінює лише користувача Autopilot, а не основного користувача Intune і не власника пристрою Entra.';
  }

  @override
  String get notAssignedShort => 'Не призначено';

  @override
  String get noAssignmentShort => 'Немає призначення';

  @override
  String get assignDoneDemo =>
      'Запит на призначення збережено в демо. Оновіть і перевірте стан.';

  @override
  String get assignDoneCloud =>
      'Запит на призначення прийнято Microsoft. Оновіть і перевірте стан.';

  @override
  String get scanNameTitle => 'Сканувати ім’я пристрою';

  @override
  String get useScannedNameTitle => 'Використати відскановане ім’я?';

  @override
  String useScannedNameBody(Object name) {
    return 'Нова чернетка: $name\n\nЗмін у хмарі поки немає.';
  }

  @override
  String get autopilotConfigTitle => 'Конфігурація Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Цільові значення для розгортання. Серійний номер і ідентифікатор обладнання залишаються незмінними.';

  @override
  String get plannedNameLabel => 'Планове ім’я пристрою Windows';

  @override
  String get plannedNameHelper =>
      'Порожньо = ім’я задається профілем розгортання';

  @override
  String get scanNameTooltip => 'Зчитати ім’я пристрою з QR-коду / штрихкоду';

  @override
  String get groupTagLabel => 'Тег групи';

  @override
  String get reviewSave => 'Переглянути й зберегти зміни';

  @override
  String get reloadCloudState => 'Оновити стан у хмарі';

  @override
  String get autopilotUserTitle => 'Користувач Autopilot';

  @override
  String get noDisplayName => 'Відображуване ім’я не призначено';

  @override
  String get noUserAssigned => 'Користувача не призначено';

  @override
  String get selectUser => 'Вибрати користувача';

  @override
  String get removeAssignment => 'Видалити призначення';

  @override
  String get identityTitle => 'Ідентичність і поточний стан керування';

  @override
  String get labelAutopilotId => 'Ідентифікатор Autopilot';

  @override
  String get labelSerialReadOnly => 'Серійний номер (лише читання)';

  @override
  String get labelEnrollmentState => 'Стан реєстрації';

  @override
  String contextNotLoaded(Object error) {
    return 'Дані Intune/Entra завантажено не повністю: $error';
  }

  @override
  String get noIntuneRecord =>
      'Запису Intune ще немає, або пов’язаний запис видалено. Під час попереднього надання це може бути нормальним.';

  @override
  String get labelCurrentName => 'Поточне ім’я';

  @override
  String get labelOs => 'Операційна система';

  @override
  String get labelCompliance => 'Відповідність';

  @override
  String get labelLastSync => 'Остання синхронізація';

  @override
  String get labelIntuneUser => 'Користувач Intune';

  @override
  String get noEntraIdentity => 'Ідентичність пристрою Entra ще не знайдено.';

  @override
  String get labelDisplayName => 'Відображуване ім’я';

  @override
  String get labelDeviceId => 'Ідентифікатор пристрою';

  @override
  String get labelJoinType => 'Тип приєднання';

  @override
  String get labelEnabled => 'Увімкнено';

  @override
  String get pickerTitle => 'Пошук користувачів в орендарі';

  @override
  String get pickerLabel => 'Ім’я або UPN (початок)';

  @override
  String get pickerLimit =>
      'Щонайбільше 25 результатів. За потреби уточніть пошук.';

  @override
  String get pickerSearch => 'Пошук';

  @override
  String get scanCodeTitle => 'Сканувати код';

  @override
  String get scanNotice =>
      'Камера запускається лише після вашого дозволу. QR-коди та штрихкоди розпізнаються на цьому пристрої. Фотографії не передаються, а зміни автоматично не застосовуються.';

  @override
  String get startCamera => 'Запустити камеру';

  @override
  String get captureDecode => 'Зняти й розпізнати';

  @override
  String get stopCamera => 'Зупинити камеру';

  @override
  String get importImage => 'Імпортувати зображення';

  @override
  String get manualTitle => 'Апаратний сканер або ручне введення';

  @override
  String get manualHint =>
      'USB- і Bluetooth-сканери вводять дані в це поле й зазвичай завершують натисканням Enter.';

  @override
  String get codeContentLabel => 'Вміст коду';

  @override
  String get codeContentHint => 'Серійний номер, ім’я пристрою або текст QR';

  @override
  String get useText => 'Використати текст';

  @override
  String get cameraPreview => 'Попередній перегляд камери';

  @override
  String get cameraOff => 'Камеру вимкнено';

  @override
  String get imageTypeLabel => 'Зображення коду';

  @override
  String get statusUnauthorized => 'Сеанс завершився. Увійдіть знову.';

  @override
  String get statusForbidden =>
      'Бракує дозволу. Перевірте згоду адміністратора, роль Intune та ліцензію.';

  @override
  String get statusNotFound =>
      'Пристрій не знайдено. Перевірте код і активний орендар.';

  @override
  String get statusConflict => 'Конфлікт з іншою зміною. Оновіть пристрій.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft обмежує кількість запитів. Повторіть спробу через $seconds с.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft обмежує кількість запитів. Повторіть спробу через кілька секунд.';

  @override
  String get statusRejected =>
      'Microsoft Graph відхилив запит. Перед повторною зміною оновіть дані.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' Ідентифікатор запиту: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Введіть дійсний GUID.';

  @override
  String get msgDeviceNameInvalid =>
      '1–15 символів: літери, цифри, дефіс; не лише цифри.';

  @override
  String get msgGroupTagTooLong => 'Тег групи: не більше 128 символів.';

  @override
  String get msgNoControlCharacters => 'Керівні символи не допускаються.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Керівні символи не допускаються.';

  @override
  String get msgScanEmpty => 'Введіть або скануйте код.';

  @override
  String get msgScanTooLarge => 'Код завеликий (макс. 16 КБ).';

  @override
  String get msgPickerQueryTooShort => 'Введіть щонайменше два символи.';

  @override
  String get msgSearchTooShort => 'Для пошуку введіть щонайменше два символи.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Код порожній або завеликий (макс. 16 КБ).';

  @override
  String get msgMultiBlockUnsupported =>
      'QR-коди з кількох блоків не підтримуються. Скануйте натомість серійний номер.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Недійсне поле в коді пристрою: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId у QR-коді не є дійсним GUID.';

  @override
  String get msgTenantIdInvalid => 'TenantId у QR-коді не є дійсним GUID.';

  @override
  String get msgCodeWithoutIdentifier =>
      'У QR-коді не знайдено ZtdId, SerialNumber або DeviceName.';

  @override
  String get msgTextCodeInvalid =>
      'Текстовий код задовгий або містить керівні символи.';

  @override
  String get msgUrlRejected =>
      'Веб-адреси не є кодами пристроїв і ніколи не відкриваються.';

  @override
  String get msgJsonInvalid => 'QR-код не містить дійсного JSON.';

  @override
  String get msgJsonObjectRequired => 'Код пристрою має містити об’єкт JSON.';

  @override
  String get msgTenantMismatch =>
      'Цей QR-код належить іншому орендарю. Запит не надсилався.';

  @override
  String get msgNameOnlyCode =>
      'Код містить лише ім’я пристрою. Скануйте серійний номер або код попереднього надання.';

  @override
  String get msgNoNameInCode =>
      'У цьому коді немає імені пристрою. Скануйте етикетку з іменем.';

  @override
  String get msgGuidsRequired =>
      'Ідентифікатор орендаря та ідентифікатор клієнта мають бути дійсними GUID.';

  @override
  String get msgInvalidCallback =>
      'Недійсна адреса зворотного виклику для входу.';

  @override
  String get msgBrowserNotOpened => 'Не вдалося відкрити системний браузер.';

  @override
  String get msgSignInExpired => 'Термін дії входу минув.';

  @override
  String get msgSignInUnmatched => 'Не вдалося зіставити відповідь на вхід.';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft відхилила вхід: $error. Перевірте орендаря, дозволи та умовний доступ.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft не повернула код авторизації.';

  @override
  String get msgSignInDiscarded => 'Цей вхід було відхилено.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Вхід скасовано або помилка браузера ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'Немає мережевого підключення для входу.';

  @override
  String get msgSignInUnreachable => 'Служба входу Microsoft недоступна.';

  @override
  String get msgSignInTimeout => 'Час очікування входу Microsoft минув.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Запит маркера не вдався (HTTP $status). Увійдіть знову та перевірте згоду адміністратора.';
  }

  @override
  String get msgTokenInvalid => 'Недійсна відповідь маркера від Microsoft.';

  @override
  String get msgTokenIncomplete => 'Неповна відповідь маркера від Microsoft.';

  @override
  String get msgSessionExpired => 'Сеанс завершився. Увійдіть знову.';

  @override
  String get msgSessionEnded => 'Сеанс програми вже завершено.';

  @override
  String get msgRenewNoNetwork => 'Немає підключення для оновлення входу.';

  @override
  String get msgRenewUnreachable =>
      'Служба входу недоступна. Повторіть спробу.';

  @override
  String get msgRenewTimeout => 'Час очікування оновлення сеансу минув.';

  @override
  String get msgSignInResponseInvalid =>
      'Відповідь на вхід недійсна. Повторіть спробу.';

  @override
  String get msgConfigLoadFailed =>
      'Не вдалося завантажити збережену конфігурацію. Введіть ідентифікатори знову.';

  @override
  String get msgConfigSaveFailed => 'Не вдалося зберегти конфігурацію.';

  @override
  String get msgConfigDeleteFailed =>
      'Не вдалося видалити збережену конфігурацію.';

  @override
  String get msgUntrustedEndpoint =>
      'Заблоковано ненадійну адресу продовження Graph.';

  @override
  String get msgInvalidDeviceId =>
      'Недійсний ідентифікатор пристрою. Запит не надсилався.';

  @override
  String get msgGraphNoNetwork =>
      'Немає мережевого підключення. Зміни не підтверджено; оновіть дані перед повторною спробою.';

  @override
  String get msgGraphUnreachable =>
      'Graph недоступний. Оновіть дані перед повторним збереженням.';

  @override
  String get msgGraphTimeout =>
      'Час очікування минув. Сервер міг уже застосувати зміни. Оновіть дані.';

  @override
  String get msgGraphUnreadable => 'Не вдалося прочитати відповідь Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Неочікуваний формат даних від Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Демонстраційний пристрій не знайдено.';

  @override
  String get msgConfigChanged =>
      'Тим часом конфігурацію було змінено. Оновіть дані та ще раз перегляньте свою чернетку.';

  @override
  String get msgAssignmentChanged =>
      'Тим часом призначення користувача було змінено. Оновіть дані.';

  @override
  String get msgNoUsersFound => 'Користувачів не знайдено.';

  @override
  String get msgImageFormat => 'Використайте зображення PNG або JPEG.';

  @override
  String get msgImageTooLarge =>
      'Недійсне або завелике зображення (макс. 25 мегапікселів).';

  @override
  String get msgImageCorrupt =>
      'Файл зображення пошкоджено або він не підтримується.';

  @override
  String get msgImageUnreadable => 'Не вдалося прочитати зображення.';

  @override
  String get msgNoCodeFound =>
      'Не знайдено придатного QR-коду або штрихкоду. Наблизьтеся, уникайте відблисків і повторіть спробу.';

  @override
  String get msgCameraNotFound =>
      'Камеру не знайдено. Скористайтеся імпортом зображення.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Камера недоступна ($code).';
  }

  @override
  String get msgImageFileTooLarge => 'Зображення завелике. Максимум 20 МБ.';

  @override
  String get msgImageFileUnopenable => 'Не вдалося відкрити файл зображення.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Вибір зображення недоступний ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Не вдалося зробити знімок ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Не вдалося обробити тимчасовий знімок.';

  @override
  String get msgCaptureDeleteFailed =>
      'Не вдалося видалити тимчасовий знімок. Перевірте кеш програми.';

  @override
  String get msgFieldRequired => 'Це поле є обов’язковим.';

  @override
  String get msgInvalidCredentials => 'Недійсне ім’я користувача або пароль.';

  @override
  String get msgMfaRequired =>
      'Цей обліковий запис потребує багатофакторної автентифікації. Скористайтеся натомість \"Вхід користувача (браузер)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Політика умовного доступу заблокувала вхід. Скористайтеся \"Вхід користувача (браузер)\" або зверніться до адміністратора.';

  @override
  String get msgConsentRequired =>
      'Відсутня згода на дозволи програми. Попросіть адміністратора надати згоду адміністратора.';

  @override
  String get msgClientSecretInvalid =>
      'Секрет клієнта недійсний. Введіть значення секрету, а не його ідентифікатор.';

  @override
  String get msgClientSecretExpired =>
      'Термін дії секрету клієнта минув. Створіть новий секрет у реєстрації програми.';

  @override
  String get msgAppNotFound =>
      'Програма для входу недоступна в цьому орендарі. Попросіть адміністратора дозволити її або скористайтеся входом через браузер із власною реєстрацією програми.';

  @override
  String get msgTenantNotFound =>
      'Орендаря не знайдено. Перевірте ідентифікатор орендаря або домен імені користувача.';

  @override
  String get msgUsernameInvalid =>
      'Введіть ім’я користувача у форматі name@company.com, щоб можна було знайти орендаря.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Щоб використовувати ім’я користувача та пароль, увімкніть \"Дозволити потоки публічних клієнтів\" у реєстрації програми.';

  @override
  String get msgCredentialStoreFailed =>
      'Не вдалося безпечно зберегти або прочитати облікові дані на цьому пристрої.';

  @override
  String get settingsTitle => 'Налаштування';

  @override
  String get settingsTooltip => 'Налаштування';

  @override
  String get authSectionTitle => 'Спосіб автентифікації';

  @override
  String get authInteractiveTitle => 'Вхід користувача (браузер)';

  @override
  String get authInteractiveBody =>
      'Увійдіть за допомогою робочого облікового запису Microsoft у системному браузері. Підтримує MFA та умовний доступ. Рекомендовано.';

  @override
  String get authPasswordTitle => 'Ім’я користувача й пароль';

  @override
  String get authPasswordBody =>
      'Увійдіть за іменем користувача та паролем безпосередньо в програмі. Ідентифікатор орендаря чи програми не потрібен: орендаря буде визначено за вашим іменем користувача.';

  @override
  String get authPasswordWarning =>
      'Microsoft не рекомендує цей потік. Якщо обліковий запис потребує MFA, програма автоматично продовжить вхід за кодом. Політики умовного доступу або ваша організація все одно можуть його блокувати, а програма Microsoft Graph Command Line Tools має бути дозволена. Щоразу, коли це можливо, використовуйте вхід через браузер.';

  @override
  String get authDeviceCodeTitle => 'Вхід користувача за кодом (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Увійдіть за допомогою робочого облікового запису Microsoft на будь-якому пристрої, зокрема з багатофакторною автентифікацією (MFA). Ідентифікатор орендаря чи програми не потрібен: орендаря буде визначено за вашим іменем користувача.';

  @override
  String get authDeviceCodeShort => 'Вхід за кодом (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Введіть своє ім’я користувача. Ви отримаєте короткий код і виконаєте вхід на сторінці Microsoft, зокрема з багатофакторною автентифікацією. Ваш пароль у цій програмі ніколи не вводиться.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Використовує публічний клієнт Microsoft Graph Command Line Tools. MFA підтримується. Деякі організації блокують цей спосіб входу за допомогою умовного доступу.';

  @override
  String get signInDeviceCode => 'Увійти за кодом';

  @override
  String get deviceCodeDialogTitle => 'Вхід за кодом';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Відкрийте $url на будь-якому пристрої та введіть цей код. Потім увійдіть і за потреби підтвердьте багатофакторну автентифікацію.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Цей обліковий запис потребує багатофакторної автентифікації, тому вхід продовжується за кодом.';

  @override
  String get deviceCodeOpen => 'Відкрити сторінку входу';

  @override
  String get deviceCodeCopy => 'Копіювати код';

  @override
  String get deviceCodeCopied => 'Код скопійовано.';

  @override
  String get deviceCodeWaiting => 'Очікування завершення входу …';

  @override
  String get deviceCodeCodeLabel => 'Код для входу';

  @override
  String get msgDeviceCodeExpired =>
      'Термін дії коду минув до завершення входу. Повторіть спробу.';

  @override
  String get msgDeviceCodeDeclined => 'Вхід було відхилено.';

  @override
  String get authEnterpriseTitle => 'Корпоративна програма (секрет клієнта)';

  @override
  String get authEnterpriseBody =>
      'Підключення від імені самої програми через реєстрацію програми та секрет клієнта. Використовує дозволи програми без користувача, що виконав вхід.';

  @override
  String get authEnterpriseWarning =>
      'Секрет клієнта надає доступ на рівні всієї програми. Використовуйте окрему реєстрацію програми з мінімально необхідними правами, регулярно змінюйте секрет і надайте згоду адміністратора на дозволи програми.';

  @override
  String get credentialsSectionTitle => 'Облікові дані';

  @override
  String get saveCredentialsTitle =>
      'Зберігати облікові дані на цьому пристрої';

  @override
  String get saveCredentialsBody =>
      'Зберігає ім’я користувача, пароль або секрет клієнта в зашифрованому вигляді в системному сховищі ключів, щоб не вводити їх повторно. За замовчуванням вимкнено.';

  @override
  String get savedCredentialsPresent =>
      'Облікові дані збережено на цьому пристрої.';

  @override
  String get savedCredentialsNone => 'Облікові дані не збережено.';

  @override
  String get deleteCredentials => 'Видалити збережені облікові дані';

  @override
  String get credentialsDeleted => 'Збережені облікові дані видалено.';

  @override
  String get languageSectionTitle => 'Мова';

  @override
  String authMethodLabel(Object method) {
    return 'Автентифікація: $method';
  }

  @override
  String get changeAuth => 'Змінити';

  @override
  String get authInteractiveShort => 'Вхід користувача';

  @override
  String get authPasswordShort => 'Ім’я користувача й пароль';

  @override
  String get authEnterpriseShort => 'Корпоративна програма';

  @override
  String get usernameLabel => 'Ім’я користувача (UPN)';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get clientSecretLabel => 'Значення секрету клієнта';

  @override
  String get showSecret => 'Показати';

  @override
  String get hideSecret => 'Приховати';

  @override
  String get loginIntroPassword =>
      'Увійдіть за допомогою робочого облікового запису Microsoft. Орендаря буде визначено за вашим іменем користувача. Пароль надсилається безпосередньо до Microsoft і зберігається, лише якщо ви ввімкнете збереження в налаштуваннях.';

  @override
  String get loginIntroEnterprise =>
      'Підключіться за допомогою реєстрації корпоративної програми. Секрет клієнта надсилається безпосередньо до Microsoft і зберігається, лише якщо ви ввімкнете збереження в налаштуваннях.';

  @override
  String get clientSecretNotePassword =>
      'Використовує публічний клієнт Microsoft Graph Command Line Tools від Microsoft, реєстрація програми не потрібна. Без MFA. Програма отримує лише делеговані дозволи.';

  @override
  String get clientSecretNoteEnterprise =>
      'Потрібна реєстрація програми з дозволами програми та згодою адміністратора. Програма діє без користувача, що виконав вхід.';

  @override
  String get signInEnterprise => 'Підключитися через корпоративну програму';

  @override
  String enterpriseUser(Object clientId) {
    return 'Корпоративна програма $clientId';
  }

  @override
  String get rememberNote =>
      'Облікові дані безпечно зберігаються після успішного входу (див. налаштування).';

  @override
  String get msgBiometricUnsupported =>
      'На цьому пристрої немає відбитка пальця, розпізнавання обличчя або блокування екрана, які може використовувати програма.';

  @override
  String get msgBiometricNotEnrolled =>
      'На цьому пристрої не налаштовано відбиток пальця, розпізнавання обличчя або блокування екрана. Спочатку налаштуйте їх у параметрах пристрою.';

  @override
  String get msgBiometricFailed =>
      'Не вдалося підтвердити особу. Повторіть спробу.';

  @override
  String get msgBiometricLockedOut =>
      'Забагато невдалих спроб. Зачекайте або розблокуйте пристрій за допомогою PIN-коду, а потім повторіть спробу.';

  @override
  String get appProtectionSectionTitle => 'Захист програми';

  @override
  String get appLockTitle => 'Розблокування біометрією';

  @override
  String get appLockBody =>
      'Для відкриття програми потрібні відбиток пальця, обличчя або PIN-код пристрою. Збережені облікові дані залишаються заблокованими, доки ви не розблокуєте програму.';

  @override
  String get appLockEnableReason =>
      'Підтвердьте свою особу, щоб увімкнути блокування програми';

  @override
  String get appLockDisableReason =>
      'Підтвердьте свою особу, щоб вимкнути блокування програми';

  @override
  String get appLockEnabledNote => 'Блокування програми ввімкнено.';

  @override
  String get appLockDisabledNote => 'Блокування програми вимкнено.';

  @override
  String get appLockTimeoutTitle => 'Блокувати програму';

  @override
  String get lockTimeoutImmediately => 'Одразу після виходу з програми';

  @override
  String get lockTimeoutOneMinute => 'Через 1 хвилину';

  @override
  String get lockTimeoutFiveMinutes => 'Через 5 хвилин';

  @override
  String get lockTimeoutFifteenMinutes => 'Через 15 хвилин';

  @override
  String get saveCredentialsLockHint =>
      'Порада: увімкніть блокування програми в розділі \"Захист програми\", щоб збережені облікові дані можна було використовувати лише після розблокування програми.';

  @override
  String get lockTitle => 'Програму заблоковано';

  @override
  String get lockBody =>
      'Підтвердьте свою особу, щоб відкрити програму та збережені облікові дані.';

  @override
  String get lockUnlockButton => 'Розблокувати';

  @override
  String get lockUnlockReason => 'Розблокувати Autopilot Companion App';

  @override
  String get lockResetLink => 'Не вдається розблокувати? Скинути програму';

  @override
  String get lockResetTitle => 'Скинути програму?';

  @override
  String get lockResetBody =>
      'Це видалить збережені облікові дані, збережені ідентифікатори орендаря та програми й вимкне блокування програми. Мову та спосіб входу буде збережено.';

  @override
  String get lockResetConfirm => 'Видалити дані та скинути';

  @override
  String get loginAppTitle =>
      'Companion-програма для Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Знаходьте пристрої Windows Autopilot за QR-кодом або штрихкодом і готуйте їх до попереднього надання (white glove): ім’я пристрою, тег групи та призначений користувач.';

  @override
  String get loginRefsTitle => 'Створено на основі';

  @override
  String get loginRefsIntro =>
      'Наступник зразка програми Xamarin від Microsoft, розширений ідеями з версії Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (зразок програми Microsoft, архівний)';

  @override
  String get loginRefMike =>
      'Autopilot Companion Power App (блог Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Незалежна програма від Carecon. Не пов’язана з Microsoft, не схвалена й не спонсорована нею. Microsoft, Intune, Windows і Entra є товарними знаками групи компаній Microsoft.';

  @override
  String get openInBrowser => 'Відкрити в браузері';

  @override
  String get navApps => 'Програми';

  @override
  String get appsTitle => 'Пошук програм Intune';

  @override
  String get appsIntro =>
      'Введіть ідентифікатор програми з журналу Intune Management Extension або частину назви програми. Так можна побачити, яка програма стоїть за ідентифікатором, наприклад, коли Enrollment Status Page (ESP) завершується помилкою.';

  @override
  String get appsSearchHint => 'Ідентифікатор або назва програми';

  @override
  String get appsSearchAction => 'Шукати програми';

  @override
  String get appsPaste => 'Вставити з буфера обміну';

  @override
  String appsResultCount(Object count) {
    return 'Результатів: $count';
  }

  @override
  String get appsEmptyTitle => 'Програму не знайдено';

  @override
  String get appsEmptyBody =>
      'Перевірте ідентифікатор або назву. Обліковий запис потребує дозволу на читання програм Intune.';

  @override
  String get appsIdLabel => 'Ідентифікатор програми';

  @override
  String get appsCopyId => 'Копіювати ідентифікатор програми';

  @override
  String get appsIdCopied => 'Ідентифікатор програми скопійовано.';

  @override
  String get appsAssigned => 'Призначено';

  @override
  String get appsNotAssigned => 'Не призначено';

  @override
  String appsPublisher(Object publisher) {
    return 'Видавець: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Створено: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Змінено: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Введіть ідентифікатор програми (GUID) або щонайменше два символи її назви.';

  @override
  String get msgIntuneAppNotFound =>
      'Програму Intune з цим ідентифікатором не знайдено.';

  @override
  String get msgInvalidAppId =>
      'Недійсний ідентифікатор програми. Запит не надсилався.';

  @override
  String get groupTagsLoading => 'Завантаження тегів груп з Intune …';

  @override
  String get groupTagsReload => 'Оновити теги груп';

  @override
  String get groupTagHelper =>
      'Можна вибрати лише теги груп, які вже використовуються в Intune. Для нового тегу потрібне ваше підтвердження.';

  @override
  String get groupTagAddNew => 'Додати новий тег групи …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (новий)';
  }

  @override
  String get groupTagNewTitle => 'Новий тег групи';

  @override
  String get groupTagNewLabel => 'Назва нового тегу групи';

  @override
  String get groupTagNewContinue => 'Продовжити';

  @override
  String get groupTagConfirmTitle => 'Створити новий тег групи?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” поки що не використовується жодним пристроєм Autopilot у цьому орендарі. Його буде створено під час збереження змін. Перевірте написання, оскільки від тегу залежать динамічні групи та призначення Autopilot.';
  }

  @override
  String get groupTagConfirmAction => 'Створити тег';

  @override
  String get navEnroll => 'Реєстрація';

  @override
  String get enrollTitle => 'Реєстрація нових пристроїв';

  @override
  String get enrollIntro =>
      'Зареєструйте цілком новий пристрій у Windows Autopilot за його апаратним хешем, як це робить Get-WindowsAutopilotInfo -Online, і зачекайте, доки все буде готово.';

  @override
  String get enrollGuideTitle => 'Крок за кроком';

  @override
  String get enrollStep1Title => 'Відкрийте вікно команд на новому пристрої';

  @override
  String get enrollStep1Body =>
      'Під час налаштування Windows (OOBE) натисніть Shift+F10, потім введіть powershell і натисніть Enter. На пристрої, який уже працює, відкрийте Windows PowerShell від імені адміністратора.';

  @override
  String get enrollStep2Title => 'Установіть скрипт';

  @override
  String get enrollStep2Body =>
      'Виконайте цю команду. Вона встановлює спільнотну версію Get-WindowsAutopilotInfo, яка вміє показувати апаратний хеш у вигляді QR-кодів.';

  @override
  String get enrollStep3Title => 'Створіть апаратний хеш';

  @override
  String get enrollStep3Body =>
      'Запустіть скрипт з параметром -QRCode. Він зчитає апаратний хеш і покаже його серією QR-кодів на екрані нового пристрою. Тег групи, основний користувач, ім’я пристрою та групи — необов’язкові параметри; їх також можна вибрати в програмі.';

  @override
  String get enrollStep4Title => 'Скануйте апаратний хеш';

  @override
  String get enrollStep4Body =>
      'Торкніться «Сканувати апаратний хеш» і наведіть камеру на QR-коди. Порядок не має значення. Також можна імпортувати CSV-файл Get-WindowsAutopilotInfo або вставити його текст.';

  @override
  String get enrollStep5Title =>
      'Призначте тег групи, основного користувача та групи';

  @override
  String get enrollStep5Body =>
      'Перевірте, що містили QR-коди, і виберіть тег групи, основного користувача та групи нового пристрою. Потім додайте пристрій до черги. Повторіть кроки з 3 по 5 для кожного наступного пристрою.';

  @override
  String get enrollStep6Title => 'Запустіть чергу та зачекайте на завершення';

  @override
  String get enrollStep6Body =>
      'Запустіть чергу. Програма імпортує всі пристрої одночасно, чекає, доки їх буде зареєстровано, і застосовує ваш вибір. Черга показує стан кожного пристрою. Можна пропустити очікування або залишити сторінку; реєстрація триває, поки програма відкрита. Зазвичай це займає кілька хвилин.';

  @override
  String get enrollStep7Title => 'Перезавантажте й продовжте з Autopilot';

  @override
  String get enrollStep7Body =>
      'Коли черга повідомить, що пристрій готовий, перезавантажте його та продовжте розгортання Autopilot.';

  @override
  String get enrollCopy => 'Копіювати';

  @override
  String get enrollCopied => 'Скопійовано в буфер обміну.';

  @override
  String get enrollScanButton => 'Сканувати апаратний хеш';

  @override
  String get enrollDemoSample => 'Використати зразок апаратного хешу (демо)';

  @override
  String get hashScanTitle => 'Сканування апаратного хешу';

  @override
  String get hashScanNotice =>
      'Наведіть камеру на QR-коди на новому пристрої. Кожен код — це одна частина апаратного хешу. Порядок не має значення, а повторювані коди ігноруються.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Частина $received з $total';
  }

  @override
  String get hashWaitingFirst => 'Очікування першого коду …';

  @override
  String get hashImportCsv => 'Імпортувати CSV-файл';

  @override
  String get hashCsvTypeLabel => 'CSV або текстовий файл';

  @override
  String get hashManualHint =>
      'Або вставте CSV-текст із Get-WindowsAutopilotInfo чи текст коду.';

  @override
  String get hashManualLabel => 'Дані апаратного хешу';

  @override
  String get enrollNewDeviceTitle => 'Новий пристрій';

  @override
  String get enrollSerialLabel => 'Серійний номер';

  @override
  String enrollHashLength(Object length) {
    return 'Апаратний хеш: $length символів';
  }

  @override
  String get enrollSettingsIntro =>
      'Виберіть, що отримає пристрій. Усе це необов’язково. Значення з QR-кодів уже заповнено.';

  @override
  String enrollPlannedName(Object name) {
    return 'Заплановане ім’я пристрою: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'Тег групи «$tag» із QR-кодів ще не використовується в цьому орендарі.';
  }

  @override
  String get enrollTagFromCodeAction => 'Перевірити новий тег групи';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Не знайдено в цьому орендарі, виберіть знову: $items';
  }

  @override
  String get enrollUserTitle => 'Основний користувач';

  @override
  String get enrollUserNone => 'Без основного користувача';

  @override
  String get enrollGroupsTitle => 'Групи';

  @override
  String get enrollGroupsHelp =>
      'Після реєстрації пристрій буде додано до цих груп безпеки. Групи з динамічним членством не пропонуються.';

  @override
  String get enrollNoGroups => 'Груп не вибрано';

  @override
  String get enrollAddGroup => 'Додати групу';

  @override
  String get enrollRemoveGroup => 'Видалити групу';

  @override
  String get groupPickerTitle => 'Пошук груп в орендарі';

  @override
  String get groupPickerLabel => 'Назва групи (початок)';

  @override
  String get groupPickerLimit =>
      'Не більше 25 результатів. За потреби уточніть пошук.';

  @override
  String get enrollStart => 'Додати до черги';

  @override
  String get enrollConfirmTitle => 'Почати реєстрацію?';

  @override
  String get enrollConfirmAction => 'Почати';

  @override
  String get enrollStepCheck => 'Перевірити, що пристрій ще не зареєстровано';

  @override
  String get enrollStepImport => 'Імпортувати апаратний хеш';

  @override
  String get enrollStepRegister => 'Зачекати на реєстрацію в Autopilot';

  @override
  String get enrollStepGroupTag =>
      'Задати тег групи та заплановане ім’я пристрою';

  @override
  String get enrollStepUser => 'Призначити основного користувача';

  @override
  String get enrollStepGroups => 'Додати пристрій до груп';

  @override
  String get enrollStepProfile => 'Зачекати на профіль розгортання';

  @override
  String get enrollStatusWaiting => 'Очікує';

  @override
  String get enrollStatusRunning => 'Виконується';

  @override
  String get enrollStatusDone => 'Готово';

  @override
  String get enrollStatusFailed => 'Помилка';

  @override
  String get enrollStatusSkipped => 'Пропущено';

  @override
  String get enrollSkipWait => 'Більше не чекати';

  @override
  String get enrollIncompleteTitle => 'Реєстрацію завершено з проблемами';

  @override
  String get enrollIncompleteBody =>
      'Відкрийте пристрої, які потребують уваги, і перевірте кроки, позначені як невдалі. Пристрій усе одно міг бути зареєстрований; решту можна завершити на сторінці пристрою.';

  @override
  String get enrollOpenDevice => 'Відкрити сторінку пристрою';

  @override
  String get enrollWaitAgain => 'Знову зачекати на профіль';

  @override
  String get msgHashFormatInvalid =>
      'Це не дані апаратного хешу з Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'Серійний номер у даних апаратного хешу відсутній або недійсний.';

  @override
  String get msgHashDataInvalid =>
      'Апаратний хеш неповний або не є дійсними даними Base64.';

  @override
  String get msgHashPartInvalid =>
      'Цей QR-код не є дійсною частиною апаратного хешу.';

  @override
  String get msgHashPartsMismatch =>
      'Відскановані частини не збігаються між собою. Скануйте серію знову з початку.';

  @override
  String get msgNoGroupsFound => 'Груп не знайдено.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'Пристрій із серійним номером $serial уже зареєстровано в Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'Microsoft відхилила апаратний хеш: $error (код $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'Це тривало надто довго. Імпорт ще може завершитися у фоновому режимі; перевірте список пристроїв пізніше.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'Не вдалося додати пристрій до групи «$group». Динамічні групи не можуть напряму приймати учасників.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'Об’єкта пристрою Entra ще не існує, тому жодну групу призначити не вдалося. Додайте групи пізніше.';

  @override
  String get groupAccessTitle => 'Додавати нові пристрої до груп';

  @override
  String get groupAccessBody =>
      'Вхід через браузер також запитує дозволи Group.Read.All і GroupMember.ReadWrite.All. Вони потребують згоди адміністратора; без неї вхід блокується. Інші способи входу використовують дозволи реєстрації програми.';

  @override
  String get navRecent => 'Нещодавні';

  @override
  String get enrollQueueTitle => 'Черга реєстрації';

  @override
  String get enrollQueueIntro =>
      'Скануйте кілька пристроїв і додайте їх до черги, а потім запустіть усі одразу. Пристрої реєструються паралельно, а стан кожного з них ви бачите тут.';

  @override
  String get enrollQueueEmpty =>
      'Черга порожня. Скануйте пристрій і додайте його до черги.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial додано до черги.';
  }

  @override
  String get enrollQueueOpen => 'Відкрити чергу';

  @override
  String get enrollQueueStartAll => 'Запустити все';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Пристроїв для запуску: $count.\n\nАпаратні хеші імпортуються в Windows Autopilot цього орендаря, а пристрої реєструються паралельно (не більше $parallel одночасно). Програма має залишатися відкритою, доки реєстрацію не буде завершено.';
  }

  @override
  String get enrollWaitProfileTitle => 'Чекати на профіль розгортання';

  @override
  String get enrollWaitProfileHelp =>
      'Якщо вимкнено, пристрій вважається завершеним одразу після реєстрації та застосування вашого вибору, без очікування профілю розгортання. Стосується реєстрацій, які почнуться пізніше.';

  @override
  String get enrollSkipWaitAll => 'Більше не чекати (усі пристрої)';

  @override
  String get enrollQueueRemove => 'Видалити з черги';

  @override
  String get enrollQueueRemoveTitle => 'Видалити цей пристрій з черги?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial буде видалено з черги. Реєстрацію, що виконується, буде зупинено. Пристрій, який уже імпортовано, залишається зареєстрованим в Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'Видалити';

  @override
  String get enrollQueueClear => 'Видалити все';

  @override
  String get enrollQueueClearTitle => 'Видалити всі пристрої з черги?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Пристроїв у черзі: $count. Реєстрації, що виконуються, буде зупинено. Пристрої, які вже імпортовано, залишаються зареєстрованими в Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'Усі пристрої готові';

  @override
  String get enrollQueueReadyBody =>
      'Перезавантажте нові пристрої зараз (у PowerShell: Restart-Computer, у вікні команд: shutdown /r /t 0) і продовжте розгортання Autopilot.';

  @override
  String get enrollBackgroundNote =>
      'Можна залишити цю сторінку. Реєстрація триває, поки програма відкрита.';

  @override
  String get enrollStateQueued => 'У черзі';

  @override
  String get enrollStateRunning => 'Виконується';

  @override
  String get enrollStateReady => 'Готово';

  @override
  String get enrollStateRegistered => 'Зареєстровано';

  @override
  String get enrollStateAttention => 'Потрібна увага';

  @override
  String get enrollStateFailed => 'Помилка';

  @override
  String get enrollStateStopped => 'Зупинено';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Крок $step з $total: $name';
  }

  @override
  String get enrollHintReady =>
      'Перезавантажте пристрій (PowerShell: Restart-Computer) і продовжте з Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Зареєстровано та налаштовано. Профіль розгортання не очікувався.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'Пристрій $serial уже в черзі.';
  }

  @override
  String get msgRecentHoursInvalid => 'Введіть ціле число годин від 1 до 720.';

  @override
  String get recentTitle => 'Нещодавно зареєстровані пристрої';

  @override
  String get recentIntro =>
      'Пристрої, зареєстровані в Intune за вибраний період, спочатку найновіші.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes хв';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours год';
  }

  @override
  String get recentCustom => 'Свій';

  @override
  String get recentCustomLabel => 'Години (1–720)';

  @override
  String get recentCustomApply => 'Показати';

  @override
  String get recentRefresh => 'Оновити';

  @override
  String recentSummary(Object period, Object count) {
    return 'Зареєстровано за останні $period: $count';
  }

  @override
  String get recentEmpty => 'За цей період жоден пристрій не реєструвався.';

  @override
  String recentTruncated(Object count) {
    return 'Прочитано лише $count пристроїв. Виберіть коротший період, щоб побачити всі пристрої.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return '$minutes хв тому';
  }

  @override
  String recentAgoHours(Object hours) {
    return '$hours год тому';
  }

  @override
  String get recentComplianceOk => 'Відповідає вимогам';

  @override
  String get recentComplianceNot => 'Не відповідає вимогам';

  @override
  String get recentComplianceUnknown => 'Відповідність невідома';

  @override
  String get recentDetailsTitle => 'Відомості про пристрій';

  @override
  String get recentHardwareLabel => 'Обладнання';

  @override
  String get recentSystemLabel => 'Операційна система';

  @override
  String get recentEnrolledLabel => 'Зареєстровано';

  @override
  String get recentNoAutopilot =>
      'Цей пристрій не зареєстровано в Windows Autopilot, тому в нього немає тегу групи й призначеного користувача з Autopilot.';

  @override
  String get recentGroupsFailed =>
      'Не вдалося прочитати групи. Ймовірно, бракує дозволу Group.Read.All (див. Налаштування → Додавати нові пристрої до груп).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'Коди змінюються самі, за замовчуванням щосекунди. Один цикл із $total кодів за такої швидкості триває приблизно $seconds с. Тримайте камеру спрямованою на екран, доки не буде зібрано всі частини.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Ще не вистачає: $parts';
  }

  @override
  String get hashStartOver => 'Почати спочатку';

  @override
  String get hashAutoScan =>
      'Автоматичне сканування: тримайте камеру нерухомо перед екраном. Зображення перевіряється приблизно раз на секунду.';

  @override
  String get ownAppRegistration => 'Власна реєстрація програми (необов’язково)';

  @override
  String get ownAppRegistrationHint =>
      'Потрібно, лише якщо ваша організація блокує клієнт Microsoft. Залиште порожнім, щоб використовувати вбудований клієнт.';
}
