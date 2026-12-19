// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Zmień Nazwę Listy';

  @override
  String get listName => 'Nazwa Listy';

  @override
  String get cancel => 'Anuluj';

  @override
  String get rename => 'Zmień Nazwę';

  @override
  String get delete => 'Usuń';

  @override
  String get deleteList => 'Usuń Listę';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Czy na pewno chcesz usunąć \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Wyczyść Ukończone Elementy';

  @override
  String get cleanConfirmation =>
      'Usunąć wszystkie ukończone elementy z tej listy?';

  @override
  String get clean => 'Wyczyść';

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
  String get settings => 'Ustawienia';

  @override
  String get theme => 'Motyw';

  @override
  String get system => 'System';

  @override
  String get light => 'Jasny';

  @override
  String get dark => 'Ciemny';

  @override
  String get close => 'Zamknij';

  @override
  String get listExists => 'Lista Już Istnieje';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' już istnieje';
  }

  @override
  String get addNewList => 'Dodaj nową listę...';

  @override
  String get addNewItem => 'Dodaj nowy element...';

  @override
  String get language => 'Język';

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
  String get importBackup => 'Importuj kopię zapasową';

  @override
  String get importPreviewTitle => 'Importuj kopię zapasową';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Ta kopia zapasowa zawiera $lists list i $items elementów.\n$newLists list jest nowych, a $replacedLists już istnieje.\n$newItems elementów jest nowych, a $replacedItems już istnieje.';
  }

  @override
  String get importReplaceHint =>
      'Zamiana usuwa wszystkie bieżące listy. Najpierw zostanie zapisana kopia zapasowa.';

  @override
  String get importMerge => 'Scal';

  @override
  String get importReplace => 'Zamień wszystko';

  @override
  String get importCompleteTitle => 'Import zakończony';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Zaimportowano $lists list i $items elementów.';
  }

  @override
  String get importFailedTitle => 'Import nie powiódł się';

  @override
  String get importFailedMessage =>
      'Nie udało się zaimportować kopii zapasowej. Twoje listy nie zostały zmienione. Spróbuj ponownie.';

  @override
  String get importRestoreFailedMessage =>
      'Import nie powiódł się i nie udało się przywrócić poprzednich list. Zaimportuj kopię zapasową zapisaną przez Pandoo przed tym importem.';

  @override
  String get exportCalendar => 'Eksportuj kalendarz';

  @override
  String get exportCsv => 'Eksportuj CSV';

  @override
  String get csvFailedMessage =>
      'Nie udało się zapisać pliku. Spróbuj ponownie.';

  @override
  String get csvShareFailedMessage =>
      'Nie udało się udostępnić pliku. Spróbuj ponownie.';

  @override
  String get encryptExport => 'Zaszyfruj kopię zapasową';

  @override
  String get encryptExportWarning =>
      'Nie ma sposobu na odzyskanie utraconej frazy hasła. Jeśli ją zapomnisz, kopii zapasowej nie będzie można otworzyć.';

  @override
  String get passphrase => 'Fraza hasła';

  @override
  String get confirmPassphrase => 'Potwierdź frazę hasła';

  @override
  String get passphraseMismatch => 'Frazy hasła nie są zgodne.';

  @override
  String get archive => 'Archiwum';

  @override
  String get archiveEmpty => 'Brak zarchiwizowanych elementów';

  @override
  String get restore => 'Przywróć';

  @override
  String get permanentDelete => 'Usuń trwale';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Trwale usunąć \"$listTitle\"? Tej operacji nie można cofnąć.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Ukończono $completed z $total';
  }

  @override
  String get firstRunHeadline => 'Witamy w Pandoo';

  @override
  String get firstRunBody =>
      'Twoje listy pozostają na tym urządzeniu. Utwórz listę poniżej, a następnie przypnij, zmień nazwę lub usuń ją z jej menu.';

  @override
  String get firstRunCreateList => 'Utwórz pierwszą listę';

  @override
  String get firstRunSample => 'Zacznij od listy przykładowej';

  @override
  String get sampleListName => 'Zakupy';

  @override
  String get sampleItemMilk => 'Mleko';

  @override
  String get sampleItemEggs => 'Jajka';

  @override
  String get sampleItemBread => 'Chleb';

  @override
  String get firstRunSkip => 'Pomiń';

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
  String get noResultsTitle => 'Brak wyników';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Termin';

  @override
  String get dueTime => 'Godzina terminu';

  @override
  String get clearDueDate => 'Wyczyść termin';

  @override
  String get sortByDueDate => 'Sortuj według terminu';

  @override
  String get showArchived => 'Pokaż zarchiwizowane';

  @override
  String get accentGreen => 'Zielony';

  @override
  String get accentBlue => 'Niebieski';

  @override
  String get accentPurple => 'Fioletowy';

  @override
  String get accentOrange => 'Pomarańczowy';

  @override
  String get priority => 'Priorytet';

  @override
  String get priorityNone => 'Brak';

  @override
  String get priorityLow => 'Niski';

  @override
  String get priorityMedium => 'Średni';

  @override
  String get priorityHigh => 'Wysoki';

  @override
  String get sortByPriority => 'Sortuj według priorytetu';

  @override
  String get note => 'Notatka';

  @override
  String get searchIncludeNotes => 'Szukaj w notatkach';

  @override
  String get dragToReorder => 'Przeciągnij, aby zmienić kolejność';

  @override
  String get tags => 'Tagi';

  @override
  String get addTagsHint => 'Dodaj tagi oddzielone przecinkami';

  @override
  String get noTagsYet => 'Nie ma jeszcze tagów';

  @override
  String get notificationPermissionTitle => 'Włącz przypomnienia o terminach';

  @override
  String get notificationPermissionMessage =>
      'Pandoo może przypomnieć, gdy nadejdzie czas elementu z godziną. Przypomnienia pozostają na tym urządzeniu.';

  @override
  String get notificationPermissionAction => 'Włącz powiadomienia';

  @override
  String get agendaTitle => 'Dzisiaj i nadchodzące';

  @override
  String get todayTab => 'Dzisiaj';

  @override
  String get upcomingTab => 'Nadchodzące';

  @override
  String get nothingDueToday => 'Nic na dzisiaj';

  @override
  String get noUpcomingItems => 'Brak nadchodzących elementów';

  @override
  String get quickAddTitle => 'Szybkie dodawanie';

  @override
  String get quickAddHint => 'Zadanie, np. jutro 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Bez daty';

  @override
  String get quickAddSave => 'Dodaj';

  @override
  String get customizeList => 'Dostosuj listę';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Kolor';

  @override
  String get listDefault => 'Domyślny';

  @override
  String get save => 'Zapisz';

  @override
  String get addSubtask => 'Dodaj podzadanie';

  @override
  String get completeSubtasksTitle => 'Ukończyć podzadania?';

  @override
  String get completeSubtasksAll => 'Ukończ podzadania';

  @override
  String get completeOnlyItem => 'Tylko ten element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podzadań również zostanie usuniętych.',
      one: '1 podzadanie również zostanie usunięte.',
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
  String get repeat => 'Powtarzaj';

  @override
  String get repeatEvery => 'Co';

  @override
  String get repeatDaily => 'Codziennie';

  @override
  String get repeatWeekly => 'Co tydzień';

  @override
  String get repeatMonthly => 'Co miesiąc';

  @override
  String get repeatYearly => 'Co rok';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count dnia',
      many: 'Co $count dni',
      few: 'Co $count dni',
      one: 'Co dzień',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count tygodnia',
      many: 'Co $count tygodni',
      few: 'Co $count tygodnie',
      one: 'Co tydzień',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count miesiąca',
      many: 'Co $count miesięcy',
      few: 'Co $count miesiące',
      one: 'Co miesiąc',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count roku',
      many: 'Co $count lat',
      few: 'Co $count lata',
      one: 'Co rok',
    );
    return '$_temp0';
  }
}
