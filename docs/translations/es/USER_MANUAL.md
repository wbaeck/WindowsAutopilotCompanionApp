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
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Traducción del manual en inglés, versión 1.5.0. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Cola de inscripción: escanear varios dispositivos, iniciarlos juntos, estado por dispositivo, omitir la espera, quitar dispositivos (sección 5.2, capturas 33–38); nueva pestaña Recientes con los dispositivos inscritos en los últimos 30 minutos hasta 24 horas o en horas personalizadas (sección 5.3, capturas 39–40); usuario de demostración Peter Parker (peter@contoso.com) y etiqueta de grupo Bern_DE. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Actualizado para la versión 1.7.0 del manual en inglés. Pestaña Recientes: al pulsar un dispositivo se muestran su etiqueta de grupo, el usuario asignado y los grupos (sección 5.3, captura 41). |
| 1.9.0 | 2026-12-01 | Wolfgang Bäck                     | Actualizado para la versión 1.9.0 del manual en inglés. Escáner de los códigos QR rotativos: vista general de las partes, partes que faltan, duración de una vuelta, empezar de nuevo y captura automática en Windows (sección 5.2). |
| 1.10.0 | 2026-12-02 | Wolfgang Bäck                     | Actualizado para la versión 1.11.0 del manual en inglés. El inicio de sesión mediante navegador solo necesita el nombre de usuario; el registro de aplicación propio es una sección opcional (sección 3.1). |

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
- Para el método de inicio de sesión mediante aplicación empresarial: el ID de inquilino y el ID de aplicación (cliente)
  de un registro de aplicación (véase [ENTRA_SETUP.md](ENTRA_SETUP.md)). Los inicios de sesión de usuario (navegador,
  código, contraseña) no necesitan ninguno de los dos.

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
| Inscribir un dispositivo nuevo (hash de hardware) con etiqueta de grupo, usuario y grupos | Solo el script `Get-WindowsAutopilotInfo -Online` | – | ✔ ([5.2](#sec-5-2)), mediante códigos QR, espera hasta que termina |
| Android, iOS y Windows desde una única base de código | Xamarin (ya no es compatible) | Power Apps | ✔ Flutter |
| Bloqueo de la aplicación, 30 idiomas, demostración sin conexión | – | – | ✔ |

<a id="sec-2"></a>
## 2. Instalación

| Plataforma | Cómo |
|---|---|
| **Windows 10/11 (x64)** | Ejecute `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe`, o descomprima `AutopilotCompanion-1.1.0-Windows-x64.zip` e inicie `autopilot_companion.exe`. |
| **Android 7.0+** | Copie `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` al teléfono, ábralo y permita “Instalar aplicaciones desconocidas” para su administrador de archivos. Permita el acceso a la cámara cuando el escáner lo solicite. |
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

Admite MFA y Conditional Access. **No se necesita ningún ID de inquilino ni ID de aplicación.**

1. Introduzca su **Nombre de usuario (UPN)**, por ejemplo `alex@contoso.com`. El inquilino se obtiene de su dominio.
2. Pulse **Iniciar sesión con Microsoft**. La página de Microsoft se abre en el navegador con su nombre ya rellenado;
   introduzca la contraseña y apruebe la MFA.
3. El navegador vuelve a la aplicación, que abre el espacio de trabajo.

El primer inicio de sesión en un inquilino necesita una vez el consentimiento del administrador, véase
[Configuración de Entra](ENTRA_SETUP.md). Solo si su organización bloquea el cliente integrado de Microsoft: abra
**Registro de aplicación propio (opcional)** e introduzca el **ID de directorio (inquilino)** y el **ID de aplicación
(cliente)** de su registro de aplicación. Estos ID se recuerdan en este dispositivo (no son secretos); **Borrar
configuración** los elimina.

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
página de inicio de sesión. Algunos métodos muestran una sugerencia, por ejemplo, que Microsoft desaconseja las contraseñas. Con el inicio de sesión en el navegador,
el interruptor **Añadir dispositivos nuevos a grupos** solicita además los permisos `Group.Read.All` y
`GroupMember.ReadWrite.All` (requiere el consentimiento del administrador; desactivado de forma predeterminada para que los inicios de sesión existentes sigan funcionando).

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

El espacio de trabajo tiene cinco pestañas: **Espacio de trabajo** (dispositivos), **Inscribir** (dispositivos nuevos, véase [5.2](#sec-5-2)),
**Recientes** (dispositivos inscritos recientemente, véase [5.3](#sec-5-3)), **Aplicaciones** (búsqueda de aplicaciones, véase más abajo) y **Conexión**.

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

<a id="sec-5-2"></a>
### 5.2 Inscribir dispositivos nuevos

La pestaña **Inscribir** registra un dispositivo totalmente nuevo en Windows Autopilot, como `Get-WindowsAutopilotInfo -Online`, pero
sin iniciar sesión en el dispositivo nuevo: el dispositivo muestra su hash de hardware como códigos QR, y la aplicación los lee con la
cámara, importa el dispositivo en Intune y espera hasta que todo ha terminado.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

La pestaña contiene las instrucciones paso a paso, con comandos que se pueden copiar:

1. **Abrir una ventana de comandos en el dispositivo nuevo.** Durante la configuración de Windows (OOBE) pulse Shift+F10 y escriba
   `powershell`. En un dispositivo que ya está en uso, abra Windows PowerShell como administrador.
2. **Instalar el script.** Ejecute `Set-ExecutionPolicy Bypass -Scope Process -Force` y
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Generar el hash de hardware.** Ejecute
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   El script lee el hash y lo muestra como una serie de códigos QR en una ventana. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` y `-AddToGroup` son opcionales y se incluyen en los códigos QR; también puede elegirlos en
   la aplicación. El parámetro `-QRCode` es nuevo en el script de la comunidad
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Hasta que se publique en la PowerShell Gallery, descargue
   el script `Community Version/get-windowsautopilotinfocommunity.ps1` de la rama `feature/qrcode-for-companion-app`
   de `wbaeck/WindowsAutopilotInfo` y ejecútelo desde el archivo.
4. **Escanear el hash de hardware.** Pulse **Escanear hash de hardware** y apunte la cámara a los códigos. Un hash de hardware no
   cabe en un único código QR, por lo que la ventana muestra las partes una tras otra. El orden no importa y los códigos
   repetidos se ignoran; una barra de progreso indica cuántas partes hay ya.
5. **Asignar etiqueta de grupo, usuario principal y grupos** (véase más abajo) y pulse **Agregar a la cola**. Repita los pasos 3 a 5 para cada
   dispositivo adicional: la **cola** reúne todos los dispositivos escaneados.
6. **Iniciar la cola y esperar a que termine.** Todos los dispositivos de la cola se importan e inscriben a la vez.
   La cola muestra el estado de cada dispositivo (véase más abajo). Puede omitir la espera o salir de la página.
7. **Reiniciar y continuar con Autopilot.** Cuando la cola indique **Listo** para un dispositivo, reinicie ese dispositivo
   (`Restart-Computer` / `shutdown /r /t 0`) y continúe con la implementación de Autopilot.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Un hash de hardware tiene unos 4000 caracteres o más, por lo que el script muestra hasta unos once códigos QR uno tras otro, cada uno durante 1 segundo de forma predeterminada (`-QRDelay`), en bucle. Mantenga la cámara apuntando a la pantalla hasta que se hayan recopilado todas las partes. El escáner muestra una vista general numerada de las partes (las partes recopiladas se ponen en verde), enumera los números que aún faltan e indica cuánto dura una vuelta (por ejemplo, 11 códigos tardan unos 11 segundos a la velocidad predeterminada). Puede empezar por cualquier código; el orden no importa. En Windows la cámara toma fotos por sí sola aproximadamente cada segundo; en los teléfonos, una vibración breve confirma cada parte nueva. **Empezar de nuevo** olvida las partes recopiladas (esto también ocurre automáticamente al escanear los códigos de otro dispositivo).

El escáner tiene las mismas entradas que en [Escanear un código](#sec-6): cámara en directo en Android e iOS, captura de imagen en
Windows, **Importar imagen**, y texto escrito con el teclado o pegado. Además, **Importar archivo CSV** lee el archivo que escribe
`Get-WindowsAutopilotInfo -OutputFile` (con o sin encabezado, también las columnas **Group Tag** y **Assigned User**),
y puede pegar el texto CSV.

**Ajustes del dispositivo nuevo**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Etiqueta de grupo**: la lista desplegable de las etiquetas usadas en Intune, exactamente como en [7.1](#sec-7-1). Una etiqueta de grupo que
  procede de los códigos QR y es nueva para el inquilino **no** se selecciona automáticamente: pulse **Revisar etiqueta nueva** y
  confírmela.
- **Usuario principal**: **Seleccionar usuario** busca en el inquilino. Un usuario procedente de los códigos QR se busca por su UPN.
- **Grupos**: **Añadir grupo** busca grupos de seguridad por nombre. El dispositivo se agrega a ellos cuando queda registrado.
  Los grupos con pertenencia dinámica y los grupos de Microsoft 365 no se ofrecen porque no pueden recibir dispositivos directamente.
- El nombre de dispositivo planificado de `-AssignedComputerName` se muestra y se establece tras el registro.
- Los nombres de los códigos QR que no existen en el inquilino se enumeran, y puede elegir de nuevo.

Pulse **Agregar a la cola**. Todavía no se envía nada a Microsoft: el dispositivo solo espera en la cola. Un mensaje confirma que el
dispositivo se agregó, y la pestaña **Inscribir** muestra la cola con el número de dispositivos por estado. Un número de serie solo puede
estar una vez en la cola.

**La cola de inscripción**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Escanee tantos dispositivos como quiera y agréguelos a la cola. **Abrir cola** muestra todos los dispositivos; **Iniciar todos (n)** inicia
los dispositivos que están esperando.

- **Iniciar**: un cuadro de diálogo pide confirmación (captura 35). Solo entonces se importan los hashes de hardware en Windows
  Autopilot del inquilino. Los dispositivos se procesan **en paralelo**, como máximo diez a la vez; los demás esperan a que
  quede un sitio libre.
- **Estado por dispositivo**: cada dispositivo muestra su estado: *En la cola*, *En curso* con el paso actual
  (“Paso 2 de 7: Importar el hash de hardware” y una barra de progreso), *Listo*, *Registrado*, *Requiere atención*, *Error* o
  *Detenido*. Pulse un dispositivo para ver su etiqueta de grupo, usuario, grupos y los siete pasos con su estado y sus problemas.
  Un resumen en la parte superior cuenta los dispositivos por estado.
- **Omitir la espera**: **Esperar el perfil de implementación** (interruptor) decide si un dispositivo espera hasta que se asigna el
  perfil de implementación. Si está desactivado, un dispositivo queda **Registrado** en cuanto se importa y se aplican sus elecciones.
  **No esperar más** (por dispositivo) y **No esperar más (todos los dispositivos)** terminan la espera del
  objeto de Entra o del perfil de los dispositivos que están esperando en ese momento. También puede salir de la página de la cola y seguir trabajando:
  las inscripciones continúan en segundo plano mientras la aplicación siga abierta.
- **Quitar**: el icono de la papelera quita un dispositivo, **Quitar todos** vacía la cola. Ambos piden confirmación
  (captura 38). Una inscripción en curso se detiene tras su solicitud actual; un dispositivo que ya se había importado sigue
  registrado en Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

Los pasos de un dispositivo son: comprobar que el número de serie aún no está registrado, importar el hash de hardware, esperar el registro
en Autopilot, definir la etiqueta de grupo y el nombre del dispositivo, asignar el usuario, agregar el dispositivo a los grupos y esperar el perfil de
implementación. Los tres primeros pasos deben completarse correctamente; si un dispositivo falla ahí, se marca como **Error** y los demás
dispositivos continúan. Si falla un paso posterior (por ejemplo, un grupo), el problema se muestra en ese paso y el dispositivo termina como
**Requiere atención**.

Cuando todos los dispositivos han terminado y cada uno está **Listo** o **Registrado**, la cola indica **Todos los dispositivos están listos**: reinicie
los dispositivos nuevos y continúe con Autopilot. De lo contrario, indica **Inscripción finalizada con problemas**; abra los dispositivos
que requieren atención, use **Abrir página del dispositivo** para corregir el resto y **Esperar el perfil de nuevo** para esperar otra vez
(el perfil puede tardar más con grupos dinámicos). La importación y las asignaciones son procesos lentos en Microsoft;
es normal que tarden varios minutos. La cola solo se conserva en memoria: vuelve a estar vacía cuando finaliza la sesión de la aplicación,
y los hashes de hardware nunca se escriben en el disco.

Permisos: la importación requiere `DeviceManagementServiceConfig.ReadWrite.All`. Para buscar grupos y unirse a ellos, el inicio de sesión en el navegador
necesita además `Group.Read.All` y `GroupMember.ReadWrite.All`; solo se solicitan cuando activa
**Configuración → Añadir dispositivos nuevos a grupos**, porque requieren el consentimiento del administrador (véase [ENTRA_SETUP.md](ENTRA_SETUP.md)).
El modo de demostración tiene un botón **Usar un hash de hardware de ejemplo (demo)** que agrega a la cola un dispositivo ficticio (usuario Peter Parker,
peter@contoso.com, etiqueta de grupo Bern_DE); púlselo varias veces para poner varios dispositivos en la cola.

<a id="sec-5-3"></a>
### 5.3 Dispositivos inscritos recientemente

La pestaña **Recientes** enumera los dispositivos que se inscribieron en Intune en un período, los más recientes primero. Ayuda a comprobar que los
dispositivos de un lote han llegado realmente, por ejemplo después de reiniciarlos para Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Elija **30 min**, **1 h**, **4 h**, **12 h** o **24 h**, o **Personalizado**, escriba un número entero de horas (1 a 720) y
  pulse **Mostrar**. **Actualizar** (flecha circular) vuelve a cargar la lista.
- Cada dispositivo muestra su nombre, número de serie, usuario, fabricante, modelo, versión del sistema operativo, la hora de inscripción
  (por ejemplo, «hace 5 min») y el estado de cumplimiento (**Conforme**, **No conforme** o **Cumplimiento desconocido**). Si había más dispositivos de los que
  se pudieron leer, un aviso le pide elegir un período más corto.
- Pulse un dispositivo para abrir sus **Detalles del dispositivo** (captura 41): número de serie, hardware, sistema operativo y hora de inscripción de Intune y, de Autopilot, la **Etiqueta de grupo** y el usuario asignado (el usuario principal de Intune si Autopilot no tiene ninguno), además de los **Grupos** de los que el dispositivo es miembro. Si un dispositivo no está registrado en Autopilot, la página lo indica. Para leer los grupos se necesita el permiso de Graph `Group.Read.All` (véase **Configuración → Añadir dispositivos nuevos a grupos**); sin él, la página muestra un aviso y el resto de los detalles.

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
- Los datos de los dispositivos solo se intercambian con Microsoft Graph en el inquilino en el que ha iniciado sesión. El hash de hardware de un dispositivo
  nuevo solo se envía a Microsoft Graph cuando usted inicia la cola de inscripción.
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
| La aplicación de inicio de sesión no está disponible en este inquilino. | La aplicación Microsoft Graph Command Line Tools no está permitida en el inquilino. Consulte a su administrador o utilice el inicio de sesión mediante navegador. |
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
| Estos no son datos de hash de hardware de Get-WindowsAutopilotInfo. / El hash de hardware está incompleto… | El texto no es una parte de código QR ni el CSV del script. Escanee los códigos QR que muestra `-QRCode` o importe el CSV de `-OutputFile`. |
| Las partes escaneadas no encajan entre sí. | Un código está dañado o pertenece a otro dispositivo. Vuelva a escanear la serie desde el principio. |
| Ya hay un dispositivo con el número de serie … registrado en Autopilot. | El dispositivo ya existe. Ábralo en la lista de dispositivos en lugar de inscribirlo de nuevo. |
| El dispositivo … ya está en la cola. | Cada número de serie puede estar una sola vez en la cola. Abra la cola para verlo o quítelo primero. |
| Introduzca un número entero de horas entre 1 y 720. | El período personalizado de la pestaña **Recientes** debe estar entre 1 y 720 horas. |
| Microsoft rechazó el hash de hardware… (código …) | Microsoft rechazó la importación, por ejemplo porque el hash pertenece a otro inquilino. Consulte el código en la documentación de Microsoft. |
| Ha tardado demasiado. Es posible que la importación termine… | Microsoft es lento. Consulte la lista de dispositivos pasados unos minutos. |
| No se pudo agregar el dispositivo al grupo… | El grupo es dinámico, o el inicio de sesión no tiene `GroupMember.ReadWrite.All` (active **Añadir dispositivos nuevos a grupos** en la configuración e inicie sesión de nuevo), o usted no puede modificar este grupo. |
| El objeto de dispositivo de Entra aún no existe… | El registro no ha terminado. Agregue los grupos más tarde en la página del dispositivo o en Entra. |

Si el problema persiste, anote el **ID de solicitud** que se muestra con los errores HTTP y entréguelo a su administrador.
La configuración del registro de aplicación se describe en [ENTRA_SETUP.md](ENTRA_SETUP.md).
