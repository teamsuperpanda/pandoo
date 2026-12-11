// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Namakan Semula Senarai';

  @override
  String get listName => 'Nama Senarai';

  @override
  String get cancel => 'Batal';

  @override
  String get rename => 'Namakan Semula';

  @override
  String get delete => 'Padam';

  @override
  String get deleteList => 'Padam Senarai';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Adakah anda pasti mahu memadamkan \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Bersihkan Item Selesai';

  @override
  String get cleanConfirmation =>
      'Buang semua item yang telah selesai dari senarai ini?';

  @override
  String get clean => 'Bersihkan';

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
  String get settings => 'Tetapan';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Cerah';

  @override
  String get dark => 'Gelap';

  @override
  String get close => 'Tutup';

  @override
  String get listExists => 'Senarai Sudah Wujud';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' sudah wujud';
  }

  @override
  String get addNewList => 'Tambah senarai baharu...';

  @override
  String get addNewItem => 'Tambah item baharu...';

  @override
  String get language => 'Bahasa';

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
  String get importBackup => 'Import sandaran';

  @override
  String get importPreviewTitle => 'Import sandaran';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Sandaran ini mempunyai $lists senarai dan $items item.\n$newLists senarai baharu dan $replacedLists sudah wujud.\n$newItems item baharu dan $replacedItems sudah wujud.';
  }

  @override
  String get importReplaceHint =>
      'Ganti memadam semua senarai semasa. Sandaran disimpan terlebih dahulu.';

  @override
  String get importMerge => 'Gabung';

  @override
  String get importReplace => 'Ganti semua';

  @override
  String get importCompleteTitle => 'Import selesai';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists senarai dan $items item diimport.';
  }

  @override
  String get importFailedTitle => 'Import gagal';

  @override
  String get importFailedMessage =>
      'Sandaran tidak dapat diimport. Senarai anda tidak diubah. Cuba lagi.';

  @override
  String get importRestoreFailedMessage =>
      'Import gagal dan senarai terdahulu anda tidak dapat dipulihkan. Import sandaran yang disimpan Pandoo sebelum import ini.';

  @override
  String get exportCalendar => 'Eksport kalendar';

  @override
  String get exportCsv => 'Eksport CSV';

  @override
  String get csvFailedMessage => 'Fail tidak dapat ditulis. Cuba lagi.';

  @override
  String get csvShareFailedMessage => 'Fail tidak dapat dikongsi. Cuba lagi.';

  @override
  String get encryptExport => 'Sulitkan sandaran';

  @override
  String get encryptExportWarning =>
      'Tiada cara untuk memulihkan frasa laluan yang hilang. Jika anda terlupa, sandaran tidak boleh dibuka.';

  @override
  String get passphrase => 'Frasa laluan';

  @override
  String get confirmPassphrase => 'Sahkan frasa laluan';

  @override
  String get passphraseMismatch => 'Frasa laluan tidak sepadan.';

  @override
  String get archive => 'Arkib';

  @override
  String get archiveEmpty => 'Tiada item diarkibkan';

  @override
  String get restore => 'Pulihkan';

  @override
  String get permanentDelete => 'Padam secara kekal';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Padam \"$listTitle\" secara kekal? Tindakan ini tidak boleh dibatalkan.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed daripada $total selesai';
  }

  @override
  String get firstRunHeadline => 'Selamat datang ke Pandoo';

  @override
  String get firstRunBody =>
      'Senarai anda kekal pada peranti ini. Cipta satu di bawah, kemudian pin, namakan semula atau padamkannya daripada menunya.';

  @override
  String get firstRunCreateList => 'Cipta senarai pertama anda';

  @override
  String get firstRunSample => 'Mulakan dengan senarai contoh';

  @override
  String get sampleListName => 'Barang dapur';

  @override
  String get sampleItemMilk => 'Susu';

  @override
  String get sampleItemEggs => 'Telur';

  @override
  String get sampleItemBread => 'Roti';

  @override
  String get firstRunSkip => 'Langkau';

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
  String get noResultsTitle => 'Tiada hasil';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Tarikh akhir';

  @override
  String get dueTime => 'Masa tarikh akhir';

  @override
  String get clearDueDate => 'Kosongkan tarikh akhir';

  @override
  String get sortByDueDate => 'Isih mengikut tarikh akhir';

  @override
  String get showArchived => 'Tunjukkan yang diarkibkan';

  @override
  String get accentGreen => 'Hijau';

  @override
  String get accentBlue => 'Biru';

  @override
  String get accentPurple => 'Ungu';

  @override
  String get accentOrange => 'Jingga';

  @override
  String get priority => 'Keutamaan';

  @override
  String get priorityNone => 'Tiada';

  @override
  String get priorityLow => 'Rendah';

  @override
  String get priorityMedium => 'Sederhana';

  @override
  String get priorityHigh => 'Tinggi';

  @override
  String get sortByPriority => 'Isih mengikut keutamaan';

  @override
  String get note => 'Nota';

  @override
  String get searchIncludeNotes => 'Cari dalam nota';

  @override
  String get dragToReorder => 'Seret untuk menyusun semula';

  @override
  String get tags => 'Tag';

  @override
  String get addTagsHint => 'Tambah tag dipisahkan dengan koma';

  @override
  String get noTagsYet => 'Belum ada tag';

  @override
  String get notificationPermissionTitle => 'Hidupkan peringatan tarikh akhir';

  @override
  String get notificationPermissionMessage =>
      'Pandoo boleh mengingatkan anda apabila tiba masa item yang mempunyai masa. Peringatan kekal pada peranti ini.';

  @override
  String get notificationPermissionAction => 'Hidupkan pemberitahuan';

  @override
  String get agendaTitle => 'Hari ini dan akan datang';

  @override
  String get todayTab => 'Hari ini';

  @override
  String get upcomingTab => 'Akan datang';

  @override
  String get nothingDueToday => 'Tiada apa-apa untuk hari ini';

  @override
  String get noUpcomingItems => 'Tiada item akan datang';

  @override
  String get quickAddTitle => 'Tambah pantas';

  @override
  String get quickAddHint => 'Tugasan, cth. esok 17:00';

  @override
  String get quickAddList => 'Senarai';

  @override
  String get quickAddNoDate => 'Tiada tarikh';

  @override
  String get quickAddSave => 'Tambah';

  @override
  String get customizeList => 'Sesuaikan senarai';

  @override
  String get listIcon => 'Ikon';

  @override
  String get listColor => 'Warna';

  @override
  String get listDefault => 'Lalai';

  @override
  String get save => 'Simpan';

  @override
  String get addSubtask => 'Tambah subtugas';

  @override
  String get completeSubtasksTitle => 'Selesaikan subtugas?';

  @override
  String get completeSubtasksAll => 'Selesaikan subtugas';

  @override
  String get completeOnlyItem => 'Hanya item ini';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtugas juga akan dipadamkan.',
      one: '1 subtugas juga akan dipadamkan.',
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
  String get repeat => 'Ulang';

  @override
  String get repeatEvery => 'Setiap';

  @override
  String get repeatDaily => 'Harian';

  @override
  String get repeatWeekly => 'Mingguan';

  @override
  String get repeatMonthly => 'Bulanan';

  @override
  String get repeatYearly => 'Tahunan';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count hari',
      one: 'Setiap hari',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count minggu',
      one: 'Setiap minggu',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count bulan',
      one: 'Setiap bulan',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Setiap $count tahun',
      one: 'Setiap tahun',
    );
    return '$_temp0';
  }
}
