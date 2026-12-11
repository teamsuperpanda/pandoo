// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Redenumește Lista';

  @override
  String get listName => 'Numele Listei';

  @override
  String get cancel => 'Anulează';

  @override
  String get rename => 'Redenumește';

  @override
  String get delete => 'Șterge';

  @override
  String get deleteList => 'Șterge Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Sigur doriți să ștergeți \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Curăță Elementele Completate';

  @override
  String get cleanConfirmation =>
      'Eliminați toate elementele completate din această listă?';

  @override
  String get clean => 'Curăță';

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
  String get settings => 'Setări';

  @override
  String get theme => 'Temă';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Luminos';

  @override
  String get dark => 'Întunecat';

  @override
  String get close => 'Închide';

  @override
  String get listExists => 'Lista Există Deja';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' există deja';
  }

  @override
  String get addNewList => 'Adaugă listă nouă...';

  @override
  String get addNewItem => 'Adaugă element nou...';

  @override
  String get language => 'Limbă';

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
  String get importBackup => 'Importă copie de siguranță';

  @override
  String get importPreviewTitle => 'Importă copie de siguranță';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Această copie de siguranță are $lists liste și $items elemente.\n$newLists liste sunt noi și $replacedLists există deja.\n$newItems elemente sunt noi și $replacedItems există deja.';
  }

  @override
  String get importReplaceHint =>
      'Înlocuirea șterge toate listele curente. Mai întâi se salvează o copie de siguranță.';

  @override
  String get importMerge => 'Îmbină';

  @override
  String get importReplace => 'Înlocuiește tot';

  @override
  String get importCompleteTitle => 'Import finalizat';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'S-au importat $lists liste și $items elemente.';
  }

  @override
  String get importFailedTitle => 'Importul a eșuat';

  @override
  String get importFailedMessage =>
      'Copia de siguranță nu a putut fi importată. Listele tale nu au fost modificate. Încearcă din nou.';

  @override
  String get importRestoreFailedMessage =>
      'Importul a eșuat și listele anterioare nu au putut fi restaurate. Importă copia de siguranță pe care Pandoo a salvat-o înainte de acest import.';

  @override
  String get exportCalendar => 'Exportă calendarul';

  @override
  String get exportCsv => 'Exportă CSV';

  @override
  String get csvFailedMessage =>
      'Fișierul nu a putut fi scris. Încearcă din nou.';

  @override
  String get csvShareFailedMessage =>
      'Fișierul nu a putut fi partajat. Încearcă din nou.';

  @override
  String get encryptExport => 'Criptează copia de rezervă';

  @override
  String get encryptExportWarning =>
      'Nu există nicio modalitate de a recupera o frază de acces pierdută. Dacă o uitați, copia de rezervă nu va putea fi deschisă.';

  @override
  String get passphrase => 'Frază de acces';

  @override
  String get confirmPassphrase => 'Confirmați fraza de acces';

  @override
  String get passphraseMismatch => 'Frazele de acces nu coincid.';

  @override
  String get archive => 'Arhivă';

  @override
  String get archiveEmpty => 'Niciun element arhivat';

  @override
  String get restore => 'Restabilește';

  @override
  String get permanentDelete => 'Șterge definitiv';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Ștergi definitiv \"$listTitle\"? Această acțiune nu poate fi anulată.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed din $total finalizate';
  }

  @override
  String get firstRunHeadline => 'Bine ați venit în Pandoo';

  @override
  String get firstRunBody =>
      'Listele tale rămân pe acest dispozitiv. Creați una mai jos, apoi fixați-o, redenumiți-o sau ștergeți-o din meniul acesteia.';

  @override
  String get firstRunCreateList => 'Creați prima listă';

  @override
  String get firstRunSample => 'Începeți cu o listă exemplu';

  @override
  String get sampleListName => 'Cumpărături';

  @override
  String get sampleItemMilk => 'Lapte';

  @override
  String get sampleItemEggs => 'Ouă';

  @override
  String get sampleItemBread => 'Pâine';

  @override
  String get firstRunSkip => 'Omite';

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
  String get noResultsTitle => 'Niciun rezultat';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Data scadenței';

  @override
  String get dueTime => 'Ora scadenței';

  @override
  String get clearDueDate => 'Șterge data scadenței';

  @override
  String get sortByDueDate => 'Sortează după data scadenței';

  @override
  String get showArchived => 'Afișează arhivate';

  @override
  String get accentGreen => 'Verde';

  @override
  String get accentBlue => 'Albastru';

  @override
  String get accentPurple => 'Violet';

  @override
  String get accentOrange => 'Portocaliu';

  @override
  String get priority => 'Prioritate';

  @override
  String get priorityNone => 'Fără';

  @override
  String get priorityLow => 'Scăzută';

  @override
  String get priorityMedium => 'Medie';

  @override
  String get priorityHigh => 'Ridicată';

  @override
  String get sortByPriority => 'Sortează după prioritate';

  @override
  String get note => 'Notă';

  @override
  String get searchIncludeNotes => 'Caută în note';

  @override
  String get dragToReorder => 'Trageți pentru a reordona';

  @override
  String get tags => 'Etichete';

  @override
  String get addTagsHint => 'Adaugă etichete separate prin virgule';

  @override
  String get noTagsYet => 'Încă nu există etichete';

  @override
  String get notificationPermissionTitle =>
      'Activează memento-urile pentru termene';

  @override
  String get notificationPermissionMessage =>
      'Pandoo te poate anunța când sosește ora unui element cu oră. Memento-urile rămân pe acest dispozitiv.';

  @override
  String get notificationPermissionAction => 'Activează notificările';

  @override
  String get agendaTitle => 'Astăzi și următoare';

  @override
  String get todayTab => 'Astăzi';

  @override
  String get upcomingTab => 'Următoare';

  @override
  String get nothingDueToday => 'Nimic pentru astăzi';

  @override
  String get noUpcomingItems => 'Niciun element viitor';

  @override
  String get quickAddTitle => 'Adăugare rapidă';

  @override
  String get quickAddHint => 'Sarcină, ex. mâine 17:00';

  @override
  String get quickAddList => 'Listă';

  @override
  String get quickAddNoDate => 'Fără dată';

  @override
  String get quickAddSave => 'Adaugă';

  @override
  String get customizeList => 'Personalizează lista';

  @override
  String get listIcon => 'Pictogramă';

  @override
  String get listColor => 'Culoare';

  @override
  String get listDefault => 'Implicit';

  @override
  String get save => 'Salvează';

  @override
  String get addSubtask => 'Adaugă o subtask';

  @override
  String get completeSubtasksTitle => 'Finalizezi subtask-urile?';

  @override
  String get completeSubtasksAll => 'Finalizează subtask-urile';

  @override
  String get completeOnlyItem => 'Doar acest element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtask-uri vor fi șterse și ele.',
      one: '1 subtask va fi șters și el.',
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
  String get repeat => 'Repetă';

  @override
  String get repeatEvery => 'La fiecare';

  @override
  String get repeatDaily => 'Zilnic';

  @override
  String get repeatWeekly => 'Săptămânal';

  @override
  String get repeatMonthly => 'Lunar';

  @override
  String get repeatYearly => 'Anual';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de zile',
      few: 'La fiecare $count zile',
      one: 'În fiecare zi',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de săptămâni',
      few: 'La fiecare $count săptămâni',
      one: 'În fiecare săptămână',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de luni',
      few: 'La fiecare $count luni',
      one: 'În fiecare lună',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de ani',
      few: 'La fiecare $count ani',
      one: 'În fiecare an',
    );
    return '$_temp0';
  }
}
