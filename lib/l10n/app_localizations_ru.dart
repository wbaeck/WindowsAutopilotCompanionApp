// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get cancel => 'Отмена';

  @override
  String get tryAgain => 'Повторить';

  @override
  String get languageTooltip => 'Язык';

  @override
  String get languageSystem => 'Язык системы';

  @override
  String get demoWorkspaceName => 'Демонстрационная рабочая область';

  @override
  String get noticeDismiss => 'Закрыть';

  @override
  String get brandLogoLabel => 'Логотип Autopilot Companion';

  @override
  String get privacyButton => 'Конфиденциальность';

  @override
  String get privacyTitle => 'Конфиденциальность и данные приложения';

  @override
  String get privacyBody =>
      'Камера используется только в сканере. Изображения обрабатываются на устройстве и никогда не передаются в Carecon или Microsoft. Снимки камеры Windows удаляются из временной папки приложения после распознавания.\n\nИдентификаторы устройств, имена устройств и назначения пользователей передаются напрямую в Microsoft Graph выбранного арендатора для выполнения запрошенной задачи управления. Реклама и телеметрия аналитики отсутствуют.\n\nИдентификатор арендатора и идентификатор общедоступного клиента хранятся локально. Маркеры доступа и данные устройств хранятся только в памяти. Команда \"Завершить сеанс приложения\" удаляет их, но не выполняет выход из Windows или из вашей учётной записи Microsoft в браузере.\n\nТолько если вы включите \"Сохранять учётные данные\" в настройках, ваше имя пользователя, пароль или секрет клиента хранятся в зашифрованном виде в связке ключей или хранилище ключей этого устройства. Вы можете удалить их в настройках в любое время.\n\nЕсли вы включите блокировку приложения в настройках, приложение откроется только после того, как операционная система проверит вас по отпечатку пальца, лицу или PIN-коду устройства. Приложение никогда не получает и не сохраняет биометрические данные.\n\nПриложение не создаёт учётных записей пользователей. Рабочими учётными записями управляет и удаляет их ваша организация. Microsoft может регистрировать события входа и управления в соответствии с политиками вашего арендатора.';

  @override
  String get privacyLicenses => 'Лицензии открытого ПО';

  @override
  String get privacyClose => 'Понятно';

  @override
  String get loginHeroChip => 'ПРЕДВАРИТЕЛЬНАЯ ПОДГОТОВКА ПО-НОВОМУ';

  @override
  String get loginHeroTitle => 'Сканируйте.\nНастраивайте.\nРазвёртывайте.';

  @override
  String get loginHeroSubtitle =>
      'От QR-кода white glove до нужной конфигурации устройства. Единый понятный процесс для вашей ИТ-команды.';

  @override
  String get chipQrBarcode => 'QR и штрихкод';

  @override
  String get loginTitle => 'Ваш арендатор.\nВаша рабочая область.';

  @override
  String get loginIntro =>
      'Войдите с помощью рабочей учётной записи Microsoft. Безопасно, в системном браузере, с поддержкой MFA.';

  @override
  String get tenantIdLabel => 'Идентификатор каталога (арендатора)';

  @override
  String get clientIdLabel => 'Идентификатор приложения (клиента)';

  @override
  String get clientSecretNote =>
      'Требуется регистрация общедоступного приложения. Никогда не вводите секрет клиента. Приложение получает только делегированные разрешения.';

  @override
  String get signingIn => 'Выполняется вход …';

  @override
  String get signInButton => 'Войти через Microsoft';

  @override
  String get exploreDemo => 'Открыть автономную демонстрацию';

  @override
  String get clearConfig => 'Очистить конфигурацию';

  @override
  String get accountFallback => 'Учётная запись Microsoft';

  @override
  String get navWorkspace => 'Рабочая область';

  @override
  String get navConnection => 'Подключение';

  @override
  String get endSessionTooltip =>
      'Завершить сеанс приложения (выход из Windows не выполняется)';

  @override
  String get demoBanner =>
      'ДЕМО • Только вымышленные данные. Подключения к Microsoft нет. Изменения хранятся в памяти, пока вы не покинете демонстрационную рабочую область.';

  @override
  String get metricDevicesLoaded => 'Загружено устройств';

  @override
  String get metricLoadedMore => 'Загружено • есть ещё';

  @override
  String get metricOnDevice => 'Обработка на устройстве';

  @override
  String get metricOffline => 'Автономно';

  @override
  String get metricDelegated => 'Делегированный доступ';

  @override
  String get devicesTitle => 'Устройства Autopilot';

  @override
  String get reloadDevices => 'Обновить устройства';

  @override
  String get searchSerialHint => 'Поиск по серийному номеру';

  @override
  String get emptyDevicesTitle => 'Устройства не найдены';

  @override
  String get emptyDevicesError => 'Не удалось загрузить устройства';

  @override
  String get emptyDevicesBody =>
      'Выполните поиск по серийному номеру или отсканируйте QR-код предварительной подготовки (White Glove).';

  @override
  String get noGroupTag => 'Нет тега группы';

  @override
  String get loadMoreDevices => 'Загрузить ещё устройства';

  @override
  String get heroKicker => 'ГОТОВО К СЛЕДУЮЩЕМУ КЛИЕНТУ';

  @override
  String get heroHeadline => 'Одно сканирование.\nВсё на своём месте.';

  @override
  String get heroBody =>
      'Определите устройство, проверьте назначение, измените конфигурацию.\nВаш процесс предварительной подготовки без лишних шагов.';

  @override
  String get scanDeviceCode => 'Сканировать код устройства';

  @override
  String get connectionTitle => 'Подключение и прозрачность';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Арендатор: $tenant\nУчётная запись: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot является источником запланированного имени устройства, тега группы и пользователя Autopilot. Entra ID и Intune считываются отдельно. Внесённые здесь изменения не переименовывают уже управляемые устройства Windows и не меняют основного пользователя в Intune.\n\nНа этапе предварительной подготовки записи Entra и Intune могут ещё отсутствовать. Приложение никогда не запускает развёртывание, повторную подготовку или перезагрузку.';

  @override
  String get showPrivacyNotice => 'Показать уведомление о конфиденциальности';

  @override
  String get findDeviceTitle => 'Найти устройство по коду';

  @override
  String get findDeviceIntro =>
      'Код не вносит никаких изменений. Поиск выполняется в арендаторе, в котором вы вошли:';

  @override
  String findAutopilotId(Object id) {
    return 'Идентификатор Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Серийный номер: $serial';
  }

  @override
  String get notIncluded => 'Не указано';

  @override
  String findTenant(Object tenant) {
    return 'Арендатор: $tenant';
  }

  @override
  String get findDeviceAction => 'Найти устройство';

  @override
  String get configureDevice => 'Настроить устройство';

  @override
  String get reloadState => 'Обновить состояние';

  @override
  String get demoDeviceBanner => 'ДЕМО • Реальные устройства не изменяются.';

  @override
  String get newClient => 'Новый клиент';

  @override
  String serialShort(Object serial) {
    return 'С/Н $serial';
  }

  @override
  String get discardDraftTitle => 'Отменить черновик?';

  @override
  String get reloadDiscardBody =>
      'При обновлении несохранённые данные будут потеряны.';

  @override
  String get leaveDiscardBody =>
      'При выходе несохранённые данные будут потеряны.';

  @override
  String get confirmDemo => 'Применить в демо';

  @override
  String get confirmChange => 'Подтвердить изменение';

  @override
  String get reloadedDemo =>
      'Данные повторно считаны из демонстрации. Изменения в облаке могут стать видимыми с задержкой. Проверьте целевые значения.';

  @override
  String get reloadedCloud =>
      'Данные повторно считаны из Microsoft. Изменения в облаке могут стать видимыми с задержкой. Проверьте целевые значения.';

  @override
  String get saveConfirmTitle => 'Изменить конфигурацию Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Устройство: $serial\nИдентификатор Autopilot: $id\n\nЗапланированное имя: $oldName → $newName\nТег группы: $oldTag → $newTag\n\nЭто изменяет конфигурацию Autopilot, а не текущее имя уже управляемого устройства Windows. Из-за нового тега группы назначения профилей и групп могут измениться.';
  }

  @override
  String get saveDoneDemo =>
      'Демонстрационное изменение применено. Обновите данные, чтобы увидеть текущее состояние.';

  @override
  String get saveDoneCloud =>
      'Microsoft приняла запрос на изменение (HTTP 204). Это ещё не подтверждает, что развёртывание и профили его учли. Обновите данные после непродолжительного ожидания.';

  @override
  String get assignRemoveTitle => 'Удалить назначение Autopilot?';

  @override
  String get assignTitle => 'Назначить пользователя Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Устройство: $serial\n\nТекущий: $current\nНовый: $next\n\nЭто действие изменяет только пользователя Autopilot, но не основного пользователя Intune и не владельца устройства Entra.';
  }

  @override
  String get notAssignedShort => 'Не назначено';

  @override
  String get noAssignmentShort => 'Нет назначения';

  @override
  String get assignDoneDemo =>
      'Запрос на назначение сохранён в демонстрации. Обновите данные и проверьте состояние.';

  @override
  String get assignDoneCloud =>
      'Запрос на назначение принят Microsoft. Обновите данные и проверьте состояние.';

  @override
  String get scanNameTitle => 'Сканировать имя устройства';

  @override
  String get useScannedNameTitle => 'Использовать отсканированное имя?';

  @override
  String useScannedNameBody(Object name) {
    return 'Новый черновик: $name\n\nИзменений в облаке пока нет.';
  }

  @override
  String get autopilotConfigTitle => 'Конфигурация Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Целевые значения для развёртывания. Серийный номер и аппаратный идентификатор остаются без изменений.';

  @override
  String get plannedNameLabel => 'Запланированное имя устройства Windows';

  @override
  String get plannedNameHelper => 'Пусто = имя задаётся профилем развёртывания';

  @override
  String get scanNameTooltip =>
      'Считать имя устройства из QR-кода или штрихкода';

  @override
  String get groupTagLabel => 'Тег группы';

  @override
  String get reviewSave => 'Проверить и сохранить изменения';

  @override
  String get reloadCloudState => 'Обновить состояние из облака';

  @override
  String get autopilotUserTitle => 'Пользователь Autopilot';

  @override
  String get noDisplayName => 'Отображаемое имя не назначено';

  @override
  String get noUserAssigned => 'Пользователь не назначен';

  @override
  String get selectUser => 'Выбрать пользователя';

  @override
  String get removeAssignment => 'Удалить назначение';

  @override
  String get identityTitle => 'Удостоверение и текущее состояние управления';

  @override
  String get labelAutopilotId => 'Идентификатор Autopilot';

  @override
  String get labelSerialReadOnly => 'Серийный номер (только чтение)';

  @override
  String get labelEnrollmentState => 'Состояние регистрации';

  @override
  String contextNotLoaded(Object error) {
    return 'Данные Intune/Entra загружены не полностью: $error';
  }

  @override
  String get noIntuneRecord =>
      'Записи Intune пока нет, или связанная запись удалена. Во время предварительной подготовки это может быть нормально.';

  @override
  String get labelCurrentName => 'Текущее имя';

  @override
  String get labelOs => 'Операционная система';

  @override
  String get labelCompliance => 'Соответствие требованиям';

  @override
  String get labelLastSync => 'Последняя синхронизация';

  @override
  String get labelIntuneUser => 'Пользователь Intune';

  @override
  String get noEntraIdentity =>
      'Удостоверение устройства Entra пока не найдено.';

  @override
  String get labelDisplayName => 'Отображаемое имя';

  @override
  String get labelDeviceId => 'Идентификатор устройства';

  @override
  String get labelJoinType => 'Тип присоединения';

  @override
  String get labelEnabled => 'Включено';

  @override
  String get pickerTitle => 'Поиск пользователей в арендаторе';

  @override
  String get pickerLabel => 'Имя или UPN (начало)';

  @override
  String get pickerLimit =>
      'Не более 25 результатов. При необходимости уточните поиск.';

  @override
  String get pickerSearch => 'Поиск';

  @override
  String get scanCodeTitle => 'Сканирование кода';

  @override
  String get scanNotice =>
      'Камера запускается только после вашего разрешения. QR-коды и штрихкоды распознаются на этом устройстве. Фотографии не передаются, изменения автоматически не применяются.';

  @override
  String get startCamera => 'Включить камеру';

  @override
  String get captureDecode => 'Снять и распознать';

  @override
  String get stopCamera => 'Выключить камеру';

  @override
  String get importImage => 'Импортировать изображение';

  @override
  String get manualTitle => 'Аппаратный сканер или ручной ввод';

  @override
  String get manualHint =>
      'USB- и Bluetooth-сканеры вводят данные в это поле и обычно завершают ввод нажатием Enter.';

  @override
  String get codeContentLabel => 'Содержимое кода';

  @override
  String get codeContentHint =>
      'Серийный номер, имя устройства или текст QR-кода';

  @override
  String get useText => 'Использовать текст';

  @override
  String get cameraPreview => 'Предварительный просмотр камеры';

  @override
  String get cameraOff => 'Камера выключена';

  @override
  String get imageTypeLabel => 'Изображение кода';

  @override
  String get statusUnauthorized => 'Сеанс истёк. Войдите снова.';

  @override
  String get statusForbidden =>
      'Не хватает разрешений. Проверьте согласие администратора, роль Intune и лицензию.';

  @override
  String get statusNotFound =>
      'Устройство не найдено. Проверьте код и активный арендатор.';

  @override
  String get statusConflict =>
      'Конфликт с другим изменением. Обновите данные устройства.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft ограничивает частоту запросов. Повторите через $seconds с.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft ограничивает частоту запросов. Повторите через несколько секунд.';

  @override
  String get statusRejected =>
      'Microsoft Graph отклонил запрос. Прежде чем повторять изменения, обновите данные.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' Идентификатор запроса: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Введите допустимый GUID.';

  @override
  String get msgDeviceNameInvalid =>
      'От 1 до 15 символов: буквы, цифры, дефис; не только цифры.';

  @override
  String get msgGroupTagTooLong => 'Тег группы: не более 128 символов.';

  @override
  String get msgNoControlCharacters => 'Управляющие символы не допускаются.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Управляющие символы не допускаются.';

  @override
  String get msgScanEmpty => 'Введите или отсканируйте код.';

  @override
  String get msgScanTooLarge => 'Код слишком большой (макс. 16 КБ).';

  @override
  String get msgPickerQueryTooShort => 'Введите не менее двух символов.';

  @override
  String get msgSearchTooShort => 'Для поиска введите не менее двух символов.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'Код пуст или слишком большой (макс. 16 КБ).';

  @override
  String get msgMultiBlockUnsupported =>
      'QR-коды из нескольких блоков не поддерживаются. Отсканируйте серийный номер.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Недопустимое поле в коде устройства: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'ZtdId в QR-коде не является допустимым GUID.';

  @override
  String get msgTenantIdInvalid =>
      'TenantId в QR-коде не является допустимым GUID.';

  @override
  String get msgCodeWithoutIdentifier =>
      'В QR-коде не найдены ZtdId, SerialNumber или DeviceName.';

  @override
  String get msgTextCodeInvalid =>
      'Текстовый код слишком длинный или содержит управляющие символы.';

  @override
  String get msgUrlRejected =>
      'Веб-адреса не являются кодами устройств и никогда не открываются.';

  @override
  String get msgJsonInvalid => 'QR-код не содержит допустимый JSON.';

  @override
  String get msgJsonObjectRequired =>
      'Код устройства должен содержать объект JSON.';

  @override
  String get msgTenantMismatch =>
      'Этот QR-код относится к другому арендатору. Запрос не отправлялся.';

  @override
  String get msgNameOnlyCode =>
      'Код содержит только имя устройства. Отсканируйте серийный номер или код предварительной подготовки.';

  @override
  String get msgNoNameInCode =>
      'В этом коде нет имени устройства. Отсканируйте этикетку с именем.';

  @override
  String get msgGuidsRequired =>
      'Идентификатор арендатора и идентификатор клиента должны быть допустимыми GUID.';

  @override
  String get msgInvalidCallback =>
      'Недопустимый адрес обратного вызова для входа.';

  @override
  String get msgBrowserNotOpened => 'Не удалось открыть системный браузер.';

  @override
  String get msgSignInExpired => 'Время ожидания входа истекло.';

  @override
  String get msgSignInUnmatched => 'Не удалось сопоставить ответ на вход.';

  @override
  String msgSignInRejected(Object error) {
    return 'Вход Microsoft отклонён: $error. Проверьте арендатора, разрешения и условный доступ.';
  }

  @override
  String get msgNoAuthCode => 'Microsoft не вернула код авторизации.';

  @override
  String get msgSignInDiscarded => 'Этот вход был отменён системой.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Вход отменён или ошибка браузера ($code).';
  }

  @override
  String get msgSignInNoNetwork =>
      'Нет подключения к сети для выполнения входа.';

  @override
  String get msgSignInUnreachable => 'Служба входа Microsoft недоступна.';

  @override
  String get msgSignInTimeout => 'Время ожидания входа Microsoft истекло.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Не удалось выполнить запрос маркера (HTTP $status). Войдите снова и проверьте согласие администратора.';
  }

  @override
  String get msgTokenInvalid => 'Недопустимый ответ с маркером от Microsoft.';

  @override
  String get msgTokenIncomplete => 'Неполный ответ с маркером от Microsoft.';

  @override
  String get msgSessionExpired => 'Сеанс истёк. Войдите снова.';

  @override
  String get msgSessionEnded => 'Сеанс приложения уже завершён.';

  @override
  String get msgRenewNoNetwork => 'Нет подключения для обновления входа.';

  @override
  String get msgRenewUnreachable =>
      'Служба входа недоступна. Повторите попытку.';

  @override
  String get msgRenewTimeout => 'Время ожидания обновления сеанса истекло.';

  @override
  String get msgSignInResponseInvalid =>
      'Ответ на вход недопустим. Повторите попытку.';

  @override
  String get msgConfigLoadFailed =>
      'Не удалось загрузить сохранённую конфигурацию. Введите идентификаторы снова.';

  @override
  String get msgConfigSaveFailed => 'Не удалось сохранить конфигурацию.';

  @override
  String get msgConfigDeleteFailed =>
      'Не удалось удалить сохранённую конфигурацию.';

  @override
  String get msgUntrustedEndpoint =>
      'Ненадёжный адрес продолжения Graph заблокирован.';

  @override
  String get msgInvalidDeviceId =>
      'Недопустимый идентификатор устройства. Запрос не отправлялся.';

  @override
  String get msgGraphNoNetwork =>
      'Нет подключения к сети. Изменения не подтверждены; обновите данные перед повторной попыткой.';

  @override
  String get msgGraphUnreachable =>
      'Graph недоступен. Обновите данные перед повторным сохранением.';

  @override
  String get msgGraphTimeout =>
      'Превышено время ожидания. Возможно, сервер уже применил изменения. Обновите данные.';

  @override
  String get msgGraphUnreadable => 'Не удалось прочитать ответ Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Неожиданный формат данных от Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound => 'Демонстрационное устройство не найдено.';

  @override
  String get msgConfigChanged =>
      'Конфигурация была изменена за это время. Обновите данные и ещё раз проверьте свой черновик.';

  @override
  String get msgAssignmentChanged =>
      'Назначение пользователя было изменено за это время. Обновите данные.';

  @override
  String get msgNoUsersFound => 'Пользователи не найдены.';

  @override
  String get msgImageFormat =>
      'Используйте изображение в формате PNG или JPEG.';

  @override
  String get msgImageTooLarge =>
      'Недопустимое или слишком большое изображение (макс. 25 мегапикселей).';

  @override
  String get msgImageCorrupt =>
      'Файл изображения повреждён или не поддерживается.';

  @override
  String get msgImageUnreadable => 'Не удалось прочитать изображение.';

  @override
  String get msgNoCodeFound =>
      'Читаемый QR-код или штрихкод не найден. Подойдите ближе, избегайте бликов и повторите попытку.';

  @override
  String get msgCameraNotFound =>
      'Камера не найдена. Используйте импорт изображения.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Камера недоступна ($code).';
  }

  @override
  String get msgImageFileTooLarge =>
      'Изображение слишком большое. Максимум 20 МБ.';

  @override
  String get msgImageFileUnopenable => 'Не удалось открыть файл изображения.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Выбор изображения недоступен ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Не удалось сделать снимок ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Не удалось обработать временный снимок.';

  @override
  String get msgCaptureDeleteFailed =>
      'Не удалось удалить временный снимок. Проверьте кэш приложения.';

  @override
  String get msgFieldRequired => 'Это поле обязательно для заполнения.';

  @override
  String get msgInvalidCredentials => 'Неверное имя пользователя или пароль.';

  @override
  String get msgMfaRequired =>
      'Для этой учётной записи требуется многофакторная проверка подлинности. Используйте вместо этого \"Вход пользователя (браузер)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Политика условного доступа заблокировала вход. Используйте \"Вход пользователя (браузер)\" или обратитесь к администратору.';

  @override
  String get msgConsentRequired =>
      'Отсутствует согласие на разрешения приложения. Попросите администратора предоставить согласие администратора.';

  @override
  String get msgClientSecretInvalid =>
      'Секрет клиента недействителен. Введите значение секрета, а не его идентификатор.';

  @override
  String get msgClientSecretExpired =>
      'Срок действия секрета клиента истёк. Создайте новый секрет в регистрации приложения.';

  @override
  String get msgAppNotFound =>
      'Приложение для входа недоступно в этом арендаторе. Попросите администратора разрешить его или используйте вход через браузер с собственной регистрацией приложения.';

  @override
  String get msgTenantNotFound =>
      'Арендатор не найден. Проверьте идентификатор арендатора или домен в имени пользователя.';

  @override
  String get msgUsernameInvalid =>
      'Введите имя пользователя в формате name@company.com, чтобы можно было найти арендатора.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Чтобы использовать имя пользователя и пароль, включите \"Разрешить потоки общедоступных клиентов\" в регистрации приложения.';

  @override
  String get msgCredentialStoreFailed =>
      'Не удалось безопасно сохранить или прочитать учётные данные на этом устройстве.';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get settingsTooltip => 'Настройки';

  @override
  String get authSectionTitle => 'Метод проверки подлинности';

  @override
  String get authInteractiveTitle => 'Вход пользователя (браузер)';

  @override
  String get authInteractiveBody =>
      'Войдите с помощью рабочей учётной записи Microsoft в системном браузере. Поддерживаются MFA и условный доступ. Рекомендуется.';

  @override
  String get authPasswordTitle => 'Имя пользователя и пароль';

  @override
  String get authPasswordBody =>
      'Вход по имени пользователя и паролю непосредственно в приложении. Идентификатор арендатора и идентификатор приложения не нужны: арендатор определяется по вашему имени пользователя.';

  @override
  String get authPasswordWarning =>
      'Microsoft не рекомендует этот способ. Если для учётной записи требуется MFA, приложение автоматически перейдёт к входу по коду. Политики условного доступа или ваша организация могут по-прежнему блокировать его, а приложение Microsoft Intune PowerShell должно быть разрешено. По возможности используйте вход через браузер.';

  @override
  String get authDeviceCodeTitle => 'Вход пользователя по коду (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Войдите с помощью рабочей учётной записи Microsoft на любом устройстве, включая многофакторную проверку подлинности (MFA). Идентификатор арендатора и идентификатор приложения не нужны: арендатор определяется по вашему имени пользователя.';

  @override
  String get authDeviceCodeShort => 'Вход по коду (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Введите имя пользователя. Вы получите короткий код и выполните вход на странице Microsoft, включая многофакторную проверку подлинности. Ваш пароль никогда не вводится в этом приложении.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Используется общедоступный клиент Microsoft Intune PowerShell. MFA поддерживается. Некоторые организации блокируют этот способ входа с помощью условного доступа.';

  @override
  String get signInDeviceCode => 'Войти по коду';

  @override
  String get deviceCodeDialogTitle => 'Вход по коду';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Откройте $url на любом устройстве и введите этот код. Затем войдите и при запросе подтвердите многофакторную проверку подлинности.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Для этой учётной записи требуется многофакторная проверка подлинности, поэтому вход продолжается по коду.';

  @override
  String get deviceCodeOpen => 'Открыть страницу входа';

  @override
  String get deviceCodeCopy => 'Копировать код';

  @override
  String get deviceCodeCopied => 'Код скопирован.';

  @override
  String get deviceCodeWaiting => 'Ожидание завершения входа …';

  @override
  String get deviceCodeCodeLabel => 'Код для входа';

  @override
  String get msgDeviceCodeExpired =>
      'Срок действия кода истёк до завершения входа. Повторите попытку.';

  @override
  String get msgDeviceCodeDeclined => 'Вход был отклонён.';

  @override
  String get authEnterpriseTitle => 'Корпоративное приложение (секрет клиента)';

  @override
  String get authEnterpriseBody =>
      'Подключение от имени самого приложения с помощью регистрации приложения и секрета клиента. Используются разрешения приложения без вошедшего пользователя.';

  @override
  String get authEnterpriseWarning =>
      'Секрет клиента предоставляет доступ на уровне всего приложения. Используйте отдельную регистрацию приложения с минимально необходимыми правами, регулярно меняйте секрет и предоставьте согласие администратора на разрешения приложения.';

  @override
  String get credentialsSectionTitle => 'Учётные данные';

  @override
  String get saveCredentialsTitle =>
      'Сохранять учётные данные на этом устройстве';

  @override
  String get saveCredentialsBody =>
      'Имя пользователя, пароль или секрет клиента хранятся в зашифрованном виде в системной связке ключей или хранилище ключей, чтобы не вводить их снова. По умолчанию выключено.';

  @override
  String get savedCredentialsPresent =>
      'Учётные данные сохранены на этом устройстве.';

  @override
  String get savedCredentialsNone => 'Сохранённых учётных данных нет.';

  @override
  String get deleteCredentials => 'Удалить сохранённые учётные данные';

  @override
  String get credentialsDeleted => 'Сохранённые учётные данные удалены.';

  @override
  String get languageSectionTitle => 'Язык';

  @override
  String authMethodLabel(Object method) {
    return 'Проверка подлинности: $method';
  }

  @override
  String get changeAuth => 'Изменить';

  @override
  String get authInteractiveShort => 'Вход пользователя';

  @override
  String get authPasswordShort => 'Имя пользователя и пароль';

  @override
  String get authEnterpriseShort => 'Корпоративное приложение';

  @override
  String get usernameLabel => 'Имя пользователя (UPN)';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get clientSecretLabel => 'Значение секрета клиента';

  @override
  String get showSecret => 'Показать';

  @override
  String get hideSecret => 'Скрыть';

  @override
  String get loginIntroPassword =>
      'Войдите с помощью рабочей учётной записи Microsoft. Арендатор определяется по вашему имени пользователя. Пароль передаётся непосредственно в Microsoft и сохраняется, только если вы включите сохранение в настройках.';

  @override
  String get loginIntroEnterprise =>
      'Подключитесь с помощью регистрации корпоративного приложения. Секрет клиента передаётся непосредственно в Microsoft и сохраняется, только если вы включите сохранение в настройках.';

  @override
  String get clientSecretNotePassword =>
      'Используется общедоступный клиент Microsoft Intune PowerShell, как в оригинальном Windows Autopilot Companion. MFA не поддерживается. Приложение получает только делегированные разрешения.';

  @override
  String get clientSecretNoteEnterprise =>
      'Требуется регистрация приложения с разрешениями приложения и согласием администратора. Приложение работает без вошедшего пользователя.';

  @override
  String get signInEnterprise => 'Подключиться через корпоративное приложение';

  @override
  String enterpriseUser(Object clientId) {
    return 'Корпоративное приложение $clientId';
  }

  @override
  String get rememberNote =>
      'Учётные данные безопасно сохраняются после успешного входа (см. настройки).';

  @override
  String get msgBiometricUnsupported =>
      'На этом устройстве нет отпечатка пальца, распознавания лица или блокировки экрана, которые может использовать приложение.';

  @override
  String get msgBiometricNotEnrolled =>
      'На этом устройстве не настроены отпечаток пальца, распознавание лица или блокировка экрана. Сначала настройте их в параметрах устройства.';

  @override
  String get msgBiometricFailed =>
      'Не удалось подтвердить личность. Повторите попытку.';

  @override
  String get msgBiometricLockedOut =>
      'Слишком много неудачных попыток. Подождите немного или разблокируйте устройство с помощью PIN-кода, затем повторите попытку.';

  @override
  String get appProtectionSectionTitle => 'Защита приложения';

  @override
  String get appLockTitle => 'Разблокировка биометрией';

  @override
  String get appLockBody =>
      'Для открытия приложения требуется отпечаток пальца, лицо или PIN-код устройства. Сохранённые учётные данные остаются заблокированными, пока вы не разблокируете приложение.';

  @override
  String get appLockEnableReason =>
      'Подтвердите личность, чтобы включить блокировку приложения';

  @override
  String get appLockDisableReason =>
      'Подтвердите личность, чтобы выключить блокировку приложения';

  @override
  String get appLockEnabledNote => 'Блокировка приложения включена.';

  @override
  String get appLockDisabledNote => 'Блокировка приложения выключена.';

  @override
  String get appLockTimeoutTitle => 'Блокировать приложение';

  @override
  String get lockTimeoutImmediately => 'Сразу при выходе из приложения';

  @override
  String get lockTimeoutOneMinute => 'Через 1 минуту';

  @override
  String get lockTimeoutFiveMinutes => 'Через 5 минут';

  @override
  String get lockTimeoutFifteenMinutes => 'Через 15 минут';

  @override
  String get saveCredentialsLockHint =>
      'Совет: включите блокировку приложения в разделе \"Защита приложения\", чтобы сохранённые учётные данные можно было использовать только после разблокировки приложения.';

  @override
  String get lockTitle => 'Приложение заблокировано';

  @override
  String get lockBody =>
      'Подтвердите личность, чтобы открыть приложение и сохранённые учётные данные.';

  @override
  String get lockUnlockButton => 'Разблокировать';

  @override
  String get lockUnlockReason => 'Разблокировать Autopilot Companion App';

  @override
  String get lockResetLink => 'Не удаётся разблокировать? Сбросить приложение';

  @override
  String get lockResetTitle => 'Сбросить приложение?';

  @override
  String get lockResetBody =>
      'Это удалит сохранённые учётные данные, а также сохранённые идентификаторы арендатора и приложения и выключит блокировку приложения. Язык и метод входа сохранятся.';

  @override
  String get lockResetConfirm => 'Удалить данные и сбросить';

  @override
  String get loginAppTitle =>
      'Companion-приложение для Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Находите устройства Windows Autopilot по QR-коду или штрихкоду и подготавливайте их к предварительной подготовке (white glove): имя устройства, тег группы и назначенный пользователь.';

  @override
  String get loginRefsTitle => 'Основано на';

  @override
  String get loginRefsIntro =>
      'Преемник примера приложения Xamarin от Microsoft, дополненный идеями из версии для Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (пример приложения Microsoft, в архиве)';

  @override
  String get loginRefMike =>
      'Autopilot Companion Power App (блог Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Независимое приложение от Carecon. Не связано с Microsoft, не одобрено и не спонсируется ею. Microsoft, Intune, Windows и Entra являются товарными знаками группы компаний Microsoft.';

  @override
  String get openInBrowser => 'Открыть в браузере';

  @override
  String get navApps => 'Приложения';

  @override
  String get appsTitle => 'Поиск приложений Intune';

  @override
  String get appsIntro =>
      'Введите идентификатор приложения из журнала Intune Management Extension или часть названия приложения. Так можно узнать, какое приложение скрывается за идентификатором, например при сбое Enrollment Status Page (ESP).';

  @override
  String get appsSearchHint => 'Идентификатор или название приложения';

  @override
  String get appsSearchAction => 'Найти приложения';

  @override
  String get appsPaste => 'Вставить из буфера обмена';

  @override
  String appsResultCount(Object count) {
    return 'Результатов: $count';
  }

  @override
  String get appsEmptyTitle => 'Приложение не найдено';

  @override
  String get appsEmptyBody =>
      'Проверьте идентификатор или название. У учётной записи должно быть разрешение на чтение приложений Intune.';

  @override
  String get appsIdLabel => 'Идентификатор приложения';

  @override
  String get appsCopyId => 'Копировать идентификатор приложения';

  @override
  String get appsIdCopied => 'Идентификатор приложения скопирован.';

  @override
  String get appsAssigned => 'Назначено';

  @override
  String get appsNotAssigned => 'Не назначено';

  @override
  String appsPublisher(Object publisher) {
    return 'Издатель: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Создано: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Изменено: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Введите идентификатор приложения (GUID) или не менее двух символов названия приложения.';

  @override
  String get msgIntuneAppNotFound =>
      'Приложение Intune с этим идентификатором не найдено.';

  @override
  String get msgInvalidAppId =>
      'Недопустимый идентификатор приложения. Запрос не отправлялся.';

  @override
  String get groupTagsLoading => 'Загрузка тегов групп из Intune …';

  @override
  String get groupTagsReload => 'Обновить теги групп';

  @override
  String get groupTagHelper =>
      'Можно выбрать только теги групп, которые уже используются в Intune. Новый тег требует вашего подтверждения.';

  @override
  String get groupTagAddNew => 'Добавить новый тег группы …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (новый)';
  }

  @override
  String get groupTagNewTitle => 'Новый тег группы';

  @override
  String get groupTagNewLabel => 'Название нового тега группы';

  @override
  String get groupTagNewContinue => 'Продолжить';

  @override
  String get groupTagConfirmTitle => 'Создать новый тег группы?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” пока не используется ни одним устройством Autopilot в этом арендаторе. Он будет создан при сохранении изменений. Проверьте написание, так как от тега зависят динамические группы и назначения Autopilot.';
  }

  @override
  String get groupTagConfirmAction => 'Создать тег';
}
