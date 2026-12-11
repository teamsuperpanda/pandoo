// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get appTitle => 'પાંડૂ';

  @override
  String get renameList => 'યાદી નું નામ બદલો';

  @override
  String get listName => 'યાદી નું નામ';

  @override
  String get cancel => 'રદ કરો';

  @override
  String get rename => 'નામ બદલો';

  @override
  String get delete => 'કાઢી નાખો';

  @override
  String get deleteList => 'યાદી કાઢી નાખો';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'શું તમે ખરેખર \"$listTitle\" ને કાઢી નાખવા માંગો છો?';
  }

  @override
  String get cleanCompleted => 'પૂર્ણ થયેલી વસ્તુઓ સાફ કરો';

  @override
  String get cleanConfirmation =>
      'આ યાદીમાંથી બધી પૂર્ણ થયેલી વસ્તુઓ દૂર કરવી છે?';

  @override
  String get clean => 'સાફ કરો';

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
  String get settings => 'સેટિંગ્સ';

  @override
  String get theme => 'થીમ';

  @override
  String get system => 'સિસ્ટમ';

  @override
  String get light => 'પ્રકાશિત';

  @override
  String get dark => 'ઘેરું';

  @override
  String get close => 'બંધ કરો';

  @override
  String get listExists => 'યાદી પહેલેથી અસ્તિત્વમાં છે';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' પહેલેથી અસ્તિત્વમાં છે';
  }

  @override
  String get addNewList => 'નવી યાદી ઉમેરો...';

  @override
  String get addNewItem => 'નવી વસ્તુ ઉમેરો...';

  @override
  String get language => 'ભાષા';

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
  String get importBackup => 'બેકઅપ આયાત કરો';

  @override
  String get importPreviewTitle => 'બેકઅપ આયાત કરો';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'આ બેકઅપમાં $lists યાદીઓ અને $items આઇટમ્સ છે.\n$newLists યાદીઓ નવી છે અને $replacedLists પહેલેથી અસ્તિત્વમાં છે.\n$newItems આઇટમ્સ નવી છે અને $replacedItems પહેલેથી અસ્તિત્વમાં છે.';
  }

  @override
  String get importReplaceHint =>
      'બદલવું બધી વર્તમાન યાદીઓને કાઢી નાખે છે. પહેલા બેકઅપ સાચવવામાં આવે છે.';

  @override
  String get importMerge => 'મર્જ કરો';

  @override
  String get importReplace => 'બધું બદલો';

  @override
  String get importCompleteTitle => 'આયાત પૂર્ણ થઈ';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists યાદીઓ અને $items આઇટમ્સ આયાત કરવામાં આવી.';
  }

  @override
  String get importFailedTitle => 'આયાત નિષ્ફળ થઈ';

  @override
  String get importFailedMessage =>
      'બેકઅપ આયાત કરી શકાયો નહીં. તમારી સૂચિઓ બદલાઈ નથી. ફરી પ્રયાસ કરો.';

  @override
  String get importRestoreFailedMessage =>
      'આયાત નિષ્ફળ ગઈ અને તમારી અગાઉની સૂચિઓ પુનઃસ્થાપિત કરી શકાઈ નહીં. આ આયાત પહેલાં Pandoo એ સાચવેલો બેકઅપ આયાત કરો.';

  @override
  String get exportCalendar => 'કેલેન્ડર નિકાસ કરો';

  @override
  String get exportCsv => 'CSV નિકાસ કરો';

  @override
  String get csvFailedMessage => 'ફાઇલ લખી શકાઈ નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get csvShareFailedMessage => 'ફાઇલ શેર કરી શકાઈ નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get encryptExport => 'બેકઅપ એન્ક્રિપ્ટ કરો';

  @override
  String get encryptExportWarning =>
      'ખોવાયેલ પાસફ્રેઝ પુનઃપ્રાપ્ત કરવાનો કોઈ રસ્તો નથી. જો તમે તે ભૂલી જાઓ, તો બેકઅપ ખૂલી શકશે નહીં.';

  @override
  String get passphrase => 'પાસફ્રેઝ';

  @override
  String get confirmPassphrase => 'પાસફ્રેઝની પુષ્ટિ કરો';

  @override
  String get passphraseMismatch => 'પાસફ્રેઝ મેળ ખાતા નથી.';

  @override
  String get archive => 'આર્કાઇવ';

  @override
  String get archiveEmpty => 'કોઈ આર્કાઇવ કરેલ આઇટમ નથી';

  @override
  String get restore => 'પુનઃસ્થાપિત કરો';

  @override
  String get permanentDelete => 'કાયમી રીતે કાઢી નાખો';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" કાયમી રીતે કાઢી નાખવું છે? આ પૂર્વવત્ કરી શકાતું નથી.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$totalમાંથી $completed પૂર્ણ';
  }

  @override
  String get firstRunHeadline => 'Pandoo માં આપનું સ્વાગત છે';

  @override
  String get firstRunBody =>
      'તમારી યાદીઓ આ ઉપકરણ પર જ રહે છે. નીચે એક બનાવો, પછી તેના મેનુમાંથી પિન કરો, નામ બદલો અથવા કાઢી નાખો.';

  @override
  String get firstRunCreateList => 'તમારી પ્રથમ યાદી બનાવો';

  @override
  String get firstRunSample => 'નમૂનાની યાદી સાથે પ્રારંભ કરો';

  @override
  String get sampleListName => 'કરિયાણું';

  @override
  String get sampleItemMilk => 'દૂધ';

  @override
  String get sampleItemEggs => 'ઇંડા';

  @override
  String get sampleItemBread => 'બ્રેડ';

  @override
  String get firstRunSkip => 'છોડી દો';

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
  String get noResultsTitle => 'કોઈ પરિણામ નથી';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'સમયમર્યાદા';

  @override
  String get dueTime => 'સમયમર્યાદાનો સમય';

  @override
  String get clearDueDate => 'સમયમર્યાદા સાફ કરો';

  @override
  String get sortByDueDate => 'સમયમર્યાદા પ્રમાણે ગોઠવો';

  @override
  String get showArchived => 'આર્કાઇવ કરેલા બતાવો';

  @override
  String get accentGreen => 'લીલો';

  @override
  String get accentBlue => 'વાદળી';

  @override
  String get accentPurple => 'જાંબલી';

  @override
  String get accentOrange => 'નારંગી';

  @override
  String get priority => 'પ્રાથમિકતા';

  @override
  String get priorityNone => 'કોઈ નહીં';

  @override
  String get priorityLow => 'નીચી';

  @override
  String get priorityMedium => 'મધ્યમ';

  @override
  String get priorityHigh => 'ઊંચી';

  @override
  String get sortByPriority => 'પ્રાથમિકતા અનુસાર ગોઠવો';

  @override
  String get note => 'નોંધ';

  @override
  String get searchIncludeNotes => 'નોંધમાં શોધો';

  @override
  String get dragToReorder => 'ફરીથી ગોઠવવા માટે ખેંચો';

  @override
  String get tags => 'ટૅગ્સ';

  @override
  String get addTagsHint => 'અલ્પવિરામથી અલગ કરીને ટૅગ્સ ઉમેરો';

  @override
  String get noTagsYet => 'હજી કોઈ ટૅગ નથી';

  @override
  String get notificationPermissionTitle => 'ડ્યુ તારીખની યાદો ચાલુ કરો';

  @override
  String get notificationPermissionMessage =>
      'સમય સાથેની કોઈ આઇટમનો સમય આવે ત્યારે Pandoo તમને યાદ કરાવી શકે છે. યાદો આ ઉપકરણ પર જ રહે છે.';

  @override
  String get notificationPermissionAction => 'સૂચનાઓ ચાલુ કરો';

  @override
  String get agendaTitle => 'આજે અને આગામી';

  @override
  String get todayTab => 'આજે';

  @override
  String get upcomingTab => 'આગામી';

  @override
  String get nothingDueToday => 'આજે કંઈ બાકી નથી';

  @override
  String get noUpcomingItems => 'કોઈ આગામી આઇટમ નથી';

  @override
  String get quickAddTitle => 'ઝડપી ઉમેરો';

  @override
  String get quickAddHint => 'કાર્ય, દા.ત. આવતીકાલે 17:00';

  @override
  String get quickAddList => 'યાદી';

  @override
  String get quickAddNoDate => 'તારીખ નથી';

  @override
  String get quickAddSave => 'ઉમેરો';

  @override
  String get customizeList => 'સૂચિ કસ્ટમાઇઝ કરો';

  @override
  String get listIcon => 'આઇકન';

  @override
  String get listColor => 'રંગ';

  @override
  String get listDefault => 'ડિફોલ્ટ';

  @override
  String get save => 'સાચવો';

  @override
  String get addSubtask => 'પેટા કાર્ય ઉમેરો';

  @override
  String get completeSubtasksTitle => 'પેટા કાર્યો પૂર્ણ કરવા?';

  @override
  String get completeSubtasksAll => 'પેટા કાર્યો પૂર્ણ કરો';

  @override
  String get completeOnlyItem => 'ફક્ત આ આઇટમ';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count પેટા કાર્યો પણ ડિલીટ થશે.',
      one: '1 પેટા કાર્ય પણ ડિલીટ થશે.',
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
  String get repeat => 'પુનરાવર્તન';

  @override
  String get repeatEvery => 'દર';

  @override
  String get repeatDaily => 'દૈનિક';

  @override
  String get repeatWeekly => 'સાપ્તાહિક';

  @override
  String get repeatMonthly => 'માસિક';

  @override
  String get repeatYearly => 'વાર્ષિક';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'દર $count દિવસે',
      one: 'દરરોજ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'દર $count અઠવાડિયે',
      one: 'દર અઠવાડિયે',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'દર $count મહિને',
      one: 'દર મહિને',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'દર $count વર્ષે',
      one: 'દર વર્ષે',
    );
    return '$_temp0';
  }
}
