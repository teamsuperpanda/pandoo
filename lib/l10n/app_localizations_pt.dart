// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Renomear lista';

  @override
  String get listName => 'Nome da lista';

  @override
  String get cancel => 'Cancelar';

  @override
  String get rename => 'Renomear';

  @override
  String get delete => 'Excluir';

  @override
  String get deleteList => 'Excluir lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Tem certeza que deseja excluir \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Limpar itens concluídos';

  @override
  String get cleanConfirmation =>
      'Remover todos os itens concluídos desta lista?';

  @override
  String get clean => 'Limpar';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
      zero: 'Nenhum item',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Configurações';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Alternar tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get close => 'Fechar';

  @override
  String get listExists => 'A lista já existe';

  @override
  String listExistsMessage(Object name) {
    return '\"$name\" já existe';
  }

  @override
  String get addNewList => 'Adicionar nova lista...';

  @override
  String get addNewItem => 'Adicionar novo item...';

  @override
  String get language => 'Idioma';

  @override
  String get nameCannotBeEmpty => 'O nome não pode estar vazio';

  @override
  String get pin => 'Fixar';

  @override
  String get unpin => 'Desfixar';

  @override
  String get animateAddButton => 'Animação';

  @override
  String get hapticFeedback => 'Retorno háptico';

  @override
  String get searchItems => 'Pesquisar itens...';

  @override
  String completedItemLabel(Object title) {
    return 'Concluído: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Não concluído: $title';
  }

  @override
  String get reorderList => 'Reordenar lista';

  @override
  String get pinnedList => 'Lista fixada';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get pinnedBoundaryMessage =>
      'As listas fixadas ficam no topo. Use o menu para fixar ou desafixar.';

  @override
  String get about => 'Sobre';

  @override
  String versionLabel(Object version) {
    return 'Versão $version';
  }

  @override
  String get builtBy => 'Criado por Team Super Panda';

  @override
  String get privacy => 'Privacidade';

  @override
  String get privacyStatement =>
      'O Pandoo guarda tudo no seu dispositivo. Não há contas, pedidos de rede nem telemetria. Os seus dados nunca saem do dispositivo.';

  @override
  String get thirdPartyLicenses => 'Licenças de terceiros';

  @override
  String get sourceCode => 'Código-fonte';

  @override
  String get license => 'Licença';

  @override
  String get mitLicense => 'Licença MIT';

  @override
  String get settingsErrorTitle => 'Não foi possível guardar a configuração';

  @override
  String get settingsErrorMessage =>
      'A alteração foi revertida. Tente novamente.';

  @override
  String get undo => 'Anular';

  @override
  String get itemDeleted => 'Item excluído';

  @override
  String get completedItemsRemoved => 'Itens concluídos removidos';

  @override
  String get listDeleted => 'Lista excluída';

  @override
  String get storageErrorTitle => 'Não foi possível guardar';

  @override
  String get storageErrorMessage =>
      'Não foi possível guardar a alteração. Tente novamente.';

  @override
  String get startupErrorTitle =>
      'Não foi possível abrir o armazenamento local';

  @override
  String get startupErrorMessage =>
      'Os seus dados continuam neste dispositivo. Tente novamente primeiro. Se as tentativas continuarem a falhar, copie os diagnósticos ou reinicie os dados locais como último recurso.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get copyDiagnostics => 'Copiar diagnósticos';

  @override
  String get diagnosticsCopied => 'Diagnósticos copiados';

  @override
  String get resetLocalData => 'Reiniciar dados locais';

  @override
  String get resetConfirmTitle => 'Reiniciar dados locais?';

  @override
  String get resetConfirmMessage =>
      'Isto exclui todas as listas e configurações deste dispositivo e não pode ser desfeito. Copie primeiro os diagnósticos se quiser ajuda para recuperar os dados.';

  @override
  String get nameTooLong => 'O nome deve ter no máximo 80 caracteres';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens não puderam ser lidos',
      one: '1 item não pôde ser lido',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Não foi possível ler todo o ficheiro de dados';

  @override
  String get exportRawData => 'Exportar dados brutos';

  @override
  String rawDataSaved(String path) {
    return 'Dados brutos guardados em $path';
  }

  @override
  String get rawDataExportFailed =>
      'Não foi possível guardar os dados brutos. Tente novamente.';

  @override
  String get deepLinkNotFoundTitle => 'Não foi possível abrir a ligação';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Não existe nenhuma lista com o nome \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Esse item já não está em \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Isto não é uma ligação do Pandoo';

  @override
  String get backup => 'Cópia de segurança';

  @override
  String get storageUsed => 'Armazenamento usado';

  @override
  String get exportBackup => 'Exportar cópia de segurança';

  @override
  String get backupSavedTitle => 'Cópia de segurança guardada';

  @override
  String backupSavedMessage(Object path) {
    return 'Guardada em $path';
  }

  @override
  String get backupFailedMessage =>
      'Não foi possível escrever a cópia de segurança. Tente novamente.';

  @override
  String get importBackup => 'Importar cópia de segurança';

  @override
  String get importPreviewTitle => 'Importar cópia de segurança';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Esta cópia de segurança tem $lists listas e $items itens.\n$newLists listas são novas e $replacedLists já existem.\n$newItems itens são novos e $replacedItems já existem.';
  }

  @override
  String get importReplaceHint =>
      'Substituir elimina todas as listas atuais. Primeiro é guardada uma cópia de segurança.';

  @override
  String get importMerge => 'Combinar';

  @override
  String get importReplace => 'Substituir tudo';

  @override
  String get importCompleteTitle => 'Importação concluída';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importadas $lists listas e $items itens.';
  }

  @override
  String get importFailedTitle => 'Falha na importação';

  @override
  String get importFailedMessage =>
      'Não foi possível importar a cópia de segurança. As suas listas não foram alteradas. Tente novamente.';

  @override
  String get importRestoreFailedMessage =>
      'A importação falhou e não foi possível restaurar as listas anteriores. Importe a cópia de segurança que o Pandoo guardou antes desta importação.';

  @override
  String get exportCalendar => 'Exportar calendário';

  @override
  String get exportCsv => 'Exportar CSV';

  @override
  String get csvFailedMessage =>
      'Não foi possível escrever o ficheiro. Tente novamente.';

  @override
  String get csvShareFailedMessage =>
      'Não foi possível partilhar o ficheiro. Tente novamente.';

  @override
  String get encryptExport => 'Criptografar cópia de segurança';

  @override
  String get encryptExportWarning =>
      'Não há forma de recuperar uma frase-passe perdida. Se a esquecer, a cópia de segurança não poderá ser aberta.';

  @override
  String get passphrase => 'Frase-passe';

  @override
  String get confirmPassphrase => 'Confirmar frase-passe';

  @override
  String get passphraseMismatch => 'As frases-passe não coincidem.';

  @override
  String get archive => 'Arquivo';

  @override
  String get archiveEmpty => 'Nenhum item arquivado';

  @override
  String get allArchivedTitle => 'Todos os itens estão arquivados';

  @override
  String get restore => 'Restaurar';

  @override
  String get permanentDelete => 'Excluir permanentemente';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Excluir \"$listTitle\" permanentemente? Isso não pode ser desfeito.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed de $total concluídos';
  }

  @override
  String get onboardingTitle1 => 'Bem-vindo ao Pandoo';

  @override
  String get onboardingBody1 =>
      'Uma aplicação gratuita e privada de listas de tarefas. Sem conta e sem nuvem.';

  @override
  String get onboardingTitle2 => 'As suas listas ficam neste dispositivo';

  @override
  String get onboardingBody2 =>
      'Tudo é guardado localmente. Exporte uma cópia de segurança quando quiser.';

  @override
  String get onboardingTitle3 => 'Encontre as coisas depressa';

  @override
  String get onboardingBody3 =>
      'Organize com listas e etiquetas. Fixe uma lista para que fique no topo.';

  @override
  String get onboardingNext => 'Seguinte';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboardingSample => 'Começar com uma lista de exemplo';

  @override
  String get onboardingSkip => 'Ignorar';

  @override
  String get onboardingSwipeHint => 'Deslize para ver mais';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leite';

  @override
  String get sampleItemEggs => 'Ovos';

  @override
  String get sampleItemBread => 'Pão';

  @override
  String get sampleListAdded => 'Lista de exemplo adicionada';

  @override
  String get emptyHomeTitle => 'Ainda não há listas';

  @override
  String get emptyHomeBody => 'Crie uma lista para começar.';

  @override
  String get emptyHomeCta => 'Criar uma lista';

  @override
  String get emptyListTitle => 'Ainda não há nada aqui';

  @override
  String get emptyListCta => 'Adicionar um item';

  @override
  String get noResultsTitle => 'Nenhum resultado';

  @override
  String noResultsMessage(Object query) {
    return 'Nenhum item corresponde a \"$query\"';
  }

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get dueDate => 'Data de vencimento';

  @override
  String get dueTime => 'Hora de vencimento';

  @override
  String get clearDueDate => 'Limpar data de vencimento';

  @override
  String get sortByDueDate => 'Ordenar por data de vencimento';

  @override
  String get showArchived => 'Mostrar arquivados';

  @override
  String get accentGreen => 'Verde';

  @override
  String get accentBlue => 'Azul';

  @override
  String get accentPurple => 'Roxo';

  @override
  String get accentOrange => 'Laranja';

  @override
  String get priority => 'Prioridade';

  @override
  String get priorityNone => 'Nenhuma';

  @override
  String get priorityLow => 'Baixa';

  @override
  String get priorityMedium => 'Média';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get sortByPriority => 'Ordenar por prioridade';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Pesquisar nas notas';

  @override
  String get dragToReorder => 'Arraste para reordenar';

  @override
  String get tags => 'Etiquetas';

  @override
  String get addTagsHint => 'Adicione etiquetas separadas por vírgulas';

  @override
  String get noTagsYet => 'Ainda não há etiquetas';

  @override
  String get notificationPermissionTitle =>
      'Ativar lembretes de data de vencimento';

  @override
  String get notificationPermissionMessage =>
      'O Pandoo pode lembrá-lo quando chegar a hora de um item com hora definida. Os lembretes ficam neste dispositivo.';

  @override
  String get notificationPermissionAction => 'Ativar notificações';

  @override
  String get agendaTitle => 'Hoje e próximos';

  @override
  String get todayTab => 'Hoje';

  @override
  String get upcomingTab => 'Próximos';

  @override
  String get nothingDueToday => 'Nada para hoje';

  @override
  String get noUpcomingItems => 'Nenhum item próximo';

  @override
  String get quickAddTitle => 'Adição rápida';

  @override
  String get quickAddHint => 'Tarefa, ex. amanhã 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Sem data';

  @override
  String get quickAddSave => 'Adicionar';

  @override
  String get customizeList => 'Personalizar lista';

  @override
  String get listIcon => 'Ícone';

  @override
  String get listColor => 'Cor';

  @override
  String get listDefault => 'Padrão';

  @override
  String get save => 'Guardar';

  @override
  String get addSubtask => 'Adicionar subtarefa';

  @override
  String get completeSubtasksTitle => 'Concluir subtarefas?';

  @override
  String get completeSubtasksAll => 'Concluir subtarefas';

  @override
  String get completeOnlyItem => 'Apenas este item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtarefas também serão excluídas.',
      one: '1 subtarefa também será excluída.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Widget do ecrã principal';

  @override
  String get widgetSourceLabel => 'O widget mostra';

  @override
  String get widgetSourceHint =>
      'O widget é atualizado quando o Pandoo é aberto ou quando as suas listas mudam.';

  @override
  String get repeat => 'Repetir';

  @override
  String get repeatEvery => 'A cada';

  @override
  String get repeatDaily => 'Diário';

  @override
  String get repeatWeekly => 'Semanal';

  @override
  String get repeatMonthly => 'Mensal';

  @override
  String get repeatYearly => 'Anual';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count dias',
      one: 'Todos os dias',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count semanas',
      one: 'Todas as semanas',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count meses',
      one: 'Todos os meses',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count anos',
      one: 'Todos os anos',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Novidades';

  @override
  String get copyLink => 'Copiar ligação';

  @override
  String get linkCopied => 'Ligação copiada';

  @override
  String get linkCopyFailed => 'Não foi possível copiar a ligação';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Renomear Lista';

  @override
  String get listName => 'Nome da Lista';

  @override
  String get cancel => 'Cancelar';

  @override
  String get rename => 'Renomear';

  @override
  String get delete => 'Excluir';

  @override
  String get deleteList => 'Excluir Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Tem certeza que deseja excluir \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Limpar Itens Concluídos';

  @override
  String get cleanConfirmation =>
      'Remover todos os itens concluídos desta lista?';

  @override
  String get clean => 'Limpar';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
      zero: 'Nenhum item',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Configurações';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Alternar tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get close => 'Fechar';

  @override
  String get listExists => 'Lista Já Existe';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' já existe';
  }

  @override
  String get addNewList => 'Adicionar nova lista...';

  @override
  String get addNewItem => 'Adicionar novo item...';

  @override
  String get language => 'Idioma';

  @override
  String get nameCannotBeEmpty => 'O nome não pode estar vazio';

  @override
  String get pin => 'Fixar';

  @override
  String get unpin => 'Desfixar';

  @override
  String get animateAddButton => 'Animação';

  @override
  String get hapticFeedback => 'Retorno háptico';

  @override
  String get searchItems => 'Pesquisar itens...';

  @override
  String completedItemLabel(Object title) {
    return 'Concluído: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Não concluído: $title';
  }

  @override
  String get reorderList => 'Reordenar lista';

  @override
  String get pinnedList => 'Lista fixada';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get pinnedBoundaryMessage =>
      'As listas fixadas ficam no topo. Use o menu para fixar ou desafixar.';

  @override
  String get about => 'Sobre';

  @override
  String versionLabel(Object version) {
    return 'Versão $version';
  }

  @override
  String get builtBy => 'Criado por Team Super Panda';

  @override
  String get privacy => 'Privacidade';

  @override
  String get privacyStatement =>
      'O Pandoo armazena tudo no seu dispositivo. Não há contas, requisições de rede nem telemetria. Seus dados nunca saem do dispositivo.';

  @override
  String get thirdPartyLicenses => 'Licenças de terceiros';

  @override
  String get sourceCode => 'Código-fonte';

  @override
  String get license => 'Licença';

  @override
  String get mitLicense => 'Licença MIT';

  @override
  String get settingsErrorTitle => 'Não foi possível salvar a configuração';

  @override
  String get settingsErrorMessage =>
      'A alteração foi revertida. Tente novamente.';

  @override
  String get undo => 'Desfazer';

  @override
  String get itemDeleted => 'Item excluído';

  @override
  String get completedItemsRemoved => 'Itens concluídos removidos';

  @override
  String get listDeleted => 'Lista excluída';

  @override
  String get storageErrorTitle => 'Não foi possível salvar';

  @override
  String get storageErrorMessage =>
      'Não foi possível salvar a alteração. Tente novamente.';

  @override
  String get startupErrorTitle =>
      'Não foi possível abrir o armazenamento local';

  @override
  String get startupErrorMessage =>
      'Seus dados continuam neste dispositivo. Tente novamente primeiro. Se as tentativas continuarem falhando, copie os diagnósticos ou redefina os dados locais como último recurso.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get copyDiagnostics => 'Copiar diagnósticos';

  @override
  String get diagnosticsCopied => 'Diagnósticos copiados';

  @override
  String get resetLocalData => 'Redefinir dados locais';

  @override
  String get resetConfirmTitle => 'Redefinir dados locais?';

  @override
  String get resetConfirmMessage =>
      'Isso exclui todas as listas e configurações deste dispositivo e não pode ser desfeito. Copie os diagnósticos primeiro se quiser ajuda para recuperar os dados.';

  @override
  String get nameTooLong => 'O nome deve ter no máximo 80 caracteres';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens não puderam ser lidos',
      one: '1 item não pôde ser lido',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Não foi possível ler todo o arquivo de dados';

  @override
  String get exportRawData => 'Exportar dados brutos';

  @override
  String rawDataSaved(String path) {
    return 'Dados brutos salvos em $path';
  }

  @override
  String get rawDataExportFailed =>
      'Não foi possível salvar os dados brutos. Tente novamente.';

  @override
  String get deepLinkNotFoundTitle => 'Não foi possível abrir o link';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Nenhuma lista chamada \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Esse item não está mais em \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Isso não é um link do Pandoo';

  @override
  String get backup => 'Cópia de segurança';

  @override
  String get storageUsed => 'Armazenamento usado';

  @override
  String get exportBackup => 'Exportar backup';

  @override
  String get backupSavedTitle => 'Backup salvo';

  @override
  String backupSavedMessage(Object path) {
    return 'Salvo em $path';
  }

  @override
  String get backupFailedMessage =>
      'Não foi possível escrever o backup. Tente novamente.';

  @override
  String get importBackup => 'Importar backup';

  @override
  String get importPreviewTitle => 'Importar backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Este backup tem $lists listas e $items itens.\n$newLists listas são novas e $replacedLists já existem.\n$newItems itens são novos e $replacedItems já existem.';
  }

  @override
  String get importReplaceHint =>
      'Substituir exclui todas as listas atuais. Um backup é salvo primeiro.';

  @override
  String get importMerge => 'Mesclar';

  @override
  String get importReplace => 'Substituir tudo';

  @override
  String get importCompleteTitle => 'Importação concluída';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists listas e $items itens importados.';
  }

  @override
  String get importFailedTitle => 'Falha na importação';

  @override
  String get importFailedMessage =>
      'Não foi possível importar o backup. Suas listas não foram alteradas. Tente novamente.';

  @override
  String get importRestoreFailedMessage =>
      'A importação falhou e não foi possível restaurar suas listas anteriores. Importe o backup que o Pandoo salvou antes desta importação.';

  @override
  String get exportCalendar => 'Exportar calendário';

  @override
  String get exportCsv => 'Exportar CSV';

  @override
  String get csvFailedMessage =>
      'Não foi possível escrever o arquivo. Tente novamente.';

  @override
  String get csvShareFailedMessage =>
      'Não foi possível compartilhar o arquivo. Tente novamente.';

  @override
  String get encryptExport => 'Criptografar backup';

  @override
  String get encryptExportWarning =>
      'Não há como recuperar uma frase-senha perdida. Se você esquecê-la, o backup não poderá ser aberto.';

  @override
  String get passphrase => 'Frase-senha';

  @override
  String get confirmPassphrase => 'Confirmar frase-senha';

  @override
  String get passphraseMismatch => 'As frases-senha não coincidem.';

  @override
  String get archive => 'Arquivo';

  @override
  String get archiveEmpty => 'Nenhum item arquivado';

  @override
  String get allArchivedTitle => 'Todos os itens estão arquivados';

  @override
  String get restore => 'Restaurar';

  @override
  String get permanentDelete => 'Excluir permanentemente';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Excluir \"$listTitle\" permanentemente? Isso não pode ser desfeito.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed de $total concluídos';
  }

  @override
  String get onboardingTitle1 => 'Bem-vindo ao Pandoo';

  @override
  String get onboardingBody1 =>
      'Um aplicativo gratuito e privado de listas de tarefas. Sem conta e sem nuvem.';

  @override
  String get onboardingTitle2 => 'Suas listas ficam neste dispositivo';

  @override
  String get onboardingBody2 =>
      'Tudo é armazenado localmente. Exporte um backup quando quiser.';

  @override
  String get onboardingTitle3 => 'Encontre as coisas rápido';

  @override
  String get onboardingBody3 =>
      'Organize com listas e etiquetas. Fixe uma lista para que fique no topo.';

  @override
  String get onboardingNext => 'Próximo';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboardingSample => 'Começar com uma lista de exemplo';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingSwipeHint => 'Deslize para ver mais';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leite';

  @override
  String get sampleItemEggs => 'Ovos';

  @override
  String get sampleItemBread => 'Pão';

  @override
  String get sampleListAdded => 'Lista de exemplo adicionada';

  @override
  String get emptyHomeTitle => 'Ainda não há listas';

  @override
  String get emptyHomeBody => 'Crie uma lista para começar.';

  @override
  String get emptyHomeCta => 'Criar uma lista';

  @override
  String get emptyListTitle => 'Nada por aqui ainda';

  @override
  String get emptyListCta => 'Adicionar um item';

  @override
  String get noResultsTitle => 'Nenhum resultado';

  @override
  String noResultsMessage(Object query) {
    return 'Nenhum item corresponde a \"$query\"';
  }

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get dueDate => 'Data de vencimento';

  @override
  String get dueTime => 'Hora de vencimento';

  @override
  String get clearDueDate => 'Limpar data de vencimento';

  @override
  String get sortByDueDate => 'Ordenar por data de vencimento';

  @override
  String get showArchived => 'Mostrar arquivados';

  @override
  String get accentGreen => 'Verde';

  @override
  String get accentBlue => 'Azul';

  @override
  String get accentPurple => 'Roxo';

  @override
  String get accentOrange => 'Laranja';

  @override
  String get priority => 'Prioridade';

  @override
  String get priorityNone => 'Nenhuma';

  @override
  String get priorityLow => 'Baixa';

  @override
  String get priorityMedium => 'Média';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get sortByPriority => 'Ordenar por prioridade';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Pesquisar nas notas';

  @override
  String get dragToReorder => 'Arraste para reordenar';

  @override
  String get tags => 'Etiquetas';

  @override
  String get addTagsHint => 'Adicione etiquetas separadas por vírgulas';

  @override
  String get noTagsYet => 'Ainda não há etiquetas';

  @override
  String get notificationPermissionTitle => 'Ativar lembretes de vencimento';

  @override
  String get notificationPermissionMessage =>
      'O Pandoo pode lembrar você quando chegar a hora de um item com horário. Os lembretes ficam neste dispositivo.';

  @override
  String get notificationPermissionAction => 'Ativar notificações';

  @override
  String get agendaTitle => 'Hoje e próximos';

  @override
  String get todayTab => 'Hoje';

  @override
  String get upcomingTab => 'Próximos';

  @override
  String get nothingDueToday => 'Nada para hoje';

  @override
  String get noUpcomingItems => 'Nenhum item próximo';

  @override
  String get quickAddTitle => 'Adição rápida';

  @override
  String get quickAddHint => 'Tarefa, ex. amanhã 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Sem data';

  @override
  String get quickAddSave => 'Adicionar';

  @override
  String get customizeList => 'Personalizar lista';

  @override
  String get listIcon => 'Ícone';

  @override
  String get listColor => 'Cor';

  @override
  String get listDefault => 'Padrão';

  @override
  String get save => 'Salvar';

  @override
  String get addSubtask => 'Adicionar subtarefa';

  @override
  String get completeSubtasksTitle => 'Concluir subtarefas?';

  @override
  String get completeSubtasksAll => 'Concluir subtarefas';

  @override
  String get completeOnlyItem => 'Apenas este item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtarefas também serão excluídas.',
      one: '1 subtarefa também será excluída.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Widget da tela inicial';

  @override
  String get widgetSourceLabel => 'O widget mostra';

  @override
  String get widgetSourceHint =>
      'O widget é atualizado quando o Pandoo é aberto ou quando suas listas mudam.';

  @override
  String get repeat => 'Repetir';

  @override
  String get repeatEvery => 'A cada';

  @override
  String get repeatDaily => 'Diário';

  @override
  String get repeatWeekly => 'Semanal';

  @override
  String get repeatMonthly => 'Mensal';

  @override
  String get repeatYearly => 'Anual';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count dias',
      one: 'Todos os dias',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count semanas',
      one: 'Toda semana',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count meses',
      one: 'Todo mês',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count anos',
      one: 'Todo ano',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Novidades';

  @override
  String get copyLink => 'Copiar link';

  @override
  String get linkCopied => 'Link copiado';

  @override
  String get linkCopyFailed => 'Não foi possível copiar o link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}

/// The translations for Portuguese, as used in Portugal (`pt_PT`).
class AppLocalizationsPtPt extends AppLocalizationsPt {
  AppLocalizationsPtPt() : super('pt_PT');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Renomear Lista';

  @override
  String get listName => 'Nome da Lista';

  @override
  String get cancel => 'Cancelar';

  @override
  String get rename => 'Renomear';

  @override
  String get delete => 'Eliminar';

  @override
  String get deleteList => 'Eliminar Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Tem a certeza que pretende eliminar \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Limpar Itens Concluídos';

  @override
  String get cleanConfirmation =>
      'Remover todos os itens concluídos desta lista?';

  @override
  String get clean => 'Limpar';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens',
      one: '1 item',
      zero: 'Nenhum item',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Definições';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Alternar tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Claro';

  @override
  String get dark => 'Escuro';

  @override
  String get close => 'Fechar';

  @override
  String get listExists => 'Lista Já Existe';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' já existe';
  }

  @override
  String get addNewList => 'Adicionar nova lista...';

  @override
  String get addNewItem => 'Adicionar novo item...';

  @override
  String get language => 'Idioma';

  @override
  String get nameCannotBeEmpty => 'O nome não pode estar vazio';

  @override
  String get pin => 'Fixar';

  @override
  String get unpin => 'Desfixar';

  @override
  String get animateAddButton => 'Animação';

  @override
  String get hapticFeedback => 'Retorno háptico';

  @override
  String get searchItems => 'Pesquisar itens...';

  @override
  String completedItemLabel(Object title) {
    return 'Concluído: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Não concluído: $title';
  }

  @override
  String get reorderList => 'Reordenar lista';

  @override
  String get pinnedList => 'Lista fixada';

  @override
  String get moreOptions => 'Mais opções';

  @override
  String get pinnedBoundaryMessage =>
      'As listas fixadas ficam no topo. Utilize o menu para fixar ou desafixar.';

  @override
  String get about => 'Sobre';

  @override
  String versionLabel(Object version) {
    return 'Versão $version';
  }

  @override
  String get builtBy => 'Criado por Team Super Panda';

  @override
  String get privacy => 'Privacidade';

  @override
  String get privacyStatement =>
      'O Pandoo guarda tudo no seu dispositivo. Não há contas, pedidos de rede nem telemetria. Os seus dados nunca saem do dispositivo.';

  @override
  String get thirdPartyLicenses => 'Licenças de terceiros';

  @override
  String get sourceCode => 'Código-fonte';

  @override
  String get license => 'Licença';

  @override
  String get mitLicense => 'Licença MIT';

  @override
  String get settingsErrorTitle => 'Não foi possível guardar a definição';

  @override
  String get settingsErrorMessage =>
      'A alteração foi revertida. Tente novamente.';

  @override
  String get undo => 'Anular';

  @override
  String get itemDeleted => 'Item eliminado';

  @override
  String get completedItemsRemoved => 'Itens concluídos removidos';

  @override
  String get listDeleted => 'Lista eliminada';

  @override
  String get storageErrorTitle => 'Não foi possível guardar';

  @override
  String get storageErrorMessage =>
      'Não foi possível guardar a alteração. Tente novamente.';

  @override
  String get startupErrorTitle =>
      'Não foi possível abrir o armazenamento local';

  @override
  String get startupErrorMessage =>
      'Os seus dados continuam neste dispositivo. Tente novamente primeiro. Se as tentativas continuarem a falhar, copie os diagnósticos ou reponha os dados locais como último recurso.';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get copyDiagnostics => 'Copiar diagnósticos';

  @override
  String get diagnosticsCopied => 'Diagnósticos copiados';

  @override
  String get resetLocalData => 'Repor dados locais';

  @override
  String get resetConfirmTitle => 'Repor dados locais?';

  @override
  String get resetConfirmMessage =>
      'Isto elimina todas as listas e definições deste dispositivo e não pode ser desfeito. Copie primeiro os diagnósticos se quiser ajuda para recuperar os dados.';

  @override
  String get nameTooLong => 'O nome deve ter no máximo 80 caracteres';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count itens não puderam ser lidos',
      one: '1 item não pôde ser lido',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Não foi possível ler todo o ficheiro de dados';

  @override
  String get exportRawData => 'Exportar dados brutos';

  @override
  String rawDataSaved(String path) {
    return 'Dados brutos guardados em $path';
  }

  @override
  String get rawDataExportFailed =>
      'Não foi possível guardar os dados brutos. Tente novamente.';

  @override
  String get deepLinkNotFoundTitle => 'Não foi possível abrir a ligação';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Não existe nenhuma lista com o nome \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Esse item já não está em \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Isto não é uma ligação do Pandoo';

  @override
  String get backup => 'Cópia de segurança';

  @override
  String get storageUsed => 'Armazenamento usado';

  @override
  String get exportBackup => 'Exportar cópia de segurança';

  @override
  String get backupSavedTitle => 'Cópia de segurança guardada';

  @override
  String backupSavedMessage(Object path) {
    return 'Guardada em $path';
  }

  @override
  String get backupFailedMessage =>
      'Não foi possível escrever a cópia de segurança. Tente novamente.';

  @override
  String get importBackup => 'Importar cópia de segurança';

  @override
  String get importPreviewTitle => 'Importar cópia de segurança';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Esta cópia de segurança tem $lists listas e $items itens.\n$newLists listas são novas e $replacedLists já existem.\n$newItems itens são novos e $replacedItems já existem.';
  }

  @override
  String get importReplaceHint =>
      'Substituir elimina todas as listas atuais. Primeiro é guardada uma cópia de segurança.';

  @override
  String get importMerge => 'Combinar';

  @override
  String get importReplace => 'Substituir tudo';

  @override
  String get importCompleteTitle => 'Importação concluída';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importadas $lists listas e $items itens.';
  }

  @override
  String get importFailedTitle => 'Falha na importação';

  @override
  String get importFailedMessage =>
      'Não foi possível importar a cópia de segurança. As suas listas não foram alteradas. Tente novamente.';

  @override
  String get importRestoreFailedMessage =>
      'A importação falhou e não foi possível restaurar as listas anteriores. Importe a cópia de segurança que o Pandoo guardou antes desta importação.';

  @override
  String get exportCalendar => 'Exportar calendário';

  @override
  String get exportCsv => 'Exportar CSV';

  @override
  String get csvFailedMessage =>
      'Não foi possível escrever o ficheiro. Tente novamente.';

  @override
  String get csvShareFailedMessage =>
      'Não foi possível partilhar o ficheiro. Tente novamente.';

  @override
  String get encryptExport => 'Criptografar cópia de segurança';

  @override
  String get encryptExportWarning =>
      'Não há forma de recuperar uma frase-passe perdida. Se a esquecer, a cópia de segurança não poderá ser aberta.';

  @override
  String get passphrase => 'Frase-passe';

  @override
  String get confirmPassphrase => 'Confirmar frase-passe';

  @override
  String get passphraseMismatch => 'As frases-passe não coincidem.';

  @override
  String get archive => 'Arquivo';

  @override
  String get archiveEmpty => 'Nenhum item arquivado';

  @override
  String get allArchivedTitle => 'Todos os itens estão arquivados';

  @override
  String get restore => 'Restaurar';

  @override
  String get permanentDelete => 'Excluir permanentemente';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Excluir \"$listTitle\" permanentemente? Isto não pode ser desfeito.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed de $total concluídos';
  }

  @override
  String get onboardingTitle1 => 'Bem-vindo ao Pandoo';

  @override
  String get onboardingBody1 =>
      'Uma aplicação gratuita e privada de listas de tarefas. Sem conta e sem nuvem.';

  @override
  String get onboardingTitle2 => 'As suas listas ficam neste dispositivo';

  @override
  String get onboardingBody2 =>
      'Tudo é guardado localmente. Exporte uma cópia de segurança quando quiser.';

  @override
  String get onboardingTitle3 => 'Encontre as coisas depressa';

  @override
  String get onboardingBody3 =>
      'Organize com listas e etiquetas. Fixe uma lista para que fique no topo.';

  @override
  String get onboardingNext => 'Seguinte';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboardingSample => 'Começar com uma lista de exemplo';

  @override
  String get onboardingSkip => 'Ignorar';

  @override
  String get onboardingSwipeHint => 'Deslize para ver mais';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leite';

  @override
  String get sampleItemEggs => 'Ovos';

  @override
  String get sampleItemBread => 'Pão';

  @override
  String get sampleListAdded => 'Lista de exemplo adicionada';

  @override
  String get emptyHomeTitle => 'Ainda não existem listas';

  @override
  String get emptyHomeBody => 'Crie uma lista para começar.';

  @override
  String get emptyHomeCta => 'Criar uma lista';

  @override
  String get emptyListTitle => 'Ainda não há nada aqui';

  @override
  String get emptyListCta => 'Adicionar um item';

  @override
  String get noResultsTitle => 'Nenhum resultado';

  @override
  String noResultsMessage(Object query) {
    return 'Nenhum item corresponde a \"$query\"';
  }

  @override
  String get clearSearch => 'Limpar pesquisa';

  @override
  String get dueDate => 'Data de vencimento';

  @override
  String get dueTime => 'Hora de vencimento';

  @override
  String get clearDueDate => 'Limpar data de vencimento';

  @override
  String get sortByDueDate => 'Ordenar por data de vencimento';

  @override
  String get showArchived => 'Mostrar arquivados';

  @override
  String get accentGreen => 'Verde';

  @override
  String get accentBlue => 'Azul';

  @override
  String get accentPurple => 'Roxo';

  @override
  String get accentOrange => 'Laranja';

  @override
  String get priority => 'Prioridade';

  @override
  String get priorityNone => 'Nenhuma';

  @override
  String get priorityLow => 'Baixa';

  @override
  String get priorityMedium => 'Média';

  @override
  String get priorityHigh => 'Alta';

  @override
  String get sortByPriority => 'Ordenar por prioridade';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Pesquisar nas notas';

  @override
  String get dragToReorder => 'Arraste para reordenar';

  @override
  String get tags => 'Etiquetas';

  @override
  String get addTagsHint => 'Adicione etiquetas separadas por vírgulas';

  @override
  String get noTagsYet => 'Ainda não existem etiquetas';

  @override
  String get notificationPermissionTitle =>
      'Ativar lembretes de data de vencimento';

  @override
  String get notificationPermissionMessage =>
      'O Pandoo pode lembrá-lo quando chegar a hora de um item com hora definida. Os lembretes ficam neste dispositivo.';

  @override
  String get notificationPermissionAction => 'Ativar notificações';

  @override
  String get agendaTitle => 'Hoje e próximos';

  @override
  String get todayTab => 'Hoje';

  @override
  String get upcomingTab => 'Próximos';

  @override
  String get nothingDueToday => 'Nada para hoje';

  @override
  String get noUpcomingItems => 'Nenhum item próximo';

  @override
  String get quickAddTitle => 'Adição rápida';

  @override
  String get quickAddHint => 'Tarefa, ex. amanhã 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Sem data';

  @override
  String get quickAddSave => 'Adicionar';

  @override
  String get customizeList => 'Personalizar lista';

  @override
  String get listIcon => 'Ícone';

  @override
  String get listColor => 'Cor';

  @override
  String get listDefault => 'Padrão';

  @override
  String get save => 'Guardar';

  @override
  String get addSubtask => 'Adicionar subtarefa';

  @override
  String get completeSubtasksTitle => 'Concluir subtarefas?';

  @override
  String get completeSubtasksAll => 'Concluir subtarefas';

  @override
  String get completeOnlyItem => 'Apenas este item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtarefas também serão eliminadas.',
      one: '1 subtarefa também será eliminada.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Widget do ecrã principal';

  @override
  String get widgetSourceLabel => 'O widget mostra';

  @override
  String get widgetSourceHint =>
      'O widget é atualizado quando o Pandoo é aberto ou quando as suas listas mudam.';

  @override
  String get repeat => 'Repetir';

  @override
  String get repeatEvery => 'A cada';

  @override
  String get repeatDaily => 'Diário';

  @override
  String get repeatWeekly => 'Semanal';

  @override
  String get repeatMonthly => 'Mensal';

  @override
  String get repeatYearly => 'Anual';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count dias',
      one: 'Todos os dias',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count semanas',
      one: 'Todas as semanas',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count meses',
      one: 'Todos os meses',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'A cada $count anos',
      one: 'Todos os anos',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Novidades';

  @override
  String get copyLink => 'Copiar ligação';

  @override
  String get linkCopied => 'Ligação copiada';

  @override
  String get linkCopyFailed => 'Não foi possível copiar a ligação';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
