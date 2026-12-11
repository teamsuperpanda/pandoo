// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Ubah Nama Daftar';

  @override
  String get listName => 'Nama Daftar';

  @override
  String get cancel => 'Batal';

  @override
  String get rename => 'Ubah Nama';

  @override
  String get delete => 'Hapus';

  @override
  String get deleteList => 'Hapus Daftar';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Apakah Anda yakin ingin menghapus \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Bersihkan Item Selesai';

  @override
  String get cleanConfirmation =>
      'Hapus semua item yang telah selesai dari daftar ini?';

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
  String get settings => 'Pengaturan';

  @override
  String get theme => 'Tema';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Terang';

  @override
  String get dark => 'Gelap';

  @override
  String get close => 'Tutup';

  @override
  String get listExists => 'Daftar Sudah Ada';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' sudah ada';
  }

  @override
  String get addNewList => 'Tambah daftar baru...';

  @override
  String get addNewItem => 'Tambah item baru...';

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
  String get importBackup => 'Impor cadangan';

  @override
  String get importPreviewTitle => 'Impor cadangan';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Cadangan ini memiliki $lists daftar dan $items item.\n$newLists daftar baru dan $replacedLists sudah ada.\n$newItems item baru dan $replacedItems sudah ada.';
  }

  @override
  String get importReplaceHint =>
      'Ganti menghapus semua daftar saat ini. Cadangan disimpan terlebih dahulu.';

  @override
  String get importMerge => 'Gabung';

  @override
  String get importReplace => 'Ganti semua';

  @override
  String get importCompleteTitle => 'Impor selesai';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return '$lists daftar dan $items item diimpor.';
  }

  @override
  String get importFailedTitle => 'Impor gagal';

  @override
  String get importFailedMessage =>
      'Backup tidak dapat diimpor. Daftar Anda tidak diubah. Coba lagi.';

  @override
  String get importRestoreFailedMessage =>
      'Impor gagal dan daftar sebelumnya tidak dapat dipulihkan. Impor backup yang disimpan Pandoo sebelum impor ini.';

  @override
  String get exportCalendar => 'Ekspor kalender';

  @override
  String get exportCsv => 'Ekspor CSV';

  @override
  String get csvFailedMessage => 'File tidak dapat ditulis. Coba lagi.';

  @override
  String get csvShareFailedMessage => 'File tidak dapat dibagikan. Coba lagi.';

  @override
  String get encryptExport => 'Enkripsi cadangan';

  @override
  String get encryptExportWarning =>
      'Tidak ada cara untuk memulihkan frasa sandi yang hilang. Jika Anda lupa, cadangan tidak dapat dibuka.';

  @override
  String get passphrase => 'Frasa sandi';

  @override
  String get confirmPassphrase => 'Konfirmasi frasa sandi';

  @override
  String get passphraseMismatch => 'Frasa sandi tidak cocok.';

  @override
  String get archive => 'Arsip';

  @override
  String get archiveEmpty => 'Tidak ada item yang diarsipkan';

  @override
  String get restore => 'Pulihkan';

  @override
  String get permanentDelete => 'Hapus permanen';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Hapus \"$listTitle\" secara permanen? Tindakan ini tidak dapat dibatalkan.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed dari $total selesai';
  }

  @override
  String get firstRunHeadline => 'Selamat datang di Pandoo';

  @override
  String get firstRunBody =>
      'Daftar Anda tetap di perangkat ini. Buat satu di bawah, lalu sematkan, ganti nama, atau hapus dari menunya.';

  @override
  String get firstRunCreateList => 'Buat daftar pertama Anda';

  @override
  String get firstRunSample => 'Mulai dengan daftar contoh';

  @override
  String get sampleListName => 'Belanja';

  @override
  String get sampleItemMilk => 'Susu';

  @override
  String get sampleItemEggs => 'Telur';

  @override
  String get sampleItemBread => 'Roti';

  @override
  String get firstRunSkip => 'Lewati';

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
  String get noResultsTitle => 'Tidak ada hasil';

  @override
  String noResultsMessage(Object query) {
    return 'No items match \"$query\"';
  }

  @override
  String get clearSearch => 'Clear search';

  @override
  String get dueDate => 'Tenggat waktu';

  @override
  String get dueTime => 'Waktu tenggat';

  @override
  String get clearDueDate => 'Hapus tenggat waktu';

  @override
  String get sortByDueDate => 'Urutkan menurut tenggat waktu';

  @override
  String get showArchived => 'Tampilkan yang diarsipkan';

  @override
  String get accentGreen => 'Hijau';

  @override
  String get accentBlue => 'Biru';

  @override
  String get accentPurple => 'Ungu';

  @override
  String get accentOrange => 'Oranye';

  @override
  String get priority => 'Prioritas';

  @override
  String get priorityNone => 'Tidak ada';

  @override
  String get priorityLow => 'Rendah';

  @override
  String get priorityMedium => 'Sedang';

  @override
  String get priorityHigh => 'Tinggi';

  @override
  String get sortByPriority => 'Urutkan menurut prioritas';

  @override
  String get note => 'Catatan';

  @override
  String get searchIncludeNotes => 'Cari di catatan';

  @override
  String get dragToReorder => 'Seret untuk mengurutkan ulang';

  @override
  String get tags => 'Tag';

  @override
  String get addTagsHint => 'Tambahkan tag yang dipisahkan koma';

  @override
  String get noTagsYet => 'Belum ada tag';

  @override
  String get notificationPermissionTitle => 'Aktifkan pengingat tenggat waktu';

  @override
  String get notificationPermissionMessage =>
      'Pandoo dapat mengingatkan Anda saat waktu item dengan jam tiba. Pengingat tetap di perangkat ini.';

  @override
  String get notificationPermissionAction => 'Aktifkan notifikasi';

  @override
  String get agendaTitle => 'Hari ini dan mendatang';

  @override
  String get todayTab => 'Hari ini';

  @override
  String get upcomingTab => 'Mendatang';

  @override
  String get nothingDueToday => 'Tidak ada yang jatuh tempo hari ini';

  @override
  String get noUpcomingItems => 'Tidak ada item mendatang';

  @override
  String get quickAddTitle => 'Tambah cepat';

  @override
  String get quickAddHint => 'Tugas, mis. besok 17.00';

  @override
  String get quickAddList => 'Daftar';

  @override
  String get quickAddNoDate => 'Tanpa tanggal';

  @override
  String get quickAddSave => 'Tambah';

  @override
  String get customizeList => 'Sesuaikan daftar';

  @override
  String get listIcon => 'Ikon';

  @override
  String get listColor => 'Warna';

  @override
  String get listDefault => 'Default';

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
      other: '$count subtugas juga akan dihapus.',
      one: '1 subtugas juga akan dihapus.',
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
  String get repeat => 'Ulangi';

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
