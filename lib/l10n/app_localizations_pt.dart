// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get cancel => 'Cancelar';

  @override
  String get tryAgain => 'Tentar novamente';

  @override
  String get languageTooltip => 'Idioma';

  @override
  String get languageSystem => 'Padrão do sistema';

  @override
  String get demoWorkspaceName => 'Workspace de demonstração';

  @override
  String get noticeDismiss => 'Dispensar';

  @override
  String get brandLogoLabel => 'Logotipo do Autopilot Companion';

  @override
  String get privacyButton => 'Privacidade';

  @override
  String get privacyTitle => 'Privacidade e dados do aplicativo';

  @override
  String get privacyBody =>
      'A câmera é usada somente dentro do scanner. As imagens são processadas no dispositivo e nunca são enviadas à Carecon ou à Microsoft. As capturas da câmera no Windows são excluídas da pasta temporária do aplicativo após a decodificação.\n\nIdentificadores de dispositivo, nomes de dispositivo e atribuições de usuário são trocados diretamente com o Microsoft Graph no locatário selecionado para a tarefa de gerenciamento solicitada. Não há anúncios nem telemetria de análise.\n\nA ID do locatário e a ID do cliente público são armazenadas localmente. Tokens de acesso e dados de dispositivo permanecem apenas na memória. \"Encerrar sessão do aplicativo\" os exclui, mas não desconecta você do Windows nem da sua conta Microsoft no navegador.\n\nSomente se você ativar \"Salvar credenciais\" nas Configurações, seu nome de usuário, senha ou segredo do cliente serão armazenados com criptografia no chaveiro ou keystore deste dispositivo. Você pode excluí-los nas Configurações a qualquer momento.\n\nSe você ativar o bloqueio do aplicativo nas Configurações, o aplicativo só será aberto depois que o sistema operacional verificar sua identidade por impressão digital, rosto ou PIN do dispositivo. O aplicativo nunca recebe nem armazena dados biométricos.\n\nO aplicativo não cria contas de usuário. As contas corporativas são gerenciadas e excluídas pela sua organização. A Microsoft pode registrar eventos de entrada e de gerenciamento de acordo com as políticas do seu locatário.';

  @override
  String get privacyLicenses => 'Licenças de código aberto';

  @override
  String get privacyClose => 'Entendi';

  @override
  String get loginHeroChip => 'PRÉ-PROVISIONAMENTO, REINVENTADO';

  @override
  String get loginHeroTitle => 'Escanear.\nConfigurar.\nImplantar.';

  @override
  String get loginHeroSubtitle =>
      'Do código QR do White Glove à configuração correta do dispositivo. Um fluxo de trabalho claro para a sua equipe de TI.';

  @override
  String get chipQrBarcode => 'QR e código de barras';

  @override
  String get loginTitle => 'Seu locatário.\nSeu workspace.';

  @override
  String get loginIntro =>
      'Entre com sua conta corporativa Microsoft. Com segurança no navegador do sistema, com suporte a MFA.';

  @override
  String get tenantIdLabel => 'ID do diretório (locatário)';

  @override
  String get clientIdLabel => 'ID do aplicativo (cliente)';

  @override
  String get clientSecretNote =>
      'Não é necessário registro de aplicativo: o aplicativo usa o cliente público Microsoft Graph Command Line Tools da Microsoft. Sua senha e o MFA são informados somente na página da Microsoft. Nunca informe um segredo do cliente.';

  @override
  String get signingIn => 'Entrando …';

  @override
  String get signInButton => 'Entrar com a Microsoft';

  @override
  String get exploreDemo => 'Explorar demonstração offline';

  @override
  String get clearConfig => 'Limpar configuração';

  @override
  String get accountFallback => 'Conta Microsoft';

  @override
  String get navWorkspace => 'Workspace';

  @override
  String get navConnection => 'Conexão';

  @override
  String get endSessionTooltip =>
      'Encerrar sessão do aplicativo (não desconecta do Windows)';

  @override
  String get demoBanner =>
      'DEMO • Somente dados fictícios. Sem conexão com a Microsoft. As alterações permanecem na memória até você sair deste workspace de demonstração.';

  @override
  String get metricDevicesLoaded => 'Dispositivos carregados';

  @override
  String get metricLoadedMore => 'Carregados • há mais disponíveis';

  @override
  String get metricOnDevice => 'Processado no dispositivo';

  @override
  String get metricOffline => 'Offline';

  @override
  String get metricDelegated => 'Acesso delegado';

  @override
  String get devicesTitle => 'Dispositivos Autopilot';

  @override
  String get reloadDevices => 'Recarregar dispositivos';

  @override
  String get searchSerialHint => 'Pesquisar número de série';

  @override
  String get emptyDevicesTitle => 'Nenhum dispositivo encontrado';

  @override
  String get emptyDevicesError => 'Não foi possível carregar os dispositivos';

  @override
  String get emptyDevicesBody =>
      'Pesquise pelo número de série ou escaneie o código QR de pré-provisionamento (White Glove).';

  @override
  String get noGroupTag => 'Sem marca de grupo';

  @override
  String get loadMoreDevices => 'Carregar mais dispositivos';

  @override
  String get heroKicker => 'PRONTO PARA O PRÓXIMO CLIENTE';

  @override
  String get heroHeadline => 'Uma leitura.\nTudo no lugar certo.';

  @override
  String get heroBody =>
      'Identifique o dispositivo, revise a atribuição, ajuste a configuração.\nSeu fluxo de pré-provisionamento sem desvios.';

  @override
  String get scanDeviceCode => 'Escanear código do dispositivo';

  @override
  String get connectionTitle => 'Conexão e transparência';

  @override
  String connectionDetails(Object tenant, Object account) {
    return 'Locatário: $tenant\nConta: $account';
  }

  @override
  String get connectionBody =>
      'O Autopilot é a fonte do nome de dispositivo planejado, da marca de grupo e do usuário do Autopilot. Entra ID e Intune são lidos separadamente. As alterações feitas aqui não renomeiam dispositivos Windows já gerenciados e não alteram o usuário principal do Intune.\n\nDurante a fase de pré-provisionamento, os registros do Entra e do Intune ainda podem não existir. O aplicativo nunca inicia uma implantação, uma restauração (reseal) nem uma reinicialização.';

  @override
  String get showPrivacyNotice => 'Mostrar aviso de privacidade';

  @override
  String get findDeviceTitle => 'Localizar dispositivo pelo código';

  @override
  String get findDeviceIntro =>
      'O código não realiza nenhuma alteração. Pesquise no locatário conectado no momento:';

  @override
  String findAutopilotId(Object id) {
    return 'ID do Autopilot: $id';
  }

  @override
  String findSerial(Object serial) {
    return 'Número de série: $serial';
  }

  @override
  String get notIncluded => 'Não incluído';

  @override
  String findTenant(Object tenant) {
    return 'Locatário: $tenant';
  }

  @override
  String get findDeviceAction => 'Localizar dispositivo';

  @override
  String get configureDevice => 'Configurar dispositivo';

  @override
  String get reloadState => 'Recarregar estado';

  @override
  String get demoDeviceBanner => 'DEMO • Nenhum dispositivo real é alterado.';

  @override
  String get newClient => 'Novo cliente';

  @override
  String serialShort(Object serial) {
    return 'N/S $serial';
  }

  @override
  String get discardDraftTitle => 'Descartar rascunho?';

  @override
  String get reloadDiscardBody =>
      'Ao recarregar, suas entradas não salvas serão descartadas.';

  @override
  String get leaveDiscardBody =>
      'As entradas não salvas serão descartadas ao sair.';

  @override
  String get confirmDemo => 'Aplicar na demonstração';

  @override
  String get confirmChange => 'Confirmar alteração';

  @override
  String get reloadedDemo =>
      'Dados relidos da demonstração. As alterações na nuvem podem ficar visíveis com atraso. Verifique os valores de destino.';

  @override
  String get reloadedCloud =>
      'Dados relidos da Microsoft. As alterações na nuvem podem ficar visíveis com atraso. Verifique os valores de destino.';

  @override
  String get saveConfirmTitle => 'Alterar a configuração do Autopilot?';

  @override
  String saveConfirmBody(
    Object serial,
    Object id,
    Object oldName,
    Object newName,
    Object oldTag,
    Object newTag,
  ) {
    return 'Dispositivo: $serial\nID do Autopilot: $id\n\nNome planejado: $oldName → $newName\nMarca de grupo: $oldTag → $newTag\n\nIsso altera a configuração do Autopilot, não o nome atual de um dispositivo Windows já gerenciado. Perfis e atribuições de grupo podem mudar por causa de uma nova marca de grupo.';
  }

  @override
  String get saveDoneDemo =>
      'Alteração de demonstração aplicada. Recarregue para ver o estado atual.';

  @override
  String get saveDoneCloud =>
      'A Microsoft aceitou a solicitação de alteração (HTTP 204). Isso ainda não confirma que a implantação e os perfis a processaram. Recarregue após uma breve espera.';

  @override
  String get assignRemoveTitle => 'Remover a atribuição do Autopilot?';

  @override
  String get assignTitle => 'Atribuir usuário do Autopilot?';

  @override
  String assignConfirmBody(Object serial, Object current, Object next) {
    return 'Dispositivo: $serial\n\nAtual: $current\nNovo: $next\n\nEsta ação altera somente o usuário do Autopilot, não o usuário principal do Intune nem o proprietário do dispositivo no Entra.';
  }

  @override
  String get notAssignedShort => 'Não atribuído';

  @override
  String get noAssignmentShort => 'Sem atribuição';

  @override
  String get assignDoneDemo =>
      'Solicitação de atribuição armazenada na demonstração. Recarregue e verifique o estado.';

  @override
  String get assignDoneCloud =>
      'Solicitação de atribuição aceita pela Microsoft. Recarregue e verifique o estado.';

  @override
  String get scanNameTitle => 'Escanear nome do dispositivo';

  @override
  String get useScannedNameTitle => 'Usar o nome escaneado?';

  @override
  String useScannedNameBody(Object name) {
    return 'Novo rascunho: $name\n\nAinda sem alteração na nuvem.';
  }

  @override
  String get autopilotConfigTitle => 'Configuração do Autopilot';

  @override
  String get autopilotConfigIntro =>
      'Valores de destino para a implantação. O número de série e a ID de hardware permanecem inalterados.';

  @override
  String get plannedNameLabel => 'Nome planejado do dispositivo Windows';

  @override
  String get plannedNameHelper =>
      'Vazio = nomenclatura definida pelo perfil de implantação';

  @override
  String get scanNameTooltip =>
      'Ler o nome do dispositivo do código QR / código de barras';

  @override
  String get groupTagLabel => 'Marca de grupo';

  @override
  String get reviewSave => 'Revisar e salvar alterações';

  @override
  String get reloadCloudState => 'Recarregar estado da nuvem';

  @override
  String get autopilotUserTitle => 'Usuário do Autopilot';

  @override
  String get noDisplayName => 'Nenhum nome de exibição atribuído';

  @override
  String get noUserAssigned => 'Nenhum usuário atribuído';

  @override
  String get selectUser => 'Selecionar usuário';

  @override
  String get removeAssignment => 'Remover atribuição';

  @override
  String get identityTitle => 'Identidade e estado de gerenciamento atual';

  @override
  String get labelAutopilotId => 'ID do Autopilot';

  @override
  String get labelSerialReadOnly => 'Número de série (somente leitura)';

  @override
  String get labelEnrollmentState => 'Estado de registro';

  @override
  String contextNotLoaded(Object error) {
    return 'Dados do Intune/Entra não totalmente carregados: $error';
  }

  @override
  String get noIntuneRecord =>
      'Ainda não há registro no Intune, ou o registro vinculado foi excluído. Isso pode ser normal durante o pré-provisionamento.';

  @override
  String get labelCurrentName => 'Nome atual';

  @override
  String get labelOs => 'Sistema operacional';

  @override
  String get labelCompliance => 'Conformidade';

  @override
  String get labelLastSync => 'Última sincronização';

  @override
  String get labelIntuneUser => 'Usuário do Intune';

  @override
  String get noEntraIdentity =>
      'Nenhuma identidade de dispositivo do Entra encontrada ainda.';

  @override
  String get labelDisplayName => 'Nome de exibição';

  @override
  String get labelDeviceId => 'ID do dispositivo';

  @override
  String get labelJoinType => 'Tipo de ingresso';

  @override
  String get labelEnabled => 'Habilitado';

  @override
  String get pickerTitle => 'Pesquisar usuários no locatário';

  @override
  String get pickerLabel => 'Nome ou UPN (prefixo)';

  @override
  String get pickerLimit =>
      'No máximo 25 resultados. Refine a pesquisa, se necessário.';

  @override
  String get pickerSearch => 'Pesquisar';

  @override
  String get scanCodeTitle => 'Escanear código';

  @override
  String get scanNotice =>
      'A câmera só é iniciada depois que você permitir. Códigos QR e códigos de barras são decodificados neste dispositivo. Nenhuma foto é enviada e nenhuma alteração é aplicada automaticamente.';

  @override
  String get startCamera => 'Iniciar câmera';

  @override
  String get captureDecode => 'Capturar e decodificar';

  @override
  String get stopCamera => 'Parar câmera';

  @override
  String get importImage => 'Importar imagem';

  @override
  String get manualTitle => 'Scanner de hardware ou entrada manual';

  @override
  String get manualHint =>
      'Scanners USB e Bluetooth digitam neste campo e normalmente terminam com Enter.';

  @override
  String get codeContentLabel => 'Conteúdo do código';

  @override
  String get codeContentHint =>
      'Número de série, nome do dispositivo ou texto do QR';

  @override
  String get useText => 'Usar texto';

  @override
  String get cameraPreview => 'Visualização da câmera';

  @override
  String get cameraOff => 'A câmera está desligada';

  @override
  String get imageTypeLabel => 'Imagem do código';

  @override
  String get statusUnauthorized => 'A sessão expirou. Entre novamente.';

  @override
  String get statusForbidden =>
      'Permissão ausente. Verifique o consentimento do administrador, a função do Intune e a licença.';

  @override
  String get statusNotFound =>
      'Dispositivo não encontrado. Verifique o código e o locatário ativo.';

  @override
  String get statusConflict =>
      'Conflito com outra alteração. Recarregue o dispositivo.';

  @override
  String statusThrottledAfter(Object seconds) {
    return 'A Microsoft está limitando as solicitações. Tente novamente em $seconds segundos.';
  }

  @override
  String get statusThrottledSoon =>
      'A Microsoft está limitando as solicitações. Tente novamente em alguns segundos.';

  @override
  String get statusRejected =>
      'O Microsoft Graph rejeitou a solicitação. Recarregue antes de tentar as alterações novamente.';

  @override
  String msgGraphHttp(Object status, Object detail) {
    return 'HTTP $status: $detail';
  }

  @override
  String msgGraphRequestId(Object requestId) {
    return ' ID da solicitação: $requestId';
  }

  @override
  String get msgGuidInvalid => 'Informe um GUID válido.';

  @override
  String get msgDeviceNameInvalid =>
      '1 a 15 caracteres: letras, dígitos, hífen; não somente dígitos.';

  @override
  String get msgGroupTagTooLong => 'Marca de grupo: máximo de 128 caracteres.';

  @override
  String get msgNoControlCharacters =>
      'Caracteres de controle não são permitidos.';

  @override
  String get msgControlCharactersNotAllowed =>
      'Caracteres de controle não são permitidos.';

  @override
  String get msgScanEmpty => 'Informe ou escaneie um código.';

  @override
  String get msgScanTooLarge => 'O código é grande demais (máx. 16 KB).';

  @override
  String get msgPickerQueryTooShort => 'Informe pelo menos dois caracteres.';

  @override
  String get msgSearchTooShort =>
      'Informe pelo menos dois caracteres para pesquisar.';

  @override
  String get msgCodeEmptyOrTooLarge =>
      'O código está vazio ou é grande demais (máx. 16 KB).';

  @override
  String get msgMultiBlockUnsupported =>
      'Códigos QR de vários blocos não são compatíveis. Escaneie o número de série.';

  @override
  String msgCodeFieldInvalid(Object field) {
    return 'Campo inválido no código do dispositivo: $field.';
  }

  @override
  String get msgZtdIdInvalid => 'O ZtdId no código QR não é um GUID válido.';

  @override
  String get msgTenantIdInvalid =>
      'O TenantId no código QR não é um GUID válido.';

  @override
  String get msgCodeWithoutIdentifier =>
      'Nenhum ZtdId, SerialNumber ou DeviceName encontrado no código QR.';

  @override
  String get msgTextCodeInvalid =>
      'O código de texto é longo demais ou contém caracteres de controle.';

  @override
  String get msgUrlRejected =>
      'Endereços da Web não são códigos de dispositivo e nunca são abertos.';

  @override
  String get msgJsonInvalid => 'O código QR não contém JSON válido.';

  @override
  String get msgJsonObjectRequired =>
      'Um código de dispositivo deve conter um objeto JSON.';

  @override
  String get msgTenantMismatch =>
      'Este código QR pertence a outro locatário. Nenhuma solicitação foi enviada.';

  @override
  String get msgNameOnlyCode =>
      'O código contém apenas um nome de dispositivo. Escaneie um número de série ou um código de pré-provisionamento.';

  @override
  String get msgNoNameInCode =>
      'Não há nome de dispositivo neste código. Escaneie uma etiqueta de nome.';

  @override
  String get msgGuidsRequired =>
      'A ID do locatário e a ID do cliente devem ser GUIDs válidos.';

  @override
  String get msgInvalidCallback =>
      'Endereço de retorno de chamada de entrada inválido.';

  @override
  String get msgBrowserNotOpened =>
      'Não foi possível abrir o navegador do sistema.';

  @override
  String get msgSignInExpired => 'A entrada expirou.';

  @override
  String get msgSignInUnmatched =>
      'Não foi possível associar a resposta de entrada.';

  @override
  String msgSignInRejected(Object error) {
    return 'Entrada da Microsoft rejeitada: $error. Verifique o locatário, as permissões e o Acesso Condicional.';
  }

  @override
  String get msgNoAuthCode =>
      'A Microsoft não retornou nenhum código de autorização.';

  @override
  String get msgSignInDiscarded => 'Esta entrada foi descartada.';

  @override
  String msgSignInCancelled(Object code) {
    return 'Entrada cancelada ou erro do navegador ($code).';
  }

  @override
  String get msgSignInNoNetwork => 'Sem conexão de rede para a entrada.';

  @override
  String get msgSignInUnreachable =>
      'A entrada da Microsoft não está acessível.';

  @override
  String get msgSignInTimeout =>
      'A entrada da Microsoft excedeu o tempo limite.';

  @override
  String msgTokenRequestFailed(Object status) {
    return 'Falha na solicitação de token (HTTP $status). Entre novamente e verifique o consentimento do administrador.';
  }

  @override
  String get msgTokenInvalid => 'Resposta de token inválida da Microsoft.';

  @override
  String get msgTokenIncomplete => 'Resposta de token incompleta da Microsoft.';

  @override
  String get msgSessionExpired => 'A sessão expirou. Entre novamente.';

  @override
  String get msgSessionEnded => 'A sessão do aplicativo já foi encerrada.';

  @override
  String get msgRenewNoNetwork => 'Sem conexão para renovar a entrada.';

  @override
  String get msgRenewUnreachable =>
      'Serviço de entrada não acessível. Tente novamente.';

  @override
  String get msgRenewTimeout => 'A renovação da sessão excedeu o tempo limite.';

  @override
  String get msgSignInResponseInvalid =>
      'A resposta de entrada era inválida. Tente novamente.';

  @override
  String get msgConfigLoadFailed =>
      'Não foi possível carregar a configuração salva. Informe as IDs novamente.';

  @override
  String get msgConfigSaveFailed => 'Não foi possível salvar a configuração.';

  @override
  String get msgConfigDeleteFailed =>
      'Não foi possível excluir a configuração salva.';

  @override
  String get msgUntrustedEndpoint =>
      'Endereço de continuação do Graph não confiável bloqueado.';

  @override
  String get msgInvalidDeviceId =>
      'ID de dispositivo inválida. Nenhuma solicitação foi enviada.';

  @override
  String get msgGraphNoNetwork =>
      'Sem conexão de rede. As alterações não foram confirmadas; recarregue antes de tentar novamente.';

  @override
  String get msgGraphUnreachable =>
      'O Graph não está acessível. Recarregue antes de salvar novamente.';

  @override
  String get msgGraphTimeout =>
      'Tempo limite excedido. O servidor pode já ter aplicado as alterações. Recarregue.';

  @override
  String get msgGraphUnreadable => 'Não foi possível ler a resposta do Graph.';

  @override
  String get msgGraphUnexpectedFormat =>
      'Formato de dados inesperado do Microsoft Graph.';

  @override
  String get msgDemoDeviceNotFound =>
      'Dispositivo de demonstração não encontrado.';

  @override
  String get msgConfigChanged =>
      'A configuração foi alterada nesse meio tempo. Recarregue e revise seu rascunho novamente.';

  @override
  String get msgAssignmentChanged =>
      'A atribuição de usuário foi alterada nesse meio tempo. Recarregue.';

  @override
  String get msgNoUsersFound => 'Nenhum usuário encontrado.';

  @override
  String get msgImageFormat => 'Use uma imagem PNG ou JPEG.';

  @override
  String get msgImageTooLarge =>
      'Imagem inválida ou grande demais (máx. 25 megapixels).';

  @override
  String get msgImageCorrupt =>
      'O arquivo de imagem está corrompido ou não é compatível.';

  @override
  String get msgImageUnreadable => 'Não foi possível ler a imagem.';

  @override
  String get msgNoCodeFound =>
      'Nenhum código QR ou código de barras legível encontrado. Aproxime-se, evite reflexos e tente novamente.';

  @override
  String get msgCameraNotFound =>
      'Nenhuma câmera encontrada. Use a importação de imagem.';

  @override
  String msgCameraUnavailable(Object code) {
    return 'Câmera não disponível ($code).';
  }

  @override
  String get msgImageFileTooLarge =>
      'A imagem é grande demais. Máximo de 20 MB.';

  @override
  String get msgImageFileUnopenable =>
      'Não foi possível abrir o arquivo de imagem.';

  @override
  String msgImageSelectionUnavailable(Object code) {
    return 'Seleção de imagem não disponível ($code).';
  }

  @override
  String msgCaptureFailed(Object code) {
    return 'Falha na captura ($code).';
  }

  @override
  String get msgCaptureProcessFailed =>
      'Não foi possível processar a captura temporária.';

  @override
  String get msgCaptureDeleteFailed =>
      'Não foi possível excluir a captura temporária. Verifique o cache do aplicativo.';

  @override
  String get msgFieldRequired => 'Este campo é obrigatório.';

  @override
  String get msgInvalidCredentials => 'Nome de usuário ou senha inválidos.';

  @override
  String get msgMfaRequired =>
      'Esta conta exige autenticação multifator. Use \"Entrada do usuário (navegador)\".';

  @override
  String get msgConditionalAccessBlocked =>
      'Uma política de Acesso Condicional bloqueou a entrada. Use \"Entrada do usuário (navegador)\" ou consulte seu administrador.';

  @override
  String get msgConsentRequired =>
      'Falta o consentimento para as permissões do aplicativo. Peça ao seu administrador que conceda o consentimento do administrador.';

  @override
  String get msgClientSecretInvalid =>
      'O segredo do cliente é inválido. Informe o valor do segredo, não a ID do segredo.';

  @override
  String get msgClientSecretExpired =>
      'O segredo do cliente expirou. Crie um novo segredo no registro do aplicativo.';

  @override
  String get msgAppNotFound =>
      'O aplicativo de entrada não está disponível neste locatário. Peça ao seu administrador que o permita ou use a entrada pelo navegador com seu próprio registro de aplicativo.';

  @override
  String get msgTenantNotFound =>
      'O locatário não foi encontrado. Verifique a ID do locatário ou o domínio do nome de usuário.';

  @override
  String get msgUsernameInvalid =>
      'Informe o nome de usuário como nome@empresa.com para que o locatário possa ser localizado.';

  @override
  String get msgPublicClientFlowDisabled =>
      'Habilite \"Permitir fluxos de cliente público\" no registro do aplicativo para usar nome de usuário e senha.';

  @override
  String get msgCredentialStoreFailed =>
      'Não foi possível salvar ou ler as credenciais com segurança neste dispositivo.';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String get settingsTooltip => 'Configurações';

  @override
  String get authSectionTitle => 'Método de autenticação';

  @override
  String get authInteractiveTitle => 'Entrada do usuário (navegador)';

  @override
  String get authInteractiveBody =>
      'Entre com sua conta corporativa Microsoft no navegador do sistema. Compatível com MFA e Acesso Condicional. Recomendado.';

  @override
  String get authPasswordTitle => 'Nome de usuário e senha';

  @override
  String get authPasswordBody =>
      'Entre com nome de usuário e senha diretamente no aplicativo. Não é necessária a ID do locatário nem a ID do aplicativo: o locatário é identificado pelo seu nome de usuário.';

  @override
  String get authPasswordWarning =>
      'A Microsoft desaconselha este fluxo. Se a conta exigir MFA, o aplicativo continuará automaticamente com uma entrada por código. Políticas de Acesso Condicional ou a sua organização ainda podem bloqueá-lo, e o aplicativo Microsoft Graph Command Line Tools deve ser permitido. Use a entrada pelo navegador sempre que possível.';

  @override
  String get authDeviceCodeTitle => 'Entrada do usuário com código (MFA)';

  @override
  String get authDeviceCodeBody =>
      'Entre com sua conta corporativa Microsoft em qualquer dispositivo, incluindo a autenticação multifator (MFA). Não é necessária a ID do locatário nem a ID do aplicativo: o locatário é identificado pelo seu nome de usuário.';

  @override
  String get authDeviceCodeShort => 'Entrada com código (MFA)';

  @override
  String get loginIntroDeviceCode =>
      'Informe seu nome de usuário. Você recebe um código curto e entra na página da Microsoft, incluindo a autenticação multifator. Sua senha nunca é digitada neste aplicativo.';

  @override
  String get clientSecretNoteDeviceCode =>
      'Usa o cliente público Microsoft Graph Command Line Tools. MFA é compatível. Algumas organizações bloqueiam este método de entrada com o Acesso Condicional.';

  @override
  String get signInDeviceCode => 'Entrar com código';

  @override
  String get deviceCodeDialogTitle => 'Entrar com um código';

  @override
  String deviceCodeInstruction(Object url) {
    return 'Abra $url em qualquer dispositivo e informe este código. Em seguida, entre e confirme a autenticação multifator, se solicitado.';
  }

  @override
  String get deviceCodeMfaNote =>
      'Esta conta exige autenticação multifator, por isso a entrada continua com um código.';

  @override
  String get deviceCodeOpen => 'Abrir página de entrada';

  @override
  String get deviceCodeCopy => 'Copiar código';

  @override
  String get deviceCodeCopied => 'Código copiado.';

  @override
  String get deviceCodeWaiting => 'Aguardando você concluir a entrada …';

  @override
  String get deviceCodeCodeLabel => 'Código de entrada';

  @override
  String get msgDeviceCodeExpired =>
      'O código expirou antes da conclusão da entrada. Tente novamente.';

  @override
  String get msgDeviceCodeDeclined => 'A entrada foi recusada.';

  @override
  String get authEnterpriseTitle =>
      'Aplicativo corporativo (segredo do cliente)';

  @override
  String get authEnterpriseBody =>
      'Conecte-se como o próprio aplicativo, com um registro de aplicativo e um segredo do cliente. Usa permissões de aplicativo sem um usuário conectado.';

  @override
  String get authEnterpriseWarning =>
      'O segredo do cliente concede acesso em todo o aplicativo. Use um registro de aplicativo dedicado com privilégios mínimos, troque o segredo regularmente e conceda o consentimento do administrador para as permissões de aplicativo.';

  @override
  String get credentialsSectionTitle => 'Credenciais';

  @override
  String get saveCredentialsTitle => 'Salvar credenciais neste dispositivo';

  @override
  String get saveCredentialsBody =>
      'Armazena nome de usuário, senha ou segredo do cliente com criptografia no chaveiro ou keystore do sistema, para que você não precise digitá-los novamente. Desativado por padrão.';

  @override
  String get savedCredentialsPresent =>
      'As credenciais estão salvas neste dispositivo.';

  @override
  String get savedCredentialsNone => 'Nenhuma credencial salva.';

  @override
  String get deleteCredentials => 'Excluir credenciais salvas';

  @override
  String get credentialsDeleted => 'As credenciais salvas foram excluídas.';

  @override
  String get languageSectionTitle => 'Idioma';

  @override
  String authMethodLabel(Object method) {
    return 'Autenticação: $method';
  }

  @override
  String get changeAuth => 'Alterar';

  @override
  String get authInteractiveShort => 'Entrada do usuário';

  @override
  String get authPasswordShort => 'Nome de usuário e senha';

  @override
  String get authEnterpriseShort => 'Aplicativo corporativo';

  @override
  String get usernameLabel => 'Nome de usuário (UPN)';

  @override
  String get passwordLabel => 'Senha';

  @override
  String get clientSecretLabel => 'Valor do segredo do cliente';

  @override
  String get showSecret => 'Mostrar';

  @override
  String get hideSecret => 'Ocultar';

  @override
  String get loginIntroPassword =>
      'Entre com sua conta corporativa Microsoft. O locatário é identificado pelo seu nome de usuário. A senha é enviada diretamente à Microsoft e só é armazenada se você ativar o salvamento nas Configurações.';

  @override
  String get loginIntroEnterprise =>
      'Conecte-se com o registro do seu aplicativo corporativo. O segredo do cliente é enviado diretamente à Microsoft e só é armazenado se você ativar o salvamento nas Configurações.';

  @override
  String get clientSecretNotePassword =>
      'Usa o cliente público Microsoft Graph Command Line Tools da Microsoft, sem necessidade de registro de aplicativo. Sem MFA. O aplicativo recebe somente permissões delegadas.';

  @override
  String get clientSecretNoteEnterprise =>
      'Requer um registro de aplicativo com permissões de aplicativo e consentimento do administrador. O aplicativo atua sem um usuário conectado.';

  @override
  String get signInEnterprise => 'Conectar com aplicativo corporativo';

  @override
  String enterpriseUser(Object clientId) {
    return 'Aplicativo corporativo $clientId';
  }

  @override
  String get rememberNote =>
      'As credenciais são salvas com segurança após uma entrada bem-sucedida (consulte as Configurações).';

  @override
  String get msgBiometricUnsupported =>
      'Este dispositivo não tem impressão digital, reconhecimento facial nem bloqueio de tela que o aplicativo possa usar.';

  @override
  String get msgBiometricNotEnrolled =>
      'Nenhuma impressão digital, reconhecimento facial ou bloqueio de tela está configurado neste dispositivo. Configure um primeiro nas configurações do dispositivo.';

  @override
  String get msgBiometricFailed =>
      'Não foi possível verificar a identidade. Tente novamente.';

  @override
  String get msgBiometricLockedOut =>
      'Muitas tentativas malsucedidas. Aguarde um momento ou desbloqueie o dispositivo com o PIN e tente novamente.';

  @override
  String get appProtectionSectionTitle => 'Proteção do aplicativo';

  @override
  String get appLockTitle => 'Desbloquear com biometria';

  @override
  String get appLockBody =>
      'Impressão digital, rosto ou o PIN do dispositivo é necessário para abrir o aplicativo. As credenciais salvas permanecem bloqueadas até você desbloquear o aplicativo.';

  @override
  String get appLockEnableReason =>
      'Confirme sua identidade para ativar o bloqueio do aplicativo';

  @override
  String get appLockDisableReason =>
      'Confirme sua identidade para desativar o bloqueio do aplicativo';

  @override
  String get appLockEnabledNote => 'O bloqueio do aplicativo está ativado.';

  @override
  String get appLockDisabledNote => 'O bloqueio do aplicativo está desativado.';

  @override
  String get appLockTimeoutTitle => 'Bloquear o aplicativo';

  @override
  String get lockTimeoutImmediately => 'Imediatamente ao sair do aplicativo';

  @override
  String get lockTimeoutOneMinute => 'Após 1 minuto';

  @override
  String get lockTimeoutFiveMinutes => 'Após 5 minutos';

  @override
  String get lockTimeoutFifteenMinutes => 'Após 15 minutos';

  @override
  String get saveCredentialsLockHint =>
      'Dica: ative o bloqueio do aplicativo em \"Proteção do aplicativo\" para que as credenciais salvas só possam ser usadas depois que você desbloquear o aplicativo.';

  @override
  String get lockTitle => 'O aplicativo está bloqueado';

  @override
  String get lockBody =>
      'Verifique sua identidade para abrir o aplicativo e suas credenciais salvas.';

  @override
  String get lockUnlockButton => 'Desbloquear';

  @override
  String get lockUnlockReason => 'Desbloquear o Autopilot Companion App';

  @override
  String get lockResetLink =>
      'Não consegue desbloquear? Redefinir o aplicativo';

  @override
  String get lockResetTitle => 'Redefinir o aplicativo?';

  @override
  String get lockResetBody =>
      'Isso exclui as credenciais salvas e as IDs de locatário e de aplicativo salvas e desativa o bloqueio do aplicativo. O idioma e o método de entrada são mantidos.';

  @override
  String get lockResetConfirm => 'Excluir dados e redefinir';

  @override
  String get loginAppTitle =>
      'Aplicativo Companion para Microsoft Intune Autopilot';

  @override
  String get loginAppSubtitle =>
      'Localize dispositivos Windows Autopilot com um código QR ou código de barras e prepare-os para o pré-provisionamento (White Glove): nome do dispositivo, marca de grupo e usuário atribuído.';

  @override
  String get loginRefsTitle => 'Baseado em';

  @override
  String get loginRefsIntro =>
      'Sucessor do aplicativo de exemplo Xamarin da Microsoft, ampliado com ideias da versão Power Apps.';

  @override
  String get loginRefMicrosoft =>
      'Windows Autopilot Companion (aplicativo de exemplo da Microsoft, arquivado)';

  @override
  String get loginRefMike => 'Autopilot Companion Power App (Mike’s MDM Blog)';

  @override
  String get loginDisclaimer =>
      'Aplicativo independente da Carecon. Sem afiliação, aprovação ou patrocínio da Microsoft. Microsoft, Intune, Windows e Entra são marcas registradas do grupo de empresas Microsoft.';

  @override
  String get openInBrowser => 'Abrir no navegador';

  @override
  String get navApps => 'Aplicativos';

  @override
  String get appsTitle => 'Pesquisa de aplicativos do Intune';

  @override
  String get appsIntro =>
      'Informe uma ID de aplicativo do log da Intune Management Extension ou parte do nome do aplicativo. Isso mostra qual aplicativo está por trás de uma ID, por exemplo quando a Enrollment Status Page (ESP) falha.';

  @override
  String get appsSearchHint => 'ID ou nome do aplicativo';

  @override
  String get appsSearchAction => 'Pesquisar aplicativos';

  @override
  String get appsPaste => 'Colar da área de transferência';

  @override
  String appsResultCount(Object count) {
    return 'Resultados: $count';
  }

  @override
  String get appsEmptyTitle => 'Nenhum aplicativo encontrado';

  @override
  String get appsEmptyBody =>
      'Verifique a ID ou o nome. A conta precisa de permissão para ler aplicativos do Intune.';

  @override
  String get appsIdLabel => 'ID do aplicativo';

  @override
  String get appsCopyId => 'Copiar ID do aplicativo';

  @override
  String get appsIdCopied => 'ID do aplicativo copiada.';

  @override
  String get appsAssigned => 'Atribuído';

  @override
  String get appsNotAssigned => 'Não atribuído';

  @override
  String appsPublisher(Object publisher) {
    return 'Editor: $publisher';
  }

  @override
  String appsCreated(Object date) {
    return 'Criado em: $date';
  }

  @override
  String appsModified(Object date) {
    return 'Modificado em: $date';
  }

  @override
  String get msgAppQueryInvalid =>
      'Informe uma ID de aplicativo (GUID) ou pelo menos dois caracteres do nome do aplicativo.';

  @override
  String get msgIntuneAppNotFound =>
      'Nenhum aplicativo do Intune com esta ID foi encontrado.';

  @override
  String get msgInvalidAppId =>
      'ID de aplicativo inválida. Nenhuma solicitação foi enviada.';

  @override
  String get groupTagsLoading => 'Carregando marcas de grupo do Intune …';

  @override
  String get groupTagsReload => 'Recarregar marcas de grupo';

  @override
  String get groupTagHelper =>
      'Somente marcas de grupo já usadas no Intune podem ser selecionadas. Uma nova marca precisa da sua confirmação.';

  @override
  String get groupTagAddNew => 'Adicionar nova marca de grupo …';

  @override
  String groupTagNewItem(Object tag) {
    return '$tag (nova)';
  }

  @override
  String get groupTagNewTitle => 'Nova marca de grupo';

  @override
  String get groupTagNewLabel => 'Nome da nova marca de grupo';

  @override
  String get groupTagNewContinue => 'Continuar';

  @override
  String get groupTagConfirmTitle => 'Criar nova marca de grupo?';

  @override
  String groupTagConfirmBody(Object tag) {
    return '“$tag” ainda não é usada por nenhum dispositivo Autopilot neste locatário. Ela é criada quando você salva as alterações. Verifique a grafia, pois grupos dinâmicos e atribuições do Autopilot dependem da marca.';
  }

  @override
  String get groupTagConfirmAction => 'Criar marca';

  @override
  String get navEnroll => 'Registrar';

  @override
  String get enrollTitle => 'Registrar novos dispositivos';

  @override
  String get enrollIntro =>
      'Registre um dispositivo novo no Windows Autopilot com o hash de hardware, como Get-WindowsAutopilotInfo -Online, e aguarde até que tudo esteja pronto.';

  @override
  String get enrollGuideTitle => 'Passo a passo';

  @override
  String get enrollStep1Title =>
      'Abra uma janela de comando no novo dispositivo';

  @override
  String get enrollStep1Body =>
      'Durante a configuração do Windows (OOBE), pressione Shift+F10, digite powershell e pressione Enter. Em um dispositivo que já está em uso, abra o Windows PowerShell como administrador.';

  @override
  String get enrollStep2Title => 'Instale o script';

  @override
  String get enrollStep2Body =>
      'Execute este comando. Ele instala a versão da comunidade do Get-WindowsAutopilotInfo, que pode exibir o hash de hardware como códigos QR.';

  @override
  String get enrollStep3Title => 'Gere o hash de hardware';

  @override
  String get enrollStep3Body =>
      'Execute o script com -QRCode. Ele lê o hash de hardware e o exibe como uma série de códigos QR na tela do novo dispositivo. Marca de grupo, usuário principal, nome do dispositivo e grupos são parâmetros opcionais; você também pode escolhê-los no aplicativo.';

  @override
  String get enrollStep4Title => 'Escaneie o hash de hardware';

  @override
  String get enrollStep4Body =>
      'Toque em “Escanear hash de hardware” e aponte a câmera para os códigos QR. A ordem não importa. Você também pode importar o arquivo CSV do Get-WindowsAutopilotInfo ou colar o texto dele.';

  @override
  String get enrollStep5Title =>
      'Atribua marca de grupo, usuário principal e grupos';

  @override
  String get enrollStep5Body =>
      'Confira o que os códigos QR trouxeram e escolha a marca de grupo, o usuário principal e os grupos do novo dispositivo. Depois, adicione o dispositivo à fila. Repita as etapas 3 a 5 para cada novo dispositivo.';

  @override
  String get enrollStep6Title => 'Inicie a fila e aguarde a conclusão';

  @override
  String get enrollStep6Body =>
      'Inicie a fila. O aplicativo importa todos os dispositivos ao mesmo tempo, aguarda o registro deles e aplica suas escolhas. A fila mostra o status de cada dispositivo. Você pode pular a espera ou sair da página; os registros continuam enquanto o aplicativo permanecer aberto. Isso normalmente leva alguns minutos.';

  @override
  String get enrollStep7Title => 'Reinicie e continue com o Autopilot';

  @override
  String get enrollStep7Body =>
      'Quando a fila indicar que um dispositivo está pronto, reinicie esse dispositivo e continue com a implantação do Autopilot.';

  @override
  String get enrollCopy => 'Copiar';

  @override
  String get enrollCopied => 'Copiado para a área de transferência.';

  @override
  String get enrollScanButton => 'Escanear hash de hardware';

  @override
  String get enrollDemoSample =>
      'Usar um hash de hardware de exemplo (demonstração)';

  @override
  String get hashScanTitle => 'Escanear hash de hardware';

  @override
  String get hashScanNotice =>
      'Aponte a câmera para os códigos QR no novo dispositivo. Cada código é uma parte do hash de hardware. A ordem não importa e códigos repetidos são ignorados.';

  @override
  String hashProgress(Object received, Object total) {
    return 'Parte $received de $total';
  }

  @override
  String get hashWaitingFirst => 'Aguardando o primeiro código …';

  @override
  String get hashImportCsv => 'Importar arquivo CSV';

  @override
  String get hashCsvTypeLabel => 'Arquivo CSV ou de texto';

  @override
  String get hashManualHint =>
      'Ou cole o texto CSV do Get-WindowsAutopilotInfo ou o texto de um código.';

  @override
  String get hashManualLabel => 'Dados do hash de hardware';

  @override
  String get enrollNewDeviceTitle => 'Novo dispositivo';

  @override
  String get enrollSerialLabel => 'Número de série';

  @override
  String enrollHashLength(Object length) {
    return 'Hash de hardware: $length caracteres';
  }

  @override
  String get enrollSettingsIntro =>
      'Escolha o que o dispositivo recebe. Tudo isso é opcional. Os valores dos códigos QR já estão preenchidos.';

  @override
  String enrollPlannedName(Object name) {
    return 'Nome de dispositivo planejado: $name';
  }

  @override
  String enrollTagFromCode(Object tag) {
    return 'A marca de grupo “$tag” dos códigos QR ainda não é usada neste locatário.';
  }

  @override
  String get enrollTagFromCodeAction => 'Revisar nova marca de grupo';

  @override
  String enrollPrefillMissing(Object items) {
    return 'Não encontrado neste locatário, escolha novamente: $items';
  }

  @override
  String get enrollUserTitle => 'Usuário principal';

  @override
  String get enrollUserNone => 'Sem usuário principal';

  @override
  String get enrollGroupsTitle => 'Grupos';

  @override
  String get enrollGroupsHelp =>
      'O dispositivo é adicionado a estes grupos de segurança depois de registrado. Grupos com associação dinâmica não são oferecidos.';

  @override
  String get enrollNoGroups => 'Nenhum grupo selecionado';

  @override
  String get enrollAddGroup => 'Adicionar grupo';

  @override
  String get enrollRemoveGroup => 'Remover grupo';

  @override
  String get groupPickerTitle => 'Pesquisar grupos no locatário';

  @override
  String get groupPickerLabel => 'Nome do grupo (prefixo)';

  @override
  String get groupPickerLimit =>
      'No máximo 25 resultados. Refine a pesquisa, se necessário.';

  @override
  String get enrollStart => 'Adicionar à fila';

  @override
  String get enrollConfirmTitle => 'Iniciar o registro?';

  @override
  String get enrollConfirmAction => 'Iniciar';

  @override
  String get enrollStepCheck =>
      'Verificar se o dispositivo ainda não está registrado';

  @override
  String get enrollStepImport => 'Importar o hash de hardware';

  @override
  String get enrollStepRegister => 'Aguardar o registro no Autopilot';

  @override
  String get enrollStepGroupTag =>
      'Definir marca de grupo e nome de dispositivo planejado';

  @override
  String get enrollStepUser => 'Atribuir o usuário principal';

  @override
  String get enrollStepGroups => 'Adicionar o dispositivo a grupos';

  @override
  String get enrollStepProfile => 'Aguardar o perfil de implantação';

  @override
  String get enrollStatusWaiting => 'Aguardando';

  @override
  String get enrollStatusRunning => 'Em execução';

  @override
  String get enrollStatusDone => 'Concluído';

  @override
  String get enrollStatusFailed => 'Falhou';

  @override
  String get enrollStatusSkipped => 'Ignorado';

  @override
  String get enrollSkipWait => 'Não aguardar mais';

  @override
  String get enrollIncompleteTitle => 'Registro concluído com problemas';

  @override
  String get enrollIncompleteBody =>
      'Abra os dispositivos que precisam de atenção e verifique as etapas marcadas como com falha. Um dispositivo pode ter sido registrado mesmo assim; você pode concluir o restante na página do dispositivo.';

  @override
  String get enrollOpenDevice => 'Abrir página do dispositivo';

  @override
  String get enrollWaitAgain => 'Aguardar o perfil novamente';

  @override
  String get msgHashFormatInvalid =>
      'Estes não são dados de hash de hardware do Get-WindowsAutopilotInfo.';

  @override
  String get msgHashSerialInvalid =>
      'O número de série nos dados do hash de hardware está ausente ou é inválido.';

  @override
  String get msgHashDataInvalid =>
      'O hash de hardware está incompleto ou não são dados Base64 válidos.';

  @override
  String get msgHashPartInvalid =>
      'Este código QR não é uma parte válida de um hash de hardware.';

  @override
  String get msgHashPartsMismatch =>
      'As partes escaneadas não se encaixam. Escaneie a série novamente desde o início.';

  @override
  String get msgNoGroupsFound => 'Nenhum grupo encontrado.';

  @override
  String msgEnrollAlreadyRegistered(Object serial) {
    return 'Um dispositivo com o número de série $serial já está registrado no Autopilot.';
  }

  @override
  String msgEnrollImportFailed(Object error, Object code) {
    return 'A Microsoft rejeitou o hash de hardware: $error (código $code).';
  }

  @override
  String get msgEnrollTimeout =>
      'Isso demorou demais. A importação ainda pode terminar em segundo plano; verifique a lista de dispositivos mais tarde.';

  @override
  String msgEnrollGroupAddFailed(Object group) {
    return 'Não foi possível adicionar o dispositivo ao grupo “$group”. Grupos dinâmicos não aceitam membros diretamente.';
  }

  @override
  String get msgEnrollEntraObjectMissing =>
      'O objeto de dispositivo do Entra ainda não existe, então nenhum grupo pôde ser atribuído.   Adicione os grupos depois.';

  @override
  String get groupAccessTitle => 'Adicionar novos dispositivos a grupos';

  @override
  String get groupAccessBody =>
      'A entrada pelo navegador também solicita as permissões Group.Read.All e GroupMember.ReadWrite.All. Elas exigem o consentimento do administrador; sem ele, a entrada é bloqueada. Os outros métodos de entrada usam as permissões do registro de aplicativo.';

  @override
  String get navRecent => 'Recentes';

  @override
  String get enrollQueueTitle => 'Fila de registro';

  @override
  String get enrollQueueIntro =>
      'Escaneie vários dispositivos e adicione-os à fila; depois, inicie todos de uma vez. Os dispositivos são registrados em paralelo e você vê aqui o status de cada um.';

  @override
  String get enrollQueueEmpty =>
      'A fila está vazia. Escaneie um dispositivo e adicione-o à fila.';

  @override
  String enrollQueueAdded(Object serial) {
    return '$serial foi adicionado à fila.';
  }

  @override
  String get enrollQueueOpen => 'Abrir fila';

  @override
  String get enrollQueueStartAll => 'Iniciar todos';

  @override
  String enrollQueueStartBody(Object count, Object parallel) {
    return 'Dispositivos a iniciar: $count.\n\nOs hashes de hardware são importados para o Windows Autopilot deste locatário e os dispositivos são registrados em paralelo (no máximo $parallel ao mesmo tempo). O aplicativo precisa permanecer aberto até que os registros terminem.';
  }

  @override
  String get enrollWaitProfileTitle => 'Aguardar o perfil de implantação';

  @override
  String get enrollWaitProfileHelp =>
      'Quando desativado, um dispositivo é concluído assim que é registrado e suas escolhas são aplicadas, sem aguardar o perfil de implantação. Vale para os registros iniciados depois.';

  @override
  String get enrollSkipWaitAll => 'Não aguardar mais (todos os dispositivos)';

  @override
  String get enrollQueueRemove => 'Remover da fila';

  @override
  String get enrollQueueRemoveTitle => 'Remover este dispositivo da fila?';

  @override
  String enrollQueueRemoveBody(Object serial) {
    return '$serial será removido da fila. Um registro em andamento é interrompido. Um dispositivo que já foi importado continua registrado no Autopilot.';
  }

  @override
  String get enrollQueueRemoveAction => 'Remover';

  @override
  String get enrollQueueClear => 'Remover todos';

  @override
  String get enrollQueueClearTitle => 'Remover todos os dispositivos da fila?';

  @override
  String enrollQueueClearBody(Object count) {
    return 'Dispositivos na fila: $count. Os registros em andamento são interrompidos. Os dispositivos que já foram importados continuam registrados no Autopilot.';
  }

  @override
  String get enrollQueueReadyTitle => 'Todos os dispositivos estão prontos';

  @override
  String get enrollQueueReadyBody =>
      'Reinicie agora os novos dispositivos (no PowerShell: Restart-Computer, na janela de comando: shutdown /r /t 0) e continue com a implantação do Autopilot.';

  @override
  String get enrollBackgroundNote =>
      'Você pode sair desta página. Os registros continuam enquanto o aplicativo permanecer aberto.';

  @override
  String get enrollStateQueued => 'Na fila';

  @override
  String get enrollStateRunning => 'Em andamento';

  @override
  String get enrollStateReady => 'Pronto';

  @override
  String get enrollStateRegistered => 'Registrado';

  @override
  String get enrollStateAttention => 'Requer atenção';

  @override
  String get enrollStateFailed => 'Falhou';

  @override
  String get enrollStateStopped => 'Interrompido';

  @override
  String enrollStepOf(Object step, Object total, Object name) {
    return 'Etapa $step de $total: $name';
  }

  @override
  String get enrollHintReady =>
      'Reinicie o dispositivo (PowerShell: Restart-Computer) e continue com o Autopilot.';

  @override
  String get enrollHintRegistered =>
      'Registrado e configurado. O perfil de implantação não foi aguardado.';

  @override
  String msgEnrollQueueDuplicate(Object serial) {
    return 'O dispositivo $serial já está na fila.';
  }

  @override
  String get msgRecentHoursInvalid =>
      'Digite um número inteiro de horas de 1 a 720.';

  @override
  String get recentTitle => 'Dispositivos registrados recentemente';

  @override
  String get recentIntro =>
      'Dispositivos registrados no Intune no período escolhido, do mais recente para o mais antigo.';

  @override
  String recentPeriodMinutes(Object minutes) {
    return '$minutes min';
  }

  @override
  String recentPeriodHours(Object hours) {
    return '$hours h';
  }

  @override
  String get recentCustom => 'Personalizado';

  @override
  String get recentCustomLabel => 'Horas (1–720)';

  @override
  String get recentCustomApply => 'Mostrar';

  @override
  String get recentRefresh => 'Atualizar';

  @override
  String recentSummary(Object period, Object count) {
    return 'Registrados nos últimos $period: $count';
  }

  @override
  String get recentEmpty => 'Nenhum dispositivo foi registrado neste período.';

  @override
  String recentTruncated(Object count) {
    return 'Apenas $count dispositivos foram lidos. Escolha um período menor para ver todos os dispositivos.';
  }

  @override
  String recentAgoMinutes(Object minutes) {
    return 'há $minutes min';
  }

  @override
  String recentAgoHours(Object hours) {
    return 'há $hours h';
  }

  @override
  String get recentComplianceOk => 'Em conformidade';

  @override
  String get recentComplianceNot => 'Fora de conformidade';

  @override
  String get recentComplianceUnknown => 'Conformidade desconhecida';

  @override
  String get recentDetailsTitle => 'Detalhes do dispositivo';

  @override
  String get recentHardwareLabel => 'Hardware';

  @override
  String get recentSystemLabel => 'Sistema operacional';

  @override
  String get recentEnrolledLabel => 'Registrado';

  @override
  String get recentNoAutopilot =>
      'Este dispositivo não está registrado no Windows Autopilot, portanto não tem marca de grupo nem usuário atribuído do Autopilot.';

  @override
  String get recentGroupsFailed =>
      'Não foi possível ler os grupos. Provavelmente falta a permissão Group.Read.All (consulte Configurações → Adicionar novos dispositivos a grupos).';

  @override
  String hashCycleHint(Object total, Object seconds) {
    return 'Os códigos mudam sozinhos, a cada segundo por padrão. Uma rodada de $total códigos leva cerca de $seconds segundos nessa velocidade. Mantenha a câmera na tela até que todas as partes sejam coletadas.';
  }

  @override
  String hashMissingParts(Object parts) {
    return 'Ainda faltam: $parts';
  }

  @override
  String get hashStartOver => 'Recomeçar';

  @override
  String get hashAutoScan =>
      'Escaneamento automático: mantenha a câmera parada em frente à tela. Uma imagem é verificada aproximadamente a cada segundo.';

  @override
  String get ownAppRegistration => 'Registro de aplicativo próprio (opcional)';

  @override
  String get ownAppRegistrationHint =>
      'Necessário somente se sua organização bloquear o cliente da Microsoft. Deixe em branco para usar o cliente integrado.';
}
