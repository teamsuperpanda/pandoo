// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Listeyi Yeniden Adlandır';

  @override
  String get listName => 'Liste Adı';

  @override
  String get cancel => 'İptal';

  @override
  String get rename => 'Yeniden Adlandır';

  @override
  String get delete => 'Sil';

  @override
  String get deleteList => 'Listeyi Sil';

  @override
  String deleteConfirmation(Object listTitle) {
    return '\"$listTitle\" öğesini silmek istediğinizden emin misiniz?';
  }

  @override
  String get cleanCompleted => 'Tamamlananları Temizle';

  @override
  String get cleanConfirmation => 'Bu listeden tüm tamamlanan öğeleri kaldır?';

  @override
  String get clean => 'Temizle';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe',
      one: '1 öğe',
      zero: 'Öğe yok',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Ayarlar';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Temayı değiştir';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Açık';

  @override
  String get dark => 'Koyu';

  @override
  String get close => 'Kapat';

  @override
  String get listExists => 'Liste Zaten Var';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' zaten var';
  }

  @override
  String get addNewList => 'Yeni liste ekle...';

  @override
  String get addNewItem => 'Yeni öğe ekle...';

  @override
  String get language => 'Dil';

  @override
  String get nameCannotBeEmpty => 'Ad boş olamaz';

  @override
  String get pin => 'Sabitle';

  @override
  String get unpin => 'Sabitlemeyi kaldır';

  @override
  String get animateAddButton => 'Animasyon';

  @override
  String get hapticFeedback => 'Dokunsal geri bildirim';

  @override
  String get searchItems => 'Öğeleri ara...';

  @override
  String completedItemLabel(Object title) {
    return 'Tamamlandı: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Tamamlanmadı: $title';
  }

  @override
  String get reorderList => 'Listeyi yeniden sırala';

  @override
  String get pinnedList => 'Sabitlenmiş liste';

  @override
  String get moreOptions => 'Diğer seçenekler';

  @override
  String get pinnedBoundaryMessage =>
      'Sabitlenen listeler en üstte kalır. Sabitlemek veya sabitlemeyi kaldırmak için menüyü kullanın.';

  @override
  String get about => 'Hakkında';

  @override
  String versionLabel(Object version) {
    return 'Sürüm $version';
  }

  @override
  String get builtBy => 'Team Super Panda tarafından yapıldı';

  @override
  String get privacy => 'Gizlilik';

  @override
  String get privacyStatement =>
      'Pandoo her şeyi cihazınızda saklar. Hesap, ağ isteği ve telemetri yoktur. Verileriniz cihazı asla terk etmez.';

  @override
  String get thirdPartyLicenses => 'Üçüncü taraf lisansları';

  @override
  String get sourceCode => 'Kaynak kodu';

  @override
  String get license => 'Lisans';

  @override
  String get mitLicense => 'MIT Lisansı';

  @override
  String get settingsErrorTitle => 'Ayar kaydedilemedi';

  @override
  String get settingsErrorMessage => 'Değişiklik geri alındı. Tekrar deneyin.';

  @override
  String get undo => 'Geri al';

  @override
  String get itemDeleted => 'Öğe silindi';

  @override
  String get completedItemsRemoved => 'Tamamlanan öğeler kaldırıldı';

  @override
  String get listDeleted => 'Liste silindi';

  @override
  String get storageErrorTitle => 'Kaydedilemedi';

  @override
  String get storageErrorMessage => 'Değişiklik kaydedilemedi. Tekrar deneyin.';

  @override
  String get startupErrorTitle => 'Yerel depolama açılamadı';

  @override
  String get startupErrorMessage =>
      'Verileriniz hâlâ bu cihazda. Önce tekrar deneyin. Tekrar denemek sürekli başarısız olursa tanılamayı kopyalayın veya son çare olarak yerel verileri sıfırlayın.';

  @override
  String get retry => 'Tekrar dene';

  @override
  String get copyDiagnostics => 'Tanılamayı kopyala';

  @override
  String get diagnosticsCopied => 'Tanılama kopyalandı';

  @override
  String get resetLocalData => 'Yerel verileri sıfırla';

  @override
  String get resetConfirmTitle => 'Yerel veriler sıfırlansın mı?';

  @override
  String get resetConfirmMessage =>
      'Bu işlem bu cihazdaki tüm listeleri ve ayarları siler ve geri alınamaz. Verilerin kurtarılması için yardım istiyorsanız önce tanılamayı kopyalayın.';

  @override
  String get nameTooLong => 'Ad en fazla 80 karakter olmalıdır';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe okunamadı',
      one: '1 öğe okunamadı',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Veri dosyasının tamamı okunamadı';

  @override
  String get exportRawData => 'Ham verileri dışa aktar';

  @override
  String rawDataSaved(String path) {
    return 'Ham veriler $path konumuna kaydedildi';
  }

  @override
  String get rawDataExportFailed =>
      'Ham veriler kaydedilemedi. Tekrar deneyin.';

  @override
  String get deepLinkNotFoundTitle => 'Bağlantı açılamadı';

  @override
  String deepLinkListNotFound(Object name) {
    return '\"$name\" adlı liste yok';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Bu öğe artık \"$name\" içinde değil';
  }

  @override
  String get deepLinkInvalid => 'Bu bir Pandoo bağlantısı değil';

  @override
  String get backup => 'Yedek';

  @override
  String get storageUsed => 'Kullanılan depolama';

  @override
  String get exportBackup => 'Yedeği dışa aktar';

  @override
  String get backupSavedTitle => 'Yedek kaydedildi';

  @override
  String backupSavedMessage(Object path) {
    return '$path konumuna kaydedildi';
  }

  @override
  String get backupFailedMessage => 'Yedek yazılamadı. Tekrar deneyin.';

  @override
  String get importBackup => 'Yedeği içe aktar';

  @override
  String get importPreviewTitle => 'Yedeği içe aktar';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Bu yedekte $lists liste ve $items öğe var.\n$newLists liste yeni ve $replacedLists zaten mevcut.\n$newItems öğe yeni ve $replacedItems zaten mevcut.';
  }

  @override
  String get importReplaceHint =>
      'Değiştirme tüm mevcut listeleri siler. Önce bir yedek kaydedilir.';

  @override
  String get importMerge => 'Birleştir';

  @override
  String get importReplace => 'Tümünü değiştir';

  @override
  String get importCompleteTitle => 'İçe aktarma tamamlandı';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists liste ve $items öğe içe aktarıldı.';
  }

  @override
  String get importFailedTitle => 'İçe aktarma başarısız';

  @override
  String get importFailedMessage =>
      'Yedek içe aktarılamadı. Listeleriniz değiştirilmedi. Tekrar deneyin.';

  @override
  String get importRestoreFailedMessage =>
      'İçe aktarma başarısız oldu ve önceki listeleriniz geri yüklenemedi. Pandoo\'nun bu içe aktarmadan önce kaydettiği yedeği içe aktarın.';

  @override
  String get exportCalendar => 'Takvimi dışa aktar';

  @override
  String get exportCsv => 'CSV dışa aktar';

  @override
  String get csvFailedMessage => 'Dosya yazılamadı. Tekrar deneyin.';

  @override
  String get csvShareFailedMessage => 'Dosya paylaşılamadı. Tekrar deneyin.';

  @override
  String get encryptExport => 'Yedeği şifrele';

  @override
  String get encryptExportWarning =>
      'Kaybolan parola ifadesini kurtarmanın bir yolu yoktur. Unutursanız yedek açılamaz.';

  @override
  String get passphrase => 'Parola ifadesi';

  @override
  String get confirmPassphrase => 'Parola ifadesini onayla';

  @override
  String get passphraseMismatch => 'Parola ifadeleri eşleşmiyor.';

  @override
  String get archive => 'Arşiv';

  @override
  String get archiveEmpty => 'Arşivlenmiş öğe yok';

  @override
  String get allArchivedTitle => 'Tüm öğeler arşivlendi';

  @override
  String get restore => 'Geri yükle';

  @override
  String get permanentDelete => 'Kalıcı olarak sil';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return '\"$listTitle\" kalıcı olarak silinsin mi? Bu işlem geri alınamaz.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$total öğeden $completed tamamlandı';
  }

  @override
  String get onboardingTitle1 => 'Pandoo\'ya hoş geldiniz';

  @override
  String get onboardingBody1 =>
      'Ücretsiz ve gizli bir yapılacaklar listesi uygulaması. Hesap yok, bulut yok.';

  @override
  String get onboardingTitle2 => 'Listeleriniz bu cihazda kalır';

  @override
  String get onboardingBody2 =>
      'Her şey yerel olarak saklanır. İstediğiniz zaman yedek dışa aktarın.';

  @override
  String get onboardingTitle3 => 'Her şeyi hızlıca bulun';

  @override
  String get onboardingBody3 =>
      'Listeler ve etiketlerle düzenleyin. Listenin en üstte kalması için sabitleyin.';

  @override
  String get onboardingNext => 'İleri';

  @override
  String get onboardingStart => 'Başlayın';

  @override
  String get onboardingSample => 'Örnek bir listeyle başlayın';

  @override
  String get onboardingSkip => 'Atla';

  @override
  String get onboardingSwipeHint => 'Daha fazlasını görmek için kaydırın';

  @override
  String get sampleListName => 'Market';

  @override
  String get sampleItemMilk => 'Süt';

  @override
  String get sampleItemEggs => 'Yumurta';

  @override
  String get sampleItemBread => 'Ekmek';

  @override
  String get sampleListAdded => 'Örnek liste eklendi';

  @override
  String get emptyHomeTitle => 'Henüz liste yok';

  @override
  String get emptyHomeBody => 'Başlamak için bir liste oluşturun.';

  @override
  String get emptyHomeCta => 'Liste oluştur';

  @override
  String get emptyListTitle => 'Burada henüz bir şey yok';

  @override
  String get emptyListCta => 'Öğe ekle';

  @override
  String get noResultsTitle => 'Sonuç yok';

  @override
  String noResultsMessage(Object query) {
    return '\"$query\" ile eşleşen öğe yok';
  }

  @override
  String get clearSearch => 'Aramayı temizle';

  @override
  String get dueDate => 'Bitiş tarihi';

  @override
  String get dueTime => 'Bitiş saati';

  @override
  String get clearDueDate => 'Bitiş tarihini temizle';

  @override
  String get sortByDueDate => 'Bitiş tarihine göre sırala';

  @override
  String get showArchived => 'Arşivlenenleri göster';

  @override
  String get accentGreen => 'Yeşil';

  @override
  String get accentBlue => 'Mavi';

  @override
  String get accentPurple => 'Mor';

  @override
  String get accentOrange => 'Turuncu';

  @override
  String get priority => 'Öncelik';

  @override
  String get priorityNone => 'Yok';

  @override
  String get priorityLow => 'Düşük';

  @override
  String get priorityMedium => 'Orta';

  @override
  String get priorityHigh => 'Yüksek';

  @override
  String get sortByPriority => 'Önceliğe göre sırala';

  @override
  String get note => 'Not';

  @override
  String get searchIncludeNotes => 'Notlarda ara';

  @override
  String get dragToReorder => 'Yeniden sıralamak için sürükleyin';

  @override
  String get tags => 'Etiketler';

  @override
  String get addTagsHint => 'Etiketleri virgülle ayırarak ekleyin';

  @override
  String get noTagsYet => 'Henüz etiket yok';

  @override
  String get notificationPermissionTitle => 'Bitiş tarihi hatırlatıcılarını aç';

  @override
  String get notificationPermissionMessage =>
      'Pandoo, saati olan bir öğenin zamanı geldiğinde size hatırlatabilir. Hatırlatıcılar bu cihazda kalır.';

  @override
  String get notificationPermissionAction => 'Bildirimleri aç';

  @override
  String get agendaTitle => 'Bugün ve yaklaşan';

  @override
  String get todayTab => 'Bugün';

  @override
  String get upcomingTab => 'Yaklaşan';

  @override
  String get nothingDueToday => 'Bugün için bir şey yok';

  @override
  String get noUpcomingItems => 'Yaklaşan öğe yok';

  @override
  String get quickAddTitle => 'Hızlı ekle';

  @override
  String get quickAddHint => 'Görev, ör. yarın 17:00';

  @override
  String get quickAddList => 'Liste';

  @override
  String get quickAddNoDate => 'Tarih yok';

  @override
  String get quickAddSave => 'Ekle';

  @override
  String get customizeList => 'Listeyi özelleştir';

  @override
  String get listIcon => 'Simge';

  @override
  String get listColor => 'Renk';

  @override
  String get listDefault => 'Varsayılan';

  @override
  String get save => 'Kaydet';

  @override
  String get addSubtask => 'Alt görev ekle';

  @override
  String get completeSubtasksTitle => 'Alt görevler tamamlansın mı?';

  @override
  String get completeSubtasksAll => 'Alt görevleri tamamla';

  @override
  String get completeOnlyItem => 'Yalnızca bu öğe';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alt görev de silinecek.',
      one: '1 alt görev de silinecek.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Ana ekran widget\'ı';

  @override
  String get widgetSourceLabel => 'Widget gösterir';

  @override
  String get widgetSourceHint =>
      'Widget, Pandoo açıldığında veya listeleriniz değiştiğinde güncellenir.';

  @override
  String get repeat => 'Tekrarla';

  @override
  String get repeatEvery => 'Her';

  @override
  String get repeatDaily => 'Günlük';

  @override
  String get repeatWeekly => 'Haftalık';

  @override
  String get repeatMonthly => 'Aylık';

  @override
  String get repeatYearly => 'Yıllık';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Her $count günde bir',
      one: 'Her gün',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Her $count haftada bir',
      one: 'Her hafta',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Her $count ayda bir',
      one: 'Her ay',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Her $count yılda bir',
      one: 'Her yıl',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Yenilikler';

  @override
  String get copyLink => 'Bağlantıyı kopyala';

  @override
  String get linkCopied => 'Bağlantı kopyalandı';

  @override
  String get linkCopyFailed => 'Bağlantı kopyalanamadı';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
