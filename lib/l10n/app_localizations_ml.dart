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
}
