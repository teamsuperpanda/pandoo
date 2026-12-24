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
      other: '$count element',
      one: '1 element',
      zero: 'Element yoxdur',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Parametrlər';

  @override
  String get theme => 'Mövzu';

  @override
  String get toggleTheme => 'Temayı dəyiş';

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
  String get nameCannotBeEmpty => 'Ad boş ola bilməz';

  @override
  String get pin => 'Bərkit';

  @override
  String get unpin => 'Bərkitməni ləğv et';

  @override
  String get animateAddButton => 'Animasiya';

  @override
  String get hapticFeedback => 'Haptik əks əlaqə';

  @override
  String get searchItems => 'Elementləri axtar...';

  @override
  String completedItemLabel(Object title) {
    return 'Tamamlandı: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Tamamlanmadı: $title';
  }

  @override
  String get reorderList => 'Siyahının sırasını dəyiş';

  @override
  String get pinnedList => 'Bərkidilmiş siyahı';

  @override
  String get moreOptions => 'Daha çox seçim';

  @override
  String get pinnedBoundaryMessage =>
      'Bərkidilmiş siyahılar yuxarıda qalır. Bərkitmək və ya bərkidilməsini aradan qaldırmaq üçün menyudan istifadə edin.';

  @override
  String get about => 'Haqqında';

  @override
  String versionLabel(Object version) {
    return 'Versiya $version';
  }

  @override
  String get builtBy => 'Team Super Panda tərəfindən hazırlanmışdır';

  @override
  String get privacy => 'Məxfilik';

  @override
  String get privacyStatement =>
      'Pandoo hər şeyi cihazınızda saxlayır. Hesablar, şəbəkə sorğuları və telemetriya yoxdur. Məlumatlarınız heç vaxt cihazdan çıxmır.';

  @override
  String get thirdPartyLicenses => 'Üçüncü tərəf lisenziyaları';

  @override
  String get sourceCode => 'Mənbə kodu';

  @override
  String get license => 'Lisenziya';

  @override
  String get mitLicense => 'MIT Lisenziyası';

  @override
  String get settingsErrorTitle => 'Parametri yadda saxlamaq alınmadı';

  @override
  String get settingsErrorMessage =>
      'Dəyişiklik geri qaytarıldı. Yenidən cəhd edin.';

  @override
  String get undo => 'Geri al';

  @override
  String get itemDeleted => 'Element silindi';

  @override
  String get completedItemsRemoved => 'Tamamlanmış elementlər silindi';

  @override
  String get listDeleted => 'Siyahı silindi';

  @override
  String get storageErrorTitle => 'Yadda saxlamaq alınmadı';

  @override
  String get storageErrorMessage =>
      'Dəyişikliyi yadda saxlamaq alınmadı. Yenidən cəhd edin.';

  @override
  String get startupErrorTitle => 'Yerli yaddaş açıla bilmədi';

  @override
  String get startupErrorMessage =>
      'Məlumatlarınız hələ də bu cihazdadır. Əvvəlcə yenidən cəhd edin. Təkrar cəhdlər davamlı alınmırsa, diaqnostikanı kopyalayın və ya son çarə kimi yerli məlumatları sıfırlayın.';

  @override
  String get retry => 'Təkrar cəhd';

  @override
  String get copyDiagnostics => 'Diaqnostikanı kopyala';

  @override
  String get diagnosticsCopied => 'Diaqnostika kopyalandı';

  @override
  String get resetLocalData => 'Yerli məlumatları sıfırla';

  @override
  String get resetConfirmTitle => 'Yerli məlumatlar sıfırlansın?';

  @override
  String get resetConfirmMessage =>
      'Bu, bu cihazdakı bütün siyahıları və parametrləri silir və geri qaytarıla bilməz. Məlumatların bərpası üçün kömək istəyirsinizsə, əvvəlcə diaqnostikanı kopyalayın.';

  @override
  String get nameTooLong => 'Ad 80 simvoldan çox olmamalıdır';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count element oxuna bilmədi',
      one: '1 element oxuna bilmədi',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Bütün məlumat faylı oxuna bilmədi';

  @override
  String get exportRawData => 'Xam məlumatı ixrac et';

  @override
  String rawDataSaved(String path) {
    return 'Xam məlumat $path ünvanına saxlandı';
  }

  @override
  String get rawDataExportFailed =>
      'Xam məlumatı saxlamaq alınmadı. Yenidən cəhd edin.';

  @override
  String get deepLinkNotFoundTitle => 'Link açıla bilmədi';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" adlı siyahı yoxdur';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Bu element artıq \"$name\" siyahısında deyil';
  }

  @override
  String get deepLinkInvalid => 'Bu Pandoo linki deyil';

  @override
  String get backup => 'Ehtiyat nüsxə';

  @override
  String get storageUsed => 'İstifadə olunan yaddaş';

  @override
  String get exportBackup => 'Ehtiyat nüsxəni ixrac et';

  @override
  String get backupSavedTitle => 'Ehtiyat nüsxə saxlandı';

  @override
  String backupSavedMessage(Object path) {
    return '$path ünvanına saxlandı';
  }

  @override
  String get backupFailedMessage =>
      'Ehtiyat nüsxə yazıla bilmədi. Yenidən cəhd edin.';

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
  String get allArchivedTitle => 'Bütün elementlər arxivlənib';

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
  String get onboardingTitle1 => 'Pandoo-ya xoş gəlmisiniz';

  @override
  String get onboardingBody1 =>
      'Pulsuz, gizli siyahı tətbiqi. Hesab yoxdur, bulud yoxdur.';

  @override
  String get onboardingTitle2 => 'Siyahılarınız bu cihazda qalır';

  @override
  String get onboardingBody2 =>
      'Hər şey yerli olaraq saxlanılır. İstədiyiniz vaxt ehtiyat nüsxə ixrac edin.';

  @override
  String get onboardingTitle3 => 'Hər şeyi tez tapın';

  @override
  String get onboardingBody3 =>
      'Siyahılar və teqlərlə təşkil edin. Siyahını yuxarıda saxlamaq üçün bərkidin.';

  @override
  String get onboardingNext => 'Növbəti';

  @override
  String get onboardingStart => 'Başlayın';

  @override
  String get onboardingSample => 'Nümunə siyahı ilə başlayın';

  @override
  String get onboardingSkip => 'Keç';

  @override
  String get onboardingSwipeHint => 'Daha çox görmək üçün sürüşdürün';

  @override
  String get sampleListName => 'Ərzaq';

  @override
  String get sampleItemMilk => 'Süd';

  @override
  String get sampleItemEggs => 'Yumurta';

  @override
  String get sampleItemBread => 'Çörək';

  @override
  String get sampleListAdded => 'Nümunə siyahı əlavə olundu';

  @override
  String get emptyHomeTitle => 'Hələ siyahı yoxdur';

  @override
  String get emptyHomeBody => 'Başlamaq üçün bir siyahı yaradın.';

  @override
  String get emptyHomeCta => 'Siyahı yarat';

  @override
  String get emptyListTitle => 'Hələ burada heç nə yoxdur';

  @override
  String get emptyListCta => 'Element əlavə et';

  @override
  String get noResultsTitle => 'Nəticə yoxdur';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" ilə uyğun element yoxdur';
  }

  @override
  String get clearSearch => 'Axtarışı təmizlə';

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
  String get widgetSectionTitle => 'Ana ekran vidjeti';

  @override
  String get widgetSourceLabel => 'Vidjet göstərir';

  @override
  String get widgetSourceHint =>
      'Vidjet Pandoo açıldıqda və ya siyahılarınız dəyişdikdə yenilənir.';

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

  @override
  String get whatsNew => 'Yeniliklər';

  @override
  String get copyLink => 'Linki kopyala';

  @override
  String get linkCopied => 'Link kopyalandı';

  @override
  String get linkCopyFailed => 'Linki kopyalamaq mümkün olmadı';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
