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
      other: '$count item',
      one: '1 item',
      zero: 'Tidak ada item',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Pengaturan';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Ganti tema';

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
  String get nameCannotBeEmpty => 'Nama tidak boleh kosong';

  @override
  String get pin => 'Sematkan';

  @override
  String get unpin => 'Lepas sematan';

  @override
  String get animateAddButton => 'Animasi';

  @override
  String get hapticFeedback => 'Umpan balik haptik';

  @override
  String get searchItems => 'Cari item...';

  @override
  String completedItemLabel(Object title) {
    return 'Selesai: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Belum selesai: $title';
  }

  @override
  String get reorderList => 'Urutkan ulang daftar';

  @override
  String get pinnedList => 'Daftar disematkan';

  @override
  String get moreOptions => 'Opsi lainnya';

  @override
  String get pinnedBoundaryMessage =>
      'Daftar yang disematkan tetap di atas. Gunakan menu untuk menyematkan atau melepas sematan.';

  @override
  String get about => 'Tentang';

  @override
  String versionLabel(Object version) {
    return 'Versi $version';
  }

  @override
  String get builtBy => 'Dibuat oleh Team Super Panda';

  @override
  String get privacy => 'Privasi';

  @override
  String get privacyStatement =>
      'Pandoo menyimpan semuanya di perangkat Anda. Tidak ada akun, tidak ada permintaan jaringan, dan tidak ada telemetri. Data Anda tidak pernah meninggalkan perangkat.';

  @override
  String get thirdPartyLicenses => 'Lisensi pihak ketiga';

  @override
  String get sourceCode => 'Kode sumber';

  @override
  String get license => 'Lisensi';

  @override
  String get mitLicense => 'Lisensi MIT';

  @override
  String get settingsErrorTitle => 'Tidak dapat menyimpan pengaturan';

  @override
  String get settingsErrorMessage => 'Perubahan telah dikembalikan. Coba lagi.';

  @override
  String get undo => 'Urungkan';

  @override
  String get itemDeleted => 'Item dihapus';

  @override
  String get completedItemsRemoved => 'Item selesai dihapus';

  @override
  String get listDeleted => 'Daftar dihapus';

  @override
  String get storageErrorTitle => 'Tidak dapat menyimpan';

  @override
  String get storageErrorMessage =>
      'Perubahan tidak dapat disimpan. Coba lagi.';

  @override
  String get startupErrorTitle => 'Penyimpanan lokal tidak dapat dibuka';

  @override
  String get startupErrorMessage =>
      'Data Anda masih ada di perangkat ini. Coba lagi dulu. Jika mencoba lagi terus gagal, salin diagnostik atau reset data lokal sebagai upaya terakhir.';

  @override
  String get retry => 'Coba lagi';

  @override
  String get copyDiagnostics => 'Salin diagnostik';

  @override
  String get diagnosticsCopied => 'Diagnostik disalin';

  @override
  String get resetLocalData => 'Reset data lokal';

  @override
  String get resetConfirmTitle => 'Reset data lokal?';

  @override
  String get resetConfirmMessage =>
      'Ini menghapus semua daftar dan pengaturan di perangkat ini dan tidak dapat dibatalkan. Salin diagnostik terlebih dahulu jika Anda ingin bantuan memulihkan data.';

  @override
  String get nameTooLong => 'Nama harus 80 karakter atau kurang';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count item tidak dapat dibaca',
      one: '1 item tidak dapat dibaca',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Seluruh file data tidak dapat dibaca';

  @override
  String get exportRawData => 'Ekspor data mentah';

  @override
  String rawDataSaved(String path) {
    return 'Data mentah disimpan ke $path';
  }

  @override
  String get rawDataExportFailed =>
      'Tidak dapat menyimpan data mentah. Coba lagi.';

  @override
  String get deepLinkNotFoundTitle => 'Tidak dapat membuka tautan';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Tidak ada daftar bernama \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Item tersebut tidak lagi ada di \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Itu bukan tautan Pandoo';

  @override
  String get backup => 'Cadangan';

  @override
  String get storageUsed => 'Penyimpanan terpakai';

  @override
  String get exportBackup => 'Ekspor cadangan';

  @override
  String get backupSavedTitle => 'Cadangan disimpan';

  @override
  String backupSavedMessage(Object path) {
    return 'Disimpan ke $path';
  }

  @override
  String get backupFailedMessage => 'Cadangan tidak dapat ditulis. Coba lagi.';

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
  String get allArchivedTitle => 'Semua item diarsipkan';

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
  String get onboardingTitle1 => 'Selamat datang di Pandoo';

  @override
  String get onboardingBody1 =>
      'Aplikasi daftar tugas gratis dan pribadi. Tanpa akun dan tanpa cloud.';

  @override
  String get onboardingTitle2 => 'Daftar Anda tetap di perangkat ini';

  @override
  String get onboardingBody2 =>
      'Semuanya disimpan secara lokal. Ekspor cadangan kapan pun Anda mau.';

  @override
  String get onboardingTitle3 => 'Temukan barang dengan cepat';

  @override
  String get onboardingBody3 =>
      'Atur dengan daftar dan tag. Sematkan daftar agar tetap di atas.';

  @override
  String get onboardingNext => 'Berikutnya';

  @override
  String get onboardingStart => 'Mulai';

  @override
  String get onboardingSample => 'Mulai dengan daftar contoh';

  @override
  String get onboardingSkip => 'Lewati';

  @override
  String get onboardingSwipeHint => 'Geser untuk melihat lainnya';

  @override
  String get sampleListName => 'Belanja';

  @override
  String get sampleItemMilk => 'Susu';

  @override
  String get sampleItemEggs => 'Telur';

  @override
  String get sampleItemBread => 'Roti';

  @override
  String get sampleListAdded => 'Daftar contoh ditambahkan';

  @override
  String get emptyHomeTitle => 'Belum ada daftar';

  @override
  String get emptyHomeBody => 'Buat daftar untuk memulai.';

  @override
  String get emptyHomeCta => 'Buat daftar';

  @override
  String get emptyListTitle => 'Belum ada apa pun di sini';

  @override
  String get emptyListCta => 'Tambah item';

  @override
  String get noResultsTitle => 'Tidak ada hasil';

  @override
  String noResultsMessage(Object query) {
    return 'Tidak ada item yang cocok dengan \"$query\"';
  }

  @override
  String get clearSearch => 'Hapus pencarian';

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
  String get widgetSectionTitle => 'Widget layar utama';

  @override
  String get widgetSourceLabel => 'Widget menampilkan';

  @override
  String get widgetSourceHint =>
      'Widget diperbarui saat Pandoo dibuka atau daftar Anda berubah.';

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

  @override
  String get whatsNew => 'Apa yang baru';

  @override
  String get copyLink => 'Salin tautan';

  @override
  String get linkCopied => 'Tautan disalin';

  @override
  String get linkCopyFailed => 'Tidak dapat menyalin tautan';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
