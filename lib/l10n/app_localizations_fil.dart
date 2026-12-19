// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Filipino Pilipino (`fil`).
class AppLocalizationsFil extends AppLocalizations {
  AppLocalizationsFil([String locale = 'fil']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Palitan ang Pangalan ng Listahan';

  @override
  String get listName => 'Pangalan ng Listahan';

  @override
  String get cancel => 'Kanselahin';

  @override
  String get rename => 'Palitan ang Pangalan';

  @override
  String get delete => 'Burahin';

  @override
  String get deleteList => 'Burahin ang Listahan';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Sigurado ka bang gusto mong burahin ang \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Linisin ang mga Nakumpletong Item';

  @override
  String get cleanConfirmation =>
      'Alisin lahat ng nakumpletong item mula sa listahang ito?';

  @override
  String get clean => 'Linisin';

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
  String get settings => 'Mga Setting';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'System';

  @override
  String get light => 'Maliwanag';

  @override
  String get dark => 'Madilim';

  @override
  String get close => 'Isara';

  @override
  String get listExists => 'Mayroon ng Listahan';

  @override
  String listExistsMessage(Object name) {
    return 'Mayroon na ng \'$name\'';
  }

  @override
  String get addNewList => 'Magdagdag ng bagong listahan...';

  @override
  String get addNewItem => 'Magdagdag ng bagong item...';

  @override
  String get language => 'Wika';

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
  String get importBackup => 'Mag-import ng backup';

  @override
  String get importPreviewTitle => 'Mag-import ng backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'May $lists listahan at $items item ang backup na ito.\n$newLists listahan ang bago at $replacedLists ang mayroon na.\n$newItems item ang bago at $replacedItems ang mayroon na.';
  }

  @override
  String get importReplaceHint =>
      'Binubura ng palitan ang lahat ng kasalukuyang listahan. May sine-save na backup muna.';

  @override
  String get importMerge => 'Pagsamahin';

  @override
  String get importReplace => 'Palitan lahat';

  @override
  String get importCompleteTitle => 'Kumpleto ang pag-import';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Na-import ang $lists listahan at $items item.';
  }

  @override
  String get importFailedTitle => 'Nabigo ang pag-import';

  @override
  String get importFailedMessage =>
      'Hindi ma-import ang backup. Hindi nabago ang iyong mga listahan. Subukan muli.';

  @override
  String get importRestoreFailedMessage =>
      'Nabigo ang pag-import at hindi naibalik ang iyong dating mga listahan. I-import ang backup na iniligtas ng Pandoo bago ang pag-import na ito.';

  @override
  String get exportCalendar => 'I-export ang kalendaryo';

  @override
  String get exportCsv => 'I-export ang CSV';

  @override
  String get csvFailedMessage => 'Hindi maisulat ang file. Subukan ulit.';

  @override
  String get csvShareFailedMessage => 'Hindi maibahagi ang file. Subukan ulit.';

  @override
  String get encryptExport => 'I-encrypt ang backup';

  @override
  String get encryptExportWarning =>
      'Walang paraan upang mabawi ang nawalang passphrase. Kung makalimutan mo ito, hindi mabubuksan ang backup.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Kumpirmahin ang passphrase';

  @override
  String get passphraseMismatch => 'Hindi tugma ang mga passphrase.';

  @override
  String get archive => 'Archive';

  @override
  String get archiveEmpty => 'Walang naka-archive na item';

  @override
  String get restore => 'Ibalik';

  @override
  String get permanentDelete => 'Permanent na tanggalin';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Permanent na tanggalin ang \"$listTitle\"? Hindi na ito maibabalik.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed sa $total ang natapos';
  }

  @override
  String get firstRunHeadline => 'Maligayang pagdating sa Pandoo';

  @override
  String get firstRunBody =>
      'Nananatili sa device na ito ang iyong mga listahan. Gumawa ng isa sa ibaba, pagkatapos i-pin, palitan ang pangalan o tanggalin ito mula sa menu nito.';

  @override
  String get firstRunCreateList => 'Gumawa ng iyong unang listahan';

  @override
  String get firstRunSample => 'Magsimula sa isang halimbawang listahan';

  @override
  String get sampleListName => 'Groseri';

  @override
  String get sampleItemMilk => 'Gatas';

  @override
  String get sampleItemEggs => 'Itlog';

  @override
  String get sampleItemBread => 'Tinapay';

  @override
  String get firstRunSkip => 'Laktawan';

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
  String get noResultsTitle => 'Walang resulta';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Petsa ng takdang araw';

  @override
  String get dueTime => 'Oras ng takdang araw';

  @override
  String get clearDueDate => 'Alisin ang takdang araw';

  @override
  String get sortByDueDate => 'Ayusin ayon sa takdang araw';

  @override
  String get showArchived => 'Ipakita ang naka-archive';

  @override
  String get accentGreen => 'Berde';

  @override
  String get accentBlue => 'Asul';

  @override
  String get accentPurple => 'Lila';

  @override
  String get accentOrange => 'Kahel';

  @override
  String get priority => 'Priyoridad';

  @override
  String get priorityNone => 'Wala';

  @override
  String get priorityLow => 'Mababa';

  @override
  String get priorityMedium => 'Katamtaman';

  @override
  String get priorityHigh => 'Mataas';

  @override
  String get sortByPriority => 'Pagbukud-bukurin ayon sa priyoridad';

  @override
  String get note => 'Tala';

  @override
  String get searchIncludeNotes => 'Maghanap sa mga tala';

  @override
  String get dragToReorder => 'I-drag upang muling ayusin';

  @override
  String get tags => 'Mga tag';

  @override
  String get addTagsHint => 'Magdagdag ng mga tag na pinaghihiwalay ng kuwit';

  @override
  String get noTagsYet => 'Wala pang mga tag';

  @override
  String get notificationPermissionTitle =>
      'I-on ang mga paalala sa takdang petsa';

  @override
  String get notificationPermissionMessage =>
      'Maaaring paalalahanan ka ng Pandoo kapag oras na ng isang item na may takdang oras. Nananatili sa device na ito ang mga paalala.';

  @override
  String get notificationPermissionAction => 'I-on ang mga notification';

  @override
  String get agendaTitle => 'Ngayon at paparating';

  @override
  String get todayTab => 'Ngayon';

  @override
  String get upcomingTab => 'Paparating';

  @override
  String get nothingDueToday => 'Walang nakatakda ngayon';

  @override
  String get noUpcomingItems => 'Walang paparating na item';

  @override
  String get quickAddTitle => 'Mabilis na pagdaragdag';

  @override
  String get quickAddHint => 'Gawain, hal. bukas 17:00';

  @override
  String get quickAddList => 'Listahan';

  @override
  String get quickAddNoDate => 'Walang petsa';

  @override
  String get quickAddSave => 'Idagdag';

  @override
  String get customizeList => 'I-customize ang listahan';

  @override
  String get listIcon => 'Icon';

  @override
  String get listColor => 'Kulay';

  @override
  String get listDefault => 'Default';

  @override
  String get save => 'I-save';

  @override
  String get addSubtask => 'Magdagdag ng subtask';

  @override
  String get completeSubtasksTitle => 'Kumpletuhin ang mga subtask?';

  @override
  String get completeSubtasksAll => 'Kumpletuhin ang mga subtask';

  @override
  String get completeOnlyItem => 'Item na ito lang';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Buburahin din ang $count subtask.',
      one: 'Buburahin din ang 1 subtask.',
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
  String get repeat => 'Ulitin';

  @override
  String get repeatEvery => 'Bawat';

  @override
  String get repeatDaily => 'Araw-araw';

  @override
  String get repeatWeekly => 'Linggo-linggo';

  @override
  String get repeatMonthly => 'Buwan-buwan';

  @override
  String get repeatYearly => 'Taun-taon';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bawat $count araw',
      one: 'Bawat araw',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bawat $count linggo',
      one: 'Bawat linggo',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bawat $count buwan',
      one: 'Bawat buwan',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bawat $count taon',
      one: 'Bawat taon',
    );
    return '$_temp0';
  }
}
