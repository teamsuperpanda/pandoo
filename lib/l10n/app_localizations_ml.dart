// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malayalam (`ml`).
class AppLocalizationsMl extends AppLocalizations {
  AppLocalizationsMl([String locale = 'ml']) : super(locale);

  @override
  String get appTitle => 'പാണ്ഡു';

  @override
  String get renameList => 'ലിസ്റ്റിന്റെ പേര് മാറ്റുക';

  @override
  String get listName => 'ലിസ്റ്റിന്റെ പേര്';

  @override
  String get cancel => 'റദ്ദാക്കുക';

  @override
  String get rename => 'പേര് മാറ്റുക';

  @override
  String get delete => 'ഇല്ലാതാക്കുക';

  @override
  String get deleteList => 'ലിസ്റ്റ് ഇല്ലാതാക്കുക';

  @override
  String deleteConfirmation(Object listTitle) {
    return '\"$listTitle\" ഇല്ലാതാക്കണമെന്ന് തീർച്ചയാണോ?';
  }

  @override
  String get cleanCompleted => 'പൂർത്തിയായ ഇനങ്ങൾ മായ്ക്കുക';

  @override
  String get cleanConfirmation =>
      'ഈ ലിസ്റ്റിൽ നിന്ന് എല്ലാ പൂർത്തിയായ ഇനങ്ങളും നീക്കം ചെയ്യണോ?';

  @override
  String get clean => 'മായ്ക്കുക';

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
  String get settings => 'ക്രമീകരണങ്ങൾ';

  @override
  String get theme => 'തീം';

  @override
  String get system => 'സിസ്റ്റം';

  @override
  String get light => 'വെളിച്ചം';

  @override
  String get dark => 'ഇരുട്ട്';

  @override
  String get close => 'അടയ്ക്കുക';

  @override
  String get listExists => 'ലിസ്റ്റ് നിലവിലുണ്ട്';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' നിലവിലുണ്ട്';
  }

  @override
  String get addNewList => 'പുതിയ ലിസ്റ്റ് ചേർക്കുക...';

  @override
  String get addNewItem => 'പുതിയ ഇനം ചേർക്കുക...';

  @override
  String get language => 'ഭാഷ';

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
  String get importBackup => 'ബാക്കപ്പ് ഇറക്കുമതി ചെയ്യുക';

  @override
  String get importPreviewTitle => 'ബാക്കപ്പ് ഇറക്കുമതി ചെയ്യുക';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'ഈ ബാക്കപ്പിൽ $lists ലിസ്റ്റുകളും $items ഇനങ്ങളും ഉണ്ട്.\n$newLists ലിസ്റ്റുകൾ പുതിയതാണ്, $replacedLists ഇതിനകം ഉണ്ട്.\n$newItems ഇനങ്ങൾ പുതിയതാണ്, $replacedItems ഇതിനകം ഉണ്ട്.';
  }

  @override
  String get importReplaceHint =>
      'മാറ്റിസ്ഥാപിക്കുന്നത് നിലവിലുള്ള എല്ലാ ലിസ്റ്റുകളും ഇല്ലാതാക്കും. ആദ്യം ഒരു ബാക്കപ്പ് സേവ് ചെയ്യും.';

  @override
  String get importMerge => 'ലയിപ്പിക്കുക';

  @override
  String get importReplace => 'എല്ലാം മാറ്റിസ്ഥാപിക്കുക';

  @override
  String get importCompleteTitle => 'ഇറക്കുമതി പൂർത്തിയായി';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists ലിസ്റ്റുകളും $items ഇനങ്ങളും ഇറക്കുമതി ചെയ്തു.';
  }

  @override
  String get importFailedTitle => 'ഇറക്കുമതി പരാജയപ്പെട്ടു';

  @override
  String get importFailedMessage =>
      'ബാക്കപ്പ് ഇറക്കുമതി ചെയ്യാനായില്ല. നിങ്ങളുടെ ലിസ്റ്റുകൾ മാറ്റിയിട്ടില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get importRestoreFailedMessage =>
      'ഇറക്കുമതി പരാജയപ്പെട്ടു, മുൻ ലിസ്റ്റുകൾ പുനഃസ്ഥാപിക്കാനായില്ല. ഈ ഇറക്കുമതിക്ക് മുമ്പ് Pandoo സംരക്ഷിച്ച ബാക്കപ്പ് ഇറക്കുമതി ചെയ്യുക.';

  @override
  String get exportCalendar => 'കലണ്ടർ കയറ്റുമതി ചെയ്യുക';

  @override
  String get exportCsv => 'CSV എക്‌സ്‌പോർട്ട് ചെയ്യുക';

  @override
  String get csvFailedMessage => 'ഫയൽ എഴുതാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get csvShareFailedMessage => 'ഫയൽ പങ്കിടാനായില്ല. വീണ്ടും ശ്രമിക്കുക.';

  @override
  String get encryptExport => 'ബാക്ക്അപ്പ് എൻക്രിപ്റ്റ് ചെയ്യുക';

  @override
  String get encryptExportWarning =>
      'നഷ്ടപ്പെട്ട പാസ്ഫ്രേസ് വീണ്ടെടുക്കാൻ മാർഗമില്ല. അത് മറന്നാൽ ബാക്ക്അപ്പ് തുറക്കാൻ കഴിയില്ല.';

  @override
  String get passphrase => 'പാസ്ഫ്രേസ്';

  @override
  String get confirmPassphrase => 'പാസ്ഫ്രേസ് സ്ഥിരീകരിക്കുക';

  @override
  String get passphraseMismatch => 'പാസ്ഫ്രേസുകൾ പൊരുത്തപ്പെടുന്നില്ല.';

  @override
  String get archive => 'ആർക്കൈവ്';

  @override
  String get archiveEmpty => 'ആർക്കൈവ് ചെയ്ത ഇനങ്ങളൊന്നുമില്ല';

  @override
  String get restore => 'പുനഃസ്ഥാപിക്കുക';

  @override
  String get permanentDelete => 'ശാശ്വതമായി ഇല്ലാതാക്കുക';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" ശാശ്വതമായി ഇല്ലാതാക്കണോ? ഇത് പഴയപടിയാക്കാനാകില്ല.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total-ൽ $completed പൂർത്തിയായി';
  }

  @override
  String get firstRunHeadline => 'Pandoo-ലേക്ക് സ്വാഗതം';

  @override
  String get firstRunBody =>
      'നിങ്ങളുടെ ലിസ്റ്റുകൾ ഈ ഉപകരണത്തിൽ തന്നെ തുടരും. താഴെ ഒന്ന് സൃഷ്ടിച്ച ശേഷം അതിന്റെ മെനുവിൽ നിന്ന് പിൻ ചെയ്യുക, പേരുമാറ്റുക അല്ലെങ്കിൽ ഇല്ലാതാക്കുക.';

  @override
  String get firstRunCreateList => 'ആദ്യ ലിസ്റ്റ് സൃഷ്ടിക്കുക';

  @override
  String get firstRunSample => 'മാതൃകാ ലിസ്റ്റുമായി ആരംഭിക്കുക';

  @override
  String get sampleListName => 'പലചരക്ക്';

  @override
  String get sampleItemMilk => 'പാൽ';

  @override
  String get sampleItemEggs => 'മുട്ട';

  @override
  String get sampleItemBread => 'ബ്രെഡ്';

  @override
  String get firstRunSkip => 'ഒഴിവാക്കുക';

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
  String get noResultsTitle => 'ഫലങ്ങളില്ല';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'അവസാന തീയതി';

  @override
  String get dueTime => 'അവസാന സമയം';

  @override
  String get clearDueDate => 'അവസാന തീയതി മായ്ക്കുക';

  @override
  String get sortByDueDate => 'അവസാന തീയതി അനുസരിച്ച് ക്രമീകരിക്കുക';

  @override
  String get showArchived => 'ആർക്കൈവ് ചെയ്തവ കാണിക്കുക';

  @override
  String get accentGreen => 'പച്ച';

  @override
  String get accentBlue => 'നീല';

  @override
  String get accentPurple => 'പർപ്പിൾ';

  @override
  String get accentOrange => 'ഓറഞ്ച്';

  @override
  String get priority => 'മുൻഗണന';

  @override
  String get priorityNone => 'ഒന്നുമില്ല';

  @override
  String get priorityLow => 'കുറഞ്ഞത്';

  @override
  String get priorityMedium => 'ഇടത്തരം';

  @override
  String get priorityHigh => 'ഉയർന്നത്';

  @override
  String get sortByPriority => 'മുൻഗണന അനുസരിച്ച് അടുക്കുക';

  @override
  String get note => 'കുറിപ്പ്';

  @override
  String get searchIncludeNotes => 'കുറിപ്പുകളിൽ തിരയുക';

  @override
  String get dragToReorder => 'പുനഃക്രമീകരിക്കാൻ വലിച്ചിടുക';

  @override
  String get tags => 'ടാഗുകൾ';

  @override
  String get addTagsHint => 'കോമകൾ ഉപയോഗിച്ച് വേർതിരിച്ച് ടാഗുകൾ ചേർക്കുക';

  @override
  String get noTagsYet => 'ഇതുവരെ ടാഗുകളില്ല';

  @override
  String get notificationPermissionTitle =>
      'സമയപരിധി ഓർമ്മപ്പെടുത്തലുകൾ ഓണാക്കുക';

  @override
  String get notificationPermissionMessage =>
      'സമയമുള്ള ഒരു ഇനത്തിന്റെ സമയം വരുമ്പോൾ Pandoo നിങ്ങളെ ഓർമ്മിപ്പിക്കും. ഓർമ്മപ്പെടുത്തലുകൾ ഈ ഉപകരണത്തിൽ തന്നെ നിലനിൽക്കും.';

  @override
  String get notificationPermissionAction => 'അറിയിപ്പുകൾ ഓണാക്കുക';

  @override
  String get agendaTitle => 'ഇന്നും വരാനിരിക്കുന്നതും';

  @override
  String get todayTab => 'ഇന്ന്';

  @override
  String get upcomingTab => 'വരാനിരിക്കുന്നത്';

  @override
  String get nothingDueToday => 'ഇന്ന് ഒന്നും ബാക്കിയില്ല';

  @override
  String get noUpcomingItems => 'വരാനിരിക്കുന്ന ഇനങ്ങളില്ല';

  @override
  String get quickAddTitle => 'വേഗത്തിൽ ചേർക്കുക';

  @override
  String get quickAddHint => 'ജോലി, ഉദാ. നാളെ 17:00';

  @override
  String get quickAddList => 'പട്ടിക';

  @override
  String get quickAddNoDate => 'തീയതിയില്ല';

  @override
  String get quickAddSave => 'ചേർക്കുക';

  @override
  String get customizeList => 'ലിസ്റ്റ് ഇഷ്ടാനുസൃതമാക്കുക';

  @override
  String get listIcon => 'ഐക്കൺ';

  @override
  String get listColor => 'നിറം';

  @override
  String get listDefault => 'സ്ഥിരസ്ഥിതി';

  @override
  String get save => 'സംരക്ഷിക്കുക';

  @override
  String get addSubtask => 'ഉപടാസ്ക് ചേർക്കുക';

  @override
  String get completeSubtasksTitle => 'ഉപടാസ്കുകൾ പൂർത്തിയാക്കണോ?';

  @override
  String get completeSubtasksAll => 'ഉപടാസ്കുകൾ പൂർത്തിയാക്കുക';

  @override
  String get completeOnlyItem => 'ഈ ഇനം മാത്രം';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ഉപടാസ്കുകളും ഇല്ലാതാക്കും.',
      one: '1 ഉപടാസ്കും ഇല്ലാതാക്കും.',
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
  String get repeat => 'ആവർത്തിക്കുക';

  @override
  String get repeatEvery => 'ഓരോ';

  @override
  String get repeatDaily => 'ദിവസേന';

  @override
  String get repeatWeekly => 'പ്രതിവാരം';

  @override
  String get repeatMonthly => 'പ്രതിമാസം';

  @override
  String get repeatYearly => 'പ്രതിവർഷം';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഓരോ $count ദിവസവും',
      one: 'എല്ലാ ദിവസവും',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഓരോ $count ആഴ്ചയും',
      one: 'എല്ലാ ആഴ്ചയും',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഓരോ $count മാസവും',
      one: 'എല്ലാ മാസവും',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ഓരോ $count വർഷവും',
      one: 'എല്ലാ വർഷവും',
    );
    return '$_temp0';
  }
}
