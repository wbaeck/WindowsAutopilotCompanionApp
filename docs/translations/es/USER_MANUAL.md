<a id="manual"></a>
# Autopilot Companion – Manual de usuario

| | |
|---|---|
| **Producto** | Autopilot Companion App (Android, iOS, Windows) |
| **Versión** | 1.1.0 |
| **Idiomas** | 30 idiomas, véase [Idioma](#sec-9) y las [traducciones](../README.md) |
| **Original en inglés** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Todos los idiomas** | [README.md](../README.md) |

**Historial del documento**

| Versión | Fecha | Autor | Cambio |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Traducción del manual en inglés, versión 1.4.0. |

Las capturas de pantalla muestran la interfaz en inglés en un teléfono, salvo que se indique lo contrario. Se generan a partir de la propia aplicación
(`tool/generate_manual_screenshots.ps1`), por lo que coinciden con la versión actual.

Las capturas de pantalla muestran la interfaz en inglés; los nombres de botones y campos del texto se indican en español, como en la aplicación.

---

<a id="contents"></a>
## Contenido

1. [Qué hace la aplicación](#sec-1)
2. [Instalación](#sec-2)
3. [Inicio de sesión](#sec-3)
4. [Configuración](#sec-4)
5. [Espacio de trabajo](#sec-5)
6. [Escanear un código](#sec-6)
7. [Configurar un dispositivo](#sec-7)
8. [Modo de demostración](#sec-8)
9. [Idioma](#sec-9)
10. [Privacidad y seguridad](#sec-10)
11. [Solución de problemas](#sec-11)

---

<a id="sec-1"></a>
## 1. Qué hace la aplicación

Autopilot Companion ayuda al personal de TI a preparar dispositivos Windows durante el **preaprovisionamiento de Windows Autopilot
(White Glove)**. Usted identifica un dispositivo mediante su código QR, su código de barras o su número de serie y, a continuación, en Microsoft
Intune / Autopilot:

- cambia el **nombre de dispositivo planificado** (nombre del equipo),
- cambia la **etiqueta de grupo**,
- **asigna o quita el usuario de Autopilot**,
- consulta el estado de solo lectura de **Intune y Entra ID** del dispositivo.

La aplicación nunca inicia una implementación, un restablecimiento ni un reinicio, y un código escaneado nunca cambia nada por sí mismo.
Cada cambio requiere su confirmación.

**Requisitos**

- Una cuenta profesional de Microsoft en el inquilino propietario de los dispositivos, con un rol de Intune que pueda administrar
  dispositivos Windows Autopilot.
- Para los métodos de inicio de sesión mediante navegador y aplicación empresarial: el ID de inquilino y el ID de aplicación (cliente) de un
  registro de aplicación (véase [ENTRA_SETUP.md](ENTRA_SETUP.md)). Los demás métodos no necesitan ninguno de los dos.

**Comparación con las dos aplicaciones en las que se basa esta**

La aplicación es la sucesora del ejemplo archivado de Xamarin
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) de Microsoft y incorpora las
funciones de la
[aplicación complementaria de Power Apps](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
de Mike’s MDM Blog. “–” significa que la función no se describe en esa fuente.

| Función | Ejemplo de Microsoft | Aplicación complementaria de Power Apps | Esta aplicación |
|---|:---:|:---:|:---:|
| Iniciar sesión en su propio inquilino | ✔ | ✔ | ✔ (4 métodos, MFA) |
| Trabajar en otro inquilino (invitado / socio) | ✔ (ID de inquilino) | – | ✔ |
| Buscar dispositivos por número de serie | ✔ | ✔ | ✔ |
| Escanear el código QR de preaprovisionamiento | ✔ | ✔ | ✔ |
| Escanear un código de barras de número de serie | – | ✔ | ✔ (también etiquetas con el nombre del dispositivo) |
| Cambiar la etiqueta de grupo | ✔ | ✔ | ✔ |
| Elegir la etiqueta de grupo de una lista | – | ✔ | ✔ (lista desplegable de las etiquetas usadas en Intune, etiquetas nuevas con confirmación, [7.1](#sec-7-1)) |
| Cambiar el nombre de dispositivo planificado | ✔ | – | ✔ |
| Asignar, cambiar o quitar el usuario | ✔ | ✔ | ✔ |
| Mostrar los detalles del dispositivo en Intune / Entra | – | ✔ | ✔ |
| Buscar una aplicación de Intune por ID (solución de problemas de ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), también por nombre |
| Android, iOS y Windows desde una única base de código | Xamarin (ya no es compatible) | Power Apps | ✔ Flutter |
| Bloqueo de la aplicación, 30 idiomas, demostración sin conexión | – | – | ✔ |

<a id="sec-2"></a>
## 2. Instalación

| Plataforma | Cómo |
|---|---|
| **Windows 10/11 (x64)** | Ejecute `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, o descomprima `AutopilotCompanion-1.1.0-Windows-x64.zip` e inicie `autopilot_companion.exe`. |
| **Android 7.0+** | Copie `AutopilotCompanion-1.1.0-Android-debug.apk` al teléfono, ábralo y permita “Instalar aplicaciones desconocidas” para su administrador de archivos. Permita el acceso a la cámara cuando el escáner lo solicite. |
| **iOS** | Compilada con Xcode en un Mac y distribuida mediante TestFlight o la App Store. |

Los archivos se encuentran en la carpeta `dist`, junto con `SHA256SUMS.txt` para verificar las descargas.

<a id="sec-3"></a>
## 3. Inicio de sesión

La página de inicio de sesión solicita los datos del método seleccionado. **Explorar demostración sin conexión** funciona sin una
cuenta de Microsoft ([modo de demostración](#sec-8)). Los dos botones de la parte superior derecha cambian el
[idioma](#sec-9) y abren la [configuración](#sec-4).

| 1. Navegador (recomendado) | 2. Código (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Nombre de usuario y contraseña** | **4. Aplicación empresarial** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

La línea **Autenticación: …** muestra el método actual. **Cambiar** abre la configuración.

La tarjeta comienza con el título **Aplicación complementaria para Microsoft Intune Autopilot**. Al final, **Basada en** enlaza con la
aplicación de ejemplo de Microsoft y con la aplicación complementaria de Power Apps en las que se basa esta aplicación (se abren en el navegador). Esta es una
aplicación independiente de Carecon y no está afiliada a Microsoft.

<a id="sec-3-1"></a>
### 3.1 Inicio de sesión de usuario (navegador) – recomendado

Admite MFA y Conditional Access.

1. Introduzca el **ID de directorio (inquilino)** y el **ID de aplicación (cliente)** de su registro de aplicación.
2. Pulse **Iniciar sesión con Microsoft**. Se abre el navegador del sistema; inicie sesión y apruebe la MFA.
3. El navegador vuelve a la aplicación, que abre el espacio de trabajo.

Los dos ID se recuerdan en este dispositivo (no son secretos). **Borrar configuración** los elimina.

<a id="sec-3-2"></a>
### 3.2 Inicio de sesión de usuario con código (MFA)

La forma más sencilla para las cuentas con MFA. **No se necesita ID de inquilino ni ID de aplicación.**

1. Introduzca su **Nombre de usuario (UPN)**, por ejemplo `alex@contoso.com`, y pulse **Iniciar sesión con código**.
2. Un cuadro de diálogo muestra un código corto y la página de Microsoft.
3. Pulse **Abrir página de inicio de sesión**, o abra la página en otro dispositivo, por ejemplo su teléfono. Introduzca el código, inicie sesión y
   apruebe la MFA. **Copiar código** copia el código en el portapapeles.
4. La aplicación inicia sesión por sí sola en cuanto usted termina. **Cancelar** detiene la espera. El código es válido durante 15 minutos.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>
### 3.3 Nombre de usuario y contraseña

Para inquilinos de prueba y cuentas sin MFA. **No se necesita ID de inquilino ni ID de aplicación.**

1. Introduzca **Nombre de usuario (UPN)** (`name@company.com`) y **Contraseña**. El icono del ojo muestra u oculta la contraseña.
2. Pulse **Iniciar sesión con Microsoft**.

**Si la cuenta requiere MFA, la aplicación continúa automáticamente con el inicio de sesión con código** y explica el motivo:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

Microsoft desaconseja el uso de contraseñas en las aplicaciones. Conditional Access puede bloquear este método; en ese caso, utilice el inicio de sesión mediante navegador.

<a id="sec-3-4"></a>
### 3.4 Aplicación empresarial (secreto de cliente)

La aplicación actúa como el propio registro de aplicación, sin un usuario que haya iniciado sesión.

1. Introduzca el **ID de inquilino**, el **ID de aplicación (cliente)** y el **valor del secreto de cliente** (no el ID del secreto).
2. Pulse **Conectar con la aplicación empresarial**.

Utilice un registro dedicado con los privilegios mínimos y rote el secreto con regularidad.

<a id="sec-3-5"></a>
### 3.5 Errores de entrada

Los campos que faltan o son incorrectos se marcan antes de enviar nada a Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

En un equipo de escritorio o una tableta, la página muestra un panel adicional junto al formulario:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>
## 4. Configuración

Abra la configuración con el icono de engranaje de la página de inicio de sesión (o **Cambiar** en la línea *Autenticación*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Método de autenticación** – seleccione uno de los cuatro métodos. La elección se guarda de inmediato y la utiliza la
página de inicio de sesión. Algunos métodos muestran una sugerencia, por ejemplo, que Microsoft desaconseja las contraseñas.

**Credenciales**

- **Guardar credenciales en este dispositivo** está **desactivado de forma predeterminada**. Cuando está activado y un inicio de sesión se ha realizado correctamente, la aplicación
  almacena su nombre de usuario, su contraseña o el secreto de cliente cifrados en el almacén de claves del sistema (Keychain en iOS,
  Keystore en Android, Credential Manager en Windows). Se rellenan de nuevo en el siguiente inicio.
- Con el inicio de sesión con código solo se almacena el nombre de usuario. El inicio de sesión mediante navegador nunca almacena una contraseña.
- **Eliminar credenciales guardadas** lo elimina todo. Desactivar la opción también las elimina.

**Idioma** – elija el idioma de la aplicación (véase [Idioma](#sec-9)).

<a id="sec-4-1"></a>
### 4.1 Protección de la aplicación (desbloqueo biométrico)

Puede exigir una huella digital, un escaneo facial o el PIN del dispositivo cada vez que se abra la aplicación. De este modo, las credenciales guardadas
permanecen protegidas por la identidad de su dispositivo, incluso si otra persona tiene el teléfono o el PC desbloqueado.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Abra **Configuración → Protección de la aplicación** y active **Desbloquear con biometría**. El sistema le pide que confirme
   su identidad una vez. Para **desactivar** el bloqueo se necesita la misma confirmación.
2. Elija **Bloquear la aplicación**: *Inmediatamente al salir de la aplicación*, *Después de 1 minuto* (valor predeterminado), *Después de 5 minutos* o
   *Después de 15 minutos*. La aplicación se bloquea de nuevo cuando vuelve a ella pasado ese tiempo.
3. Cuando el bloqueo está activado, la aplicación se inicia con la **pantalla de bloqueo**. El mensaje del sistema aparece por sí solo; pulse **Desbloquear**
   para mostrarlo de nuevo. No se carga nada de la aplicación, incluidas las credenciales guardadas, hasta que usted la desbloquea.
4. En Android e iOS, el contenido de la aplicación se oculta mientras la aplicación está en segundo plano o en el selector de aplicaciones.
   En Windows, la aplicación se bloquea cuando permanece minimizada durante más tiempo que el elegido.

Notas:

- El bloqueo funciona con **Face ID / Touch ID** (iOS), **huella digital / rostro / PIN / patrón** (Android) y
  **Windows Hello** (Windows). El PIN o la contraseña del dispositivo siempre se aceptan como alternativa, por lo que un sensor defectuoso nunca
  le deja sin acceso. Si el dispositivo no tiene bloqueo de pantalla ni biometría configurados, el interruptor muestra un mensaje.
- La aplicación nunca ve ni almacena datos biométricos. La comprobación la realiza el sistema operativo.
- El inicio de sesión, el mensaje de permiso de la cámara y el selector de imágenes no activan el bloqueo.
- Si ya no puede desbloquear la aplicación (por ejemplo, porque se ha quitado el bloqueo de pantalla del dispositivo), pulse
  **¿No puede desbloquear? Restablecer la aplicación** en la pantalla de bloqueo. Tras una confirmación, esto **elimina** las credenciales guardadas, los
  ID de inquilino y de aplicación guardados y el ajuste de bloqueo. Nunca los abre. El idioma y el método de inicio de sesión se conservan.
- El bloqueo protege contra el acceso casual. No protege contra un dispositivo con acceso root o con jailbreak.
- Consejo: cuando activa **Guardar credenciales**, la página de configuración le recuerda que active también el bloqueo de la aplicación.

<a id="sec-5"></a>
## 5. Espacio de trabajo

Tras iniciar sesión, el espacio de trabajo muestra los dispositivos Autopilot de su inquilino.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Encabezado**: menú de idioma, aviso de privacidad y **Finalizar sesión de la aplicación** (el icono de flecha). Al finalizar la sesión,
  se eliminan los tokens de la memoria. **No** cierra su sesión de Windows ni de su cuenta de Microsoft en el navegador.
- **Escanear código del dispositivo** inicia el [escáner](#sec-6).
- **Dispositivos Autopilot**: pulse un dispositivo para [configurarlo](#sec-7). **Recargar dispositivos** (flecha
  circular) o arrastre la lista hacia abajo para actualizarla. **Cargar más dispositivos** carga la página siguiente.
- **Buscar número de serie**: escriba una parte del número de serie y pulse la flecha o Intro.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

El espacio de trabajo tiene tres pestañas: **Espacio de trabajo** (dispositivos), **Aplicaciones** (búsqueda de aplicaciones, véase más abajo) y **Conexión**.

<a id="sec-5-1"></a>
### 5.1 Aplicaciones: buscar una aplicación de Intune

La pestaña **Aplicaciones** responde a la pregunta “¿qué aplicación se esconde detrás de este ID?”. El registro de Intune Management Extension y la solución de problemas de
la página de estado de inscripción (ESP) nombran las aplicaciones únicamente por su ID, por ejemplo, cuando una aplicación no se instala
durante Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Escriba o pegue un **ID de aplicación** (GUID) o una parte del **nombre de la aplicación** o del publicador. El icono del portapapeles pega el texto
   y busca de inmediato. Si pega una línea completa de un registro, se utiliza el primer GUID que contenga.
2. Pulse la flecha o Intro. Un ID muestra esa única aplicación. Un nombre muestra hasta 50 aplicaciones coincidentes, ordenadas por nombre.
3. Cada resultado muestra el nombre, el publicador, el tipo (por ejemplo `win32LobApp`), si está asignada, su estado, el
   ID de aplicación (seleccione el texto o pulse **Copiar ID de aplicación**), las fechas y el comienzo de la descripción.

La búsqueda es de solo lectura. Necesita el permiso de Intune para leer aplicaciones
(`DeviceManagementApps.Read.All`, véase [ENTRA_SETUP.md](ENTRA_SETUP.md)). El modo de demostración incluye tres aplicaciones ficticias,
por ejemplo, el ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

La pestaña **Conexión** muestra el inquilino, la cuenta y lo que la aplicación puede y no puede hacer:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

En una pantalla ancha, las pestañas se desplazan a una barra lateral:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-6"></a>
## 6. Escanear un código

El escáner lee códigos QR (por ejemplo, el código de preaprovisionamiento de Autopilot), códigos de barras (número de serie) y
etiquetas con el nombre del dispositivo.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Origen | Cómo |
|---|---|
| **Cámara** | Pulse **Iniciar cámara** y permita el acceso a la cámara. En Android e iOS el código se detecta automáticamente. En Windows pulse **Capturar y decodificar**. **Detener cámara** la apaga. |
| **Imagen** | **Importar imagen** lee un archivo PNG o JPEG (hasta 20 MB). |
| **Escáner de hardware / teclado** | Los escáneres USB y Bluetooth escriben en **Contenido del código** y normalmente terminan con Intro. También puede escribir el texto y pulsar **Usar texto**. |

Las imágenes se decodifican en el dispositivo y nunca se cargan. La cámara solo se inicia después de que usted pulse el botón.

**Después de un escaneo desde el espacio de trabajo**, la aplicación muestra lo que ha encontrado y pregunta antes de buscar:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Pulse **Buscar dispositivo**. Un código con un ID de Autopilot abre ese dispositivo. Un número de serie abre el dispositivo con exactamente
ese número de serie. Un código de otro inquilino se rechaza. Las direcciones web de los códigos nunca se abren.

<a id="sec-7"></a>
## 7. Configurar un dispositivo

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Nombre de dispositivo Windows planificado** – el nombre que se asigna al dispositivo durante la implementación. Vacío significa que el perfil de
   implementación nombra el dispositivo. De 1 a 15 letras, dígitos o guiones, sin que sean solo dígitos. El icono QR del campo lee el
   nombre de una etiqueta.
2. **Etiqueta de grupo** – una lista desplegable. Véase [Etiqueta de grupo](#sec-7-1) más abajo.
3. Pulse **Revisar y guardar cambios**. Un resumen muestra los valores anteriores y los nuevos. Confirme con **Confirmar cambio**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. Microsoft aplica los cambios de Autopilot con retraso. Los campos permanecen bloqueados; pulse **Recargar estado de la nube** tras una
   breve espera y compruebe los valores. Si otra persona ha cambiado el dispositivo mientras tanto, la aplicación se detiene y le pide que recargue.

<a id="sec-7-1"></a>
### 7.1 Etiqueta de grupo

La etiqueta de grupo no se escribe. El campo **Etiqueta de grupo** es una lista desplegable con las etiquetas de grupo que los dispositivos Autopilot
de su inquilino ya usan en Intune (se cargan al abrir la página, ordenadas por nombre). La lista también muestra la
etiqueta propia del dispositivo.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Seleccione una etiqueta** de la lista. Solo se pueden seleccionar las etiquetas que ya están en uso.
- **Borre la etiqueta** con la primera entrada, **Sin etiqueta de grupo**.
- **Añada una etiqueta nueva** con **Añadir etiqueta nueva …**. Introduzca el nombre (hasta 128 caracteres, sin caracteres de control)
  y pulse **Continuar**. A continuación, la aplicación pregunta **¿Crear una nueva etiqueta de grupo?** y nombra la etiqueta. Solo después de que usted confirme con
  **Crear etiqueta** queda seleccionada. Aparece como *nombre (nueva)* hasta que se guarda. Si el nombre ya existe (incluso con
  distinta combinación de mayúsculas y minúsculas), se selecciona la etiqueta existente y no se formula ninguna pregunta.
- Todavía no se escribe nada. El cambio, incluida una etiqueta nueva, solo se aplica con **Revisar y guardar cambios** y su confirmación.
- Mientras se carga la lista, el campo está deshabilitado. Si no se puede cargar, el error se muestra con **Recargar etiquetas de grupo**;
  aun así, puede borrar la etiqueta o añadir una nueva con confirmación.

Compruebe con cuidado la ortografía de una etiqueta nueva: los grupos de dispositivos dinámicos y las asignaciones de Autopilot dependen de ella.
Quién puede cambiar qué dispositivos lo deciden los roles de Intune y las etiquetas de ámbito de su cuenta, no esta lista.

**Usuario de Autopilot** – **Seleccionar usuario** busca en el inquilino por nombre o por prefijo de UPN (como máximo 25 resultados). **Quitar asignación**
borra el usuario. Ambas acciones piden confirmación.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Identidad y estado de administración actual** muestra el ID de Autopilot, el número de serie (solo lectura) y, cuando están disponibles,
los registros de Intune y de Entra ID. Pueden faltar durante el preaprovisionamiento, lo cual es normal.

Los cambios realizados aquí no cambian el nombre de un dispositivo Windows que ya esté administrado ni modifican el usuario principal de Intune.

<a id="sec-8"></a>
## 8. Modo de demostración

**Explorar demostración sin conexión** abre el espacio de trabajo con dos dispositivos ficticios. No se envía nada a Microsoft y
los cambios permanecen en memoria hasta que usted sale de la demostración. Úsela para probar la aplicación, para formación o para la revisión de la tienda.
Las pantallas de demostración llevan un banner **DEMO**.

<a id="sec-9"></a>
## 9. Idioma

La aplicación sigue el idioma del dispositivo y admite 30 idiomas: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română y ਪੰਜਾਬੀ.
Los demás idiomas muestran inglés. El árabe, el persa y el urdu se escriben de derecha a izquierda y toda la disposición se refleja.
Cambie el idioma con el icono de traducción (o en la configuración). La lista se desplaza:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Predeterminado del sistema** vuelve al idioma del dispositivo. La elección se recuerda. En Android 13+ e iOS también puede
establecer el idioma por aplicación en la configuración del sistema.

<a id="sec-10"></a>
## 10. Privacidad y seguridad

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- Las imágenes se procesan en el dispositivo y nunca se cargan. Sin publicidad, sin analítica.
- Los datos de los dispositivos solo se intercambian con Microsoft Graph en el inquilino en el que ha iniciado sesión.
- Los tokens y los datos de los dispositivos permanecen en memoria y se descartan cuando finaliza la sesión de la aplicación.
- Solo el ID de inquilino, el ID de aplicación y el idioma se almacenan en texto sin cifrar. Las contraseñas y los secretos de cliente solo se almacenan
  si usted activa **Guardar credenciales** y, en ese caso, únicamente en el almacén de claves del sistema operativo.
- El **bloqueo de la aplicación** opcional ([4.1](#sec-4-1)) permite que el sistema operativo le verifique con
  huella digital, rostro o el PIN del dispositivo antes de que se abra la aplicación. Los datos biométricos nunca llegan a la aplicación.
- El inicio de sesión utiliza las páginas de Microsoft (navegador o código). La página del código solo se abre para direcciones HTTPS de Microsoft.
- **Privacidad** muestra el aviso en cualquier momento, junto con las licencias de código abierto.

<a id="sec-11"></a>
## 11. Solución de problemas

| Mensaje | Qué hacer |
|---|---|
| Nombre de usuario o contraseña no válidos. | Compruebe la cuenta. Pruebe el inicio de sesión mediante navegador o con código. |
| Esta cuenta requiere autenticación multifactor… | Utilice **Inicio de sesión de usuario con código (MFA)** o el inicio de sesión mediante navegador. |
| Una directiva de Conditional Access bloqueó el inicio de sesión. | Su organización bloquea este método. Utilice el inicio de sesión mediante navegador con su registro de aplicación. |
| La aplicación de inicio de sesión no está disponible en este inquilino. | La aplicación Microsoft Intune PowerShell no está permitida en el inquilino. Consulte a su administrador o utilice el inicio de sesión mediante navegador. |
| Falta el consentimiento para los permisos de la aplicación. | Un administrador debe conceder el consentimiento del administrador. |
| No se encontró el inquilino. | Compruebe el dominio del nombre de usuario o el ID de inquilino. |
| Introduzca el nombre de usuario como name@company.com… | El inquilino se determina a partir del dominio del nombre de usuario. |
| El código expiró… / Se rechazó el inicio de sesión. | Inicie de nuevo el inicio de sesión con código. |
| El secreto de cliente no es válido / ha caducado. | Introduzca el **valor** del secreto, no el ID del secreto, o cree un secreto nuevo. |
| HTTP 403: Falta un permiso… | A la cuenta le falta un rol de Intune o falta el consentimiento del administrador. |
| HTTP 404: No se encontró el dispositivo… | Código incorrecto o inquilino incorrecto. |
| HTTP 429: Microsoft está limitando las solicitudes… | Espere el número de segundos indicado y vuelva a intentarlo. |
| Este código QR pertenece a otro inquilino. | Ha iniciado sesión en un inquilino distinto del del código QR. |
| No se encontró ningún código QR ni código de barras legible. | Acérquese, evite los reflejos o escriba el número de serie. |
| Cámara no disponible. | Permita el acceso a la cámara en la configuración del sistema o utilice **Importar imagen** / la entrada manual. |
| No se pudieron guardar ni leer las credenciales de forma segura en este dispositivo. | El almacén de claves del dispositivo está bloqueado o no está disponible. Desactive **Guardar credenciales** o desbloquee el dispositivo. |
| No hay ninguna huella digital, reconocimiento facial ni bloqueo de pantalla configurado en este dispositivo… | Configure un bloqueo de pantalla o la biometría en los ajustes del dispositivo y, a continuación, active de nuevo el bloqueo de la aplicación. |
| Demasiados intentos fallidos… | Espere un momento o desbloquee el dispositivo con su PIN y, a continuación, pulse **Desbloquear** de nuevo. |
| No se pudo verificar la identidad. | Pulse **Desbloquear** e inténtelo de nuevo. Utilice el PIN del dispositivo si el sensor sigue fallando. |
| Introduzca un ID de aplicación (GUID) o al menos dos caracteres del nombre de la aplicación. | La búsqueda de aplicaciones necesita un GUID completo o dos o más caracteres del nombre. |
| No se encontró ninguna aplicación / No se encontró ninguna aplicación de Intune con este ID. | Compruebe el ID y el inquilino. Los nombres se buscan en el nombre de la aplicación y en el publicador. |
| HTTP 403 en la pestaña **Aplicaciones**. | A la cuenta o al registro de aplicación le falta `DeviceManagementApps.Read.All` o un rol de Intune que pueda leer aplicaciones. |
| No se pudieron cargar las etiquetas de grupo (error con **Recargar etiquetas de grupo**). | Compruebe la conexión y el permiso de Intune y, a continuación, pulse **Recargar etiquetas de grupo**. Borrar la etiqueta o añadir una nueva sigue funcionando. |
| Ya no puedo desbloquear la aplicación. | Pulse **¿No puede desbloquear? Restablecer la aplicación** en la pantalla de bloqueo (elimina las credenciales y los ID guardados). |

Si el problema persiste, anote el **ID de solicitud** que se muestra con los errores HTTP y entréguelo a su administrador.
La configuración del registro de aplicación se describe en [ENTRA_SETUP.md](ENTRA_SETUP.md).
