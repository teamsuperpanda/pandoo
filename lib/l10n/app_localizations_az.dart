// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Azerbaijani (`az`).
class AppLocalizationsAz extends AppLocalizations {
  AppLocalizationsAz([String locale = 'az']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Siyahını Yenidən Adlandır';

  @override
  String get listName => 'Siyahı Adı';

  @override
  String get cancel => 'Ləğv et';

  @override
  String get rename => 'Yenidən Adlandır';

  @override
  String get delete => 'Sil';

  @override
  String get deleteList => 'Siyahını Sil';

  @override
  String deleteConfirmation(Object listTitle) {
    return '\"$listTitle\" silmək istədiyinizə əminsiniz?';
  }

  @override
  String get cleanCompleted => 'Tamamlanmış Elementləri Təmizlə';

  @override
  String get cleanConfirmation =>
      'Bu siyahıdan bütün tamamlanmış elementlər silinsin?';

  @override
  String get clean => 'Təmizlə';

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
  String get settings => 'Parametrlər';

  @override
  String get theme => 'Mövzu';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'İşıqlı';

  @override
  String get dark => 'Qaranlıq';

  @override
  String get close => 'Bağla';

  @override
  String get listExists => 'Siyahı Artıq Mövcuddur';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' artıq mövcuddur';
  }

  @override
  String get addNewList => 'Yeni siyahı əlavə et...';

  @override
  String get addNewItem => 'Yeni element əlavə et...';

  @override
  String get language => 'Dil';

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
  String get importBackup => 'Ehtiyat nüsxəni idxal et';

  @override
  String get importPreviewTitle => 'Ehtiyat nüsxəni idxal et';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Bu ehtiyat nüsxədə $lists siyahı və $items element var.\n$newLists siyahı yenidir və $replacedLists artıq mövcuddur.\n$newItems element yenidir və $replacedItems artıq mövcuddur.';
  }

  @override
  String get importReplaceHint =>
      'Dəyişdirmə bütün mövcud siyahıları silir. Əvvəlcə ehtiyat nüsxə saxlanılır.';

  @override
  String get importMerge => 'Birləşdir';

  @override
  String get importReplace => 'Hamısını dəyişdir';

  @override
  String get importCompleteTitle => 'İdxal tamamlandı';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists siyahı və $items element idxal edildi.';
  }

  @override
  String get importFailedTitle => 'İdxal alınmadı';

  @override
  String get importFailedMessage =>
      'Ehtiyat nüsxəni idxal etmək mümkün olmadı. Siyahılarınız dəyişdirilmədi. Yenidən cəhd edin.';

  @override
  String get importRestoreFailedMessage =>
      'İdxal alınmadı və əvvəlki siyahılarınız bərpa oluna bilmədi. Pandoo-nun bu idxaldan əvvəl saxladığı ehtiyat nüsxəni idxal edin.';

  @override
  String get exportCalendar => 'Təqvimi ixrac et';

  @override
  String get exportCsv => 'CSV ixrac et';

  @override
  String get csvFailedMessage => 'Fayl yazıla bilmədi. Yenidən cəhd edin.';

  @override
  String get csvShareFailedMessage =>
      'Faylı paylaşmaq mümkün olmadı. Yenidən cəhd edin.';

  @override
  String get encryptExport => 'Ehtiyat nüsxəni şifrələ';

  @override
  String get encryptExportWarning =>
      'İtirilmiş parol ifadəsini bərpa etməyin yolu yoxdur. Onu unutsanız, ehtiyat nüsxə açıla bilməz.';

  @override
  String get passphrase => 'Parol ifadəsi';

  @override
  String get confirmPassphrase => 'Parol ifadəsini təsdiqlə';

  @override
  String get passphraseMismatch => 'Parol ifadələri uyğun gəlmir.';

  @override
  String get archive => 'Arxiv';

  @override
  String get archiveEmpty => 'Arxivlənmiş element yoxdur';

  @override
  String get restore => 'Bərpa et';

  @override
  String get permanentDelete => 'Birdəfəlik sil';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" birdəfəlik silinsin? Bu əməliyyat geri qaytarıla bilməz.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total işdən $completed tamamlandı';
  }

  @override
  String get firstRunHeadline => 'Pandoo-ya xoş gəlmisiniz';

  @override
  String get firstRunBody =>
      'Siyahılarınız bu cihazda qalır. Aşağıda birini yaradın, sonra menyusundan bərkidin, adını dəyişin və ya silin.';

  @override
  String get firstRunCreateList => 'İlk siyahınızı yaradın';

  @override
  String get firstRunSample => 'Nümunə siyahı ilə başlayın';

  @override
  String get sampleListName => 'Ərzaq';

  @override
  String get sampleItemMilk => 'Süd';

  @override
  String get sampleItemEggs => 'Yumurta';

  @override
  String get sampleItemBread => 'Çörək';

  @override
  String get firstRunSkip => 'Keç';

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
  String get noResultsTitle => 'Nəticə yoxdur';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Son tarix';

  @override
  String get dueTime => 'Son vaxt';

  @override
  String get clearDueDate => 'Son tarixi sil';

  @override
  String get sortByDueDate => 'Son tarixə görə çeşidlə';

  @override
  String get showArchived => 'Arxivlənmişləri göstər';

  @override
  String get accentGreen => 'Yaşıl';

  @override
  String get accentBlue => 'Mavi';

  @override
  String get accentPurple => 'Bənövşəyi';

  @override
  String get accentOrange => 'Narıncı';

  @override
  String get priority => 'Prioritet';

  @override
  String get priorityNone => 'Yoxdur';

  @override
  String get priorityLow => 'Aşağı';

  @override
  String get priorityMedium => 'Orta';

  @override
  String get priorityHigh => 'Yüksək';

  @override
  String get sortByPriority => 'Prioritetə görə sırala';

  @override
  String get note => 'Qeyd';

  @override
  String get searchIncludeNotes => 'Qeydlərdə axtar';

  @override
  String get dragToReorder => 'Yenidən sıralamaq üçün sürükləyin';

  @override
  String get tags => 'Teqlər';

  @override
  String get addTagsHint => 'Teqləri vergüllə ayıraraq əlavə edin';

  @override
  String get noTagsYet => 'Hələ teq yoxdur';

  @override
  String get notificationPermissionTitle => 'Son tarix xatırlatmalarını yandır';

  @override
  String get notificationPermissionMessage =>
      'Pandoo vaxtı olan elementin vaxtı çatanda sizə xatırlada bilər. Xatırlatmalar bu cihazda qalır.';

  @override
  String get notificationPermissionAction => 'Bildirişləri yandır';

  @override
  String get agendaTitle => 'Bugün və yaxınlaşan';

  @override
  String get todayTab => 'Bugün';

  @override
  String get upcomingTab => 'Yaxınlaşan';

  @override
  String get nothingDueToday => 'Bu gün üçün heç nə yoxdur';

  @override
  String get noUpcomingItems => 'Yaxınlaşan element yoxdur';

  @override
  String get quickAddTitle => 'Sürətli əlavə';

  @override
  String get quickAddHint => 'Tapşırıq, məs. sabah 17:00';

  @override
  String get quickAddList => 'Siyahı';

  @override
  String get quickAddNoDate => 'Tarix yoxdur';

  @override
  String get quickAddSave => 'Əlavə et';

  @override
  String get customizeList => 'Siyahını fərdiləşdir';

  @override
  String get listIcon => 'İkon';

  @override
  String get listColor => 'Rəng';

  @override
  String get listDefault => 'Standart';

  @override
  String get save => 'Yadda saxla';

  @override
  String get addSubtask => 'Alt tapşırıq əlavə et';

  @override
  String get completeSubtasksTitle => 'Alt tapşırıqlar tamamlansın?';

  @override
  String get completeSubtasksAll => 'Alt tapşırıqları tamamla';

  @override
  String get completeOnlyItem => 'Yalnız bu element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alt tapşırıq da silinəcək.',
      one: '1 alt tapşırıq da silinəcək.',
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
  String get repeat => 'Təkrarla';

  @override
  String get repeatEvery => 'Hər';

  @override
  String get repeatDaily => 'Gündəlik';

  @override
  String get repeatWeekly => 'Həftəlik';

  @override
  String get repeatMonthly => 'Aylıq';

  @override
  String get repeatYearly => 'İllik';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hər $count gün',
      one: 'Hər gün',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hər $count həftə',
      one: 'Hər həftə',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hər $count ay',
      one: 'Hər ay',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Hər $count il',
      one: 'Hər il',
    );
    return '$_temp0';
  }
}
