// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Armenian (`hy`).
class AppLocalizationsHy extends AppLocalizations {
  AppLocalizationsHy([String locale = 'hy']) : super(locale);

  @override
  String get appTitle => 'Պանդու';

  @override
  String get renameList => 'Վերանվանել Ցուցակը';

  @override
  String get listName => 'Ցուցակի Անունը';

  @override
  String get cancel => 'Չեղարկել';

  @override
  String get rename => 'Վերանվանել';

  @override
  String get delete => 'Ջնջել';

  @override
  String get deleteList => 'Ջնջել Ցուցակը';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Վստա՞հ եք, որ ցանկանում եք ջնջել \"$listTitle\"-ը:';
  }

  @override
  String get cleanCompleted => 'Մաքրել Ավարտված Տարրերը';

  @override
  String get cleanConfirmation =>
      'Հեռացնե՞լ բոլոր ավարտված տարրերը այս ցուցակից:';

  @override
  String get clean => 'Մաքրել';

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
  String get settings => 'Կարգավորումներ';

  @override
  String get theme => 'Թեմա';

  @override
  String get system => 'Համակարգ';

  @override
  String get light => 'Լուսավոր';

  @override
  String get dark => 'Մուգ';

  @override
  String get close => 'Փակել';

  @override
  String get listExists => 'Ցուցակն Արդեն Գոյություն Ունի';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\'-ն արդեն գոյություն ունի';
  }

  @override
  String get addNewList => 'Ավելացնել նոր ցուցակ...';

  @override
  String get addNewItem => 'Ավելացնել նոր տարր...';

  @override
  String get language => 'Լեզու';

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
  String get importBackup => 'Ներմուծել պահուստային պատճեն';

  @override
  String get importPreviewTitle => 'Ներմուծել պահուստային պատճեն';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Այս պահուստային պատճենն ունի $lists ցանկ և $items տարր։\n$newLists ցանկ նոր է, իսկ $replacedLists արդեն գոյություն ունի։\n$newItems տարր նոր է, իսկ $replacedItems արդեն գոյություն ունի։';
  }

  @override
  String get importReplaceHint =>
      'Փոխարինելը ջնջում է բոլոր ընթացիկ ցանկերը։ Նախ պահվում է պահուստային պատճեն։';

  @override
  String get importMerge => 'Միավորել';

  @override
  String get importReplace => 'Փոխարինել բոլորը';

  @override
  String get importCompleteTitle => 'Ներմուծումն ավարտված է';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Ներմուծվեց $lists ցանկ և $items տարր։';
  }

  @override
  String get importFailedTitle => 'Ներմուծումը ձախողվեց';

  @override
  String get importFailedMessage =>
      'Պահուստային պատճենը չհաջողվեց ներմուծել։ Ձեր ցանկերը չեն փոխվել։ Կրկին փորձեք։';

  @override
  String get importRestoreFailedMessage =>
      'Ներմուծումը ձախողվեց, և նախորդ ցանկերը չհաջողվեց վերականգնել։ Ներմուծեք Pandoo-ի կողմից այս ներմուծումից առաջ պահված պահուստային պատճենը։';

  @override
  String get exportCalendar => 'Արտահանել օրացույցը';

  @override
  String get exportCsv => 'Արտահանել CSV';

  @override
  String get csvFailedMessage => 'Չհաջողվեց գրել ֆայլը։ Փորձեք կրկին։';

  @override
  String get csvShareFailedMessage => 'Չհաջողվեց կիսվել ֆայլով։ Փորձեք կրկին։';

  @override
  String get encryptExport => 'Գաղտնագրել պահուստը';

  @override
  String get encryptExportWarning =>
      'Կորսված գաղտնաբառը վերականգնելու հնարավորություն չկա։ Եթե մոռանաք այն, պահուստը հնարավոր չի լինի բացել։';

  @override
  String get passphrase => 'Գաղտնաբառ';

  @override
  String get confirmPassphrase => 'Հաստատեք գաղտնաբառը';

  @override
  String get passphraseMismatch => 'Գաղտնաբառերը չեն համընկնում։';

  @override
  String get archive => 'Արխիվ';

  @override
  String get archiveEmpty => 'Արխիվացված տարրեր չկան';

  @override
  String get restore => 'Վերականգնել';

  @override
  String get permanentDelete => 'Ընդմիշտ ջնջել';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Ջնջե՞լ \"$listTitle\" ընդմիշտ։ Սա հնարավոր չէ վերականգնել։';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed-ը $total-ից ավարտված';
  }

  @override
  String get firstRunHeadline => 'Բարի գալուստ Pandoo';

  @override
  String get firstRunBody =>
      'Ձեր ցանկերը մնում են այս սարքում: Ստեղծեք մեկը ներքևում, ապա ամրացրեք, վերանվանեք կամ ջնջեք այն իր ընտրացանկից:';

  @override
  String get firstRunCreateList => 'Ստեղծել առաջին ցանկը';

  @override
  String get firstRunSample => 'Սկսել նմուշային ցանկով';

  @override
  String get sampleListName => 'Մթերք';

  @override
  String get sampleItemMilk => 'Կաթ';

  @override
  String get sampleItemEggs => 'Ձու';

  @override
  String get sampleItemBread => 'Հաց';

  @override
  String get firstRunSkip => 'Բաց թողնել';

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
  String get noResultsTitle => 'Արդյունքներ չկան';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Վերջնաժամկետ';

  @override
  String get dueTime => 'Վերջնաժամկետի ժամ';

  @override
  String get clearDueDate => 'Մաքրել վերջնաժամկետը';

  @override
  String get sortByDueDate => 'Դասավորել ըստ վերջնաժամկետի';

  @override
  String get showArchived => 'Ցուցադրել արխիվացվածները';

  @override
  String get accentGreen => 'Կանաչ';

  @override
  String get accentBlue => 'Կապույտ';

  @override
  String get accentPurple => 'Մանուշակագույն';

  @override
  String get accentOrange => 'Նարնջագույն';

  @override
  String get priority => 'Առաջնահերթություն';

  @override
  String get priorityNone => 'Ոչ մեկը';

  @override
  String get priorityLow => 'Ցածր';

  @override
  String get priorityMedium => 'Միջին';

  @override
  String get priorityHigh => 'Բարձր';

  @override
  String get sortByPriority => 'Դասավորել ըստ առաջնահերթության';

  @override
  String get note => 'Նշում';

  @override
  String get searchIncludeNotes => 'Փնտրել նշումներում';

  @override
  String get dragToReorder => 'Քաշեք՝ վերադասավորելու համար';

  @override
  String get tags => 'Պիտակներ';

  @override
  String get addTagsHint => 'Ավելացրեք պիտակներ՝ բաժանված ստորակետերով';

  @override
  String get noTagsYet => 'Դեռ պիտակներ չկան';

  @override
  String get notificationPermissionTitle =>
      'Միացնել վերջնաժամկետի հիշեցումները';

  @override
  String get notificationPermissionMessage =>
      'Pandoo-ն կարող է հիշեցնել, երբ ժամ ունեցող տարրի ժամը հասնում է։ Հիշեցումները մնում են այս սարքում։';

  @override
  String get notificationPermissionAction => 'Միացնել ծանուցումները';

  @override
  String get agendaTitle => 'Այսօր և առաջիկա';

  @override
  String get todayTab => 'Այսօր';

  @override
  String get upcomingTab => 'Առաջիկա';

  @override
  String get nothingDueToday => 'Այսօր ոչինչ չկա';

  @override
  String get noUpcomingItems => 'Առաջիկա տարրեր չկան';

  @override
  String get quickAddTitle => 'Արագ ավելացում';

  @override
  String get quickAddHint => 'Առաջադրանք, օր. վաղը 17:00';

  @override
  String get quickAddList => 'Ցանկ';

  @override
  String get quickAddNoDate => 'Ամսաթիվ չկա';

  @override
  String get quickAddSave => 'Ավելացնել';

  @override
  String get customizeList => 'Հարմարեցնել ցանկը';

  @override
  String get listIcon => 'Պատկերակ';

  @override
  String get listColor => 'Գույն';

  @override
  String get listDefault => 'Լռելյայն';

  @override
  String get save => 'Պահել';

  @override
  String get addSubtask => 'Ավելացնել ենթաառաջադրանք';

  @override
  String get completeSubtasksTitle => 'Ավարտե՞լ ենթաառաջադրանքները';

  @override
  String get completeSubtasksAll => 'Ավարտել ենթաառաջադրանքները';

  @override
  String get completeOnlyItem => 'Միայն այս տարրը';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ենթաառաջադրանք նույնպես կջնջվի։',
      one: '1 ենթաառաջադրանք նույնպես կջնջվի։',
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
  String get repeat => 'Կրկնել';

  @override
  String get repeatEvery => 'Ամեն';

  @override
  String get repeatDaily => 'Օրական';

  @override
  String get repeatWeekly => 'Շաբաթական';

  @override
  String get repeatMonthly => 'Ամսական';

  @override
  String get repeatYearly => 'Տարեկան';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ամեն $count օրը',
      one: 'Ամեն օր',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ամեն $count շաբաթը',
      one: 'Ամեն շաբաթ',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ամեն $count ամիսը',
      one: 'Ամեն ամիս',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ամեն $count տարին',
      one: 'Ամեն տարի',
    );
    return '$_temp0';
  }
}
