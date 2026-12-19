// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Estonian (`et`).
class AppLocalizationsEt extends AppLocalizations {
  AppLocalizationsEt([String locale = 'et']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Nimeta Loend Ümber';

  @override
  String get listName => 'Loendi Nimi';

  @override
  String get cancel => 'Tühista';

  @override
  String get rename => 'Nimeta Ümber';

  @override
  String get delete => 'Kustuta';

  @override
  String get deleteList => 'Kustuta Loend';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Kas oled kindel, et soovid kustutada \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Puhasta Lõpetatud Üksused';

  @override
  String get cleanConfirmation =>
      'Kas eemaldada kõik lõpetatud üksused sellest loendist?';

  @override
  String get clean => 'Puhasta';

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
  String get settings => 'Seaded';

  @override
  String get theme => 'Teema';

  @override
  String get system => 'Süsteem';

  @override
  String get light => 'Hele';

  @override
  String get dark => 'Tume';

  @override
  String get close => 'Sulge';

  @override
  String get listExists => 'Loend Juba Eksisteerib';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' on juba olemas';
  }

  @override
  String get addNewList => 'Lisa uus loend...';

  @override
  String get addNewItem => 'Lisa uus üksus...';

  @override
  String get language => 'Keel';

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
  String get importBackup => 'Impordi varukoopia';

  @override
  String get importPreviewTitle => 'Impordi varukoopia';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Selles varukoopias on $lists loendit ja $items üksust.\n$newLists loendit on uued ja $replacedLists on juba olemas.\n$newItems üksust on uued ja $replacedItems on juba olemas.';
  }

  @override
  String get importReplaceHint =>
      'Asendamine kustutab kõik praegused loendid. Kõigepealt salvestatakse varukoopia.';

  @override
  String get importMerge => 'Ühenda';

  @override
  String get importReplace => 'Asenda kõik';

  @override
  String get importCompleteTitle => 'Import lõpetatud';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Imporditi $lists loendit ja $items üksust.';
  }

  @override
  String get importFailedTitle => 'Import ebaõnnestus';

  @override
  String get importFailedMessage =>
      'Varukoopiat ei saanud importida. Sinu loendid jäid muutmata. Proovi uuesti.';

  @override
  String get importRestoreFailedMessage =>
      'Importimine ebaõnnestus ja varasemaid loendeid ei saanud taastada. Impordi varukoopia, mille Pandoo enne seda importimist salvestas.';

  @override
  String get exportCalendar => 'Ekspordi kalender';

  @override
  String get exportCsv => 'Ekspordi CSV';

  @override
  String get csvFailedMessage =>
      'Faili kirjutamine ebaõnnestus. Proovi uuesti.';

  @override
  String get csvShareFailedMessage =>
      'Faili jagamine ebaõnnestus. Proovi uuesti.';

  @override
  String get encryptExport => 'Krüpteeri varukoopia';

  @override
  String get encryptExportWarning =>
      'Kaotatud paroolifraasi ei saa taastada. Kui selle unustad, ei saa varukoopiat avada.';

  @override
  String get passphrase => 'Paroolifraas';

  @override
  String get confirmPassphrase => 'Kinnita paroolifraas';

  @override
  String get passphraseMismatch => 'Paroolifraasid ei ühti.';

  @override
  String get archive => 'Arhiiv';

  @override
  String get archiveEmpty => 'Arhiveeritud üksusi pole';

  @override
  String get restore => 'Taasta';

  @override
  String get permanentDelete => 'Kustuta jäädavalt';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Kas kustutada \"$listTitle\" jäädavalt? Seda ei saa tagasi võtta.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed/$total tehtud';
  }

  @override
  String get firstRunHeadline => 'Tere tulemast Pandoosse';

  @override
  String get firstRunBody =>
      'Sinu loendid jäävad sellesse seadmesse. Looge allpool loend ja seejärel kinnitage, nimetage ümber või kustutage see menüüst.';

  @override
  String get firstRunCreateList => 'Looge oma esimene nimekiri';

  @override
  String get firstRunSample => 'Alustage näidisnimekirjaga';

  @override
  String get sampleListName => 'Toidukaubad';

  @override
  String get sampleItemMilk => 'Piim';

  @override
  String get sampleItemEggs => 'Munad';

  @override
  String get sampleItemBread => 'Leib';

  @override
  String get firstRunSkip => 'Jäta vahele';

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
  String get noResultsTitle => 'Tulemusi ei ole';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Tähtaeg';

  @override
  String get dueTime => 'Tähtaja kellaaeg';

  @override
  String get clearDueDate => 'Eemalda tähtaeg';

  @override
  String get sortByDueDate => 'Sorteeri tähtaja järgi';

  @override
  String get showArchived => 'Näita arhiveerituid';

  @override
  String get accentGreen => 'Roheline';

  @override
  String get accentBlue => 'Sinine';

  @override
  String get accentPurple => 'Lilla';

  @override
  String get accentOrange => 'Oranž';

  @override
  String get priority => 'Prioriteet';

  @override
  String get priorityNone => 'Puudub';

  @override
  String get priorityLow => 'Madal';

  @override
  String get priorityMedium => 'Keskmine';

  @override
  String get priorityHigh => 'Kõrge';

  @override
  String get sortByPriority => 'Sorteeri prioriteedi järgi';

  @override
  String get note => 'Märkus';

  @override
  String get searchIncludeNotes => 'Otsi märkmetest';

  @override
  String get dragToReorder => 'Järjestamiseks lohista';

  @override
  String get tags => 'Sildid';

  @override
  String get addTagsHint => 'Lisa silte komadega eraldatuna';

  @override
  String get noTagsYet => 'Silte veel pole';

  @override
  String get notificationPermissionTitle =>
      'Lülita tähtaegade meeldetuletused sisse';

  @override
  String get notificationPermissionMessage =>
      'Pandoo saab teile meelde tuletada, kui kellaajaga üksuse tähtaeg saabub. Meeldetuletused jäävad sellesse seadmesse.';

  @override
  String get notificationPermissionAction => 'Lülita teatised sisse';

  @override
  String get agendaTitle => 'Täna ja tulemas';

  @override
  String get todayTab => 'Täna';

  @override
  String get upcomingTab => 'Tulemas';

  @override
  String get nothingDueToday => 'Täna pole midagi tähta';

  @override
  String get noUpcomingItems => 'Tulevasi üksusi pole';

  @override
  String get quickAddTitle => 'Kiirlisamine';

  @override
  String get quickAddHint => 'Ülesanne, nt homme 17:00';

  @override
  String get quickAddList => 'Nimekiri';

  @override
  String get quickAddNoDate => 'Kuupäev puudub';

  @override
  String get quickAddSave => 'Lisa';

  @override
  String get customizeList => 'Kohanda nimekirja';

  @override
  String get listIcon => 'Ikoon';

  @override
  String get listColor => 'Värv';

  @override
  String get listDefault => 'Vaikeväärtus';

  @override
  String get save => 'Salvesta';

  @override
  String get addSubtask => 'Lisa alamülesanne';

  @override
  String get completeSubtasksTitle => 'Lõpetada alamülesanded?';

  @override
  String get completeSubtasksAll => 'Lõpeta alamülesanded';

  @override
  String get completeOnlyItem => 'Ainult see üksus';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alamülesannet kustutatakse samuti.',
      one: '1 alamülesanne kustutatakse samuti.',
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
  String get repeat => 'Kordamine';

  @override
  String get repeatEvery => 'Iga';

  @override
  String get repeatDaily => 'Igapäevane';

  @override
  String get repeatWeekly => 'Iganädalane';

  @override
  String get repeatMonthly => 'Igakuine';

  @override
  String get repeatYearly => 'Iga-aastane';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Iga $count päeva',
      one: 'Iga päev',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Iga $count nädalat',
      one: 'Iga nädal',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Iga $count kuud',
      one: 'Iga kuu',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Iga $count aastat',
      one: 'Iga aasta',
    );
    return '$_temp0';
  }
}
