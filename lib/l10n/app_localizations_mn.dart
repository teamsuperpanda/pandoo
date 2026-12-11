// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Mongolian (`mn`).
class AppLocalizationsMn extends AppLocalizations {
  AppLocalizationsMn([String locale = 'mn']) : super(locale);

  @override
  String get appTitle => 'Пандоо';

  @override
  String get renameList => 'Жагсаалтын Нэрийг Өөрчлөх';

  @override
  String get listName => 'Жагсаалтын Нэр';

  @override
  String get cancel => 'Цуцлах';

  @override
  String get rename => 'Нэр Өөрчлөх';

  @override
  String get delete => 'Устгах';

  @override
  String get deleteList => 'Жагсаалт Устгах';

  @override
  String deleteConfirmation(Object listTitle) {
    return '\"$listTitle\"-г устгахдаа итгэлтэй байна уу?';
  }

  @override
  String get cleanCompleted => 'Дууссан Зүйлсийг Цэвэрлэх';

  @override
  String get cleanConfirmation =>
      'Энэ жагсаалтаас бүх дууссан зүйлсийг хасах уу?';

  @override
  String get clean => 'Цэвэрлэх';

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
  String get settings => 'Тохиргоо';

  @override
  String get theme => 'Загвар';

  @override
  String get system => 'Систем';

  @override
  String get light => 'Цайвар';

  @override
  String get dark => 'Бараан';

  @override
  String get close => 'Хаах';

  @override
  String get listExists => 'Жагсаалт Аль Хэдийн Байна';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' аль хэдийн байна';
  }

  @override
  String get addNewList => 'Шинэ жагсаалт нэмэх...';

  @override
  String get addNewItem => 'Шинэ зүйл нэмэх...';

  @override
  String get language => 'Хэл';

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
  String get importBackup => 'Нөөц хуулбарыг импортлох';

  @override
  String get importPreviewTitle => 'Нөөц хуулбарыг импортлох';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Энэ нөөц хуулбарт $lists жагсаалт, $items зүйл байна.\n$newLists жагсаалт шинэ, $replacedLists аль хэдийн байна.\n$newItems зүйл шинэ, $replacedItems аль хэдийн байна.';
  }

  @override
  String get importReplaceHint =>
      'Орлуулах нь одоогийн бүх жагсаалтыг устгана. Эхлээд нөөц хуулбар хадгалагдана.';

  @override
  String get importMerge => 'Нэгтгэх';

  @override
  String get importReplace => 'Бүгдийг орлуулах';

  @override
  String get importCompleteTitle => 'Импорт дууссан';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists жагсаалт, $items зүйл импортлогдлоо.';
  }

  @override
  String get importFailedTitle => 'Импорт амжилтгүй боллоо';

  @override
  String get importFailedMessage =>
      'Нөөц хуулбарыг импортлож чадсангүй. Таны жагсаалтууд өөрчлөгдөөгүй. Дахин оролдоно уу.';

  @override
  String get importRestoreFailedMessage =>
      'Импорт амжилтгүй болж, өмнөх жагсаалтуудыг сэргээж чадсангүй. Pandoo энэ импортын өмнө хадгалсан нөөц хуулбарыг импортлоно уу.';

  @override
  String get exportCalendar => 'Календарь экспортлох';

  @override
  String get exportCsv => 'CSV экспортлох';

  @override
  String get csvFailedMessage => 'Файлыг бичиж чадсангүй. Дахин оролдоно уу.';

  @override
  String get csvShareFailedMessage =>
      'Файлыг хуваалцаж чадсангүй. Дахин оролдоно уу.';

  @override
  String get encryptExport => 'Нөөц хуулбарыг шифрлэх';

  @override
  String get encryptExportWarning =>
      'Алдагдсан нууц үгийг сэргээх арга байхгүй. Хэрэв мартвал нөөц хуулбарыг нээх боломжгүй.';

  @override
  String get passphrase => 'Нууц үг';

  @override
  String get confirmPassphrase => 'Нууц үгээ баталгаажуулна уу';

  @override
  String get passphraseMismatch => 'Нууц үгнүүд таарахгүй байна.';

  @override
  String get archive => 'Архив';

  @override
  String get archiveEmpty => 'Архивласан зүйл байхгүй';

  @override
  String get restore => 'Сэргээх';

  @override
  String get permanentDelete => 'Бүрмөсөн устгах';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\"-г бүрмөсөн устгах уу? Үүнийг буцаах боломжгүй.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total-аас $completed дууссан';
  }

  @override
  String get firstRunHeadline => 'Pandoo-д тавтай морил';

  @override
  String get firstRunBody =>
      'Таны жагсаалтууд энэ төхөөрөмж дээр үлдэнэ. Доор нэгийг үүсгээд, дараа нь цэснээс нь бэхлэх, нэр солих эсвэл устгах боломжтой.';

  @override
  String get firstRunCreateList => 'Эхний жагсаалт үүсгэх';

  @override
  String get firstRunSample => 'Жишээ жагсаалтаар эхлэх';

  @override
  String get sampleListName => 'Хүнсний бүтээгдэхүүн';

  @override
  String get sampleItemMilk => 'Сүү';

  @override
  String get sampleItemEggs => 'Өндөг';

  @override
  String get sampleItemBread => 'Талх';

  @override
  String get firstRunSkip => 'Алгасах';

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
  String get noResultsTitle => 'Үр дүн алга';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Хугацаа';

  @override
  String get dueTime => 'Хугацааны цаг';

  @override
  String get clearDueDate => 'Хугацааг арилгах';

  @override
  String get sortByDueDate => 'Хугацаагаар эрэмбэлэх';

  @override
  String get showArchived => 'Архивласануудыг харуулах';

  @override
  String get accentGreen => 'Ногоон';

  @override
  String get accentBlue => 'Цэнхэр';

  @override
  String get accentPurple => 'Ягаан';

  @override
  String get accentOrange => 'Улбар шар';

  @override
  String get priority => 'Ач холбогдол';

  @override
  String get priorityNone => 'Байхгүй';

  @override
  String get priorityLow => 'Бага';

  @override
  String get priorityMedium => 'Дунд';

  @override
  String get priorityHigh => 'Өндөр';

  @override
  String get sortByPriority => 'Ач холбогдлоор эрэмбэлэх';

  @override
  String get note => 'Тэмдэглэл';

  @override
  String get searchIncludeNotes => 'Тэмдэглэлээс хайх';

  @override
  String get dragToReorder => 'Эрэмбэлэхийн тулд чирнэ үү';

  @override
  String get tags => 'Шошго';

  @override
  String get addTagsHint => 'Шошгыг таслалаар тусгаарлан нэмнэ үү';

  @override
  String get noTagsYet => 'Одоогоор шошго байхгүй';

  @override
  String get notificationPermissionTitle => 'Хугацааны сануулгыг асаах';

  @override
  String get notificationPermissionMessage =>
      'Цагтай зүйлийн цаг болоход Pandoo танд сануулж чадна. Сануулгууд энэ төхөөрөмж дээр үлдэнэ.';

  @override
  String get notificationPermissionAction => 'Мэдэгдэл асаах';

  @override
  String get agendaTitle => 'Өнөөдөр ба дараагийн';

  @override
  String get todayTab => 'Өнөөдөр';

  @override
  String get upcomingTab => 'Дараагийн';

  @override
  String get nothingDueToday => 'Өнөөдөр юу ч байхгүй';

  @override
  String get noUpcomingItems => 'Дараагийн зүйл байхгүй';

  @override
  String get quickAddTitle => 'Хурдан нэмэх';

  @override
  String get quickAddHint => 'Даалгавар, жишээ нь маргааш 17:00';

  @override
  String get quickAddList => 'Жагсаалт';

  @override
  String get quickAddNoDate => 'Огноогүй';

  @override
  String get quickAddSave => 'Нэмэх';

  @override
  String get customizeList => 'Жагсаалтыг тохируулах';

  @override
  String get listIcon => 'Дүрс';

  @override
  String get listColor => 'Өнгө';

  @override
  String get listDefault => 'Өгөгдмөл';

  @override
  String get save => 'Хадгалах';

  @override
  String get addSubtask => 'Дэд даалгавар нэмэх';

  @override
  String get completeSubtasksTitle => 'Дэд даалгавруудыг дуусгах уу?';

  @override
  String get completeSubtasksAll => 'Дэд даалгавруудыг дуусгах';

  @override
  String get completeOnlyItem => 'Зөвхөн энэ зүйл';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дэд даалгавар ч бас устана.',
      one: '1 дэд даалгавар ч бас устана.',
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
  String get repeat => 'Давтах';

  @override
  String get repeatEvery => 'Тутам';

  @override
  String get repeatDaily => 'Өдөр бүр';

  @override
  String get repeatWeekly => 'Долоо хоног бүр';

  @override
  String get repeatMonthly => 'Сар бүр';

  @override
  String get repeatYearly => 'Жил бүр';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count өдөр тутам',
      one: 'Өдөр бүр',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count долоо хоног тутам',
      one: 'Долоо хоног бүр',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сар тутам',
      one: 'Сар бүр',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count жил тутам',
      one: 'Жил бүр',
    );
    return '$_temp0';
  }
}
