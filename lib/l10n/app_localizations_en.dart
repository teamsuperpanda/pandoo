// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Rename List';

  @override
  String get listName => 'List Name';

  @override
  String get cancel => 'Cancel';

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String get deleteList => 'Delete List';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Are you sure you want to delete \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Clean Completed Items';

  @override
  String get cleanConfirmation => 'Remove all completed items from this list?';

  @override
  String get clean => 'Clean';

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
  String get settings => 'Settings';

  @override
  String get theme => 'Theme color';

  @override
  String get toggleTheme => 'Toggle theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get close => 'Close';

  @override
  String get listExists => 'List Already Exists';

  @override
  String listExistsMessage(Object name) {
    return 'A list named \'$name\' already exists';
  }

  @override
  String get addNewList => 'Add new list...';

  @override
  String get addNewItem => 'Add new item...';

  @override
  String get language => 'Language';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptic feedback';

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
  String get backup => 'Backup';

  @override
  String get storageUsed => 'Storage used';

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
  String get importBackup => 'Import backup';

  @override
  String get importPreviewTitle => 'Import backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'This backup has $lists lists and $items items.\n$newLists lists are new and $replacedLists already exist.\n$newItems items are new and $replacedItems already exist.';
  }

  @override
  String get importReplaceHint =>
      'Replace deletes every current list. A backup is saved first.';

  @override
  String get importMerge => 'Merge';

  @override
  String get importReplace => 'Replace all';

  @override
  String get importCompleteTitle => 'Import complete';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Imported $lists lists and $items items.';
  }

  @override
  String get importFailedTitle => 'Import failed';

  @override
  String get importFailedMessage =>
      'The backup could not be imported. Your lists were not changed. Try again.';

  @override
  String get importRestoreFailedMessage =>
      'The import failed and your previous lists could not be restored. Import the backup Pandoo saved before this import.';

  @override
  String get exportCalendar => 'Export calendar';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get csvFailedMessage => 'The file could not be written. Try again.';

  @override
  String get csvShareFailedMessage =>
      'The file could not be shared. Try again.';

  @override
  String get encryptExport => 'Encrypt export';

  @override
  String get encryptExportWarning =>
      'There is no way to recover a lost passphrase. If you forget it, the backup cannot be opened.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Confirm passphrase';

  @override
  String get passphraseMismatch => 'Passphrases do not match.';

  @override
  String get archive => 'Archive';

  @override
  String get archiveEmpty => 'No archived items';

  @override
  String get allArchivedTitle => 'All items archived';

  @override
  String get restore => 'Restore';

  @override
  String get permanentDelete => 'Permanently Delete';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Permanently delete \"$listTitle\"? This cannot be undone.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed of $total completed';
  }

  @override
  String get onboardingTitle1 => 'Welcome to Pandoo';

  @override
  String get onboardingBody1 =>
      'A free, private to-do list app. No account and no cloud.';

  @override
  String get onboardingTitle2 => 'Your lists stay on this device';

  @override
  String get onboardingBody2 =>
      'Everything is stored locally. Export a backup whenever you want.';

  @override
  String get onboardingTitle3 => 'Find things fast';

  @override
  String get onboardingBody3 =>
      'Organise with lists and tags. Pin a list to keep it at the top.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingSample => 'Start with a sample list';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingSwipeHint => 'Swipe to see more';

  @override
  String get sampleListName => 'Groceries';

  @override
  String get sampleItemMilk => 'Milk';

  @override
  String get sampleItemEggs => 'Eggs';

  @override
  String get sampleItemBread => 'Bread';

  @override
  String get sampleListAdded => 'Sample list added';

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
  String get noResultsTitle => 'No results';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Due date';

  @override
  String get dueTime => 'Due time';

  @override
  String get clearDueDate => 'Clear due date';

  @override
  String get sortByDueDate => 'Sort by due date';

  @override
  String get showArchived => 'Show archived';

  @override
  String get accentGreen => 'Green';

  @override
  String get accentBlue => 'Blue';

  @override
  String get accentPurple => 'Purple';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priority';

  @override
  String get priorityNone => 'None';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get sortByPriority => 'Sort by priority';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Search notes';

  @override
  String get dragToReorder => 'Drag to reorder';

  @override
  String get tags => 'Tags';

  @override
  String get addTagsHint => 'Add tags, separated by commas';

  @override
  String get noTagsYet => 'No tags yet';

  @override
  String get notificationPermissionTitle => 'Turn on due date reminders';

  @override
  String get notificationPermissionMessage =>
      'Pandoo can remind you when an item with a due time is due. Reminders stay on this device.';

  @override
  String get notificationPermissionAction => 'Turn on notifications';

  @override
  String get agendaTitle => 'Today and upcoming';

  @override
  String get todayTab => 'Today';

  @override
  String get upcomingTab => 'Upcoming';

  @override
  String get nothingDueToday => 'Nothing due today';

  @override
  String get noUpcomingItems => 'No upcoming items';

  @override
  String get quickAddTitle => 'Quick add';

  @override
  String get quickAddHint => 'Task, e.g. tomorrow 5pm';

  @override
  String get quickAddList => 'List';

  @override
  String get quickAddNoDate => 'No date';

  @override
  String get quickAddSave => 'Add';

  @override
  String get customizeList => 'Customize list';

  @override
  String get listIcon => 'Icon';

  @override
  String get listColor => 'Color';

  @override
  String get listDefault => 'Default';

  @override
  String get save => 'Save';

  @override
  String get addSubtask => 'Add subtask';

  @override
  String get completeSubtasksTitle => 'Complete subtasks?';

  @override
  String get completeSubtasksAll => 'Complete subtasks';

  @override
  String get completeOnlyItem => 'Only this item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtasks will also be deleted.',
      one: '1 subtask will also be deleted.',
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
  String get repeat => 'Repeat';

  @override
  String get repeatEvery => 'Every';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get linkCopyFailed => 'Could not copy the link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}

/// The translations for English, as used in Australia (`en_AU`).
class AppLocalizationsEnAu extends AppLocalizationsEn {
  AppLocalizationsEnAu() : super('en_AU');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Rename List';

  @override
  String get listName => 'List Name';

  @override
  String get cancel => 'Cancel';

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String get deleteList => 'Delete List';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Are you sure you want to delete \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Clean Completed Items';

  @override
  String get cleanConfirmation => 'Remove all completed items from this list?';

  @override
  String get clean => 'Clean';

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
  String get settings => 'Settings';

  @override
  String get theme => 'Theme color';

  @override
  String get toggleTheme => 'Toggle theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get close => 'Close';

  @override
  String get listExists => 'List Already Exists';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' already exists';
  }

  @override
  String get addNewList => 'Add new list...';

  @override
  String get addNewItem => 'Add new item...';

  @override
  String get language => 'Language';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptic feedback';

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
  String get backup => 'Backup';

  @override
  String get storageUsed => 'Storage used';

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
  String get importBackup => 'Import backup';

  @override
  String get importPreviewTitle => 'Import backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'This backup has $lists lists and $items items.\n$newLists lists are new and $replacedLists already exist.\n$newItems items are new and $replacedItems already exist.';
  }

  @override
  String get importReplaceHint =>
      'Replace deletes every current list. A backup is saved first.';

  @override
  String get importMerge => 'Merge';

  @override
  String get importReplace => 'Replace all';

  @override
  String get importCompleteTitle => 'Import complete';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Imported $lists lists and $items items.';
  }

  @override
  String get importFailedTitle => 'Import failed';

  @override
  String get importFailedMessage =>
      'The backup could not be imported. Your lists were not changed. Try again.';

  @override
  String get importRestoreFailedMessage =>
      'The import failed and your previous lists could not be restored. Import the backup Pandoo saved before this import.';

  @override
  String get exportCalendar => 'Export calendar';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get csvFailedMessage => 'The file could not be written. Try again.';

  @override
  String get csvShareFailedMessage =>
      'The file could not be shared. Try again.';

  @override
  String get encryptExport => 'Encrypt export';

  @override
  String get encryptExportWarning =>
      'There is no way to recover a lost passphrase. If you forget it, the backup cannot be opened.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Confirm passphrase';

  @override
  String get passphraseMismatch => 'Passphrases do not match.';

  @override
  String get archive => 'Archive';

  @override
  String get archiveEmpty => 'No archived items';

  @override
  String get allArchivedTitle => 'All items archived';

  @override
  String get restore => 'Restore';

  @override
  String get permanentDelete => 'Permanently Delete';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Permanently delete \"$listTitle\"? This cannot be undone.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed of $total completed';
  }

  @override
  String get onboardingTitle1 => 'Welcome to Pandoo';

  @override
  String get onboardingBody1 =>
      'A free, private to-do list app. No account and no cloud.';

  @override
  String get onboardingTitle2 => 'Your lists stay on this device';

  @override
  String get onboardingBody2 =>
      'Everything is stored locally. Export a backup whenever you want.';

  @override
  String get onboardingTitle3 => 'Find things fast';

  @override
  String get onboardingBody3 =>
      'Organise with lists and tags. Pin a list to keep it at the top.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingSample => 'Start with a sample list';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingSwipeHint => 'Swipe to see more';

  @override
  String get sampleListName => 'Groceries';

  @override
  String get sampleItemMilk => 'Milk';

  @override
  String get sampleItemEggs => 'Eggs';

  @override
  String get sampleItemBread => 'Bread';

  @override
  String get sampleListAdded => 'Sample list added';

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
  String get noResultsTitle => 'No results';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Due date';

  @override
  String get dueTime => 'Due time';

  @override
  String get clearDueDate => 'Clear due date';

  @override
  String get sortByDueDate => 'Sort by due date';

  @override
  String get showArchived => 'Show archived';

  @override
  String get accentGreen => 'Green';

  @override
  String get accentBlue => 'Blue';

  @override
  String get accentPurple => 'Purple';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priority';

  @override
  String get priorityNone => 'None';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get sortByPriority => 'Sort by priority';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Search notes';

  @override
  String get dragToReorder => 'Drag to reorder';

  @override
  String get tags => 'Tags';

  @override
  String get addTagsHint => 'Add tags, separated by commas';

  @override
  String get noTagsYet => 'No tags yet';

  @override
  String get notificationPermissionTitle => 'Turn on due date reminders';

  @override
  String get notificationPermissionMessage =>
      'Pandoo can remind you when an item with a due time is due. Reminders stay on this device.';

  @override
  String get notificationPermissionAction => 'Turn on notifications';

  @override
  String get agendaTitle => 'Today and upcoming';

  @override
  String get todayTab => 'Today';

  @override
  String get upcomingTab => 'Upcoming';

  @override
  String get nothingDueToday => 'Nothing due today';

  @override
  String get noUpcomingItems => 'No upcoming items';

  @override
  String get quickAddTitle => 'Quick add';

  @override
  String get quickAddHint => 'Task, e.g. tomorrow 5pm';

  @override
  String get quickAddList => 'List';

  @override
  String get quickAddNoDate => 'No date';

  @override
  String get quickAddSave => 'Add';

  @override
  String get customizeList => 'Customise list';

  @override
  String get listIcon => 'Icon';

  @override
  String get listColor => 'Colour';

  @override
  String get listDefault => 'Default';

  @override
  String get save => 'Save';

  @override
  String get addSubtask => 'Add subtask';

  @override
  String get completeSubtasksTitle => 'Complete subtasks?';

  @override
  String get completeSubtasksAll => 'Complete subtasks';

  @override
  String get completeOnlyItem => 'Only this item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtasks will also be deleted.',
      one: '1 subtask will also be deleted.',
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
  String get repeat => 'Repeat';

  @override
  String get repeatEvery => 'Every';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get linkCopyFailed => 'Could not copy the link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}

/// The translations for English, as used in Canada (`en_CA`).
class AppLocalizationsEnCa extends AppLocalizationsEn {
  AppLocalizationsEnCa() : super('en_CA');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Rename List';

  @override
  String get listName => 'List Name';

  @override
  String get cancel => 'Cancel';

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String get deleteList => 'Delete List';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Are you sure you want to delete \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Clean Completed Items';

  @override
  String get cleanConfirmation => 'Remove all completed items from this list?';

  @override
  String get clean => 'Clean';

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
  String get settings => 'Settings';

  @override
  String get theme => 'Theme color';

  @override
  String get toggleTheme => 'Toggle theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get close => 'Close';

  @override
  String get listExists => 'List Already Exists';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' already exists';
  }

  @override
  String get addNewList => 'Add new list...';

  @override
  String get addNewItem => 'Add new item...';

  @override
  String get language => 'Language';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptic feedback';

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
  String get backup => 'Backup';

  @override
  String get storageUsed => 'Storage used';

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
  String get importBackup => 'Import backup';

  @override
  String get importPreviewTitle => 'Import backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'This backup has $lists lists and $items items.\n$newLists lists are new and $replacedLists already exist.\n$newItems items are new and $replacedItems already exist.';
  }

  @override
  String get importReplaceHint =>
      'Replace deletes every current list. A backup is saved first.';

  @override
  String get importMerge => 'Merge';

  @override
  String get importReplace => 'Replace all';

  @override
  String get importCompleteTitle => 'Import complete';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Imported $lists lists and $items items.';
  }

  @override
  String get importFailedTitle => 'Import failed';

  @override
  String get importFailedMessage =>
      'The backup could not be imported. Your lists were not changed. Try again.';

  @override
  String get importRestoreFailedMessage =>
      'The import failed and your previous lists could not be restored. Import the backup Pandoo saved before this import.';

  @override
  String get exportCalendar => 'Export calendar';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get csvFailedMessage => 'The file could not be written. Try again.';

  @override
  String get csvShareFailedMessage =>
      'The file could not be shared. Try again.';

  @override
  String get encryptExport => 'Encrypt export';

  @override
  String get encryptExportWarning =>
      'There is no way to recover a lost passphrase. If you forget it, the backup cannot be opened.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Confirm passphrase';

  @override
  String get passphraseMismatch => 'Passphrases do not match.';

  @override
  String get archive => 'Archive';

  @override
  String get archiveEmpty => 'No archived items';

  @override
  String get allArchivedTitle => 'All items archived';

  @override
  String get restore => 'Restore';

  @override
  String get permanentDelete => 'Permanently Delete';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Permanently delete \"$listTitle\"? This cannot be undone.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed of $total completed';
  }

  @override
  String get onboardingTitle1 => 'Welcome to Pandoo';

  @override
  String get onboardingBody1 =>
      'A free, private to-do list app. No account and no cloud.';

  @override
  String get onboardingTitle2 => 'Your lists stay on this device';

  @override
  String get onboardingBody2 =>
      'Everything is stored locally. Export a backup whenever you want.';

  @override
  String get onboardingTitle3 => 'Find things fast';

  @override
  String get onboardingBody3 =>
      'Organise with lists and tags. Pin a list to keep it at the top.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingSample => 'Start with a sample list';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingSwipeHint => 'Swipe to see more';

  @override
  String get sampleListName => 'Groceries';

  @override
  String get sampleItemMilk => 'Milk';

  @override
  String get sampleItemEggs => 'Eggs';

  @override
  String get sampleItemBread => 'Bread';

  @override
  String get sampleListAdded => 'Sample list added';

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
  String get noResultsTitle => 'No results';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Due date';

  @override
  String get dueTime => 'Due time';

  @override
  String get clearDueDate => 'Clear due date';

  @override
  String get sortByDueDate => 'Sort by due date';

  @override
  String get showArchived => 'Show archived';

  @override
  String get accentGreen => 'Green';

  @override
  String get accentBlue => 'Blue';

  @override
  String get accentPurple => 'Purple';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priority';

  @override
  String get priorityNone => 'None';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get sortByPriority => 'Sort by priority';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Search notes';

  @override
  String get dragToReorder => 'Drag to reorder';

  @override
  String get tags => 'Tags';

  @override
  String get addTagsHint => 'Add tags, separated by commas';

  @override
  String get noTagsYet => 'No tags yet';

  @override
  String get notificationPermissionTitle => 'Turn on due date reminders';

  @override
  String get notificationPermissionMessage =>
      'Pandoo can remind you when an item with a due time is due. Reminders stay on this device.';

  @override
  String get notificationPermissionAction => 'Turn on notifications';

  @override
  String get agendaTitle => 'Today and upcoming';

  @override
  String get todayTab => 'Today';

  @override
  String get upcomingTab => 'Upcoming';

  @override
  String get nothingDueToday => 'Nothing due today';

  @override
  String get noUpcomingItems => 'No upcoming items';

  @override
  String get quickAddTitle => 'Quick add';

  @override
  String get quickAddHint => 'Task, e.g. tomorrow 5pm';

  @override
  String get quickAddList => 'List';

  @override
  String get quickAddNoDate => 'No date';

  @override
  String get quickAddSave => 'Add';

  @override
  String get customizeList => 'Customize list';

  @override
  String get listIcon => 'Icon';

  @override
  String get listColor => 'Colour';

  @override
  String get listDefault => 'Default';

  @override
  String get save => 'Save';

  @override
  String get addSubtask => 'Add subtask';

  @override
  String get completeSubtasksTitle => 'Complete subtasks?';

  @override
  String get completeSubtasksAll => 'Complete subtasks';

  @override
  String get completeOnlyItem => 'Only this item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtasks will also be deleted.',
      one: '1 subtask will also be deleted.',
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
  String get repeat => 'Repeat';

  @override
  String get repeatEvery => 'Every';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get linkCopyFailed => 'Could not copy the link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}

/// The translations for English, as used in the United Kingdom (`en_GB`).
class AppLocalizationsEnGb extends AppLocalizationsEn {
  AppLocalizationsEnGb() : super('en_GB');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Rename List';

  @override
  String get listName => 'List Name';

  @override
  String get cancel => 'Cancel';

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String get deleteList => 'Delete List';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Are you sure you want to delete \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Clean Completed Items';

  @override
  String get cleanConfirmation => 'Remove all completed items from this list?';

  @override
  String get clean => 'Clean';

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
  String get settings => 'Settings';

  @override
  String get theme => 'Theme color';

  @override
  String get toggleTheme => 'Toggle theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get close => 'Close';

  @override
  String get listExists => 'List Already Exists';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' already exists';
  }

  @override
  String get addNewList => 'Add new list...';

  @override
  String get addNewItem => 'Add new item...';

  @override
  String get language => 'Language';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptic feedback';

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
  String get backup => 'Backup';

  @override
  String get storageUsed => 'Storage used';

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
  String get importBackup => 'Import backup';

  @override
  String get importPreviewTitle => 'Import backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'This backup has $lists lists and $items items.\n$newLists lists are new and $replacedLists already exist.\n$newItems items are new and $replacedItems already exist.';
  }

  @override
  String get importReplaceHint =>
      'Replace deletes every current list. A backup is saved first.';

  @override
  String get importMerge => 'Merge';

  @override
  String get importReplace => 'Replace all';

  @override
  String get importCompleteTitle => 'Import complete';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Imported $lists lists and $items items.';
  }

  @override
  String get importFailedTitle => 'Import failed';

  @override
  String get importFailedMessage =>
      'The backup could not be imported. Your lists were not changed. Try again.';

  @override
  String get importRestoreFailedMessage =>
      'The import failed and your previous lists could not be restored. Import the backup Pandoo saved before this import.';

  @override
  String get exportCalendar => 'Export calendar';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get csvFailedMessage => 'The file could not be written. Try again.';

  @override
  String get csvShareFailedMessage =>
      'The file could not be shared. Try again.';

  @override
  String get encryptExport => 'Encrypt export';

  @override
  String get encryptExportWarning =>
      'There is no way to recover a lost passphrase. If you forget it, the backup cannot be opened.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Confirm passphrase';

  @override
  String get passphraseMismatch => 'Passphrases do not match.';

  @override
  String get archive => 'Archive';

  @override
  String get archiveEmpty => 'No archived items';

  @override
  String get allArchivedTitle => 'All items archived';

  @override
  String get restore => 'Restore';

  @override
  String get permanentDelete => 'Permanently Delete';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Permanently delete \"$listTitle\"? This cannot be undone.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed of $total completed';
  }

  @override
  String get onboardingTitle1 => 'Welcome to Pandoo';

  @override
  String get onboardingBody1 =>
      'A free, private to-do list app. No account and no cloud.';

  @override
  String get onboardingTitle2 => 'Your lists stay on this device';

  @override
  String get onboardingBody2 =>
      'Everything is stored locally. Export a backup whenever you want.';

  @override
  String get onboardingTitle3 => 'Find things fast';

  @override
  String get onboardingBody3 =>
      'Organise with lists and tags. Pin a list to keep it at the top.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingSample => 'Start with a sample list';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingSwipeHint => 'Swipe to see more';

  @override
  String get sampleListName => 'Groceries';

  @override
  String get sampleItemMilk => 'Milk';

  @override
  String get sampleItemEggs => 'Eggs';

  @override
  String get sampleItemBread => 'Bread';

  @override
  String get sampleListAdded => 'Sample list added';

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
  String get noResultsTitle => 'No results';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Due date';

  @override
  String get dueTime => 'Due time';

  @override
  String get clearDueDate => 'Clear due date';

  @override
  String get sortByDueDate => 'Sort by due date';

  @override
  String get showArchived => 'Show archived';

  @override
  String get accentGreen => 'Green';

  @override
  String get accentBlue => 'Blue';

  @override
  String get accentPurple => 'Purple';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priority';

  @override
  String get priorityNone => 'None';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get sortByPriority => 'Sort by priority';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Search notes';

  @override
  String get dragToReorder => 'Drag to reorder';

  @override
  String get tags => 'Tags';

  @override
  String get addTagsHint => 'Add tags, separated by commas';

  @override
  String get noTagsYet => 'No tags yet';

  @override
  String get notificationPermissionTitle => 'Turn on due date reminders';

  @override
  String get notificationPermissionMessage =>
      'Pandoo can remind you when an item with a due time is due. Reminders stay on this device.';

  @override
  String get notificationPermissionAction => 'Turn on notifications';

  @override
  String get agendaTitle => 'Today and upcoming';

  @override
  String get todayTab => 'Today';

  @override
  String get upcomingTab => 'Upcoming';

  @override
  String get nothingDueToday => 'Nothing due today';

  @override
  String get noUpcomingItems => 'No upcoming items';

  @override
  String get quickAddTitle => 'Quick add';

  @override
  String get quickAddHint => 'Task, e.g. tomorrow 5pm';

  @override
  String get quickAddList => 'List';

  @override
  String get quickAddNoDate => 'No date';

  @override
  String get quickAddSave => 'Add';

  @override
  String get customizeList => 'Customise list';

  @override
  String get listIcon => 'Icon';

  @override
  String get listColor => 'Colour';

  @override
  String get listDefault => 'Default';

  @override
  String get save => 'Save';

  @override
  String get addSubtask => 'Add subtask';

  @override
  String get completeSubtasksTitle => 'Complete subtasks?';

  @override
  String get completeSubtasksAll => 'Complete subtasks';

  @override
  String get completeOnlyItem => 'Only this item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtasks will also be deleted.',
      one: '1 subtask will also be deleted.',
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
  String get repeat => 'Repeat';

  @override
  String get repeatEvery => 'Every';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get linkCopyFailed => 'Could not copy the link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}

/// The translations for English, as used in India (`en_IN`).
class AppLocalizationsEnIn extends AppLocalizationsEn {
  AppLocalizationsEnIn() : super('en_IN');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Rename List';

  @override
  String get listName => 'List Name';

  @override
  String get cancel => 'Cancel';

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String get deleteList => 'Delete List';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Are you sure you want to delete \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Clean Completed Items';

  @override
  String get cleanConfirmation => 'Remove all completed items from this list?';

  @override
  String get clean => 'Clean';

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
  String get settings => 'Settings';

  @override
  String get theme => 'Theme color';

  @override
  String get toggleTheme => 'Toggle theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get close => 'Close';

  @override
  String get listExists => 'List Already Exists';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' already exists';
  }

  @override
  String get addNewList => 'Add new list...';

  @override
  String get addNewItem => 'Add new item...';

  @override
  String get language => 'Language';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptic feedback';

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
  String get backup => 'Backup';

  @override
  String get storageUsed => 'Storage used';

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
  String get importBackup => 'Import backup';

  @override
  String get importPreviewTitle => 'Import backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'This backup has $lists lists and $items items.\n$newLists lists are new and $replacedLists already exist.\n$newItems items are new and $replacedItems already exist.';
  }

  @override
  String get importReplaceHint =>
      'Replace deletes every current list. A backup is saved first.';

  @override
  String get importMerge => 'Merge';

  @override
  String get importReplace => 'Replace all';

  @override
  String get importCompleteTitle => 'Import complete';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Imported $lists lists and $items items.';
  }

  @override
  String get importFailedTitle => 'Import failed';

  @override
  String get importFailedMessage =>
      'The backup could not be imported. Your lists were not changed. Try again.';

  @override
  String get importRestoreFailedMessage =>
      'The import failed and your previous lists could not be restored. Import the backup Pandoo saved before this import.';

  @override
  String get exportCalendar => 'Export calendar';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get csvFailedMessage => 'The file could not be written. Try again.';

  @override
  String get csvShareFailedMessage =>
      'The file could not be shared. Try again.';

  @override
  String get encryptExport => 'Encrypt export';

  @override
  String get encryptExportWarning =>
      'There is no way to recover a lost passphrase. If you forget it, the backup cannot be opened.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Confirm passphrase';

  @override
  String get passphraseMismatch => 'Passphrases do not match.';

  @override
  String get archive => 'Archive';

  @override
  String get archiveEmpty => 'No archived items';

  @override
  String get allArchivedTitle => 'All items archived';

  @override
  String get restore => 'Restore';

  @override
  String get permanentDelete => 'Permanently Delete';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Permanently delete \"$listTitle\"? This cannot be undone.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed of $total completed';
  }

  @override
  String get onboardingTitle1 => 'Welcome to Pandoo';

  @override
  String get onboardingBody1 =>
      'A free, private to-do list app. No account and no cloud.';

  @override
  String get onboardingTitle2 => 'Your lists stay on this device';

  @override
  String get onboardingBody2 =>
      'Everything is stored locally. Export a backup whenever you want.';

  @override
  String get onboardingTitle3 => 'Find things fast';

  @override
  String get onboardingBody3 =>
      'Organise with lists and tags. Pin a list to keep it at the top.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingSample => 'Start with a sample list';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingSwipeHint => 'Swipe to see more';

  @override
  String get sampleListName => 'Groceries';

  @override
  String get sampleItemMilk => 'Milk';

  @override
  String get sampleItemEggs => 'Eggs';

  @override
  String get sampleItemBread => 'Bread';

  @override
  String get sampleListAdded => 'Sample list added';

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
  String get noResultsTitle => 'No results';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Due date';

  @override
  String get dueTime => 'Due time';

  @override
  String get clearDueDate => 'Clear due date';

  @override
  String get sortByDueDate => 'Sort by due date';

  @override
  String get showArchived => 'Show archived';

  @override
  String get accentGreen => 'Green';

  @override
  String get accentBlue => 'Blue';

  @override
  String get accentPurple => 'Purple';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priority';

  @override
  String get priorityNone => 'None';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get sortByPriority => 'Sort by priority';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Search notes';

  @override
  String get dragToReorder => 'Drag to reorder';

  @override
  String get tags => 'Tags';

  @override
  String get addTagsHint => 'Add tags, separated by commas';

  @override
  String get noTagsYet => 'No tags yet';

  @override
  String get notificationPermissionTitle => 'Turn on due date reminders';

  @override
  String get notificationPermissionMessage =>
      'Pandoo can remind you when an item with a due time is due. Reminders stay on this device.';

  @override
  String get notificationPermissionAction => 'Turn on notifications';

  @override
  String get agendaTitle => 'Today and upcoming';

  @override
  String get todayTab => 'Today';

  @override
  String get upcomingTab => 'Upcoming';

  @override
  String get nothingDueToday => 'Nothing due today';

  @override
  String get noUpcomingItems => 'No upcoming items';

  @override
  String get quickAddTitle => 'Quick add';

  @override
  String get quickAddHint => 'Task, e.g. tomorrow 5pm';

  @override
  String get quickAddList => 'List';

  @override
  String get quickAddNoDate => 'No date';

  @override
  String get quickAddSave => 'Add';

  @override
  String get customizeList => 'Customise list';

  @override
  String get listIcon => 'Icon';

  @override
  String get listColor => 'Colour';

  @override
  String get listDefault => 'Default';

  @override
  String get save => 'Save';

  @override
  String get addSubtask => 'Add subtask';

  @override
  String get completeSubtasksTitle => 'Complete subtasks?';

  @override
  String get completeSubtasksAll => 'Complete subtasks';

  @override
  String get completeOnlyItem => 'Only this item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtasks will also be deleted.',
      one: '1 subtask will also be deleted.',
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
  String get repeat => 'Repeat';

  @override
  String get repeatEvery => 'Every';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get linkCopyFailed => 'Could not copy the link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}

/// The translations for English, as used in Singapore (`en_SG`).
class AppLocalizationsEnSg extends AppLocalizationsEn {
  AppLocalizationsEnSg() : super('en_SG');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Rename List';

  @override
  String get listName => 'List Name';

  @override
  String get cancel => 'Cancel';

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String get deleteList => 'Delete List';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Are you sure you want to delete \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Clean Completed Items';

  @override
  String get cleanConfirmation => 'Remove all completed items from this list?';

  @override
  String get clean => 'Clean';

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
  String get settings => 'Settings';

  @override
  String get theme => 'Theme color';

  @override
  String get toggleTheme => 'Toggle theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get close => 'Close';

  @override
  String get listExists => 'List Already Exists';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' already exists';
  }

  @override
  String get addNewList => 'Add new list...';

  @override
  String get addNewItem => 'Add new item...';

  @override
  String get language => 'Language';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptic feedback';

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
  String get backup => 'Backup';

  @override
  String get storageUsed => 'Storage used';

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
  String get importBackup => 'Import backup';

  @override
  String get importPreviewTitle => 'Import backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'This backup has $lists lists and $items items.\n$newLists lists are new and $replacedLists already exist.\n$newItems items are new and $replacedItems already exist.';
  }

  @override
  String get importReplaceHint =>
      'Replace deletes every current list. A backup is saved first.';

  @override
  String get importMerge => 'Merge';

  @override
  String get importReplace => 'Replace all';

  @override
  String get importCompleteTitle => 'Import complete';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Imported $lists lists and $items items.';
  }

  @override
  String get importFailedTitle => 'Import failed';

  @override
  String get importFailedMessage =>
      'The backup could not be imported. Your lists were not changed. Try again.';

  @override
  String get importRestoreFailedMessage =>
      'The import failed and your previous lists could not be restored. Import the backup Pandoo saved before this import.';

  @override
  String get exportCalendar => 'Export calendar';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get csvFailedMessage => 'The file could not be written. Try again.';

  @override
  String get csvShareFailedMessage =>
      'The file could not be shared. Try again.';

  @override
  String get encryptExport => 'Encrypt export';

  @override
  String get encryptExportWarning =>
      'There is no way to recover a lost passphrase. If you forget it, the backup cannot be opened.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Confirm passphrase';

  @override
  String get passphraseMismatch => 'Passphrases do not match.';

  @override
  String get archive => 'Archive';

  @override
  String get archiveEmpty => 'No archived items';

  @override
  String get allArchivedTitle => 'All items archived';

  @override
  String get restore => 'Restore';

  @override
  String get permanentDelete => 'Permanently Delete';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Permanently delete \"$listTitle\"? This cannot be undone.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed of $total completed';
  }

  @override
  String get onboardingTitle1 => 'Welcome to Pandoo';

  @override
  String get onboardingBody1 =>
      'A free, private to-do list app. No account and no cloud.';

  @override
  String get onboardingTitle2 => 'Your lists stay on this device';

  @override
  String get onboardingBody2 =>
      'Everything is stored locally. Export a backup whenever you want.';

  @override
  String get onboardingTitle3 => 'Find things fast';

  @override
  String get onboardingBody3 =>
      'Organise with lists and tags. Pin a list to keep it at the top.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingSample => 'Start with a sample list';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingSwipeHint => 'Swipe to see more';

  @override
  String get sampleListName => 'Groceries';

  @override
  String get sampleItemMilk => 'Milk';

  @override
  String get sampleItemEggs => 'Eggs';

  @override
  String get sampleItemBread => 'Bread';

  @override
  String get sampleListAdded => 'Sample list added';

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
  String get noResultsTitle => 'No results';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Due date';

  @override
  String get dueTime => 'Due time';

  @override
  String get clearDueDate => 'Clear due date';

  @override
  String get sortByDueDate => 'Sort by due date';

  @override
  String get showArchived => 'Show archived';

  @override
  String get accentGreen => 'Green';

  @override
  String get accentBlue => 'Blue';

  @override
  String get accentPurple => 'Purple';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priority';

  @override
  String get priorityNone => 'None';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get sortByPriority => 'Sort by priority';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Search notes';

  @override
  String get dragToReorder => 'Drag to reorder';

  @override
  String get tags => 'Tags';

  @override
  String get addTagsHint => 'Add tags, separated by commas';

  @override
  String get noTagsYet => 'No tags yet';

  @override
  String get notificationPermissionTitle => 'Turn on due date reminders';

  @override
  String get notificationPermissionMessage =>
      'Pandoo can remind you when an item with a due time is due. Reminders stay on this device.';

  @override
  String get notificationPermissionAction => 'Turn on notifications';

  @override
  String get agendaTitle => 'Today and upcoming';

  @override
  String get todayTab => 'Today';

  @override
  String get upcomingTab => 'Upcoming';

  @override
  String get nothingDueToday => 'Nothing due today';

  @override
  String get noUpcomingItems => 'No upcoming items';

  @override
  String get quickAddTitle => 'Quick add';

  @override
  String get quickAddHint => 'Task, e.g. tomorrow 5pm';

  @override
  String get quickAddList => 'List';

  @override
  String get quickAddNoDate => 'No date';

  @override
  String get quickAddSave => 'Add';

  @override
  String get customizeList => 'Customise list';

  @override
  String get listIcon => 'Icon';

  @override
  String get listColor => 'Colour';

  @override
  String get listDefault => 'Default';

  @override
  String get save => 'Save';

  @override
  String get addSubtask => 'Add subtask';

  @override
  String get completeSubtasksTitle => 'Complete subtasks?';

  @override
  String get completeSubtasksAll => 'Complete subtasks';

  @override
  String get completeOnlyItem => 'Only this item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtasks will also be deleted.',
      one: '1 subtask will also be deleted.',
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
  String get repeat => 'Repeat';

  @override
  String get repeatEvery => 'Every';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get linkCopyFailed => 'Could not copy the link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}

/// The translations for English, as used in South Africa (`en_ZA`).
class AppLocalizationsEnZa extends AppLocalizationsEn {
  AppLocalizationsEnZa() : super('en_ZA');

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Rename List';

  @override
  String get listName => 'List Name';

  @override
  String get cancel => 'Cancel';

  @override
  String get rename => 'Rename';

  @override
  String get delete => 'Delete';

  @override
  String get deleteList => 'Delete List';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Are you sure you want to delete \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Clean Completed Items';

  @override
  String get cleanConfirmation => 'Remove all completed items from this list?';

  @override
  String get clean => 'Clean';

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
  String get settings => 'Settings';

  @override
  String get theme => 'Theme color';

  @override
  String get toggleTheme => 'Toggle theme';

  @override
  String get system => 'System';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get close => 'Close';

  @override
  String get listExists => 'List Already Exists';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' already exists';
  }

  @override
  String get addNewList => 'Add new list...';

  @override
  String get addNewItem => 'Add new item...';

  @override
  String get language => 'Language';

  @override
  String get nameCannotBeEmpty => 'Name cannot be empty';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Unpin';

  @override
  String get animateAddButton => 'Animation';

  @override
  String get hapticFeedback => 'Haptic feedback';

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
  String get backup => 'Backup';

  @override
  String get storageUsed => 'Storage used';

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
  String get importBackup => 'Import backup';

  @override
  String get importPreviewTitle => 'Import backup';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'This backup has $lists lists and $items items.\n$newLists lists are new and $replacedLists already exist.\n$newItems items are new and $replacedItems already exist.';
  }

  @override
  String get importReplaceHint =>
      'Replace deletes every current list. A backup is saved first.';

  @override
  String get importMerge => 'Merge';

  @override
  String get importReplace => 'Replace all';

  @override
  String get importCompleteTitle => 'Import complete';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Imported $lists lists and $items items.';
  }

  @override
  String get importFailedTitle => 'Import failed';

  @override
  String get importFailedMessage =>
      'The backup could not be imported. Your lists were not changed. Try again.';

  @override
  String get importRestoreFailedMessage =>
      'The import failed and your previous lists could not be restored. Import the backup Pandoo saved before this import.';

  @override
  String get exportCalendar => 'Export calendar';

  @override
  String get exportCsv => 'Export CSV';

  @override
  String get csvFailedMessage => 'The file could not be written. Try again.';

  @override
  String get csvShareFailedMessage =>
      'The file could not be shared. Try again.';

  @override
  String get encryptExport => 'Encrypt export';

  @override
  String get encryptExportWarning =>
      'There is no way to recover a lost passphrase. If you forget it, the backup cannot be opened.';

  @override
  String get passphrase => 'Passphrase';

  @override
  String get confirmPassphrase => 'Confirm passphrase';

  @override
  String get passphraseMismatch => 'Passphrases do not match.';

  @override
  String get archive => 'Archive';

  @override
  String get archiveEmpty => 'No archived items';

  @override
  String get allArchivedTitle => 'All items archived';

  @override
  String get restore => 'Restore';

  @override
  String get permanentDelete => 'Permanently Delete';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Permanently delete \"$listTitle\"? This cannot be undone.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed of $total completed';
  }

  @override
  String get onboardingTitle1 => 'Welcome to Pandoo';

  @override
  String get onboardingBody1 =>
      'A free, private to-do list app. No account and no cloud.';

  @override
  String get onboardingTitle2 => 'Your lists stay on this device';

  @override
  String get onboardingBody2 =>
      'Everything is stored locally. Export a backup whenever you want.';

  @override
  String get onboardingTitle3 => 'Find things fast';

  @override
  String get onboardingBody3 =>
      'Organise with lists and tags. Pin a list to keep it at the top.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get onboardingSample => 'Start with a sample list';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingSwipeHint => 'Swipe to see more';

  @override
  String get sampleListName => 'Groceries';

  @override
  String get sampleItemMilk => 'Milk';

  @override
  String get sampleItemEggs => 'Eggs';

  @override
  String get sampleItemBread => 'Bread';

  @override
  String get sampleListAdded => 'Sample list added';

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
  String get noResultsTitle => 'No results';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Due date';

  @override
  String get dueTime => 'Due time';

  @override
  String get clearDueDate => 'Clear due date';

  @override
  String get sortByDueDate => 'Sort by due date';

  @override
  String get showArchived => 'Show archived';

  @override
  String get accentGreen => 'Green';

  @override
  String get accentBlue => 'Blue';

  @override
  String get accentPurple => 'Purple';

  @override
  String get accentOrange => 'Orange';

  @override
  String get priority => 'Priority';

  @override
  String get priorityNone => 'None';

  @override
  String get priorityLow => 'Low';

  @override
  String get priorityMedium => 'Medium';

  @override
  String get priorityHigh => 'High';

  @override
  String get sortByPriority => 'Sort by priority';

  @override
  String get note => 'Note';

  @override
  String get searchIncludeNotes => 'Search notes';

  @override
  String get dragToReorder => 'Drag to reorder';

  @override
  String get tags => 'Tags';

  @override
  String get addTagsHint => 'Add tags, separated by commas';

  @override
  String get noTagsYet => 'No tags yet';

  @override
  String get notificationPermissionTitle => 'Turn on due date reminders';

  @override
  String get notificationPermissionMessage =>
      'Pandoo can remind you when an item with a due time is due. Reminders stay on this device.';

  @override
  String get notificationPermissionAction => 'Turn on notifications';

  @override
  String get agendaTitle => 'Today and upcoming';

  @override
  String get todayTab => 'Today';

  @override
  String get upcomingTab => 'Upcoming';

  @override
  String get nothingDueToday => 'Nothing due today';

  @override
  String get noUpcomingItems => 'No upcoming items';

  @override
  String get quickAddTitle => 'Quick add';

  @override
  String get quickAddHint => 'Task, e.g. tomorrow 5pm';

  @override
  String get quickAddList => 'List';

  @override
  String get quickAddNoDate => 'No date';

  @override
  String get quickAddSave => 'Add';

  @override
  String get customizeList => 'Customise list';

  @override
  String get listIcon => 'Icon';

  @override
  String get listColor => 'Colour';

  @override
  String get listDefault => 'Default';

  @override
  String get save => 'Save';

  @override
  String get addSubtask => 'Add subtask';

  @override
  String get completeSubtasksTitle => 'Complete subtasks?';

  @override
  String get completeSubtasksAll => 'Complete subtasks';

  @override
  String get completeOnlyItem => 'Only this item';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtasks will also be deleted.',
      one: '1 subtask will also be deleted.',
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
  String get repeat => 'Repeat';

  @override
  String get repeatEvery => 'Every';

  @override
  String get repeatDaily => 'Daily';

  @override
  String get repeatWeekly => 'Weekly';

  @override
  String get repeatMonthly => 'Monthly';

  @override
  String get repeatYearly => 'Yearly';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count days',
      one: 'Every day',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count weeks',
      one: 'Every week',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count months',
      one: 'Every month',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Every $count years',
      one: 'Every year',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'What\'s new';

  @override
  String get copyLink => 'Copy link';

  @override
  String get linkCopied => 'Link copied';

  @override
  String get linkCopyFailed => 'Could not copy the link';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
