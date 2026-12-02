<a id="top"></a>
# Autopilot Companion – Manual do Usuário

| | |
|---|---|
| **Produto** | Autopilot Companion App (Android, iOS, Windows) |
| **Versão** | 1.1.0 |
| **Idiomas** | 30 idiomas, consulte [Idioma](#sec-9) e as [traduções](../README.md) |
| **Original em inglês** | [USER_MANUAL.md](../../USER_MANUAL.md) |
| **Todos os idiomas** | [README.md](../README.md) |

**Histórico do documento**

| Versão | Data | Autor | Alteração |
|---|---|---|---|
| 1.0.0 | 2026-11-30 | Wolfgang Bäck                     | Tradução do manual em inglês, versão 1.5.0. |
| 1.6.0 | 2026-12-01 | Wolfgang Bäck                     | Fila de registro: escanear vários dispositivos, iniciá-los juntos, status por dispositivo, pular a espera, remover dispositivos (seção 5.2, capturas de tela 33–38); nova guia Recentes com os dispositivos registrados nos últimos 30 minutos a 24 horas ou em horas personalizadas (seção 5.3, capturas de tela 39–40); usuário de demonstração Peter Parker (peter@contoso.com) e marca de grupo Bern_DE. |
| 1.7.0 | 2026-12-01 | Wolfgang Bäck                     | Guia Recentes: toque em um dispositivo para ver sua marca de grupo, o usuário atribuído e os grupos (seção 5.3, captura de tela 41); manual em inglês versão 1.7.0. |
| 1.9.0 | 2026-12-01 | Wolfgang Bäck                     | Scanner para os códigos QR rotativos: visão geral das partes, partes que faltam, duração de uma rodada, recomeçar, captura automática no Windows (seção 5.2); manual em inglês versão 1.9.0. |
| 1.10.0 | 2026-12-02 | Wolfgang Bäck                     | A entrada pelo navegador precisa apenas do nome de usuário; o registro de aplicativo próprio é uma seção opcional (seção 3.1); manual em inglês versão 1.11.0. |
As capturas de tela mostram a interface em inglês em um smartphone, salvo indicação em contrário. Elas são geradas
pelo próprio aplicativo (`tool/generate_manual_screenshots.ps1`), portanto correspondem à versão atual.

As capturas de tela mostram a interface em inglês; os nomes de botões e campos no texto são dados em português do Brasil, como no aplicativo.

---

<a id="sec-contents"></a>
## Conteúdo

1. [O que o aplicativo faz](#sec-1)
2. [Instalação](#sec-2)
3. [Entrar](#sec-3)
4. [Configurações](#sec-4)
5. [Workspace](#sec-5)
6. [Escanear um código](#sec-6)
7. [Configurar um dispositivo](#sec-7)
8. [Modo de demonstração](#sec-8)
9. [Idioma](#sec-9)
10. [Privacidade e segurança](#sec-10)
11. [Solução de problemas](#sec-11)

---

<a id="sec-1"></a>
## 1. O que o aplicativo faz

O Autopilot Companion ajuda a equipe de TI a preparar dispositivos Windows durante o **pré-provisionamento do Windows Autopilot
(White Glove)**. Você identifica um dispositivo pelo código QR, pelo código de barras ou pelo número de série e, em seguida, no Microsoft
Intune / Autopilot:

- altera o **nome planejado do dispositivo** (nome do computador),
- altera a **marca de grupo**,
- **atribui ou remove o usuário do Autopilot**,
- consulta o estado somente leitura do dispositivo no **Intune e no Entra ID**.

O aplicativo nunca inicia uma implantação, uma restauração (reseal) nem uma reinicialização, e um código escaneado nunca altera nada por conta própria.
Toda alteração precisa da sua confirmação.

**Você precisa de**

- Uma conta corporativa Microsoft no locatário proprietário dos dispositivos, com uma função do Intune que possa gerenciar
  dispositivos Windows Autopilot.
- Para o método de entrada por aplicativo corporativo: a ID do locatário e a ID do aplicativo (cliente) de um registro
  de aplicativo (consulte [ENTRA_SETUP.md](ENTRA_SETUP.md)). As entradas do usuário (navegador, código, senha) não
  precisam de nenhuma das duas.

**Comparação com os dois aplicativos nos quais este se baseia**

O aplicativo é o sucessor do aplicativo de exemplo Xamarin arquivado
[Windows Autopilot Companion](https://github.com/microsoft/WindowsAutopilotCompanion) da Microsoft e incorpora
as funções do
[Power Apps companion](https://mikemdm.de/2024/03/17/update-autopilot-companion-based-on-power-apps/)
do Mike’s MDM Blog. “–” significa que a função não é descrita nessa fonte.

| Função | Exemplo da Microsoft | Power Apps companion | Este aplicativo |
|---|:---:|:---:|:---:|
| Entrar no seu próprio locatário | ✔ | ✔ | ✔ (4 métodos, MFA) |
| Trabalhar em outro locatário (convidado / parceiro) | ✔ (ID do locatário) | – | ✔ |
| Pesquisar dispositivos pelo número de série | ✔ | ✔ | ✔ |
| Escanear o código QR de pré-provisionamento | ✔ | ✔ | ✔ |
| Escanear o código de barras do número de série | – | ✔ | ✔ (também etiquetas com nome do dispositivo) |
| Alterar a marca de grupo | ✔ | ✔ | ✔ |
| Escolher a marca de grupo em uma lista | – | ✔ | ✔ (lista suspensa das marcas usadas no Intune, novas marcas com confirmação, [7.1](#sec-7-1)) |
| Alterar o nome planejado do dispositivo | ✔ | – | ✔ |
| Atribuir, alterar ou remover o usuário | ✔ | ✔ | ✔ |
| Mostrar detalhes do dispositivo no Intune / Entra | – | ✔ | ✔ |
| Pesquisar um aplicativo do Intune pela ID (solução de problemas da ESP) | – | ✔ | ✔ ([5.1](#sec-5-1)), também pelo nome |
| Registrar um novo dispositivo (hash de hardware) com marca de grupo, usuário e grupos | somente o script `Get-WindowsAutopilotInfo -Online` | – | ✔ ([5.2](#sec-5-2)), por códigos QR, aguarda até a conclusão |
| Android, iOS e Windows com uma única base de código | Xamarin (sem suporte) | Power Apps | ✔ Flutter |
| Bloqueio do aplicativo, 30 idiomas, demonstração offline | – | – | ✔ |

<a id="sec-2"></a>
## 2. Instalação

| Plataforma | Como |
|---|---|
| **Windows 10/11 (x64)** | Execute `AutopilotCompanion-1.1.0-Windows-x64-Setup.exe` ou descompacte `AutopilotCompanion-1.1.0-Windows-x64.zip` e inicie `autopilot_companion.exe`. |
| **Android 7.0+** | Copie `AutopilotCompanion-1.1.0-Android-arm64-v8a.apk` para o smartphone, abra-o e permita “Instalar apps desconhecidos” para o seu gerenciador de arquivos. Permita a câmera quando o scanner solicitar. |
| **iOS** | Compilado com o Xcode em um Mac e distribuído pelo TestFlight ou pela App Store. |

Os arquivos estão na pasta `dist`, junto com `SHA256SUMS.txt` para verificar os downloads.

<a id="sec-3"></a>
## 3. Entrar

A página de entrada solicita os dados do método selecionado. **Explorar demonstração offline** funciona sem uma
conta Microsoft ([modo de demonstração](#sec-8)). Os dois botões no canto superior direito alternam o
[idioma](#sec-9) e abrem as [configurações](#sec-4).

| 1. Navegador (recomendado) | 2. Código (MFA) |
|:---:|:---:|
| <img src="../../screenshots/manual/en/01_login_browser.png" width="280"> | <img src="../../screenshots/manual/en/02_login_code.png" width="280"> |
| **3. Nome de usuário e senha** | **4. Aplicativo corporativo** |
| <img src="../../screenshots/manual/en/03_login_password.png" width="280"> | <img src="../../screenshots/manual/en/04_login_enterprise.png" width="280"> |

A linha **Autenticação: …** mostra o método atual. **Alterar** abre as configurações.

O cartão começa com o título **Aplicativo Companion para Microsoft Intune Autopilot**. No final, **Baseado em** leva ao
aplicativo de exemplo da Microsoft e ao Power Apps companion nos quais este aplicativo se baseia (eles abrem no navegador). Este é um
aplicativo independente da Carecon e não tem afiliação com a Microsoft.

<a id="sec-3-1"></a>
### 3.1 Entrada do usuário (navegador) – recomendada

Compatível com MFA e Acesso Condicional. **Não é necessária ID do locatário nem ID do aplicativo.**

1. Informe seu **Nome de usuário (UPN)**, por exemplo `alex@contoso.com`. O locatário é obtido do domínio.
2. Toque em **Entrar com a Microsoft**. A página da Microsoft é aberta no navegador com seu nome preenchido; informe sua
   senha e aprove a MFA.
3. O navegador retorna ao aplicativo, que abre o workspace.

A primeira entrada em um locatário precisa de consentimento do administrador uma vez; consulte
[Configuração do Entra](ENTRA_SETUP.md). Somente se sua organização bloquear o cliente integrado da Microsoft: abra
**Registro de aplicativo próprio (opcional)** e informe a **ID do diretório (locatário)** e a **ID do aplicativo
(cliente)** do seu registro de aplicativo. Essas IDs são lembradas neste dispositivo (elas não são secretas); **Limpar
configuração** as remove.

<a id="sec-3-2"></a>
### 3.2 Entrada do usuário com código (MFA)

A forma mais fácil para contas com MFA. **Não são necessárias a ID do locatário nem a ID do aplicativo.**

1. Informe seu **Nome de usuário (UPN)**, por exemplo `alex@contoso.com`, e toque em **Entrar com código**.
2. Uma caixa de diálogo mostra um código curto e a página da Microsoft.
3. Toque em **Abrir página de entrada** ou abra a página em outro dispositivo, por exemplo no seu smartphone. Informe o código, entre e
   aprove a MFA. **Copiar código** coloca o código na área de transferência.
4. O aplicativo entra sozinho assim que você terminar. **Cancelar** interrompe a espera. O código é válido por 15 minutos.

<img src="../../screenshots/manual/en/11_device_code_dialog.png" width="280">

<a id="sec-3-3"></a>
### 3.3 Nome de usuário e senha

Para locatários de teste e contas sem MFA. **Não são necessárias a ID do locatário nem a ID do aplicativo.**

1. Informe o **Nome de usuário (UPN)** (`name@company.com`) e a **Senha**. O ícone de olho mostra ou oculta a senha.
2. Toque em **Entrar com a Microsoft**.

**Se a conta exigir MFA, o aplicativo continua automaticamente com a entrada por código** e explica o motivo:

<img src="../../screenshots/manual/en/12_mfa_fallback_dialog.png" width="280">

A Microsoft desaconselha senhas em aplicativos. O Acesso Condicional pode bloquear este método; nesse caso, use a entrada pelo navegador.

<a id="sec-3-4"></a>
### 3.4 Aplicativo corporativo (segredo do cliente)

O aplicativo atua como o próprio registro de aplicativo, sem um usuário conectado.

1. Informe a **ID do locatário**, a **ID do aplicativo (cliente)** e o **valor do segredo do cliente** (não a ID do segredo).
2. Toque em **Conectar com aplicativo corporativo**.

Use um registro dedicado com privilégios mínimos e troque o segredo regularmente.

<a id="sec-3-5"></a>
### 3.5 Erros de entrada

Campos ausentes ou incorretos são marcados antes que qualquer coisa seja enviada à Microsoft.

<img src="../../screenshots/manual/en/06_login_validation.png" width="280">

Em um desktop ou tablet, a página mostra um painel adicional ao lado do formulário:

<img src="../../screenshots/manual/en/05_login_desktop.png" width="640">

<a id="sec-4"></a>
## 4. Configurações

Abra as configurações com o ícone de engrenagem na página de entrada (ou **Alterar** na linha *Autenticação*).

<img src="../../screenshots/manual/en/08_settings.png" width="280"> <img src="../../screenshots/manual/en/09_settings_password.png" width="280">

**Método de autenticação** – selecione um dos quatro métodos. A escolha é salva imediatamente e usada pela
página de entrada. Alguns métodos mostram uma dica, por exemplo que a Microsoft desaconselha senhas. Com a entrada pelo navegador,
a opção **Adicionar novos dispositivos a grupos** também solicita as permissões `Group.Read.All` e
`GroupMember.ReadWrite.All` (exige o consentimento do administrador; desativada por padrão, para que as entradas existentes continuem funcionando).

**Credenciais**

- **Salvar credenciais neste dispositivo** vem **desativado por padrão**. Quando está ativado e uma entrada foi bem-sucedida, o aplicativo
  armazena seu nome de usuário, senha ou segredo do cliente com criptografia no armazenamento de chaves do sistema (Keychain no iOS,
  Keystore no Android, Credential Manager no Windows). Eles são preenchidos novamente na próxima inicialização.
- Com a entrada por código, somente o nome de usuário é armazenado. A entrada pelo navegador nunca armazena uma senha.
- **Excluir credenciais salvas** remove tudo. Desativar a opção também exclui os dados.

**Idioma** – escolha o idioma do aplicativo (consulte [Idioma](#sec-9)).

<a id="sec-4-1"></a>
### 4.1 Proteção do aplicativo (desbloqueio biométrico)

Você pode exigir uma impressão digital, o reconhecimento facial ou o PIN do dispositivo toda vez que o aplicativo for aberto. As credenciais salvas
permanecem, assim, protegidas pela identidade do seu dispositivo, mesmo que outra pessoa esteja com o smartphone ou o PC desbloqueado.

<img src="../../screenshots/manual/en/23_settings_app_lock.png" width="280"> <img src="../../screenshots/manual/en/24_lock_screen.png" width="280"> <img src="../../screenshots/manual/en/25_lock_reset.png" width="280">

1. Abra **Configurações → Proteção do aplicativo** e ative **Desbloquear com biometria**. O sistema pede que você confirme
   sua identidade uma vez. Para **desativar** o bloqueio, é necessária a mesma confirmação.
2. Escolha **Bloquear o aplicativo**: *Imediatamente ao sair do aplicativo*, *Após 1 minuto* (padrão), *Após 5 minutos* ou
   *Após 15 minutos*. O aplicativo é bloqueado novamente quando você retorna após esse tempo.
3. Com o bloqueio ativado, o aplicativo inicia com a **tela de bloqueio**. A solicitação do sistema aparece sozinha; toque em **Desbloquear**
   para exibi-la novamente. Nada do aplicativo, incluindo as credenciais salvas, é carregado antes de você desbloquear.
4. No Android e no iOS, o conteúdo do aplicativo fica oculto enquanto ele está em segundo plano ou no seletor de aplicativos.
   No Windows, o aplicativo é bloqueado quando permanece minimizado por mais tempo que o definido.

Observações:

- O bloqueio funciona com **Face ID / Touch ID** (iOS), **impressão digital / rosto / PIN / padrão** (Android) e
  **Windows Hello** (Windows). O PIN ou a senha do dispositivo é sempre aceito como alternativa, portanto um sensor com defeito nunca
  deixa você sem acesso. Se o dispositivo não tiver bloqueio de tela nem biometria configurados, a chave exibe uma mensagem.
- O aplicativo nunca vê nem armazena dados biométricos. A verificação é feita pelo sistema operacional.
- Entrar, a solicitação de permissão da câmera e o seletor de imagens não acionam o bloqueio.
- Se você não conseguir mais desbloquear o aplicativo (por exemplo, o bloqueio de tela do dispositivo foi removido), toque em
  **Não consegue desbloquear? Redefinir o aplicativo** na tela de bloqueio. Após uma confirmação, isso **exclui** as credenciais salvas, as IDs de
  locatário e de aplicativo salvas e a configuração do bloqueio. Nunca as abre. O idioma e o método de entrada são mantidos.
- O bloqueio protege contra acesso casual. Ele não protege contra um dispositivo com root ou jailbreak.
- Dica: ao ativar **Salvar credenciais**, a página de configurações lembra você de ativar também o bloqueio do aplicativo.

<a id="sec-5"></a>
## 5. Workspace

Após a entrada, o workspace mostra os dispositivos Autopilot do seu locatário.

<img src="../../screenshots/manual/en/13_workspace_home.png" width="280"> <img src="../../screenshots/manual/en/14_workspace_devices.png" width="280">

- **Cabeçalho**: menu de idioma, aviso de privacidade e **Encerrar sessão do aplicativo** (o ícone de seta). Encerrar a sessão
  exclui os tokens da memória. Isso **não** desconecta você do Windows nem da sua conta Microsoft no navegador.
- **Escanear código do dispositivo** inicia o [scanner](#sec-6).
- **Dispositivos Autopilot**: toque em um dispositivo para [configurá-lo](#sec-7). **Recarregar dispositivos** (seta
  circular) ou puxe a lista para baixo para atualizá-la. **Carregar mais dispositivos** carrega a próxima página.
- **Pesquisar número de série**: digite parte do número de série e pressione a seta ou Enter.

<img src="../../screenshots/manual/en/15_workspace_search.png" width="280">

O workspace tem cinco guias: **Workspace** (dispositivos), **Registrar** (novos dispositivos, veja [5.2](#sec-5-2)),
**Recentes** (dispositivos registrados recentemente, veja [5.3](#sec-5-3)), **Aplicativos** (pesquisa de aplicativos, veja abaixo) e **Conexão**.

<a id="sec-5-1"></a>
### 5.1 Aplicativos: pesquisar um aplicativo do Intune

A guia **Aplicativos** responde à pergunta “qual aplicativo está por trás desta ID?”. O log da Intune Management Extension e a solução de problemas da
Enrollment Status Page (ESP) citam os aplicativos somente pela ID, por exemplo quando um aplicativo falha ao ser instalado
durante o Autopilot.

<img src="../../screenshots/manual/en/26_apps_lookup.png" width="280"> <img src="../../screenshots/manual/en/27_apps_results.png" width="280">

1. Digite ou cole uma **ID do aplicativo** (GUID) ou parte do **nome do aplicativo** ou do editor. O ícone de área de transferência cola o texto
   e pesquisa imediatamente. Se você colar uma linha inteira de log, o primeiro GUID nela será usado.
2. Toque na seta ou pressione Enter. Uma ID mostra esse único aplicativo. Um nome mostra até 50 aplicativos correspondentes, classificados por nome.
3. Cada resultado mostra o nome, o editor, o tipo (por exemplo `win32LobApp`), se está atribuído, seu estado, a
   ID do aplicativo (selecione o texto ou toque em **Copiar ID do aplicativo**), as datas e o início da descrição.

A pesquisa é somente leitura. Ela precisa da permissão do Intune para ler aplicativos
(`DeviceManagementApps.Read.All`, consulte [ENTRA_SETUP.md](ENTRA_SETUP.md)). O modo de demonstração tem três aplicativos fictícios,
por exemplo a ID `aaaaaaaa-1111-4111-8111-aaaaaaaaaaaa`.

A guia **Conexão** mostra o locatário, a conta e o que o aplicativo pode e não pode fazer:

<img src="../../screenshots/manual/en/16_workspace_connection.png" width="280">

Em uma tela larga, as guias passam para uma barra lateral:

<img src="../../screenshots/manual/en/17_workspace_desktop.png" width="640">

<a id="sec-5-2"></a>
### 5.2 Registrar novos dispositivos

A guia **Registrar** registra um dispositivo novo no Windows Autopilot, como `Get-WindowsAutopilotInfo -Online`, mas
sem entrar no novo dispositivo: o dispositivo exibe o hash de hardware como códigos QR, e o aplicativo os lê com a
câmera, importa o dispositivo para o Intune e aguarda até que tudo esteja concluído.

<img src="../../screenshots/manual/en/30_enroll_guide.png" width="280">

A guia contém as instruções passo a passo, com comandos que podem ser copiados:

1. **Abra uma janela de comando no novo dispositivo.** Durante a configuração do Windows (OOBE), pressione Shift+F10 e digite
   `powershell`. Em um dispositivo que já está em uso, abra o Windows PowerShell como administrador.
2. **Instale o script.** Execute `Set-ExecutionPolicy Bypass -Scope Process -Force` e
   `Install-Script -Name get-windowsautopilotinfocommunity -Force`.
3. **Gere o hash de hardware.** Execute
   `get-windowsautopilotinfocommunity -QRCode -GroupTag "Kiosk" -AssignedUser "john@contoso.com" -AddToGroup "Autopilot - Kiosk"`.
   O script lê o hash e o exibe como uma série de códigos QR em uma janela. `-GroupTag`, `-AssignedUser`,
   `-AssignedComputerName` e `-AddToGroup` são opcionais e são incluídos nos códigos QR; você também pode escolhê-los no
   aplicativo. O parâmetro `-QRCode` é novo no script da comunidade
   ([QRCODE.md](https://github.com/andrew-s-taylor/WindowsAutopilotInfo/blob/main/Community%20Version/QRCODE.md),
   pull request andrew-s-taylor/WindowsAutopilotInfo#44). Enquanto ele não for publicado na PowerShell Gallery, baixe
   o script `Community Version/get-windowsautopilotinfocommunity.ps1` da branch `feature/qrcode-for-companion-app`
   de `wbaeck/WindowsAutopilotInfo` e execute-o a partir do arquivo.
4. **Escaneie o hash de hardware.** Toque em **Escanear hash de hardware** e aponte a câmera para os códigos. Um hash de hardware
   não cabe em um único código QR, por isso a janela mostra as partes uma após a outra. A ordem não importa e códigos
   repetidos são ignorados; uma barra de progresso mostra quantas partes já foram lidas.
5. **Atribua marca de grupo, usuário principal e grupos** (veja abaixo) e toque em **Adicionar à fila**. Repita as etapas 3 a 5 para cada
   novo dispositivo: a **fila** reúne todos os dispositivos escaneados.
6. **Inicie a fila e aguarde a conclusão.** Todos os dispositivos da fila são importados e registrados ao mesmo tempo.
   A fila mostra o status de cada dispositivo (veja abaixo). Você pode pular a espera ou sair da página.
7. **Reinicie e continue com o Autopilot.** Quando a fila indicar **Pronto** para um dispositivo, reinicie esse dispositivo
   (`Restart-Computer` / `shutdown /r /t 0`) e continue com a implantação do Autopilot.

<img src="../../screenshots/manual/en/31_hash_scanner.png" width="280">

Um hash de hardware tem cerca de 4.000 caracteres ou mais, por isso o script mostra até cerca de onze códigos QR, um após o outro, cada um por 1 segundo por padrão (`-QRDelay`), em loop. Mantenha a câmera apontada para a tela até que todas as partes sejam coletadas. O scanner mostra uma visão geral numerada das partes (as partes coletadas ficam verdes), lista os números que ainda faltam e informa quanto tempo leva uma rodada (por exemplo, 11 códigos levam cerca de 11 segundos na velocidade padrão). Você pode começar em qualquer código, a ordem não importa. No Windows, a câmera tira fotos sozinha cerca de uma vez por segundo; em telefones, uma vibração curta confirma cada nova parte. **Recomeçar** esquece as partes coletadas (isso também acontece automaticamente quando você escaneia os códigos de outro dispositivo).

O scanner tem as mesmas entradas que em [Escanear um código](#sec-6): câmera ao vivo no Android e no iOS, captura de imagem
no Windows, **Importar imagem** e texto digitado ou colado. Além disso, **Importar arquivo CSV** lê o arquivo que
`Get-WindowsAutopilotInfo -OutputFile` grava (com ou sem cabeçalho, também as colunas **Group Tag** e **Assigned User**),
e você pode colar o texto CSV.

**Configurações do novo dispositivo**

<img src="../../screenshots/manual/en/32_enroll_form.png" width="280">

- **Marca de grupo**: a lista suspensa das marcas usadas no Intune, exatamente como em [7.1](#sec-7-1). Uma marca de grupo que veio
  com os códigos QR e é nova no locatário **não** é selecionada automaticamente: toque em **Revisar nova marca de grupo** e
  confirme-a.
- **Usuário principal**: **Selecionar usuário** pesquisa no locatário. Um usuário dos códigos QR é procurado pelo seu UPN.
- **Grupos**: **Adicionar grupo** pesquisa grupos de segurança pelo nome. O dispositivo é adicionado a eles depois de registrado.
  Grupos com associação dinâmica e grupos do Microsoft 365 não são oferecidos, porque não podem receber dispositivos diretamente.
- O nome de dispositivo planejado de `-AssignedComputerName` é exibido e definido após o registro.
- Os nomes dos códigos QR que não existem no locatário são listados, e você pode escolher novamente.

Toque em **Adicionar à fila**. Nada é enviado à Microsoft ainda: o dispositivo apenas aguarda na fila. Uma mensagem confirma que o
dispositivo foi adicionado, e a guia **Registrar** mostra a fila com o número de dispositivos por estado. Um número de série só pode estar
na fila uma vez.

**A fila de registro**

<img src="../../screenshots/manual/en/33_enroll_queue_card.png" width="280"> <img src="../../screenshots/manual/en/34_enroll_queue.png" width="280">

Escaneie quantos dispositivos quiser e adicione-os à fila. **Abrir fila** mostra todos os dispositivos; **Iniciar todos (n)** inicia
os dispositivos que estão aguardando.

- **Iniciar**: uma caixa de diálogo pede confirmação (captura de tela 35). Somente então os hashes de hardware são importados para o Windows
  Autopilot do locatário. Os dispositivos são processados **em paralelo**, no máximo dez ao mesmo tempo; os demais aguardam uma vaga livre.
- **Status por dispositivo**: cada dispositivo mostra seu estado – *Na fila*, *Em andamento* com a etapa atual
  (“Etapa 2 de 7: Importar o hash de hardware” e uma barra de progresso), *Pronto*, *Registrado*, *Requer atenção*, *Falhou* ou
  *Interrompido*. Toque em um dispositivo para ver a marca de grupo, o usuário, os grupos e as sete etapas com seu status e seus problemas.
  Um resumo no topo conta os dispositivos por estado.
- **Pular a espera**: **Aguardar o perfil de implantação** (chave) decide se um dispositivo aguarda até que o perfil de
  implantação seja atribuído. Desativada, um dispositivo fica **Registrado** assim que é importado e suas escolhas
  são aplicadas. **Não aguardar mais** (por dispositivo) e **Não aguardar mais (todos os dispositivos)** encerram a espera pelo
  objeto do Entra ou pelo perfil dos dispositivos que estão aguardando naquele momento. Você também pode sair da página da fila e continuar trabalhando:
  os registros continuam em segundo plano enquanto o aplicativo permanecer aberto.
- **Remover**: o ícone de lixeira (**Remover da fila**) remove um dispositivo, **Remover todos** esvazia a fila. Ambos pedem confirmação
  (captura de tela 38). Um registro em andamento é interrompido após a solicitação atual; um dispositivo que já foi importado continua
  registrado no Autopilot.

<img src="../../screenshots/manual/en/35_enroll_start_confirm.png" width="200"> <img src="../../screenshots/manual/en/36_enroll_queue_running.png" width="200"> <img src="../../screenshots/manual/en/37_enroll_queue_done.png" width="200"> <img src="../../screenshots/manual/en/38_enroll_queue_remove.png" width="200">

As etapas de um dispositivo são: verificar se o número de série ainda não está registrado, importar o hash de hardware, aguardar o
registro no Autopilot, definir a marca de grupo e o nome do dispositivo, atribuir o usuário, adicionar o dispositivo aos grupos e aguardar o
perfil de implantação. As três primeiras etapas precisam ser bem-sucedidas; se um dispositivo falhar nelas, ele é marcado como **Falhou** e os demais
dispositivos continuam. Se uma etapa posterior falhar (por exemplo, um grupo), o problema é mostrado nessa etapa e o dispositivo termina como
**Requer atenção**.

Quando todos os dispositivos terminarem e cada um estiver **Pronto** ou **Registrado**, a fila informa **Todos os dispositivos estão prontos**: reinicie
os novos dispositivos e continue com o Autopilot. Caso contrário, informa **Registro concluído com problemas**; abra os dispositivos
que requerem atenção, use **Abrir página do dispositivo** para corrigir o restante e **Aguardar o perfil novamente** para aguardar de novo
(o perfil pode demorar mais para grupos dinâmicos). A importação e as atribuições são processos lentos na Microsoft;
tempos de vários minutos são normais. A fila é mantida apenas na memória: ela fica vazia novamente depois que você encerra a sessão do
aplicativo, e os hashes de hardware nunca são gravados em disco.

Permissões: a importação exige `DeviceManagementServiceConfig.ReadWrite.All`. Para pesquisar e adicionar dispositivos a grupos, a entrada pelo navegador
precisa também de `Group.Read.All` e `GroupMember.ReadWrite.All`; elas só são solicitadas quando você ativa
**Configurações → Adicionar novos dispositivos a grupos**, porque exigem o consentimento do administrador (consulte [ENTRA_SETUP.md](ENTRA_SETUP.md)).
O modo de demonstração tem o botão **Usar um hash de hardware de exemplo (demonstração)**, que adiciona à fila um dispositivo fictício (usuário Peter Parker,
peter@contoso.com, marca de grupo Bern_DE); pressione-o várias vezes para colocar vários dispositivos na fila.

<a id="sec-5-3"></a>
### 5.3 Dispositivos registrados recentemente

A guia **Recentes** lista os dispositivos que se registraram no Intune em um período, do mais novo para o mais antigo. Ela ajuda a verificar se os
dispositivos de um lote realmente chegaram, por exemplo depois de você reiniciá-los para o Autopilot.

<img src="../../screenshots/manual/en/39_recent_devices.png" width="200"> <img src="../../screenshots/manual/en/40_recent_custom.png" width="200"> <img src="../../screenshots/manual/en/41_recent_detail.png" width="200">

- Escolha **30 min**, **1 h**, **4 h**, **12 h** ou **24 h**, ou **Personalizado**, digite um número inteiro de horas (de 1 a 720) e
  toque em **Mostrar**. **Atualizar** (seta circular) carrega a lista novamente.
- Cada dispositivo mostra o nome, o número de série, o usuário, o fabricante, o modelo, a versão do sistema operacional, o horário do registro
  (por exemplo, “há 5 min”) e o estado de conformidade.
- Toque em um dispositivo para abrir seus **Detalhes do dispositivo** (captura de tela 41): número de série, hardware, sistema operacional e horário do registro do Intune e, do Autopilot, a **Marca de grupo** e o usuário atribuído (o usuário principal do Intune, se o Autopilot não tiver um), além dos **Grupos** dos quais o dispositivo é membro. Um dispositivo que não está registrado no Autopilot informa isso. A leitura dos grupos exige a permissão do Graph `Group.Read.All` (consulte **Configurações → Adicionar novos dispositivos a grupos**); sem ela, a página mostra uma dica e o restante dos detalhes.

<a id="sec-6"></a>
## 6. Escanear um código

O scanner lê códigos QR (por exemplo, o código de pré-provisionamento do Autopilot), códigos de barras (número de série) e
etiquetas com o nome do dispositivo.

<img src="../../screenshots/manual/en/18_scanner.png" width="280">

| Origem | Como |
|---|---|
| **Câmera** | Toque em **Iniciar câmera** e permita a câmera. No Android e no iOS, o código é detectado automaticamente. No Windows, toque em **Capturar e decodificar**. **Parar câmera** a desliga. |
| **Imagem** | **Importar imagem** lê um PNG ou JPEG (até 20 MB). |
| **Scanner de hardware ou entrada manual** | Scanners USB e Bluetooth digitam em **Conteúdo do código** e normalmente terminam com Enter. Você também pode digitar o texto e tocar em **Usar texto**. |

As imagens são decodificadas no dispositivo e nunca são enviadas. A câmera só é iniciada depois que você toca no botão.

**Após uma leitura feita no workspace**, o aplicativo mostra o que encontrou e pergunta antes de pesquisar:

<img src="../../screenshots/manual/en/19_find_device_dialog.png" width="280">

Toque em **Localizar dispositivo**. Um código com uma ID do Autopilot abre esse dispositivo. Um número de série abre o dispositivo com exatamente
esse número de série. Um código de outro locatário é rejeitado. Endereços da Web em códigos nunca são abertos.

<a id="sec-7"></a>
## 7. Configurar um dispositivo

<img src="../../screenshots/manual/en/20_device_detail.png" width="280">

1. **Nome planejado do dispositivo Windows** – o nome dado ao dispositivo durante a implantação. Vazio significa que o perfil de
   implantação define o nome do dispositivo. De 1 a 15 letras, dígitos ou hifens, não somente dígitos. O ícone de QR no campo lê o
   nome de uma etiqueta.
2. **Marca de grupo** – uma lista suspensa. Consulte [Marca de grupo](#sec-7-1) abaixo.
3. Toque em **Revisar e salvar alterações**. Um resumo mostra os valores antigos e novos. Confirme com **Confirmar alteração**:

<img src="../../screenshots/manual/en/21_device_confirm.png" width="280">

4. A Microsoft aplica as alterações do Autopilot com atraso. Os campos permanecem bloqueados; toque em **Recarregar estado da nuvem** após uma
   breve espera e verifique os valores. Se outra pessoa alterou o dispositivo nesse meio tempo, o aplicativo para e pede que você recarregue.

<a id="sec-7-1"></a>
### 7.1 Marca de grupo

A marca de grupo não é digitada. O campo **Marca de grupo** é uma lista suspensa com as marcas de grupo que os dispositivos Autopilot
do seu locatário já usam no Intune (carregadas ao abrir a página, classificadas por nome). A lista também mostra a marca do próprio
dispositivo.

<img src="../../screenshots/manual/en/28_group_tag_dropdown.png" width="280"> <img src="../../screenshots/manual/en/29_group_tag_confirm.png" width="280">

- **Selecione uma marca** na lista. Somente marcas que já estão em uso podem ser selecionadas.
- **Limpe a marca** com a primeira entrada, **Sem marca de grupo**.
- **Adicione uma nova marca** com **Adicionar nova marca de grupo**. Informe o nome (até 128 caracteres, sem caracteres de controle)
  e toque em **Continuar**. O aplicativo então pergunta **Criar nova marca de grupo?** e informa o nome da marca. Somente depois que você confirmar com
  **Criar marca** ela será selecionada. Ela aparece como *nome (nova)* até ser salva. Se o nome já existir (mesmo com
  maiúsculas e minúsculas diferentes), a marca existente é selecionada e nenhuma pergunta é feita.
- Nada é gravado ainda. A alteração, incluindo uma nova marca, só é aplicada com **Revisar e salvar alterações** e a respectiva confirmação.
- Enquanto a lista é carregada, o campo fica desativado. Se não for possível carregá-la, o erro é exibido com **Recarregar marcas de grupo**;
  você ainda pode limpar a marca ou adicionar uma nova com confirmação.

Verifique com atenção a grafia de uma nova marca: grupos dinâmicos de dispositivos e atribuições do Autopilot dependem dela.
Quem pode alterar quais dispositivos é definido pelas funções do Intune e pelas marcas de escopo da sua conta, não por esta lista.

**Usuário do Autopilot** – **Selecionar usuário** pesquisa o locatário pelo nome ou pelo prefixo do UPN (no máximo 25 resultados). **Remover atribuição**
limpa o usuário. Ambas as ações pedem confirmação.

<img src="../../screenshots/manual/en/22_user_picker.png" width="280">

**Identidade e estado de gerenciamento atual** mostra a ID do Autopilot, o número de série (somente leitura) e, quando disponíveis,
os registros do Intune e do Entra ID. Eles podem estar ausentes durante o pré-provisionamento, o que é normal.

As alterações feitas aqui não renomeiam um dispositivo Windows já gerenciado e não alteram o usuário principal do Intune.

<a id="sec-8"></a>
## 8. Modo de demonstração

**Explorar demonstração offline** abre o workspace com dois dispositivos fictícios. Nada é enviado à Microsoft e
as alterações permanecem na memória até você sair da demonstração. Use-o para experimentar o aplicativo, para treinamento ou para a revisão nas lojas.
As telas de demonstração exibem um banner **DEMO**.

<a id="sec-9"></a>
## 9. Idioma

O aplicativo segue o idioma do dispositivo e é compatível com 30 idiomas: English, Deutsch, Français, Español, Italiano,
中文（简体）, हिन्दी, العربية, বাংলা, Português, Русский, اردو, Bahasa Indonesia, 日本語, मराठी, తెలుగు, Türkçe, தமிழ்,
Tiếng Việt, 한국어, فارسی, ไทย, Kiswahili, Filipino, Bahasa Melayu, Polski, Українська, Nederlands, Română e ਪੰਜਾਬੀ.
Outros idiomas exibem inglês. Árabe, persa e urdu são escritos da direita para a esquerda e todo o layout é espelhado.
Altere o idioma com o ícone de tradução (ou nas configurações). A lista rola:

<img src="../../screenshots/manual/en/07_language_menu.png" width="280">

**Padrão do sistema** volta ao idioma do dispositivo. A escolha é lembrada. No Android 13+ e no iOS, você também pode
definir o idioma por aplicativo nas configurações do sistema.

<a id="sec-10"></a>
## 10. Privacidade e segurança

<img src="../../screenshots/manual/en/10_privacy.png" width="280">

- As imagens são processadas no dispositivo e nunca são enviadas. Sem anúncios, sem análise de uso.
- Os dados do dispositivo são trocados somente com o Microsoft Graph no locatário em que você entrou. O hash de hardware de um novo
  dispositivo só é enviado ao Microsoft Graph quando você inicia a fila de registro.
- Tokens e dados do dispositivo permanecem na memória e são descartados quando a sessão do aplicativo termina.
- Somente a ID do locatário, a ID do aplicativo e o idioma são armazenados em texto simples. Senhas e segredos do cliente são armazenados
  somente se você ativar **Salvar credenciais**, e então apenas no armazenamento de chaves do sistema operacional.
- O **bloqueio do aplicativo** opcional ([4.1](#sec-4-1)) permite que o sistema operacional verifique sua identidade com
  impressão digital, rosto ou o PIN do dispositivo antes de o aplicativo ser aberto. Os dados biométricos nunca chegam ao aplicativo.
- A entrada usa as páginas da Microsoft (navegador ou código). A página do código só é aberta para endereços HTTPS da Microsoft.
- **Privacidade** mostra o aviso a qualquer momento, com as licenças de código aberto.

<a id="sec-11"></a>
## 11. Solução de problemas

| Mensagem | O que fazer |
|---|---|
| Nome de usuário ou senha inválidos. | Verifique a conta. Experimente a entrada pelo navegador ou por código. |
| Esta conta exige autenticação multifator… | Use **Entrada do usuário com código (MFA)** ou a entrada pelo navegador. |
| Uma política de Acesso Condicional bloqueou a entrada. | Sua organização bloqueia este método. Use a entrada pelo navegador com o seu registro de aplicativo. |
| O aplicativo de entrada não está disponível neste locatário. | O aplicativo Microsoft Graph Command Line Tools não é permitido no locatário. Consulte seu administrador ou use a entrada pelo navegador. |
| Falta o consentimento para as permissões do aplicativo. | Um administrador deve conceder o consentimento do administrador. |
| O locatário não foi encontrado. | Verifique o domínio do nome de usuário ou a ID do locatário. |
| Informe o nome de usuário como nome@empresa.com… | O locatário é identificado pelo domínio do nome de usuário. |
| O código expirou… / A entrada foi recusada. | Inicie a entrada por código novamente. |
| O segredo do cliente é inválido / expirou. | Informe o **valor** do segredo, não a ID do segredo, ou crie um novo segredo. |
| HTTP 403: Permissão ausente… | A conta não tem uma função do Intune ou falta o consentimento do administrador. |
| HTTP 404: Dispositivo não encontrado… | Código incorreto ou locatário incorreto. |
| HTTP 429: A Microsoft está limitando as solicitações… | Aguarde o número de segundos indicado e tente novamente. |
| Este código QR pertence a outro locatário. | Você está conectado a um locatário diferente do que consta no código QR. |
| Nenhum código QR ou código de barras legível encontrado. | Aproxime-se, evite reflexos ou digite o número de série. |
| Câmera não disponível. | Permita a câmera nas configurações do sistema ou use **Importar imagem** / entrada manual. |
| Não foi possível salvar ou ler as credenciais com segurança neste dispositivo. | O armazenamento de chaves do dispositivo está bloqueado ou indisponível. Desative **Salvar credenciais** ou desbloqueie o dispositivo. |
| Nenhuma impressão digital, reconhecimento facial ou bloqueio de tela está configurado neste dispositivo… | Configure um bloqueio de tela ou biometria nas configurações do dispositivo e ative o bloqueio do aplicativo novamente. |
| Muitas tentativas malsucedidas… | Aguarde um momento ou desbloqueie o dispositivo com o PIN e toque em **Desbloquear** novamente. |
| Não foi possível verificar a identidade. | Toque em **Desbloquear** e tente novamente. Use o PIN do dispositivo se o sensor continuar falhando. |
| Informe uma ID de aplicativo (GUID) ou pelo menos dois caracteres do nome do aplicativo. | A pesquisa de aplicativos precisa de um GUID completo ou de dois ou mais caracteres do nome. |
| Nenhum aplicativo encontrado / Nenhum aplicativo do Intune com esta ID foi encontrado. | Verifique a ID e o locatário. Os nomes são pesquisados no nome do aplicativo e no editor. |
| HTTP 403 na guia **Aplicativos**. | A conta ou o registro de aplicativo não tem `DeviceManagementApps.Read.All` ou uma função do Intune que possa ler aplicativos. |
| Não foi possível carregar as marcas de grupo (erro com **Recarregar marcas de grupo**). | Verifique a conexão e a permissão do Intune e toque em **Recarregar marcas de grupo**. Limpar a marca ou adicionar uma nova continua funcionando. |
| Não consigo mais desbloquear o aplicativo. | Toque em **Não consegue desbloquear? Redefinir o aplicativo** na tela de bloqueio (exclui as credenciais e IDs salvas). |
| Estes não são dados de hash de hardware do Get-WindowsAutopilotInfo. / O hash de hardware está incompleto… | O texto não é uma parte de código QR nem o CSV do script. Escaneie os códigos QR exibidos por `-QRCode` ou importe o CSV de `-OutputFile`. |
| As partes escaneadas não se encaixam. | Um código foi danificado ou pertence a outro dispositivo. Escaneie a série novamente desde o início. |
| Um dispositivo com o número de série … já está registrado no Autopilot. | O dispositivo já existe. Abra-o na lista de dispositivos em vez de registrá-lo novamente. |
| O dispositivo … já está na fila. | Cada número de série só pode estar na fila uma vez. Abra a fila para vê-lo ou remova-o primeiro. |
| Digite um número inteiro de horas de 1 a 720. | O período personalizado da guia **Recentes** deve estar entre 1 e 720 horas. |
| A Microsoft rejeitou o hash de hardware… (código …) | A Microsoft recusou a importação, por exemplo porque o hash pertence a outro locatário. Consulte o código na documentação da Microsoft. |
| Isso demorou demais. A importação ainda pode terminar… | A Microsoft está lenta. Verifique a lista de dispositivos após alguns minutos. |
| Não foi possível adicionar o dispositivo ao grupo… | O grupo é dinâmico, ou a entrada não tem `GroupMember.ReadWrite.All` (ative **Adicionar novos dispositivos a grupos** nas configurações e entre novamente), ou você não pode alterar este grupo. |
| O objeto de dispositivo do Entra ainda não existe… | O registro ainda não foi concluído. Adicione os grupos depois, na página do dispositivo ou no Entra. |

Se um problema persistir, anote a **ID da solicitação** exibida nos erros HTTP e informe-a ao seu administrador.
A configuração do registro de aplicativo é descrita em [ENTRA_SETUP.md](ENTRA_SETUP.md).
