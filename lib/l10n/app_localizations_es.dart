// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Reintentar';

  @override
  String get languageTooltip => 'Idioma';

  @override
  String get languageSystem => 'Predeterminado del sistema';

  @override
  String get demoWorkspaceName => 'Espacio de trabajo de demostración';

  @override
  String get noticeDismiss => 'Descartar';

  @override
  String get brandLogoLabel => 'Logotipo de Autopilot Companion';

  @override
  String get privacyButton => 'Privacidad';

  @override
  String get privacyTitle => 'Privacidad y datos de la aplicación';

  @override
  String get privacyBody =>
      'La cámara solo se utiliza dentro del escáner. Las imágenes se procesan en el dispositivo y nunca se cargan en Carecon ni en Microsoft. Las capturas de la cámara de Windows se eliminan de la carpeta temporal de la aplicación después de la decodificación.\n\nLos identificadores de dispositivo, los nombres de dispositivo y las asignaciones de usuario se intercambian directamente con Microsoft Graph en el inquilino seleccionado para la tarea de administración solicitada. No hay anuncios ni telemetría de análisis.\n\nEl ID de inquilino y el ID de cliente público se almacenan localmente. Los tokens de acceso y los datos de los dispositivos permanecen únicamente en memoria. \"Finalizar sesión de la aplicación\" los elimina, pero no cierra su sesión de Windows ni de su cuenta de Microsoft en el navegador.\n\nSolo si activa \"Guardar credenciales\" en Configuración, su nombre de usuario, contraseña o secreto de cliente se almacenan cifrados en el llavero o almacén de claves de este dispositivo. Puede eliminarlos en Configuración en cualquier momento.\n\nSi activa el bloqueo de la aplicación en Configuración, la aplicación solo se abre después de que su sistema operativo le haya verificado mediante huella digital, rostro o el PIN del dispositivo. La aplicación nunca recibe ni almacena datos biométricos.\n\nLa aplicación no crea cuentas de usuario. Las cuentas profesionales las administra y elimina su organización. Microsoft puede registrar eventos de inicio de sesión y de administración según las directivas de su inquilino.';

  @override
  String get privacyLicenses => 'Licencias de código abierto';

  @override
  String get privacyClose => 'Entendido';

  @override
  String get loginHeroChip => 'PREAPROVISIONAMIENTO, REINVENTADO';

  @override
  String get loginHeroTitle => 'Escanee.\nConfigure.\nImplemente.';

  @override
  String get loginHeroSubtitle =>
      'Desde el código QR de White Glove hasta la configuración correcta del dispositivo. Un flujo de trabajo claro para su equipo de TI.';

  @override
  String get chipQrBarcode => 'QR y códigos de barras';

  @override
  String get loginTitle => 'Su inquilino.\nSu espacio de trabajo.';

  @override
  String get loginIntro =>
      'Inicie sesión con su cuenta profesional de Microsoft. De forma segura en el navegador del sistema, con compatibilidad con MFA.';

  @override
  String get tenantIdLabel => 'ID de directorio (inquilino)';

  @override
  String get clientIdLabel => 'ID de aplicación (cliente)';

  @override
  String get clientSecretNote =>
      'Requiere un registro de aplicación público. No introduzca nunca un secreto de cliente. La aplicación solo recibe permisos delegados.';

  @override
  String get signingIn => 'Iniciando sesión …';

  @override
  String get signInButton => 'Iniciar sesión con Microsoft';

  @override
  String get exploreDemo => 'Explorar demostración sin conexión';

  @override
  String get clearConfig => 'Borrar configuración';

  @override
  String get accountFallback => 'Cuenta de Microsoft';

  @override
  String get navWorkspace => 'Espacio de trabajo';

  @override
  String get navConnection => 'Conexión';

  @override
  String get endSessionTooltip =>
      'Finalizar sesión de la aplicación (no cierra la sesión de Windows)';

  @override
  String get demoBanner =>
      'DEMO • Solo datos ficticios. Sin conexión con Microsoft. Los cambios permanecen en memoria hasta que salga de este espacio de trabajo de demostración.';

  @override
  String get metricDevicesLoaded => 'Dispositivos cargados';

  @override
  String get metricLoadedMore => 'Cargados • hay más disponibles';

  @override
  String get metricOnDevice => 'Procesado en el dispositivo';

  @override
  String get metricOffline => 'Sin conexión';

  @override
  String get metricDelegated => 'Acceso delegado';

  @override
  String get devicesTitle => 'Dispositivos Autopilot';

  @override
  String get reloadDevices => 'Recargar dispositivos';

  @override
  String get searchSerialHint => 'Buscar número de serie';

  @override
  String get emptyDevicesTitle => 'No se encontraron dispositivos';

  @override
  String get emptyDevicesError => 'No se pudieron cargar los dispositivos';

  @override
  String get emptyDevicesBody =>
      'Busque por número de serie o escanee el código QR de preaprovisionamiento (White Glove).';

  @override
  String get noGroupTag => 'Sin etiqueta de grupo';

  @override
  String get loadMoreDevices => 'Cargar más dispositivos';

  @override
  String get heroKicker => 'LISTO PARA EL SIGUIENTE CLIENTE';

  @override
  String get heroHeadline => 'Un escaneo.\nTodo en su sitio.';

  @override
  String get heroBody =>
      'Identifique el dispositivo, revise la asignación, ajuste la configuración.\nSu flujo de preaprovisionamiento sin rodeos.';

  @override
  String get scanDeviceCode => 'Escanear código del dispositivo';

  @override
  String get connectionTitle => 'Conexión y transparencia';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Inquilino: $tenant\nCuenta: $account';
  }

  @override
  String get connectionBody =>
      'Autopilot es el origen del nombre de dispositivo planificado, la etiqueta de grupo y el usuario de Autopilot. Entra ID e Intune se leen por separado. Los cambios realizados aquí no cambian el nombre de los dispositivos Windows que ya están administrados ni modifican el usuario principal de Intune.\n\nDurante la fase de preaprovisionamiento es posible que aún falten los registros de Entra e Intune. La aplicación nunca inicia una implementación, un restablecimiento (reseal) ni un reinicio.';

  @override
  String get showPrivacyNotice => 'Mostrar aviso de privacidad';

  @override
  String get findDeviceTitle => 'Buscar dispositivo a partir del código';

  @override
  String get findDeviceIntro =>
      'El código no realiza ningún cambio. Busque en el inquilino con el que ha iniciado sesión actualmente:';

  @override
  String findAutopilotId(Object id) {
    return 'ID de Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Número de serie: $serial';
  }

  @override
  String get notIncluded => 'No incluido';

  @override
  String findTenant(Object tenant) {
    return 'Inquilino: $tenant';
  }

  @override
  String get findDeviceAction => 'Buscar dispositivo';

  @override
  String get configureDevice => 'Configurar dispositivo';

  @override
  String get reloadState => 'Recargar estado';

  @override
  String get demoDeviceBanner =>
      'DEMO • No se modifica ningún dispositivo real.';

  @override
  String get newClient => 'Nuevo cliente';

  @override
  String serialShort(Object serial) {
    return 'N.º de serie $serial';
  }

  @override
  String get discardDraftTitle => '¿Descartar el borrador?';

  @override
  String get reloadDiscardBody =>
      'Al recargar se descartan los datos que no haya guardado.';

  @override
  String get leaveDiscardBody =>
      'Los datos no guardados se descartan al salir.';

  @override
  String get confirmDemo => 'Aplicar en la demostración';

  @override
  String get confirmChange => 'Confirmar cambio';

  @override
  String get reloadedDemo =>
      'Datos releídos de la demostración. Los cambios en la nube pueden tardar en mostrarse. Compruebe los valores de destino.';

  @override
  String get reloadedCloud =>
      'Datos releídos de Microsoft. Los cambios en la nube pueden tardar en mostrarse. Compruebe los valores de destino.';

  @override
  String get saveConfirmTitle => '¿Cambiar la configuración de Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Dispositivo: $serial\nID de Autopilot: $id\n\nNombre planificado: $oldName → $newName\nEtiqueta de grupo: $oldTag → $newTag\n\nEsto cambia la configuración de Autopilot, no el nombre actual de un dispositivo Windows que ya está administrado. Las asignaciones de perfiles y grupos pueden cambiar debido a una nueva etiqueta de grupo.';
  }

  @override
  String get saveDoneDemo =>
      'Cambio de demostración aplicado. Recargue para ver el estado actual.';

  @override
  String get saveDoneCloud =>
      'Microsoft aceptó la solicitud de cambio (HTTP 204). Esto aún no confirma que la implementación y los perfiles lo hayan recibido. Recargue tras una breve espera.';

  @override
  String get assignRemoveTitle => '¿Quitar la asignación de Autopilot?';

  @override
  String get assignTitle => '¿Asignar usuario de Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Dispositivo: $serial\n\nActual: $current\nNuevo: $next\n\nEsta acción solo cambia el usuario de Autopilot, no el usuario principal de Intune ni el propietario del dispositivo de Entra.';
  }

  @override
  String get notAssignedShort => 'Sin asignar';

  @override
  String get noAssignmentShort => 'Sin asignación';

  @override
  String get assignDoneDemo =>
      'Solicitud de asignación almacenada en la demostración. Recargue y compruebe el estado.';

  @override
  String get assignDoneCloud =>
      'Microsoft aceptó la solicitud de asignación. Recargue y compruebe el estado.';

  @override
  String get scanNameTitle => 'Escanear nombre del dispositivo';

  @override
  String get useScannedNameTitle => '¿Usar el nombre escaneado?';

  @override
  String useScannedNameBody(Object name) {
    return 'Nuevo borrador: $name\n\nAún no hay ningún cambio en la nube.';
  }

  @override
  String get autopilotConfigTitle => 'Configuración de Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Valores de destino para la implementación. El número de serie y el ID de hardware no cambian.';

  @override
  String get plannedNameLabel => 'Nombre de dispositivo Windows planificado';

  @override
  String get plannedNameHelper =>
      'Vacío = nomenclatura según el perfil de implementación';

  @override
  String get scanNameTooltip =>
      'Leer el nombre del dispositivo desde el código QR / código de barras';

  @override
  String get groupTagLabel => 'Etiqueta de grupo';

  @override
  String get reviewSave => 'Revisar y guardar cambios';

  @override
  String get reloadCloudState => 'Recargar estado de la nube';

  @override
  String get autopilotUserTitle => 'Usuario de Autopilot';

  @override
  String get noDisplayName => 'Sin nombre para mostrar asignado';

  @override
  String get noUserAssigned => 'Sin usuario asignado';

  @override
  String get selectUser => 'Seleccionar usuario';

  @override
  String get removeAssignment => 'Quitar asignación';

  @override
  String get identityTitle => 'Identidad y estado de administración actual';

  @override
  String get labelAutopilotId => 'ID de Autopilot';

  @override
  String get labelSerialReadOnly => 'Número de serie (solo lectura)';

  @override
  String get labelEnrollmentState => 'Estado de inscripción';

  @override
  String contextNotLoaded(Object error) {
    return 'Los datos de Intune/Entra no se cargaron por completo: $error';
  }

  @override
  String get noIntuneRecord =>
      'Aún no hay ningún registro de Intune, o se eliminó el registro vinculado. Esto puede ser normal durante el preaprovisionamiento.';

  @override
  String get labelCurrentName => 'Nombre actual';

  @override
  String get labelOs => 'Sistema operativo';

  @override
  String get labelCompliance => 'Cumplimiento';

  @override
  String get labelLastSync => 'Última sincronización';

  @override
  String get labelIntuneUser => 'Usuario de Intune';

  @override
  String get noEntraIdentity =>
      'Aún no se encontró ninguna identidad de dispositivo de Entra.';

  @override
  String get labelDisplayName => 'Nombre para mostrar';

  @override
  String get labelDeviceId => 'ID de dispositivo';

  @override
  String get labelJoinType => 'Tipo de unión';

  @override
  String get labelEnabled => 'Habilitado';

  @override
  String get pickerTitle => 'Buscar usuarios en el inquilino';

  @override
  String get pickerLabel => 'Nombre o UPN (prefijo)';

  @override
  String get pickerLimit =>
      'Máximo 25 resultados. Refine la búsqueda si es necesario.';

  @override
  String get pickerSearch => 'Buscar';

  @override
  String get scanCodeTitle => 'Escanear código';

  @override
  String get scanNotice =>
      'La cámara solo se inicia después de que usted lo permita. Los códigos QR y los códigos de barras se decodifican en este dispositivo. No se carga ninguna foto y no se aplica ningún cambio automáticamente.';

  @override
  String get startCamera => 'Iniciar cámara';

  @override
  String get captureDecode => 'Capturar y decodificar';

  @override
  String get stopCamera => 'Detener cámara';

  @override
  String get importImage => 'Importar imagen';

  @override
  String get manualTitle => 'Escáner de hardware o entrada manual';

  @override
  String get manualHint =>
      'Los escáneres USB y Bluetooth escriben en este campo y normalmente terminan con Intro.';

  @override
  String get codeContentLabel => 'Contenido del código';

  @override
  String get codeContentHint =>
      'Número de serie, nombre del dispositivo o texto del QR';

  @override
  String get useText => 'Usar texto';

  @override
  String get cameraPreview => 'Vista previa de la cámara';

  @override
  String get cameraOff => 'La cámara está apagada';

  @override
  String get imageTypeLabel => 'Imagen del código';

  @override
  String get statusUnauthorized =>
      'La sesión ha expirado. Inicie sesión de nuevo.';

  @override
  String get statusForbidden =>
      'Falta un permiso. Compruebe el consentimiento del administrador, el rol de Intune y la licencia.';

  @override
  String get statusNotFound =>
      'No se encontró el dispositivo. Compruebe el código y el inquilino activo.';

  @override
  String get statusConflict =>
      'Conflicto con otro cambio. Recargue el dispositivo.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'Microsoft está limitando las solicitudes. Reintente dentro de $seconds segundos.';
  }

  @override
  String get statusThrottledSoon =>
      'Microsoft está limitando las solicitudes. Reintente dentro de unos segundos.';

  @override
  String get statusRejected =>
      'Microsoft Graph rechazó la solicitud. Recargue antes de reintentar los cambios.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' ID de solicitud: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Introduzca un GUID válido.';

  @override
  String get msgDeviceNameInvalid =>
      'De 1 a 15 caracteres: letras, dígitos y guion; no solo dígitos.';

  @override
  String get msgGroupTagTooLong => 'Etiqueta de grupo: máximo 128 caracteres.';

  @override
  String get msgNoControlCharacters => 'No se permiten caracteres de control.';

  @override
  String get msgControlCharactersNotAllowed =>
      'No se permiten caracteres de control.';

  @override
  String get msgScanEmpty => 'Introduzca o escanee un código.';

  @override
  String get msgScanTooLarge => 'El código es demasiado grande (máx. 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Introduzca al menos dos caracteres.';

  @override
  String get msgSearchTooShort =>
      'Introduzca al menos dos caracteres para buscar.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'El código está vacío o es demasiado grande (máx. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Los códigos QR de varios bloques no son compatibles. Escanee el número de serie en su lugar.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Campo no válido en el código del dispositivo: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'El ZtdId del código QR no es un GUID válido.';

  @override
  String get msgTenantIdInvalid =>
      'El TenantId del código QR no es un GUID válido.';

  @override
  String get msgCodeWithoutIdentifier =>
      'No se encontró ZtdId, SerialNumber ni DeviceName en el código QR.';

  @override
  String get msgTextCodeInvalid =>
      'El código de texto es demasiado largo o contiene caracteres de control.';

  @override
  String get msgUrlRejected =>
      'Las direcciones web no son códigos de dispositivo y nunca se abren.';

  @override
  String get msgJsonInvalid => 'El código QR no contiene un JSON válido.';

  @override
  String get msgJsonObjectRequired =>
      'Un código de dispositivo debe contener un objeto JSON.';

  @override
  String get msgTenantMismatch =>
      'Este código QR pertenece a otro inquilino. No se envió ninguna solicitud.';

  @override
  String get msgNameOnlyCode =>
      'El código solo contiene un nombre de dispositivo. Escanee un número de serie o un código de preaprovisionamiento.';

  @override
  String get msgNoNameInCode =>
      'Este código no contiene ningún nombre de dispositivo. Escanee una etiqueta con el nombre.';

  @override
  String get msgGuidsRequired =>
      'El ID de inquilino y el ID de cliente deben ser GUID válidos.';

  @override
  String get msgInvalidCallback =>
      'Dirección de devolución de llamada de inicio de sesión no válida.';

  @override
  String get msgBrowserNotOpened =>
      'No se pudo abrir el navegador del sistema.';

  @override
  String get msgSignInExpired => 'El inicio de sesión ha expirado.';

  @override
  String get msgSignInUnmatched =>
      'No se pudo asociar la respuesta de inicio de sesión.';

  @override
  String msgSignInRejected(Object error) {
    return 'Microsoft rechazó el inicio de sesión: $error. Compruebe el inquilino, los permisos y Conditional Access.';
  }

  @override
  String get msgNoAuthCode =>
      'Microsoft no devolvió ningún código de autorización.';

  @override
  String get msgSignInDiscarded => 'Este inicio de sesión se descartó.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Inicio de sesión cancelado o error del navegador ($code).';
  }

  @override
  String get msgSignInNoNetwork =>
      'No hay conexión de red para el inicio de sesión.';

  @override
  String get msgSignInUnreachable =>
      'No se puede acceder al inicio de sesión de Microsoft.';

  @override
  String get msgSignInTimeout =>
      'Se agotó el tiempo de espera del inicio de sesión de Microsoft.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Error en la solicitud de token (HTTP $status). Inicie sesión de nuevo y compruebe el consentimiento del administrador.';
  }

  @override
  String get msgTokenInvalid => 'Respuesta de token no válida de Microsoft.';

  @override
  String get msgTokenIncomplete =>
      'Respuesta de token incompleta de Microsoft.';

  @override
  String get msgSessionExpired =>
      'La sesión ha expirado. Inicie sesión de nuevo.';

  @override
  String get msgSessionEnded => 'La sesión de la aplicación ya ha finalizado.';

  @override
  String get msgRenewNoNetwork =>
      'No hay conexión para renovar el inicio de sesión.';

  @override
  String get msgRenewUnreachable =>
      'No se puede acceder al servicio de inicio de sesión. Inténtelo de nuevo.';

  @override
  String get msgRenewTimeout =>
      'Se agotó el tiempo de espera al renovar la sesión.';

  @override
  String get msgSignInResponseInvalid =>
      'La respuesta de inicio de sesión no era válida. Inténtelo de nuevo.';

  @override
  String get msgConfigLoadFailed =>
      'No se pudo cargar la configuración guardada. Introduzca los ID de nuevo.';

  @override
  String get msgConfigSaveFailed => 'No se pudo guardar la configuración.';

  @override
  String get msgConfigDeleteFailed =>
      'No se pudo eliminar la configuración guardada.';

  @override
  String get msgUntrustedEndpoint =>
      'Se bloqueó una dirección de continuación de Graph no confiable.';

  @override
  String get msgInvalidDeviceId =>
      'ID de dispositivo no válido. No se envió ninguna solicitud.';

  @override
  String get msgGraphNoNetwork =>
      'Sin conexión de red. Los cambios no están confirmados; recargue antes de reintentar.';

  @override
  String get msgGraphUnreachable =>
      'No se puede acceder a Graph. Recargue antes de volver a guardar.';

  @override
  String get msgGraphTimeout =>
      'Tiempo de espera agotado. Es posible que el servidor ya haya aplicado los cambios. Recargue.';

  @override
  String get msgGraphUnreadable => 'No se pudo leer la respuesta de Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Formato de datos inesperado de Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound =>
      'No se encontró el dispositivo de demostración.';

  @override
  String get msgConfigChanged =>
      'La configuración se modificó mientras tanto. Recargue y revise su borrador de nuevo.';

  @override
  String get msgAssignmentChanged =>
      'La asignación de usuario se modificó mientras tanto. Recargue.';

  @override
  String get msgNoUsersFound => 'No se encontraron usuarios.';

  @override
  String get msgImageFormat => 'Utilice una imagen PNG o JPEG.';

  @override
  String get msgImageTooLarge =>
      'Imagen no válida o demasiado grande (máx. 25 megapíxeles).';

  @override
  String get msgImageCorrupt =>
      'El archivo de imagen está dañado o no es compatible.';

  @override
  String get msgImageUnreadable => 'No se pudo leer la imagen.';

  @override
  String get msgNoCodeFound =>
      'No se encontró ningún código QR ni código de barras legible. Acérquese, evite los reflejos e inténtelo de nuevo.';

  @override
  String get msgCameraNotFound =>
      'No se encontró ninguna cámara. Utilice la importación de imágenes en su lugar.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Cámara no disponible ($code).';
  }

  @override
  String get msgImageFileTooLarge =>
      'La imagen es demasiado grande. Máximo 20 MB.';

  @override
  String get msgImageFileUnopenable => 'No se pudo abrir el archivo de imagen.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Selección de imágenes no disponible ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Error en la captura ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'No se pudo procesar la captura temporal.';

  @override
  String get msgCaptureDeleteFailed =>
      'No se pudo eliminar la captura temporal. Compruebe la caché de la aplicación.';

  @override
  String get msgFieldRequired => 'Este campo es obligatorio.';

  @override
  String get msgInvalidCredentials =>
      'Nombre de usuario o contraseña no válidos.';

  @override
  String get msgMfaRequired =>
      'Esta cuenta requiere autenticación multifactor. Utilice en su lugar \"Inicio de sesión de usuario (navegador)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Una directiva de Conditional Access bloqueó el inicio de sesión. Utilice \"Inicio de sesión de usuario (navegador)\" o consulte a su administrador.';

  @override
  String get msgConsentRequired =>
      'Falta el consentimiento para los permisos de la aplicación. Solicite a su administrador que conceda el consentimiento del administrador.';

  @override
  String get msgClientSecretInvalid =>
      'El secreto de cliente no es válido. Introduzca el valor del secreto, no el ID del secreto.';

  @override
  String get msgClientSecretExpired =>
      'El secreto de cliente ha caducado. Cree un nuevo secreto en el registro de la aplicación.';

  @override
  String get msgAppNotFound =>
      'La aplicación de inicio de sesión no está disponible en este inquilino. Solicite a su administrador que la permita o utilice el inicio de sesión en el navegador con su propio registro de aplicación.';

  @override
  String get msgTenantNotFound =>
      'No se encontró el inquilino. Compruebe el ID del inquilino o el dominio del nombre de usuario.';

  @override
  String get msgUsernameInvalid =>
      'Introduzca el nombre de usuario como name@company.com para que se pueda encontrar el inquilino.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Habilite \"Permitir flujos de cliente público\" en el registro de la aplicación para usar nombre de usuario y contraseña.';

  @override
  String get msgCredentialStoreFailed =>
      'No se pudieron guardar ni leer las credenciales de forma segura en este dispositivo.';

  @override
  String get settingsTitle => 'Configuración';

  @override
  String get settingsTooltip => 'Configuración';

  @override
  String get authSectionTitle => 'Método de autenticación';

  @override
  String get authInteractiveTitle => 'Inicio de sesión de usuario (navegador)';

  @override
  String get authInteractiveBody =>
      'Inicie sesión con su cuenta profesional de Microsoft en el navegador del sistema. Admite MFA y Conditional Access. Recomendado.';

  @override
  String get authPasswordTitle => 'Nombre de usuario y contraseña';

  @override
  String get authPasswordBody =>
      'Inicie sesión con nombre de usuario y contraseña directamente en la aplicación. No se necesita ID de inquilino ni ID de aplicación: el inquilino se determina a partir de su nombre de usuario.';

  @override
  String get authPasswordWarning =>
      'Microsoft desaconseja este flujo. Si la cuenta requiere MFA, la aplicación continúa automáticamente con un inicio de sesión mediante código. Las directivas de Conditional Access o su organización aún pueden bloquearlo, y debe permitirse la aplicación Microsoft Intune PowerShell. Utilice el inicio de sesión en el navegador siempre que sea posible.';

  @override
  String get authDeviceCodeTitle =>
      'Inicio de sesión de usuario con código (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Inicie sesión con su cuenta profesional de Microsoft en cualquier dispositivo, incluida la autenticación multifactor (MFA). No se necesita ID de inquilino ni ID de aplicación: el inquilino se determina a partir de su nombre de usuario.';

  @override
  String get authDeviceCodeShort => 'Inicio de sesión con código (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Introduzca su nombre de usuario. Recibirá un código corto e iniciará sesión en la página de Microsoft, incluida la autenticación multifactor. Su contraseña nunca se introduce en esta aplicación.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Utiliza el cliente público Microsoft Intune PowerShell. Admite MFA. Algunas organizaciones bloquean este método de inicio de sesión con Conditional Access.';

  @override
  String get signInDeviceCode => 'Iniciar sesión con código';

  @override
  String get deviceCodeDialogTitle => 'Iniciar sesión con un código';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Abra $url en cualquier dispositivo e introduzca este código. Después, inicie sesión y confirme la autenticación multifactor si se le solicita.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Esta cuenta requiere autenticación multifactor, por lo que el inicio de sesión continúa con un código.';

  @override
  String get deviceCodeOpen => 'Abrir página de inicio de sesión';

  @override
  String get deviceCodeCopy => 'Copiar código';

  @override
  String get deviceCodeCopied => 'Código copiado.';

  @override
  String get deviceCodeWaiting =>
      'Esperando a que complete el inicio de sesión …';

  @override
  String get deviceCodeCodeLabel => 'Código de inicio de sesión';

  @override
  String get msgDeviceCodeExpired =>
      'El código expiró antes de completar el inicio de sesión. Inténtelo de nuevo.';

  @override
  String get msgDeviceCodeDeclined => 'Se rechazó el inicio de sesión.';

  @override
  String get authEnterpriseTitle =>
      'Aplicación empresarial (secreto de cliente)';

  @override
  String get authEnterpriseBody =>
      'Conéctese como la propia aplicación con un registro de aplicación y un secreto de cliente. Utiliza permisos de aplicación sin un usuario con sesión iniciada.';

  @override
  String get authEnterpriseWarning =>
      'El secreto de cliente concede acceso a toda la aplicación. Utilice un registro de aplicación dedicado con privilegios mínimos, rote el secreto con regularidad y conceda el consentimiento del administrador para los permisos de aplicación.';

  @override
  String get credentialsSectionTitle => 'Credenciales';

  @override
  String get saveCredentialsTitle => 'Guardar credenciales en este dispositivo';

  @override
  String get saveCredentialsBody =>
      'Almacena el nombre de usuario, la contraseña o el secreto de cliente cifrados en el llavero o almacén de claves del sistema para que no tenga que escribirlos de nuevo. Desactivado de forma predeterminada.';

  @override
  String get savedCredentialsPresent =>
      'Hay credenciales guardadas en este dispositivo.';

  @override
  String get savedCredentialsNone => 'No hay credenciales guardadas.';

  @override
  String get deleteCredentials => 'Eliminar credenciales guardadas';

  @override
  String get credentialsDeleted => 'Se eliminaron las credenciales guardadas.';

  @override
  String get languageSectionTitle => 'Idioma';

  @override
  String authMethodLabel(Object method) {
    return 'Autenticación: $method';
  }

  @override
  String get changeAuth => 'Cambiar';

  @override
  String get authInteractiveShort => 'Inicio de sesión de usuario';

  @override
  String get authPasswordShort => 'Nombre de usuario y contraseña';

  @override
  String get authEnterpriseShort => 'Aplicación empresarial';

  @override
  String get usernameLabel => 'Nombre de usuario (UPN)';

  @override
  String get passwordLabel => 'Contraseña';

  @override
  String get clientSecretLabel => 'Valor del secreto de cliente';

  @override
  String get showSecret => 'Mostrar';

  @override
  String get hideSecret => 'Ocultar';

  @override
  String get loginIntroPassword =>
      '  Inicie sesión con su cuenta profesional de Microsoft. El inquilino se determina a partir de su nombre de usuario. La contraseña se envía directamente a Microsoft y solo se almacena si activa el guardado en Configuración.';

  @override
  String get loginIntroEnterprise =>
      'Conéctese con el registro de su aplicación empresarial. El secreto de cliente se envía directamente a Microsoft y solo se almacena si activa el guardado en Configuración.';

  @override
  String get clientSecretNotePassword =>
      'Utiliza el cliente público Microsoft Intune PowerShell, como el Windows Autopilot Companion original. Sin MFA. La aplicación solo recibe permisos delegados.';

  @override
  String get clientSecretNoteEnterprise =>
      'Requiere un registro de aplicación con permisos de aplicación y consentimiento del administrador. La aplicación actúa sin un usuario con sesión iniciada.';

  @override
  String get signInEnterprise => 'Conectar con la aplicación empresarial';

  @override
  String enterpriseUser(Object clientId) {
    return 'Aplicación empresarial $clientId';
  }

  @override
  String get rememberNote =>
      'Las credenciales se guardan de forma segura   tras un inicio de sesión correcto (consulte Configuración).';

  @override
  String get msgBiometricUnsupported =>
      'Este dispositivo no tiene huella digital, reconocimiento facial ni bloqueo de pantalla que la aplicación pueda utilizar.';

  @override
  String get msgBiometricNotEnrolled =>
      'No hay ninguna huella digital, reconocimiento facial ni bloqueo de pantalla configurado en este dispositivo. Configure uno primero en los ajustes del dispositivo.';

  @override
  String get msgBiometricFailed =>
      'No se pudo verificar la identidad. Inténtelo de nuevo.';

  @override
  String get msgBiometricLockedOut =>
      'Demasiados intentos fallidos. Espere un momento o desbloquee el dispositivo con su PIN y vuelva a intentarlo.';

  @override
  String get appProtectionSectionTitle => 'Protección de la aplicación';

  @override
  String get appLockTitle => 'Desbloquear con biometría';

  @override
  String get appLockBody =>
      'Se requiere huella digital, rostro o el PIN del dispositivo para abrir la aplicación. Las credenciales guardadas permanecen bloqueadas hasta que desbloquee la aplicación.';

  @override
  String get appLockEnableReason =>
      'Confirme su identidad para activar el bloqueo de la aplicación';

  @override
  String get appLockDisableReason =>
      'Confirme su identidad para desactivar el bloqueo de la aplicación';

  @override
  String get appLockEnabledNote => 'El bloqueo de la aplicación está activado.';

  @override
  String get appLockDisabledNote =>
      'El bloqueo de la aplicación está desactivado.';

  @override
  String get appLockTimeoutTitle => 'Bloquear la aplicación';

  @override
  String get lockTimeoutImmediately =>
      'Inmediatamente al salir de la aplicación';

  @override
  String get lockTimeoutOneMinute => 'Después de 1 minuto';

  @override
  String get lockTimeoutFiveMinutes => 'Después de 5 minutos';

  @override
  String get lockTimeoutFifteenMinutes => 'Después de 15 minutos';

  @override
  String get saveCredentialsLockHint =>
      'Sugerencia: active el bloqueo de la aplicación en \"Protección de la aplicación\" para que las credenciales guardadas solo puedan usarse después de desbloquear la aplicación.';

  @override
  String get lockTitle => 'La aplicación está bloqueada';

  @override
  String get lockBody =>
      'Verifique su identidad para abrir la aplicación y sus credenciales guardadas.';

  @override
  String get lockUnlockButton => 'Desbloquear';

  @override
  String get lockUnlockReason => 'Desbloquear Autopilot Companion App';

  @override
  String get lockResetLink =>
      '¿No puede desbloquear? Restablecer la aplicación';

  @override
  String get lockResetTitle => '¿Restablecer la aplicación?';

  @override
  String get lockResetBody =>
      'Esto elimina las credenciales guardadas y los ID de inquilino y de aplicación guardados, y desactiva el bloqueo de la aplicación. Se conservan el idioma y el método de inicio de sesión.';

  @override
  String get lockResetConfirm => 'Eliminar datos y restablecer';

  @override
  String get loginAppTitle =>
      'Aplicación complementaria para Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Encuentre dispositivos de Windows Autopilot con un código QR o de barras y prepárelos para el preaprovisionamiento (White Glove): nombre del dispositivo, etiqueta de grupo y usuario asignado.';

  @override
  String get loginRefsTitle => 'Basada en';

  @override
  String get loginRefsIntro =>
      'Sucesora de la aplicación de ejemplo de Xamarin de Microsoft, ampliada con ideas de la versión de Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (aplicación de ejemplo de Microsoft, archivada)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Aplicación independiente de Carecon. No está afiliada, respaldada ni patrocinada por Microsoft. Microsoft, Intune, Windows y Entra son marcas comerciales del grupo de empresas de Microsoft.';

  @override
  String get openInBrowser => 'Abrir en el navegador';

  @override
  String get navApps => 'Aplicaciones';

  @override
  String get appsTitle => 'Búsqueda de aplicaciones de Intune';

  @override
  String get appsIntro =>
      'Introduzca un ID de aplicación del registro de Intune Management Extension o parte del nombre de la aplicación. Así verá qué aplicación se oculta tras un ID, por ejemplo cuando falla la Enrollment Status Page (ESP).';

  @override
  String get appsSearchHint => 'ID o nombre de la aplicación';

  @override
  String get appsSearchAction => 'Buscar aplicaciones';

  @override
  String get appsPaste => 'Pegar desde el portapapeles';

  @override
  String appsResultCount(Object count) {
    return 'Resultados: $count';
  }

  @override
  String get appsEmptyTitle => 'No se encontró ninguna aplicación';

  @override
  String get appsEmptyBody =>
      'Compruebe el ID o el nombre. La cuenta necesita permiso para leer las aplicaciones de Intune.';

  @override
  String get appsIdLabel => 'ID de aplicación';

  @override
  String get appsCopyId => 'Copiar ID de aplicación';

  @override
  String get appsIdCopied => 'ID de aplicación copiado.';

  @override
  String get appsAssigned => 'Asignada';

  @override
  String get appsNotAssigned => 'No asignada';

  @override
  String appsPublisher(Object publisher) {
    return 'Publicador: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Creada: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Modificada: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Introduzca un ID de aplicación (GUID) o al menos dos caracteres del nombre de la aplicación.';

  @override
  String get msgIntuneAppNotFound =>
      'No se encontró ninguna aplicación de Intune con este ID.';

  @override
  String get msgInvalidAppId =>
      'ID de aplicación no válido. No se envió ninguna solicitud.';

  @override
  String get groupTagsLoading =>
      'Cargando las etiquetas de grupo desde Intune …';

  @override
  String get groupTagsReload => 'Recargar etiquetas de grupo';

  @override
  String get groupTagHelper =>
      'Solo se pueden seleccionar las etiquetas de grupo que ya se usan en Intune. Una etiqueta nueva requiere su confirmación.';

  @override
  String get groupTagAddNew => 'Añadir etiqueta nueva …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (nueva)';
  }

  @override
  String get groupTagNewTitle => 'Nueva etiqueta de grupo';

  @override
  String get groupTagNewLabel => 'Nombre de la nueva etiqueta de grupo';

  @override
  String get groupTagNewContinue => 'Continuar';

  @override
  String get groupTagConfirmTitle => '¿Crear una nueva etiqueta de grupo?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '«$tag» aún no se usa en ningún dispositivo Autopilot de este inquilino. Se crea al guardar los cambios. Compruebe la ortografía, ya que los grupos dinámicos y las asignaciones de Autopilot dependen de la etiqueta.';
  }

  @override
  String get groupTagConfirmAction => 'Crear etiqueta';
}
