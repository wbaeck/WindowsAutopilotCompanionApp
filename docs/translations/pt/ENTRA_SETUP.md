<a id="top"></a>
# Configuração do Microsoft Entra para o Autopilot Companion

[Original em inglês](../../ENTRA_SETUP.md)

**Histórico do documento**

| Versão | Data | Autor | Alteração |
|---|---|---|---|
| 1.0.0 | 2026-10-24 | Carecon Engineering (AI-assisted) | Versão inicial: métodos de entrada, permissões, credenciais salvas. |
| 1.1.0 | 2026-11-30 | Carecon Engineering (AI-assisted) | Bloqueio do aplicativo, permissão para a pesquisa de aplicativos do Intune, observação sobre a permissão da marca de grupo. Traduzido para 30 idiomas (`translations/`). |
| 1.1.1 | 2026-11-30 | Carecon Engineering (AI-assisted) | Tradução do documento em inglês, versão 1.1.0. |
| 1.2.1 | 2026-12-01 | Carecon Engineering (AI-assisted) | Atualizado para a versão 1.2.0 do guia em inglês (registro de novos dispositivos, permissões de grupo). |

O aplicativo pode se conectar a um locatário de quatro maneiras. Escolha o método em **Configurações → Método de autenticação**.
Os métodos de navegador e de aplicativo corporativo usam o seu próprio registro de aplicativo; os métodos de código e de senha usam o
cliente público integrado e não precisam de IDs.

| Método | Concessão | IDs necessárias | Permissões | Precisa de segredo | MFA / Acesso Condicional |
|---|---|---|---|---|---|
| **Entrada do usuário (navegador)** – recomendada | Código de autorização + PKCE | ID do locatário + ID do aplicativo | Delegadas | Não | Compatível |
| **Entrada do usuário com código (MFA)** | Código do dispositivo | Nenhuma (nome de usuário) | Delegadas | Não | **Compatível** |
| **Nome de usuário e senha** | Senha do proprietário do recurso (ROPC) | Nenhuma (nome de usuário) | Delegadas | Não | Continua como entrada por código quando a MFA é exigida |
| **Aplicativo corporativo (segredo do cliente)** | Credenciais do cliente | ID do locatário + ID do aplicativo | Aplicativo | Sim | n/d (sem usuário) |

<a id="common"></a>
## Etapas comuns

1. Centro de administração do Entra → **Registros de aplicativo** → **Novo registro** (locatário único).
2. Copie a **ID do diretório (locatário)** e a **ID do aplicativo (cliente)** para a página de entrada.

<a id="browser"></a>
## Entrada do usuário (navegador)

- **Autenticação → Adicionar uma plataforma → Aplicativos móveis e de desktop**. Adicione estes URIs de redirecionamento:
  - Android / iOS: `com.carecon.autopilot.companionapp://oauthredirect`
  - Windows: `http://localhost`
- **Permitir fluxos de cliente público**: não é necessário.
- **Permissões de API → Microsoft Graph → Delegadas**: `User.Read`, `User.ReadBasic.All`,
  `DeviceManagementServiceConfig.ReadWrite.All`, `DeviceManagementManagedDevices.Read.All`,
  `DeviceManagementApps.Read.All` (somente para a pesquisa em **Aplicativos**), `Device.Read.All`. Conceda o consentimento do administrador.
- O usuário conectado precisa de uma função do Intune que possa gerenciar dispositivos Windows Autopilot. A mesma função e a
  mesma permissão (`DeviceManagementServiceConfig.ReadWrite.All`) são usadas para ler as marcas de grupo que a
  página do dispositivo oferece na lista suspensa **Marca de grupo** (as marcas de todos os dispositivos Autopilot do locatário) e para
  **registrar novos dispositivos** (importação do hash de hardware com a importação de dispositivos do Autopilot).
- Para adicionar novos dispositivos a grupos na guia **Registrar** (pesquisar grupos, adicionar membros), a entrada também precisa das permissões
  delegadas `Group.Read.All` e `GroupMember.ReadWrite.All`. Adicione-as ao registro de aplicativo, conceda o consentimento
  do administrador e ative **Configurações → Adicionar novos dispositivos a grupos**. A opção vem desativada por padrão, porque a falta
  de consentimento bloqueia a entrada pelo navegador. O usuário conectado precisa ter permissão para alterar a associação dos grupos
  (por exemplo, proprietário do grupo ou uma função como *Administrador de grupos*). Grupos com associação dinâmica não podem receber dispositivos
  diretamente e não são oferecidos.

<a id="code"></a>
## Entrada do usuário com código (MFA)

Use esta opção quando a conta exigir autenticação multifator (MFA). É a forma mais fácil de entrar
com MFA, pois **não precisa de ID do locatário, de ID do aplicativo nem de registro de aplicativo**.

1. Escolha **Configurações → Método de autenticação → Entrada do usuário com código (MFA)** e informe seu nome de usuário
   (`alex@contoso.com`). O locatário é obtido do domínio dele.
2. O aplicativo mostra um código curto e a página da Microsoft (`microsoft.com/devicelogin`). Toque em **Abrir página de
   entrada** ou abra a página em qualquer outro dispositivo (por exemplo, seu smartphone).
3. Informe o código, entre e aprove a MFA. O aplicativo continua sozinho.

Observações:

- O aplicativo entra com o cliente público *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`), como fazia o Windows Autopilot Companion original.
  O locatário deve permitir este aplicativo (*Aplicativos empresariais → Microsoft Intune PowerShell*).
  Se ele não estiver disponível, o aplicativo informa *"O aplicativo de entrada não está disponível neste locatário"*;
  nesse caso, use a entrada pelo navegador com o seu próprio registro de aplicativo.
- O Acesso Condicional pode bloquear o fluxo de código do dispositivo (condição *Fluxos de autenticação*). O aplicativo então mostra
  *"Uma política de Acesso Condicional bloqueou a entrada"*; use a entrada pelo navegador.
- O código é válido por 15 minutos. Cancelar fecha a caixa de diálogo e interrompe a espera.
- Somente páginas HTTPS da Microsoft são exibidas ou abertas. Nenhuma senha é digitada no aplicativo.
- Com **Salvar credenciais**, somente o nome de usuário é armazenado.

<a id="password"></a>
## Nome de usuário e senha

Somente para locatários de teste ou contas de serviço isentas de MFA. A Microsoft desaconselha este fluxo.

**Se a conta exigir MFA, o aplicativo continua automaticamente com a entrada por código acima**, de modo que contas
com MFA ainda possam entrar.

**Não é necessário registro de aplicativo, ID do locatário nem ID do aplicativo.** O aplicativo faz o que o Windows Autopilot
Companion original fazia:

- O locatário é obtido do domínio do nome de usuário (`alex@contoso.com` → `contoso.com`).
- O aplicativo entra com o cliente público *Microsoft Intune PowerShell*
  (`d1ddf0e4-d672-4dae-b554-9d5bdfd93547`) e solicita as permissões que foram consentidas para ele
  (`https://graph.microsoft.com/.default`). Para usar outro cliente público, compile com
  `--dart-define=PUBLIC_CLIENT_ID=<app id>`. O registro de novos dispositivos em grupos só funciona quando as permissões de grupo
  acima têm consentimento para esse cliente.
- O locatário deve permitir esse aplicativo (consentimento do usuário ou do administrador para o aplicativo empresarial Intune PowerShell) e
  o usuário precisa de uma função do Intune que possa gerenciar dispositivos Windows Autopilot.
- A conta não deve exigir MFA, uma chave de acesso (passkey) nem uma política de Acesso Condicional que bloqueie este fluxo.
  Caso contrário, o aplicativo mostra *"Esta conta exige autenticação multifator"* ou
  *"Uma política de Acesso Condicional bloqueou a entrada"*. Nesse caso, use a entrada pelo navegador.
- Contas de convidado: use a entrada pelo navegador ou entre com o nome de usuário do locatário de destino.

<a id="enterprise"></a>
## Aplicativo corporativo (segredo do cliente)

O aplicativo atua como o próprio registro de aplicativo, sem um usuário conectado.

- **Certificados e segredos → Novo segredo do cliente**. Informe no aplicativo o **valor** do segredo (não a ID do segredo).
  Defina uma validade curta e troque o segredo regularmente.
- **Permissões de API → Microsoft Graph → Aplicativo**: `DeviceManagementServiceConfig.ReadWrite.All`,
  `DeviceManagementManagedDevices.Read.All`, `DeviceManagementApps.Read.All` (somente para a pesquisa em **Aplicativos**),
  `Device.Read.All`, `User.Read.All` e, para adicionar novos dispositivos a grupos, `Group.Read.All` e
  `GroupMember.ReadWrite.All`. Conceda o consentimento do administrador.
- Use um registro dedicado com o mínimo de privilégios. O segredo concede acesso a todo o locatário a
  quem o possuir.
- O aplicativo solicita o escopo `https://graph.microsoft.com/.default`, portanto se aplicam exatamente as permissões de
  aplicativo concedidas.

<a id="credentials"></a>
## Salvar credenciais

Por padrão, nada de secreto é armazenado. Em **Configurações → Credenciais**, você pode ativar
**Salvar credenciais neste dispositivo**:

- Nome de usuário, senha e segredo do cliente são gravados no armazenamento do sistema operacional após uma
  entrada bem-sucedida: Keychain (iOS), criptografia baseada em Keystore (Android), Credential Manager (Windows).
- Eles nunca são armazenados em preferências, logs ou backups (o backup do Android está desativado).
- Desativar a opção, **Excluir credenciais salvas** e **Limpar configuração** na página de entrada
  os excluem. Os tokens permanecem sempre na memória e são descartados quando a sessão do aplicativo termina.
- A entrada pelo navegador nunca armazena uma senha; a Microsoft mantém essa sessão.

<a id="app-lock"></a>
### Proteger as credenciais salvas com o bloqueio do aplicativo

As credenciais salvas são armazenadas com criptografia, mas podem ser lidas por qualquer pessoa que consiga abrir o aplicativo em um dispositivo desbloqueado.
Em dispositivos compartilhados ou móveis, ative **Configurações → Proteção do aplicativo → Desbloquear com biometria**:

- O aplicativo só é aberto depois que o sistema operacional verificar o usuário por impressão digital, rosto ou PIN do dispositivo
  (BiometricPrompt no Android, Face ID / Touch ID no iOS, Windows Hello no Windows). O aplicativo nunca recebe
  dados biométricos.
- Após uma inicialização a frio, o conteúdo do aplicativo, e com ele as credenciais salvas, nem sequer é carregado antes do desbloqueio.
- O bloqueio é acionado novamente após o tempo escolhido em segundo plano (imediatamente, 1, 5 ou 15 minutos). A entrada no
  navegador, a solicitação de permissão da câmera e o seletor de imagens não o acionam.
- Ativar ou desativar o bloqueio exige uma verificação bem-sucedida. **Não consegue desbloquear? Redefinir o aplicativo** na tela de bloqueio exclui
  as credenciais salvas, as IDs salvas e a configuração do bloqueio, em vez de contornar o bloqueio.
- A configuração do bloqueio é uma preferência normal do aplicativo: ela protege contra acesso casual, não contra um dispositivo com root ou
  jailbreak. Para isso, use o gerenciamento de dispositivos (conformidade do Intune, política de PIN do dispositivo).
- Dica para Intune/MDM: uma política de PIN do dispositivo ou de biometria é um pré-requisito. Sem um bloqueio de tela, o aplicativo se recusa a
  ativar o bloqueio.

<a id="errors"></a>
## Mensagens de erro

| Mensagem | Causa típica |
|---|---|
| Nome de usuário ou senha inválidos | Credenciais incorretas (AADSTS50126) |
| Exige autenticação multifator | MFA imposta (AADSTS50076/50079): use a entrada pelo navegador |
| O Acesso Condicional bloqueou a entrada | AADSTS53003 e relacionados |
| Falta o consentimento do administrador | AADSTS65001: conceda o consentimento do administrador |
| O segredo do cliente é inválido / expirou | AADSTS7000215 / 7000222: informe o valor do segredo ou crie um novo |
| ID do aplicativo não encontrada neste locatário | AADSTS700016: verifique a ID do cliente e o locatário |
| Habilite "Permitir fluxos de cliente público" | AADSTS7000218: o cliente público do locatário não permite nome de usuário e senha |
| Não foi possível adicionar o dispositivo ao grupo | O grupo é dinâmico, ou `GroupMember.ReadWrite.All` não foi concedida / não foi solicitada (opção nas configurações), ou o usuário não pode alterar o grupo |
