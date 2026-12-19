// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get appTitle => 'ಪಾಂಡೂ';

  @override
  String get renameList => 'ಪಟ್ಟಿ ಹೆಸರನ್ನು ಬದಲಾಯಿಸಿ';

  @override
  String get listName => 'ಪಟ್ಟಿಯ ಹೆಸರು';

  @override
  String get cancel => 'ರದ್ದುಮಾಡಿ';

  @override
  String get rename => 'ಮರುಹೆಸರಿಸಿ';

  @override
  String get delete => 'ಅಳಿಸಿ';

  @override
  String get deleteList => 'ಪಟ್ಟಿಯನ್ನು ಅಳಿಸಿ';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'ನೀವು ಖಚಿತವಾಗಿ \"$listTitle\" ಅನ್ನು ಅಳಿಸಲು ಬಯಸುವಿರಾ?';
  }

  @override
  String get cleanCompleted => 'ಪೂರ್ಣಗೊಂಡ ಐಟಂಗಳನ್ನು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get cleanConfirmation =>
      'ಈ ಪಟ್ಟಿಯಿಂದ ಎಲ್ಲಾ ಪೂರ್ಣಗೊಂಡ ಐಟಂಗಳನ್ನು ತೆಗೆದುಹಾಕುವುದೇ?';

  @override
  String get clean => 'ತೆರವುಗೊಳಿಸಿ';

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
  String get settings => 'ಸೆಟ್ಟಿಂಗ್‌ಗಳು';

  @override
  String get theme => 'ಥೀಮ್';

  @override
  String get system => 'ಸಿಸ್ಟಮ್';

  @override
  String get light => 'ಬೆಳಕಿನ';

  @override
  String get dark => 'ಗಾಢ';

  @override
  String get close => 'ಮುಚ್ಚಿ';

  @override
  String get listExists => 'ಪಟ್ಟಿ ಈಗಾಗಲೇ ಅಸ್ತಿತ್ವದಲ್ಲಿದೆ';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' ಈಗಾಗಲೇ ಅಸ್ತಿತ್ವದಲ್ಲಿದೆ';
  }

  @override
  String get addNewList => 'ಹೊಸ ಪಟ್ಟಿಯನ್ನು ಸೇರಿಸಿ...';

  @override
  String get addNewItem => 'ಹೊಸ ಐಟಂ ಸೇರಿಸಿ...';

  @override
  String get language => 'ಭಾಷೆ';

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
  String get importBackup => 'ಬ್ಯಾಕಪ್ ಆಮದು ಮಾಡಿ';

  @override
  String get importPreviewTitle => 'ಬ್ಯಾಕಪ್ ಆಮದು ಮಾಡಿ';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'ಈ ಬ್ಯಾಕಪ್ನಲ್ಲಿ $lists ಪಟ್ಟಿಗಳು ಮತ್ತು $items ಐಟಂಗಳು ಇವೆ.\n$newLists ಪಟ್ಟಿಗಳು ಹೊಸದು ಮತ್ತು $replacedLists ಈಗಾಗಲೇ ಇವೆ.\n$newItems ಐಟಂಗಳು ಹೊಸದು ಮತ್ತು $replacedItems ಈಗಾಗಲೇ ಇವೆ.';
  }

  @override
  String get importReplaceHint =>
      'ಬದಲಾಯಿಸುವುದು ಎಲ್ಲಾ ಪ್ರಸ್ತುತ ಪಟ್ಟಿಗಳನ್ನು ಅಳಿಸುತ್ತದೆ. ಮೊದಲು ಬ್ಯಾಕಪ್ ಉಳಿಸಲಾಗುತ್ತದೆ.';

  @override
  String get importMerge => 'ವಿಲೀನ ಮಾಡಿ';

  @override
  String get importReplace => 'ಎಲ್ಲವನ್ನೂ ಬದಲಾಯಿಸಿ';

  @override
  String get importCompleteTitle => 'ಆಮದು ಪೂರ್ಣಗೊಂಡಿದೆ';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists ಪಟ್ಟಿಗಳು ಮತ್ತು $items ಐಟಂಗಳನ್ನು ಆಮದು ಮಾಡಲಾಗಿದೆ.';
  }

  @override
  String get importFailedTitle => 'ಆಮದು ವಿಫಲವಾಗಿದೆ';

  @override
  String get importFailedMessage =>
      'ಬ್ಯಾಕಪ್ ಆಮದು ಮಾಡಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ನಿಮ್ಮ ಪಟ್ಟಿಗಳು ಬದಲಾಗಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get importRestoreFailedMessage =>
      'ಆಮದು ವಿಫಲವಾಯಿತು ಮತ್ತು ನಿಮ್ಮ ಹಿಂದಿನ ಪಟ್ಟಿಗಳನ್ನು ಮರುಸ್ಥಾಪಿಸಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಈ ಆಮದಿಗೆ ಮೊದಲು Pandoo ಉಳಿಸಿದ ಬ್ಯಾಕಪ್ ಅನ್ನು ಆಮದು ಮಾಡಿ.';

  @override
  String get exportCalendar => 'ಕ್ಯಾಲೆಂಡರ್ ರಫ್ತು ಮಾಡಿ';

  @override
  String get exportCsv => 'CSV ರಫ್ತು ಮಾಡಿ';

  @override
  String get csvFailedMessage => 'ಫೈಲ್ ಬರೆಯಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get csvShareFailedMessage =>
      'ಫೈಲ್ ಹಂಚಿಕೊಳ್ಳಲು ಸಾಧ್ಯವಾಗಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get encryptExport => 'ಬ್ಯಾಕಪ್ ಎನ್ಕ್ರಿಪ್ಟ್ ಮಾಡಿ';

  @override
  String get encryptExportWarning =>
      'ಕಳೆದುಹೋದ ಪಾಸ್‌ಫ್ರೇಸ್ ಮರುಪಡೆಯಲು ಯಾವುದೇ ದಾರಿಯಿಲ್ಲ. ಅದನ್ನು ಮರೆತರೆ, ಬ್ಯಾಕಪ್ ತೆರೆಯಲು ಸಾಧ್ಯವಿಲ್ಲ.';

  @override
  String get passphrase => 'ಪಾಸ್‌ಫ್ರೇಸ್';

  @override
  String get confirmPassphrase => 'ಪಾಸ್‌ಫ್ರೇಸ್ ದೃಢೀಕರಿಸಿ';

  @override
  String get passphraseMismatch => 'ಪಾಸ್‌ಫ್ರೇಸ್‌ಗಳು ಹೊಂದಿಕೆಯಾಗುತ್ತಿಲ್ಲ.';

  @override
  String get archive => 'ಆರ್ಕೈವ್';

  @override
  String get archiveEmpty => 'ಆರ್ಕೈವ್ ಮಾಡಿದ ಐಟಂಗಳಿಲ್ಲ';

  @override
  String get restore => 'ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get permanentDelete => 'ಶಾಶ್ವತವಾಗಿ ಅಳಿಸಿ';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" ಅನ್ನು ಶಾಶ್ವತವಾಗಿ ಅಳಿಸುವುದೇ? ಇದನ್ನು ರದ್ದುಗೊಳಿಸಲು ಸಾಧ್ಯವಿಲ್ಲ.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$totalರಲ್ಲಿ $completed ಪೂರ್ಣಗೊಂಡಿದೆ';
  }

  @override
  String get firstRunHeadline => 'Pandoo ಗೆ ಸ್ವಾಗತ';

  @override
  String get firstRunBody =>
      'ನಿಮ್ಮ ಪಟ್ಟಿಗಳು ಈ ಸಾಧನದಲ್ಲೇ ಉಳಿಯುತ್ತವೆ. ಕೆಳಗೆ ಒಂದನ್ನು ರಚಿಸಿ, ನಂತರ ಅದರ ಮೆನುವಿನಿಂದ ಪಿನ್ ಮಾಡಿ, ಮರುನಾಮಕರಣ ಮಾಡಿ ಅಥವಾ ಅಳಿಸಿ.';

  @override
  String get firstRunCreateList => 'ನಿಮ್ಮ ಮೊದಲ ಪಟ್ಟಿ ರಚಿಸಿ';

  @override
  String get firstRunSample => 'ಮಾದರಿ ಪಟ್ಟಿಯೊಂದಿಗೆ ಪ್ರಾರಂಭಿಸಿ';

  @override
  String get sampleListName => 'ದಿನಸಿ';

  @override
  String get sampleItemMilk => 'ಹಾಲು';

  @override
  String get sampleItemEggs => 'ಮೊಟ್ಟೆ';

  @override
  String get sampleItemBread => 'ಬ್ರೆಡ್';

  @override
  String get firstRunSkip => 'ಬಿಟ್ಟುಬಿಡಿ';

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
  String get noResultsTitle => 'ಫಲಿತಾಂಶಗಳಿಲ್ಲ';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'ಗಡುವು';

  @override
  String get dueTime => 'ಗಡುವಿನ ಸಮಯ';

  @override
  String get clearDueDate => 'ಗಡುವು ತೆರವುಗೊಳಿಸಿ';

  @override
  String get sortByDueDate => 'ಗಡುವಿನ ಪ್ರಕಾರ ವಿಂಗಡಿಸಿ';

  @override
  String get showArchived => 'ಆರ್ಕೈವ್ ಮಾಡಿದವುಗಳನ್ನು ತೋರಿಸಿ';

  @override
  String get accentGreen => 'ಹಸಿರು';

  @override
  String get accentBlue => 'ನೀಲಿ';

  @override
  String get accentPurple => 'ನೇರಳೆ';

  @override
  String get accentOrange => 'ಕಿತ್ತಳೆ';

  @override
  String get priority => 'ಆದ್ಯತೆ';

  @override
  String get priorityNone => 'ಯಾವುದೂ ಇಲ್ಲ';

  @override
  String get priorityLow => 'ಕಡಿಮೆ';

  @override
  String get priorityMedium => 'ಮಧ್ಯಮ';

  @override
  String get priorityHigh => 'ಹೆಚ್ಚು';

  @override
  String get sortByPriority => 'ಆದ್ಯತೆಯ ಪ್ರಕಾರ ವಿಂಗಡಿಸಿ';

  @override
  String get note => 'ಟಿಪ್ಪಣಿ';

  @override
  String get searchIncludeNotes => 'ಟಿಪ್ಪಣಿಗಳಲ್ಲಿ ಹುಡುಕಿ';

  @override
  String get dragToReorder => 'ಮರುಕ್ರಮಗೊಳಿಸಲು ಎಳೆಯಿರಿ';

  @override
  String get tags => 'ಟ್ಯಾಗ್‌ಗಳು';

  @override
  String get addTagsHint => 'ಅಲ್ಪವಿರಾಮಗಳಿಂದ ಬೇರ್ಪಡಿಸಿ ಟ್ಯಾಗ್‌ಗಳನ್ನು ಸೇರಿಸಿ';

  @override
  String get noTagsYet => 'ಇನ್ನೂ ಯಾವುದೇ ಟ್ಯಾಗ್ ಇಲ್ಲ';

  @override
  String get notificationPermissionTitle =>
      'ಬಾಕಿ ದಿನಾಂಕದ ಜ್ಞಾಪನೆಗಳನ್ನು ಆನ್ ಮಾಡಿ';

  @override
  String get notificationPermissionMessage =>
      'ಸಮಯವಿರುವ ಐಟಂನ ಸಮಯ ಬಂದಾಗ Pandoo ನಿಮಗೆ ಜ್ಞಾಪಿಸಬಹುದು. ಜ್ಞಾಪನೆಗಳು ಈ ಸಾಧನದಲ್ಲೇ ಉಳಿಯುತ್ತವೆ.';

  @override
  String get notificationPermissionAction => 'ಅಧಿಸೂಚನೆಗಳನ್ನು ಆನ್ ಮಾಡಿ';

  @override
  String get agendaTitle => 'ಇಂದು ಮತ್ತು ಮುಂಬರುವ';

  @override
  String get todayTab => 'ಇಂದು';

  @override
  String get upcomingTab => 'ಮುಂಬರುವ';

  @override
  String get nothingDueToday => 'ಇಂದು ಏನೂ ಬಾಕಿ ಇಲ್ಲ';

  @override
  String get noUpcomingItems => 'ಮುಂಬರುವ ಐಟಂಗಳಿಲ್ಲ';

  @override
  String get quickAddTitle => 'ತ್ವರಿತ ಸೇರಿಸಿ';

  @override
  String get quickAddHint => 'ಕಾರ್ಯ, ಉದಾ. ನಾಳೆ 17:00';

  @override
  String get quickAddList => 'ಪಟ್ಟಿ';

  @override
  String get quickAddNoDate => 'ದಿನಾಂಕವಿಲ್ಲ';

  @override
  String get quickAddSave => 'ಸೇರಿಸಿ';

  @override
  String get customizeList => 'ಪಟ್ಟಿಯನ್ನು ಕಸ್ಟಮೈಸ್ ಮಾಡಿ';

  @override
  String get listIcon => 'ಐಕಾನ್';

  @override
  String get listColor => 'ಬಣ್ಣ';

  @override
  String get listDefault => 'ಡೀಫಾಲ್ಟ್';

  @override
  String get save => 'ಉಳಿಸಿ';

  @override
  String get addSubtask => 'ಉಪಕಾರ್ಯ ಸೇರಿಸಿ';

  @override
  String get completeSubtasksTitle => 'ಉಪಕಾರ್ಯಗಳನ್ನು ಪೂರ್ಣಗೊಳಿಸುವುದೇ?';

  @override
  String get completeSubtasksAll => 'ಉಪಕಾರ್ಯಗಳನ್ನು ಪೂರ್ಣಗೊಳಿಸಿ';

  @override
  String get completeOnlyItem => 'ಈ ಐಟಂ ಮಾತ್ರ';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ಉಪಕಾರ್ಯಗಳೂ ಅಳಿಸಲ್ಪಡುತ್ತವೆ.',
      one: '1 ಉಪಕಾರ್ಯವೂ ಅಳಿಸಲ್ಪಡುತ್ತದೆ.',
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
  String get repeat => 'ಪುನರಾವರ್ತಿಸಿ';

  @override
  String get repeatEvery => 'ಪ್ರತಿ';

  @override
  String get repeatDaily => 'ದೈನಂದಿನ';

  @override
  String get repeatWeekly => 'ಸಾಪ್ತಾಹಿಕ';

  @override
  String get repeatMonthly => 'ಮಾಸಿಕ';

  @override
  String get repeatYearly => 'ವಾರ್ಷಿಕ';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಪ್ರತಿ $count ದಿನಗಳಿಗೆ',
      one: 'ಪ್ರತಿದಿನ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಪ್ರತಿ $count ವಾರಗಳಿಗೆ',
      one: 'ಪ್ರತಿ ವಾರ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಪ್ರತಿ $count ತಿಂಗಳುಗಳಿಗೆ',
      one: 'ಪ್ರತಿ ತಿಂಗಳು',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ಪ್ರತಿ $count ವರ್ಷಗಳಿಗೆ',
      one: 'ಪ್ರತಿ ವರ್ಷ',
    );
    return '$_temp0';
  }
}
