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
      other: '$count item',
      one: '1 item',
      zero: 'Tiada item',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Tetapan';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Tukar Tema';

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
  String get nameCannotBeEmpty => 'Nama tidak boleh kosong';

  @override
  String get pin => 'Pin';

  @override
  String get unpin => 'Nyahpin';

  @override
  String get animateAddButton => 'Animasi';

  @override
  String get hapticFeedback => 'Maklum balas haptik';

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
  String get reorderList => 'Susun semula senarai';

  @override
  String get pinnedList => 'Senarai dipin';

  @override
  String get moreOptions => 'Pilihan lain';

  @override
  String get pinnedBoundaryMessage =>
      'Senarai yang dipin kekal di atas. Gunakan menu untuk memin atau menyahpin.';

  @override
  String get about => 'Perihal';

  @override
  String versionLabel(Object version) {
    return 'Versi $version';
  }

  @override
  String get builtBy => 'Dibina oleh Team Super Panda';

  @override
  String get privacy => 'Privasi';

  @override
  String get privacyStatement =>
      'Pandoo menyimpan semuanya pada peranti anda. Tiada akaun, tiada permintaan rangkaian dan tiada telemetri. Data anda tidak pernah meninggalkan peranti.';

  @override
  String get thirdPartyLicenses => 'Lesen pihak ketiga';

  @override
  String get sourceCode => 'Kod sumber';

  @override
  String get license => 'Lesen';

  @override
  String get mitLicense => 'Lesen MIT';

  @override
  String get settingsErrorTitle => 'Tidak dapat menyimpan tetapan';

  @override
  String get settingsErrorMessage => 'Perubahan telah dikembalikan. Cuba lagi.';

  @override
  String get undo => 'Buat asal';

  @override
  String get itemDeleted => 'Item dipadam';

  @override
  String get completedItemsRemoved => 'Item selesai dibuang';

  @override
  String get listDeleted => 'Senarai dipadam';

  @override
  String get storageErrorTitle => 'Tidak dapat menyimpan';

  @override
  String get storageErrorMessage =>
      'Perubahan tidak dapat disimpan. Cuba lagi.';

  @override
  String get startupErrorTitle => 'Storan setempat tidak dapat dibuka';

  @override
  String get startupErrorMessage =>
      'Data anda masih ada pada peranti ini. Cuba lagi dahulu. Jika cubaan berulang masih gagal, salin diagnostik atau set semula data setempat sebagai jalan terakhir.';

  @override
  String get retry => 'Cuba lagi';

  @override
  String get copyDiagnostics => 'Salin diagnostik';

  @override
  String get diagnosticsCopied => 'Diagnostik disalin';

  @override
  String get resetLocalData => 'Set semula data setempat';

  @override
  String get resetConfirmTitle => 'Set semula data setempat?';

  @override
  String get resetConfirmMessage =>
      'Ini memadamkan setiap senarai dan tetapan pada peranti ini dan tidak boleh dibatalkan. Salin diagnostik dahulu jika anda mahu bantuan memulihkan data.';

  @override
  String get nameTooLong => 'Nama mesti 80 aksara atau kurang';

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
  String get unreadableBox => 'Keseluruhan fail data tidak dapat dibaca';

  @override
  String get exportRawData => 'Eksport data mentah';

  @override
  String rawDataSaved(String path) {
    return 'Data mentah disimpan ke $path';
  }

  @override
  String get rawDataExportFailed =>
      'Tidak dapat menyimpan data mentah. Cuba lagi.';

  @override
  String get deepLinkNotFoundTitle => 'Tidak dapat membuka pautan';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Tiada senarai bernama \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Item tersebut tiada lagi dalam \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Itu bukan pautan Pandoo';

  @override
  String get backup => 'Sandaran';

  @override
  String get storageUsed => 'Storan digunakan';

  @override
  String get exportBackup => 'Eksport sandaran';

  @override
  String get backupSavedTitle => 'Sandaran disimpan';

  @override
  String backupSavedMessage(Object path) {
    return 'Disimpan ke $path';
  }

  @override
  String get backupFailedMessage => 'Sandaran tidak dapat ditulis. Cuba lagi.';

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
  String get allArchivedTitle => 'Semua item diarkibkan';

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
  String get onboardingTitle1 => 'Selamat datang ke Pandoo';

  @override
  String get onboardingBody1 =>
      'Aplikasi senarai tugasan percuma dan peribadi. Tiada akaun dan tiada awan.';

  @override
  String get onboardingTitle2 => 'Senarai anda kekal pada peranti ini';

  @override
  String get onboardingBody2 =>
      'Semuanya disimpan secara setempat. Eksport sandaran bila-bila masa.';

  @override
  String get onboardingTitle3 => 'Cari barang dengan cepat';

  @override
  String get onboardingBody3 =>
      'Susun dengan senarai dan tag. Pin senarai supaya kekal di atas.';

  @override
  String get onboardingNext => 'Seterusnya';

  @override
  String get onboardingStart => 'Mula';

  @override
  String get onboardingSample => 'Mulakan dengan senarai contoh';

  @override
  String get onboardingSkip => 'Langkau';

  @override
  String get onboardingSwipeHint => 'Leret untuk melihat lagi';

  @override
  String get sampleListName => 'Barang dapur';

  @override
  String get sampleItemMilk => 'Susu';

  @override
  String get sampleItemEggs => 'Telur';

  @override
  String get sampleItemBread => 'Roti';

  @override
  String get sampleListAdded => 'Senarai contoh ditambah';

  @override
  String get emptyHomeTitle => 'Belum ada senarai';

  @override
  String get emptyHomeBody => 'Cipta senarai untuk bermula.';

  @override
  String get emptyHomeCta => 'Cipta senarai';

  @override
  String get emptyListTitle => 'Belum ada apa-apa di sini';

  @override
  String get emptyListCta => 'Tambah item';

  @override
  String get noResultsTitle => 'Tiada hasil';

  @override
  String noResultsMessage(Object query) {
    return 'Tiada item sepadan dengan \"$query\"';
  }

  @override
  String get clearSearch => 'Kosongkan carian';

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
  String get widgetSectionTitle => 'Widget skrin utama';

  @override
  String get widgetSourceLabel => 'Widget menunjukkan';

  @override
  String get widgetSourceHint =>
      'Widget dikemas kini apabila Pandoo dibuka atau senarai anda berubah.';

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

  @override
  String get whatsNew => 'Apa yang baharu';

  @override
  String get copyLink => 'Salin pautan';

  @override
  String get linkCopied => 'Pautan disalin';

  @override
  String get linkCopyFailed => 'Tidak dapat menyalin pautan';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
