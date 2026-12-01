<a id="entra-setup"></a>
# Configuración de Microsoft Entra para Autopilot Companion

Original en inglés: [ENTRA_SETUP.md](../../ENTRA_SETUP.md)

**Historial del documento**

| Versión | Fecha | Autor | Cambio |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Wolfgang Bäck                     | Versión inicial: métodos de inicio de sesión, permisos, credenciales guardadas. |
| 1.1.0 | 2026-11-30 | Wolfgang Bäck                     | Bloqueo de la aplicación, permiso de búsqueda de aplicaciones de Intune, nota sobre el permiso de la etiqueta de grupo. Traducida a 30 idiomas (`translations/`). |
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Traducción de la guía en inglés, versión 1.1.0. |
| 1.2.1 | 2026-12-01 | Wolfgang Bäck                     | Actualizada para la versión 1.2.0 de la guía en inglés (inscripción de dispositivos nuevos, permisos de grupo). |

La aplicación puede conectarse a un inquilino de cuatro maneras. Elija el método en **Configuración → Método de autenticación**.
Los métodos de navegador y de aplicación empresarial utilizan su propio registro de aplicación; los métodos de código y de contraseña utilizan el
cliente público integrado y no necesitan ningún ID.

| Método | Concesión | ID necesarios | Permisos | Necesita un secreto | MFA / Conditional Access |
|---|---|---|---|---|---|
| **Inicio de sesión de usuario (navegador)** – recomendado | Código de autorización + PKCE | Inquilino + ID de aplicación | Delegados | No | Compatible |
| **Inicio de sesión de usuario con código (MFA)** | Código de dispositivo | Ninguno (nombre de usuario) | Delegados | No | **Compatible** |
| **Nombre de usuario y contraseña** | Contraseña del propietario del recurso (ROPC) | Ninguno (nombre de usuario) | Delegados | No | Continúa como inicio de sesión con código cuando se requiere MFA |
| **Aplicación empresarial (secreto de cliente)** | Credenciales de cliente | Inquilino + ID de aplicación | Aplicación | Sí | n. a. (sin usuario) |

<a id="common-steps"></a>
## Pasos comunes

1. Centro de administración de Entra → **Registros de aplicaciones** → **Nuevo registro** (inquilino único).
2. Copie el **ID de directorio (inquilino)** y el **ID de aplicación (cliente)** en la página de inicio de sesión.

<a id="browser"></a>
## Inicio de sesión de usuario (navegador)

- **Autenticación → Agregar una plataforma → Aplicaciones móviles y de escritorio**. Agregue estos URI de redirección:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Permitir flujos de cliente público**: no es necesario.
- **Permisos de API → Microsoft Graph → Delegados**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (solo para la búsqueda de **Aplicaciones**), `Device.Read.All`. Conceda el consentimiento del administrador.
- El usuario que ha iniciado sesión necesita un rol de Intune que pueda administrar dispositivos Windows Autopilot. El mismo rol y el
  mismo permiso (`DeviceManagementServiceConfig.ReadWrite.All`) se utilizan para leer las etiquetas de grupo que la
  página del dispositivo ofrece en su lista desplegable **Etiqueta de grupo** (las etiquetas de todos los dispositivos Autopilot del inquilino) y para
  **inscribir dispositivos nuevos** (importación del hash de hardware con la importación de dispositivos de Autopilot).
- Para añadir dispositivos nuevos a grupos en la pestaña **Inscribir** (buscar grupos, añadir miembros), el inicio de sesión necesita además los
  permisos delegados `Group.Read.All` y `GroupMember.ReadWrite.All`. Añádalos al registro de aplicación, conceda el consentimiento
  del administrador y active **Configuración → Añadir dispositivos nuevos a grupos**. El interruptor está desactivado de forma predeterminada porque la falta de
  consentimiento bloquea el inicio de sesión en el navegador. El usuario que ha iniciado sesión debe poder modificar la pertenencia a los grupos
  (por ejemplo, propietario del grupo o un rol como *Administrador de grupos*). Los grupos con pertenencia dinámica no pueden recibir dispositivos
  directamente y no se ofrecen.

<a id="device-code"></a>
## Inicio de sesión de usuario con código (MFA)

Utilícelo cuando la cuenta requiera autenticación multifactor (MFA). Es la forma más sencilla de iniciar sesión
con MFA porque **no necesita ID de inquilino, ID de aplicación ni registro de aplicación**.

1. Elija **Configuración → Método de autenticación → Inicio de sesión de usuario con código (MFA)** e introduzca su nombre de usuario
   (`alex@contoso.com`). El inquilino se obtiene de su dominio.
2. La aplicación muestra un código corto y la página de Microsoft (`microsoft.com/devicelogin`). Pulse **Abrir página de inicio de
   sesión**, o abra la página en cualquier otro dispositivo (por ejemplo, su teléfono).
3. Introduzca el código, inicie sesión y apruebe la MFA. La aplicación continúa por sí sola.

Notas:

- La aplicación inicia sesión con el cliente público *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`), como hacía el Windows Autopilot Companion original.
  El inquilino debe permitir esta aplicación (*Aplicaciones empresariales → Microsoft Intune PowerShell*).
  Si no está disponible, la aplicación indica *"La aplicación de inicio de sesión no está disponible en este inquilino"*;
  en ese caso, utilice el inicio de sesión mediante navegador con su propio registro de aplicación.
- Conditional Access puede bloquear el flujo de código de dispositivo (condición *Flujos de autenticación*). Entonces la aplicación muestra
  *"Una directiva de Conditional Access bloqueó el inicio de sesión"*; utilice el inicio de sesión mediante navegador.
- El código es válido durante 15 minutos. Cancelar cierra el cuadro de diálogo y detiene la espera.
- Solo se muestran o se abren páginas HTTPS de Microsoft. En la aplicación no se introduce ninguna contraseña.
- Con **Guardar credenciales** solo se almacena el nombre de usuario.

<a id="password"></a>
## Nombre de usuario y contraseña

Solo para inquilinos de prueba o cuentas de servicio exentas de MFA. Microsoft desaconseja este flujo.

**Si la cuenta requiere MFA, la aplicación continúa automáticamente con el inicio de sesión con código descrito arriba**, de modo que las cuentas
con MFA también pueden iniciar sesión.

**No se necesita registro de aplicación, ID de inquilino ni ID de aplicación.** La aplicación hace lo mismo que el Windows Autopilot
Companion original:

- El inquilino se obtiene del dominio del nombre de usuario (`alex@contoso.com` → `contoso.com`).
- La aplicación inicia sesión con el cliente público *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`) y solicita los permisos que tienen consentimiento para él
  (`https://graph.microsoft.com/.default`). Para usar otro cliente público, compile con
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. La inscripción de dispositivos nuevos en grupos solo funciona si los permisos de grupo
  anteriores tienen consentimiento para ese cliente.
- El inquilino debe permitir esa aplicación (consentimiento del usuario o del administrador para la aplicación empresarial Intune PowerShell) y
  el usuario necesita un rol de Intune que pueda administrar dispositivos Windows Autopilot.
- La cuenta no debe requerir MFA, una clave de acceso (passkey) ni una directiva de Conditional Access que bloquee este flujo.
  De lo contrario, la aplicación muestra *"Esta cuenta requiere autenticación multifactor"* o
  *"Una directiva de Conditional Access bloqueó el inicio de sesión"*. En ese caso, utilice el inicio de sesión mediante navegador.
- Cuentas de invitado: utilice el inicio de sesión mediante navegador o inicie sesión con el nombre de usuario del inquilino de destino.

<a id="enterprise-app"></a>
## Aplicación empresarial (secreto de cliente)

La aplicación actúa como el propio registro de aplicación, sin un usuario que haya iniciado sesión.

- **Certificados y secretos → Nuevo secreto de cliente**. Introduzca en la aplicación el **valor** del secreto (no el ID del secreto).
  Establezca una caducidad corta y rótelo con regularidad.
- **Permisos de API → Microsoft Graph → Aplicación**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (solo para la búsqueda de **Aplicaciones**),
  `Device.Read.All`, `User.Read.All` y, para añadir dispositivos nuevos a grupos, `Group.Read.All` y
  `GroupMember.ReadWrite.All`. Conceda el consentimiento del administrador.
- Utilice un registro dedicado con los privilegios mínimos. El secreto concede acceso a todo el inquilino a
  cualquiera que lo posea.
- La aplicación solicita el ámbito `https://graph.microsoft.com/.default`, por lo que se aplican exactamente los permisos de
  aplicación concedidos.

<a id="saving-credentials"></a>
## Guardar credenciales

De forma predeterminada no se almacena nada secreto. En **Configuración → Credenciales** puede activar
**Guardar credenciales en este dispositivo**:

- El nombre de usuario, la contraseña y el secreto de cliente se escriben en el almacén del sistema operativo tras un
  inicio de sesión correcto: Keychain (iOS), cifrado respaldado por Keystore (Android), Credential Manager (Windows).
- Nunca se almacenan en preferencias, registros ni copias de seguridad (la copia de seguridad de Android está desactivada).
- Desactivar la opción, **Eliminar credenciales guardadas** y **Borrar configuración** en la página de inicio de sesión
  las eliminan. Los tokens permanecen siempre en memoria y se descartan cuando finaliza la sesión de la aplicación.
- El inicio de sesión mediante navegador nunca almacena una contraseña; Microsoft mantiene esa sesión.

<a id="app-lock"></a>
### Proteger las credenciales guardadas con el bloqueo de la aplicación

Las credenciales guardadas se almacenan cifradas, pero las puede leer cualquiera que pueda abrir la aplicación en un dispositivo desbloqueado.
Para dispositivos compartidos o móviles, active **Configuración → Protección de la aplicación → Desbloquear con biometría**:

- La aplicación solo se abre después de que el sistema operativo haya verificado al usuario con huella digital, rostro o el PIN del dispositivo
  (BiometricPrompt en Android, Face ID / Touch ID en iOS, Windows Hello en Windows). La aplicación nunca recibe
  datos biométricos.
- Tras un inicio en frío, el contenido de la aplicación, y con él las credenciales guardadas, ni siquiera se carga antes del desbloqueo.
- El bloqueo se activa de nuevo después del tiempo elegido en segundo plano (inmediatamente, 1, 5 o 15 minutos). El inicio de sesión en el
  navegador, el mensaje de permiso de la cámara y el selector de imágenes no lo activan.
- Activar o desactivar el bloqueo requiere una comprobación correcta. **¿No puede desbloquear? Restablecer la aplicación** en la pantalla de bloqueo elimina
  las credenciales guardadas, los ID guardados y el ajuste de bloqueo en lugar de eludir el bloqueo.
- El ajuste de bloqueo es una preferencia normal de la aplicación: protege contra el acceso casual, no contra un dispositivo con acceso root o
  con jailbreak. Para eso, utilice la administración de dispositivos (cumplimiento de Intune, directiva de PIN del dispositivo).
- Consejo para Intune/MDM: una directiva de PIN del dispositivo o de biometría es un requisito previo. Sin un bloqueo de pantalla, la aplicación se niega a
  activar el bloqueo.

<a id="error-messages"></a>
## Mensajes de error

| Mensaje | Causa típica |
|---|---|
| Nombre de usuario o contraseña no válidos | Credenciales incorrectas (AADSTS50126) |
| Requiere autenticación multifactor | MFA obligatoria (AADSTS50076/50079): utilice el inicio de sesión mediante navegador |
| Conditional Access bloqueó el inicio de sesión | AADSTS53003 y relacionados |
| Falta el consentimiento del administrador | AADSTS65001: conceda el consentimiento del administrador |
| El secreto de cliente no es válido / ha caducado | AADSTS7000215 / 7000222: introduzca el valor del secreto o cree uno nuevo |
| ID de aplicación no encontrado en este inquilino | AADSTS700016: compruebe el ID de cliente y el inquilino |
| Habilite "Permitir flujos de cliente público" | AADSTS7000218: el cliente público del inquilino no permite nombre de usuario y contraseña |
| No se pudo agregar el dispositivo al grupo | El grupo es dinámico, o `GroupMember.ReadWrite.All` no está concedido / no se solicita (interruptor de la configuración), o el usuario no puede modificar el grupo |
