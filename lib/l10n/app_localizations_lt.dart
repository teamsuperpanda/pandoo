// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Pervadinti Sąrašą';

  @override
  String get listName => 'Sąrašo Pavadinimas';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get rename => 'Pervadinti';

  @override
  String get delete => 'Ištrinti';

  @override
  String get deleteList => 'Ištrinti Sąrašą';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Ar tikrai norite ištrinti \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Išvalyti Baigtus Elementus';

  @override
  String get cleanConfirmation =>
      'Pašalinti visus baigtus elementus iš šio sąrašo?';

  @override
  String get clean => 'Išvalyti';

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
  String get settings => 'Nustatymai';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Šviesus';

  @override
  String get dark => 'Tamsus';

  @override
  String get close => 'Uždaryti';

  @override
  String get listExists => 'Sąrašas Jau Egzistuoja';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' jau egzistuoja';
  }

  @override
  String get addNewList => 'Pridėti naują sąrašą...';

  @override
  String get addNewItem => 'Pridėti naują elementą...';

  @override
  String get language => 'Kalba';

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
  String get importBackup => 'Importuoti atsarginę kopiją';

  @override
  String get importPreviewTitle => 'Importuoti atsarginę kopiją';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Šioje atsarginėje kopijoje yra $lists sąrašų ir $items elementų.\n$newLists sąrašų yra nauji, o $replacedLists jau egzistuoja.\n$newItems elementų yra nauji, o $replacedItems jau egzistuoja.';
  }

  @override
  String get importReplaceHint =>
      'Pakeitimas ištrina visus dabartinius sąrašus. Pirmiausia išsaugoma atsarginė kopija.';

  @override
  String get importMerge => 'Sujungti';

  @override
  String get importReplace => 'Pakeisti viską';

  @override
  String get importCompleteTitle => 'Importas baigtas';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importuota $lists sąrašų ir $items elementų.';
  }

  @override
  String get importFailedTitle => 'Importuoti nepavyko';

  @override
  String get importFailedMessage =>
      'Nepavyko importuoti atsarginės kopijos. Jūsų sąrašai nepakeisti. Bandykite dar kartą.';

  @override
  String get importRestoreFailedMessage =>
      'Importuoti nepavyko, o ankstesnių sąrašų atkurti nepavyko. Importuokite atsarginę kopiją, kurią Pandoo išsaugojo prieš šį importavimą.';

  @override
  String get exportCalendar => 'Eksportuoti kalendorių';

  @override
  String get exportCsv => 'Eksportuoti CSV';

  @override
  String get csvFailedMessage => 'Nepavyko įrašyti failo. Bandykite dar kartą.';

  @override
  String get csvShareFailedMessage =>
      'Nepavyko bendrinti failo. Bandykite dar kartą.';

  @override
  String get encryptExport => 'Šifruoti atsarginę kopiją';

  @override
  String get encryptExportWarning =>
      'Pamirštos slaptafrazės atkurti neįmanoma. Jei ją pamiršite, atsarginės kopijos atidaryti nepavyks.';

  @override
  String get passphrase => 'Slaptafrazė';

  @override
  String get confirmPassphrase => 'Patvirtinkite slaptafrazę';

  @override
  String get passphraseMismatch => 'Slaptafrazės nesutampa.';

  @override
  String get archive => 'Archyvas';

  @override
  String get archiveEmpty => 'Archyvuotų elementų nėra';

  @override
  String get restore => 'Atkurti';

  @override
  String get permanentDelete => 'Ištrinti visam laikui';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Ištrinti \"$listTitle\" visam laikui? To atšaukti negalima.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Atlikta $completed iš $total';
  }

  @override
  String get firstRunHeadline => 'Sveiki atvykę į Pandoo';

  @override
  String get firstRunBody =>
      'Jūsų sąrašai lieka šiame įrenginyje. Sukurkite sąrašą žemiau, tada prisekite, pervadinkite arba ištrinkite jį iš jo meniu.';

  @override
  String get firstRunCreateList => 'Sukurti pirmąjį sąrašą';

  @override
  String get firstRunSample => 'Pradėti nuo pavyzdinio sąrašo';

  @override
  String get sampleListName => 'Maisto produktai';

  @override
  String get sampleItemMilk => 'Pienas';

  @override
  String get sampleItemEggs => 'Kiaušiniai';

  @override
  String get sampleItemBread => 'Duona';

  @override
  String get firstRunSkip => 'Praleisti';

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
  String get noResultsTitle => 'Rezultatų nėra';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Terminas';

  @override
  String get dueTime => 'Termino laikas';

  @override
  String get clearDueDate => 'Išvalyti terminą';

  @override
  String get sortByDueDate => 'Rikiuoti pagal terminą';

  @override
  String get showArchived => 'Rodyti archyvuotus';

  @override
  String get accentGreen => 'Žalia';

  @override
  String get accentBlue => 'Mėlyna';

  @override
  String get accentPurple => 'Violetinė';

  @override
  String get accentOrange => 'Oranžinė';

  @override
  String get priority => 'Prioritetas';

  @override
  String get priorityNone => 'Nėra';

  @override
  String get priorityLow => 'Žemas';

  @override
  String get priorityMedium => 'Vidutinis';

  @override
  String get priorityHigh => 'Aukštas';

  @override
  String get sortByPriority => 'Rikiuoti pagal prioritetą';

  @override
  String get note => 'Pastaba';

  @override
  String get searchIncludeNotes => 'Ieškoti pastabose';

  @override
  String get dragToReorder => 'Vilkite, kad pakeistumėte tvarką';

  @override
  String get tags => 'Žymos';

  @override
  String get addTagsHint => 'Pridėkite žymas, atskirtas kableliais';

  @override
  String get noTagsYet => 'Žymų dar nėra';

  @override
  String get notificationPermissionTitle => 'Įjungti terminų priminimus';

  @override
  String get notificationPermissionMessage =>
      'Pandoo gali priminti, kai ateina laiką turinčio elemento laikas. Priminimai lieka šiame įrenginyje.';

  @override
  String get notificationPermissionAction => 'Įjungti pranešimus';

  @override
  String get agendaTitle => 'Šiandien ir artėjantys';

  @override
  String get todayTab => 'Šiandien';

  @override
  String get upcomingTab => 'Artėjantys';

  @override
  String get nothingDueToday => 'Šiandien nieko nėra';

  @override
  String get noUpcomingItems => 'Nėra artėjančių elementų';

  @override
  String get quickAddTitle => 'Greitas pridėjimas';

  @override
  String get quickAddHint => 'Užduotis, pvz. rytoj 17:00';

  @override
  String get quickAddList => 'Sąrašas';

  @override
  String get quickAddNoDate => 'Be datos';

  @override
  String get quickAddSave => 'Pridėti';

  @override
  String get customizeList => 'Tinkinti sąrašą';

  @override
  String get listIcon => 'Piktograma';

  @override
  String get listColor => 'Spalva';

  @override
  String get listDefault => 'Numatytasis';

  @override
  String get save => 'Išsaugoti';

  @override
  String get addSubtask => 'Pridėti antrinę užduotį';

  @override
  String get completeSubtasksTitle => 'Užbaigti antrines užduotis?';

  @override
  String get completeSubtasksAll => 'Užbaigti antrines užduotis';

  @override
  String get completeOnlyItem => 'Tik šis elementas';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count antrinių užduočių taip pat bus ištrinta.',
      one: '1 antrinė užduotis taip pat bus ištrinta.',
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
  String get repeat => 'Kartoti';

  @override
  String get repeatEvery => 'Kas';

  @override
  String get repeatDaily => 'Kasdien';

  @override
  String get repeatWeekly => 'Kas savaitę';

  @override
  String get repeatMonthly => 'Kas mėnesį';

  @override
  String get repeatYearly => 'Kasmet';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kas $count dienas',
      one: 'Kas dieną',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kas $count savaites',
      one: 'Kas savaitę',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kas $count mėnesius',
      one: 'Kas mėnesį',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kas $count metus',
      one: 'Kas metus',
    );
    return '$_temp0';
  }
}
