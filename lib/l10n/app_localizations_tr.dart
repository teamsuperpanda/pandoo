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
      other: '$count items',
      one: '1 item',
      zero: 'No items',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Ayarlar';

  @override
  String get theme => 'Tema';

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
  String get firstRunHeadline => 'Pandoo\'ya hoş geldiniz';

  @override
  String get firstRunBody =>
      'Listeleriniz bu cihazda kalır. Aşağıda bir liste oluşturun, ardından menüsünden sabitleyin, yeniden adlandırın veya silin.';

  @override
  String get firstRunCreateList => 'İlk listenizi oluşturun';

  @override
  String get firstRunSample => 'Örnek bir listeyle başlayın';

  @override
  String get sampleListName => 'Market';

  @override
  String get sampleItemMilk => 'Süt';

  @override
  String get sampleItemEggs => 'Yumurta';

  @override
  String get sampleItemBread => 'Ekmek';

  @override
  String get firstRunSkip => 'Atla';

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
  String get noResultsTitle => 'Sonuç yok';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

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
  String get widgetSectionTitle => 'Home-screen widget';

  @override
  String get widgetSourceLabel => 'Widget shows';

  @override
  String get widgetSourceHint =>
      'The widget updates when Pandoo opens or your lists change.';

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
}
