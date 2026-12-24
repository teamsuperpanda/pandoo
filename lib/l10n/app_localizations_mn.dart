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
      other: '$count зүйл',
      one: '1 зүйл',
      zero: 'Зүйл байхгүй',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Тохиргоо';

  @override
  String get theme => 'Загвар';

  @override
  String get toggleTheme => 'Загварыг солих';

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
  String get nameCannotBeEmpty => 'Нэр хоосон байж болохгүй';

  @override
  String get pin => 'Бэхлэх';

  @override
  String get unpin => 'Бэхлэлтийг авах';

  @override
  String get animateAddButton => 'Анимаци';

  @override
  String get hapticFeedback => 'Хүрэх мэдрэмжийн хариу';

  @override
  String get searchItems => 'Зүйлс хайх...';

  @override
  String completedItemLabel(Object title) {
    return 'Дууссан: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Дуусаагүй: $title';
  }

  @override
  String get reorderList => 'Жагсаалтын дарааллыг өөрчлөх';

  @override
  String get pinnedList => 'Бэхэлсэн жагсаалт';

  @override
  String get moreOptions => 'Илүү олон сонголт';

  @override
  String get pinnedBoundaryMessage =>
      'Бэхэлсэн жагсаалтууд дээрээ үлдэнэ. Бэхлэх эсвэл бэхлэлтийг авахын тулд цэсийг ашиглана уу.';

  @override
  String get about => 'Тухай';

  @override
  String versionLabel(Object version) {
    return 'Хувилбар $version';
  }

  @override
  String get builtBy => 'Team Super Panda-аар бүтээсэн';

  @override
  String get privacy => 'Нууцлал';

  @override
  String get privacyStatement =>
      'Pandoo бүх зүйлийг таны төхөөрөмж дээр хадгалдаг. Бүртгэл, сүлжээний хүсэлт, телеметр байхгүй. Таны өгөгдөл хэзээ ч төхөөрөмжөөс гарахгүй.';

  @override
  String get thirdPartyLicenses => 'Гуравдагч талын лицензүүд';

  @override
  String get sourceCode => 'Эх код';

  @override
  String get license => 'Лиценз';

  @override
  String get mitLicense => 'MIT лиценз';

  @override
  String get settingsErrorTitle => 'Тохиргоог хадгалж чадсангүй';

  @override
  String get settingsErrorMessage => 'Өөрчлөлтийг буцаасан. Дахин оролдоно уу.';

  @override
  String get undo => 'Буцаах';

  @override
  String get itemDeleted => 'Зүйл устгагдлаа';

  @override
  String get completedItemsRemoved => 'Дууссан зүйлсийг хассан';

  @override
  String get listDeleted => 'Жагсаалт устгагдлаа';

  @override
  String get storageErrorTitle => 'Хадгалж чадсангүй';

  @override
  String get storageErrorMessage =>
      'Өөрчлөлтийг хадгалж чадсангүй. Дахин оролдоно уу.';

  @override
  String get startupErrorTitle => 'Локал хадгалалтыг нээж чадсангүй';

  @override
  String get startupErrorMessage =>
      'Таны өгөгдөл энэ төхөөрөмж дээр хэвээр байна. Эхлээд дахин оролдоно уу. Дахин оролдолт нэг бүрчлэн бүтэлгүйтвэл оношилгоог хуулж эсвэл сүүлчийн арга болгон локал өгөгдлийг дахин тохируулна уу.';

  @override
  String get retry => 'Дахин оролдох';

  @override
  String get copyDiagnostics => 'Оношилгоог хуулах';

  @override
  String get diagnosticsCopied => 'Оношилгоог хуулсан';

  @override
  String get resetLocalData => 'Локал өгөгдлийг дахин тохируулах';

  @override
  String get resetConfirmTitle => 'Локал өгөгдлийг дахин тохируулах уу?';

  @override
  String get resetConfirmMessage =>
      'Энэ нь энэ төхөөрөмж дээрх бүх жагсаалт, тохиргоог устгах бөгөөд буцаах боломжгүй. Өгөгдлийг сэргээхэд тусламж хэрэгтэй бол эхлээд оношилгоог хуулна уу.';

  @override
  String get nameTooLong => 'Нэр 80 тэмдэгт эсвэл түүнээс бага байх ёстой';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count зүйлийг уншиж чадсангүй',
      one: '1 зүйлийг уншиж чадсангүй',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Бүх өгөгдлийн файлыг уншиж чадсангүй';

  @override
  String get exportRawData => 'Түүхий өгөгдөл экспортлох';

  @override
  String rawDataSaved(String path) {
    return 'Түүхий өгөгдөл $path дээр хадгалагдлаа';
  }

  @override
  String get rawDataExportFailed =>
      'Түүхий өгөгдлийг хадгалж чадсангүй. Дахин оролдоно уу.';

  @override
  String get deepLinkNotFoundTitle => 'Холбоосыг нээж чадсангүй';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" нэртэй жагсаалт байхгүй';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Энэ зүйл \"$name\" жагсаалтад байхаа больсон';
  }

  @override
  String get deepLinkInvalid => 'Энэ Pandoo холбоос биш';

  @override
  String get backup => 'Нөөц хуулбар';

  @override
  String get storageUsed => 'Ашигласан хадгалах зай';

  @override
  String get exportBackup => 'Нөөц хуулбарыг экспортлох';

  @override
  String get backupSavedTitle => 'Нөөц хуулбар хадгалагдлаа';

  @override
  String backupSavedMessage(Object path) {
    return '$path дээр хадгалагдлаа';
  }

  @override
  String get backupFailedMessage =>
      'Нөөц хуулбарыг бичиж чадсангүй. Дахин оролдоно уу.';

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
  String get allArchivedTitle => 'Бүх зүйл архивласан байна';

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
  String get onboardingTitle1 => 'Pandoo-д тавтай морил';

  @override
  String get onboardingBody1 =>
      'Даалгаврын жагсаалтын үнэгүй, хувийн апп. Бүртгэлгүй, үүлгүй.';

  @override
  String get onboardingTitle2 => 'Таны жагсаалтууд энэ төхөөрөмж дээр үлдэнэ';

  @override
  String get onboardingBody2 =>
      'Бүх зүйл локал байдлаар хадгалагдана. Хүссэн үедээ нөөц хуулбар экспортлоорой.';

  @override
  String get onboardingTitle3 => 'Зүйлсийг хурдан олоорой';

  @override
  String get onboardingBody3 =>
      'Жагсаалт болон шошгоор зохион байгуулаарай. Жагсаалтыг дээр үлдээхийн тулд бэхлээрэй.';

  @override
  String get onboardingNext => 'Дараах';

  @override
  String get onboardingStart => 'Эхлэх';

  @override
  String get onboardingSample => 'Жишээ жагсаалтаар эхлэх';

  @override
  String get onboardingSkip => 'Алгасах';

  @override
  String get onboardingSwipeHint => 'Илүү ихийг үзэхийн тулд шудраарай';

  @override
  String get sampleListName => 'Хүнсний бүтээгдэхүүн';

  @override
  String get sampleItemMilk => 'Сүү';

  @override
  String get sampleItemEggs => 'Өндөг';

  @override
  String get sampleItemBread => 'Талх';

  @override
  String get sampleListAdded => 'Жишээ жагсаалт нэмэгдлээ';

  @override
  String get emptyHomeTitle => 'Одоогоор жагсаалт байхгүй';

  @override
  String get emptyHomeBody => 'Эхлэхийн тулд жагсаалт үүсгэнэ үү.';

  @override
  String get emptyHomeCta => 'Жагсаалт үүсгэх';

  @override
  String get emptyListTitle => 'Энд одоогоор юу ч байхгүй';

  @override
  String get emptyListCta => 'Зүйл нэмэх';

  @override
  String get noResultsTitle => 'Үр дүн алга';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\"-тай тохирох зүйл байхгүй';
  }

  @override
  String get clearSearch => 'Хайлтыг цэвэрлэх';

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
  String get widgetSectionTitle => 'Нүүр дэлгэцийн виджет';

  @override
  String get widgetSourceLabel => 'Виджет харуулах нь';

  @override
  String get widgetSourceHint =>
      'Pandoo нээгдэх эсвэл таны жагсаалт өөрчлөгдөх үед виджет шинэчлэгдэнэ.';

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

  @override
  String get whatsNew => 'Шинэ зүйл';

  @override
  String get copyLink => 'Холбоос хуулах';

  @override
  String get linkCopied => 'Холбоос хуулагдсан';

  @override
  String get linkCopyFailed => 'Холбоосыг хуулж чадсангүй';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
