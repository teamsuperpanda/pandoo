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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Configurações';

  @override
  String get theme => 'Tema';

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
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get searchItems => 'Search items...';

  @override
  String completedItemLabel(Object title) {
    return 'Completed: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Incomplete: $title';
  }

  @override
  String get reorderList => 'Reorder list';

  @override
  String get pinnedList => 'Pinned list';

  @override
  String get moreOptions => 'More options';

  @override
  String get pinnedBoundaryMessage =>
      'Pinned lists stay at the top. Use the menu to pin or unpin.';

  @override
  String get about => 'About';

  @override
  String versionLabel(Object version) {
    return 'Version $version';
  }

  @override
  String get builtBy => 'Built by Team Super Panda';

  @override
  String get privacy => 'Privacy';

  @override
  String get privacyStatement =>
      'Pandoo stores everything on your device. There are no accounts, no network requests and no telemetry. Your data never leaves the device.';

  @override
  String get thirdPartyLicenses => 'Third-party licenses';

  @override
  String get sourceCode => 'Source code';

  @override
  String get license => 'License';

  @override
  String get mitLicense => 'MIT License';

  @override
  String get settingsErrorTitle => 'Could not save setting';

  @override
  String get settingsErrorMessage => 'The change was reverted. Try again.';

  @override
  String get undo => 'Undo';

  @override
  String get itemDeleted => 'Item deleted';

  @override
  String get completedItemsRemoved => 'Completed items removed';

  @override
  String get listDeleted => 'List deleted';

  @override
  String get storageErrorTitle => 'Could not save';

  @override
  String get storageErrorMessage => 'The change could not be saved. Try again.';

  @override
  String get startupErrorTitle => 'Local storage could not be opened';

  @override
  String get startupErrorMessage =>
      'Your data is still on this device. Retry first. If retrying keeps failing, copy the diagnostics or reset local data as a last resort.';

  @override
  String get retry => 'Retry';

  @override
  String get copyDiagnostics => 'Copy diagnostics';

  @override
  String get diagnosticsCopied => 'Diagnostics copied';

  @override
  String get resetLocalData => 'Reset local data';

  @override
  String get resetConfirmTitle => 'Reset local data?';

  @override
  String get resetConfirmMessage =>
      'This deletes every list and setting on this device and cannot be undone. Copy the diagnostics first if you want help recovering the data.';

  @override
  String get nameTooLong => 'Name must be 80 characters or fewer';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items could not be read',
      one: '1 item could not be read',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'The whole data file could not be read';

  @override
  String get exportRawData => 'Export raw data';

  @override
  String rawDataSaved(String path) {
    return 'Raw data saved to $path';
  }

  @override
  String get rawDataExportFailed => 'Could not save the raw data. Try again.';

  @override
  String get deepLinkNotFoundTitle => 'Could not open link';

  @override
  String deepLinkListNotFound(Object name) {
    return 'No list named \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'That item is no longer in \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'That is not a Pandoo link';

  @override
  String get exportBackup => 'Export backup';

  @override
  String get backupSavedTitle => 'Backup saved';

  @override
  String backupSavedMessage(Object path) {
    return 'Saved to $path';
  }

  @override
  String get backupFailedMessage =>
      'The backup could not be written. Try again.';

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
  String get firstRunHeadline => 'Bem-vindo ao Pandoo';

  @override
  String get firstRunBody =>
      'As suas listas ficam neste dispositivo. Crie uma abaixo e, depois, fixe-a, mude o nome ou elimine-a a partir do respetivo menu.';

  @override
  String get firstRunCreateList => 'Criar a sua primeira lista';

  @override
  String get firstRunSample => 'Começar com uma lista de exemplo';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leite';

  @override
  String get sampleItemEggs => 'Ovos';

  @override
  String get sampleItemBread => 'Pão';

  @override
  String get firstRunSkip => 'Ignorar';

  @override
  String get emptyHomeTitle => 'No lists yet';

  @override
  String get emptyHomeBody => 'Create a list to get started.';

  @override
  String get emptyHomeCta => 'Create a list';

  @override
  String get emptyListTitle => 'Nothing here yet';

  @override
  String get emptyListCta => 'Add an item';

  @override
  String get noResultsTitle => 'Nenhum resultado';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
  String get settings => 'Configurações';

  @override
  String get theme => 'Tema';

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
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get searchItems => 'Search items...';

  @override
  String completedItemLabel(Object title) {
    return 'Completed: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Incomplete: $title';
  }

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
  String get firstRunHeadline => 'Bem-vindo ao Pandoo';

  @override
  String get firstRunBody =>
      'Suas listas ficam neste dispositivo. Crie uma abaixo e depois fixe, renomeie ou exclua pelo menu dela.';

  @override
  String get firstRunCreateList => 'Criar sua primeira lista';

  @override
  String get firstRunSample => 'Começar com uma lista de exemplo';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leite';

  @override
  String get sampleItemEggs => 'Ovos';

  @override
  String get sampleItemBread => 'Pão';

  @override
  String get firstRunSkip => 'Pular';

  @override
  String get noResultsTitle => 'Nenhum resultado';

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
  String get settings => 'Definições';

  @override
  String get theme => 'Tema';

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
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get searchItems => 'Search items...';

  @override
  String completedItemLabel(Object title) {
    return 'Completed: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Incomplete: $title';
  }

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
  String get firstRunHeadline => 'Bem-vindo ao Pandoo';

  @override
  String get firstRunBody =>
      'As suas listas ficam neste dispositivo. Crie uma abaixo e, depois, fixe-a, mude o nome ou elimine-a a partir do respetivo menu.';

  @override
  String get firstRunCreateList => 'Criar a sua primeira lista';

  @override
  String get firstRunSample => 'Começar com uma lista de exemplo';

  @override
  String get sampleListName => 'Compras';

  @override
  String get sampleItemMilk => 'Leite';

  @override
  String get sampleItemEggs => 'Ovos';

  @override
  String get sampleItemBread => 'Pão';

  @override
  String get firstRunSkip => 'Ignorar';

  @override
  String get noResultsTitle => 'Nenhum resultado';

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
}
