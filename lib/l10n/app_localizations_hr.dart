// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Croatian (`hr`).
class AppLocalizationsHr extends AppLocalizations {
  AppLocalizationsHr([String locale = 'hr']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Preimenuj Listu';

  @override
  String get listName => 'Naziv Liste';

  @override
  String get cancel => 'Odustani';

  @override
  String get rename => 'Preimenuj';

  @override
  String get delete => 'Izbriši';

  @override
  String get deleteList => 'Izbriši Listu';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Jeste li sigurni da želite izbrisati \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Očisti Završene Stavke';

  @override
  String get cleanConfirmation => 'Ukloniti sve završene stavke s ove liste?';

  @override
  String get clean => 'Očisti';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stavki',
      one: '1 stavka',
      zero: 'Nema stavki',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Postavke';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Promijeni temu';

  @override
  String get system => 'Sustav';

  @override
  String get light => 'Svijetla';

  @override
  String get dark => 'Tamna';

  @override
  String get close => 'Zatvori';

  @override
  String get listExists => 'Lista Već Postoji';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' već postoji';
  }

  @override
  String get addNewList => 'Dodaj novu listu...';

  @override
  String get addNewItem => 'Dodaj novu stavku...';

  @override
  String get language => 'Jezik';

  @override
  String get nameCannotBeEmpty => 'Naziv ne može biti prazan';

  @override
  String get pin => 'Prikvači';

  @override
  String get unpin => 'Otkvači';

  @override
  String get animateAddButton => 'Animacija';

  @override
  String get hapticFeedback => 'Haptska povratna informacija';

  @override
  String get searchItems => 'Pretraži stavke...';

  @override
  String completedItemLabel(Object title) {
    return 'Završeno: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nezavršeno: $title';
  }

  @override
  String get reorderList => 'Promijeni redoslijed popisa';

  @override
  String get pinnedList => 'Prikvačeni popis';

  @override
  String get moreOptions => 'Više opcija';

  @override
  String get pinnedBoundaryMessage =>
      'Prikvačeni popisi ostaju na vrhu. Upotrijebite izbornik za prikvačivanje ili otkvačivanje.';

  @override
  String get about => 'O aplikaciji';

  @override
  String versionLabel(Object version) {
    return 'Verzija $version';
  }

  @override
  String get builtBy => 'Izradio tim Team Super Panda';

  @override
  String get privacy => 'Privatnost';

  @override
  String get privacyStatement =>
      'Pandoo sve pohranjuje na ovom uređaju. Nema računa, mrežnih zahtjeva ni telemetrije. Vaši podaci nikada ne napuštaju uređaj.';

  @override
  String get thirdPartyLicenses => 'Licence trećih strana';

  @override
  String get sourceCode => 'Izvorni kod';

  @override
  String get license => 'Licenca';

  @override
  String get mitLicense => 'MIT licenca';

  @override
  String get settingsErrorTitle => 'Postavku nije bilo moguće spremiti';

  @override
  String get settingsErrorMessage => 'Promjena je vraćena. Pokušaj ponovno.';

  @override
  String get undo => 'Poništi';

  @override
  String get itemDeleted => 'Stavka izbrisana';

  @override
  String get completedItemsRemoved => 'Završene stavke uklonjene';

  @override
  String get listDeleted => 'Popis izbrisan';

  @override
  String get storageErrorTitle => 'Nije bilo moguće spremiti';

  @override
  String get storageErrorMessage =>
      'Promjenu nije bilo moguće spremiti. Pokušaj ponovno.';

  @override
  String get startupErrorTitle => 'Nije bilo moguće otvoriti lokalnu pohranu';

  @override
  String get startupErrorMessage =>
      'Vaši podaci i dalje su na ovom uređaju. Najprije pokušajte ponovno. Ako ponovni pokušaji stalno ne uspijevaju, kopirajte dijagnostiku ili kao posljednju mjeru resetirajte lokalne podatke.';

  @override
  String get retry => 'Pokušaj ponovno';

  @override
  String get copyDiagnostics => 'Kopiraj dijagnostiku';

  @override
  String get diagnosticsCopied => 'Dijagnostika kopirana';

  @override
  String get resetLocalData => 'Resetiraj lokalne podatke';

  @override
  String get resetConfirmTitle => 'Resetirati lokalne podatke?';

  @override
  String get resetConfirmMessage =>
      'Ovo briše sve popise i postavke na ovom uređaju i ne može se poništiti. Prvo kopirajte dijagnostiku ako želite pomoć pri oporavku podataka.';

  @override
  String get nameTooLong => 'Naziv može imati najviše 80 znakova';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nije bilo moguće pročitati $count stavki',
      one: 'Nije bilo moguće pročitati 1 stavku',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox =>
      'Cijelu datoteku podataka nije bilo moguće pročitati';

  @override
  String get exportRawData => 'Izvezi sirove podatke';

  @override
  String rawDataSaved(String path) {
    return 'Sirovi podaci spremljeni u $path';
  }

  @override
  String get rawDataExportFailed =>
      'Sirove podatke nije bilo moguće spremiti. Pokušaj ponovno.';

  @override
  String get deepLinkNotFoundTitle => 'Nije bilo moguće otvoriti poveznicu';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Nema popisa s nazivom \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Ta stavka više nije u \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Ovo nije Pandoo poveznica';

  @override
  String get backup => 'Sigurnosna kopija';

  @override
  String get storageUsed => 'Iskorišteno spremište';

  @override
  String get exportBackup => 'Izvezi sigurnosnu kopiju';

  @override
  String get backupSavedTitle => 'Sigurnosna kopija spremljena';

  @override
  String backupSavedMessage(Object path) {
    return 'Spremljeno u $path';
  }

  @override
  String get backupFailedMessage =>
      'Sigurnosnu kopiju nije bilo moguće zapisati. Pokušaj ponovno.';

  @override
  String get importBackup => 'Uvezi sigurnosnu kopiju';

  @override
  String get importPreviewTitle => 'Uvezi sigurnosnu kopiju';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Ova sigurnosna kopija ima $lists popisa i $items stavki.\n$newLists popisa je novo, a $replacedLists već postoji.\n$newItems stavki je novo, a $replacedItems već postoji.';
  }

  @override
  String get importReplaceHint =>
      'Zamjena briše sve trenutne popise. Najprije se sprema sigurnosna kopija.';

  @override
  String get importMerge => 'Spoji';

  @override
  String get importReplace => 'Zamijeni sve';

  @override
  String get importCompleteTitle => 'Uvoz dovršen';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Uvezeno $lists popisa i $items stavki.';
  }

  @override
  String get importFailedTitle => 'Uvoz nije uspio';

  @override
  String get importFailedMessage =>
      'Sigurnosnu kopiju nije bilo moguće uvesti. Tvoji popisi nisu promijenjeni. Pokušaj ponovno.';

  @override
  String get importRestoreFailedMessage =>
      'Uvoz nije uspio i prethodne popise nije bilo moguće vratiti. Uvezi sigurnosnu kopiju koju je Pandoo spremio prije ovog uvoza.';

  @override
  String get exportCalendar => 'Izvezi kalendar';

  @override
  String get exportCsv => 'Izvezi CSV';

  @override
  String get csvFailedMessage =>
      'Datoteku nije moguće zapisati. Pokušajte ponovno.';

  @override
  String get csvShareFailedMessage =>
      'Datoteku nije moguće podijeliti. Pokušajte ponovno.';

  @override
  String get encryptExport => 'Šifriraj sigurnosnu kopiju';

  @override
  String get encryptExportWarning =>
      'Izgubljenu pristupnu frazu nije moguće obnoviti. Ako je zaboravite, kopiju neće biti moguće otvoriti.';

  @override
  String get passphrase => 'Pristupna fraza';

  @override
  String get confirmPassphrase => 'Potvrdi pristupnu frazu';

  @override
  String get passphraseMismatch => 'Pristupne fraze se ne podudaraju.';

  @override
  String get archive => 'Arhiva';

  @override
  String get archiveEmpty => 'Nema arhiviranih stavki';

  @override
  String get allArchivedTitle => 'Sve stavke su arhivirane';

  @override
  String get restore => 'Vrati';

  @override
  String get permanentDelete => 'Trajno izbriši';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Trajno izbrisati \"$listTitle\"? To se ne može poništiti.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Dovršeno $completed od $total';
  }

  @override
  String get onboardingTitle1 => 'Dobro došli u Pandoo';

  @override
  String get onboardingBody1 =>
      'Besplatna i privatna aplikacija za popise zadataka. Bez računa i bez oblaka.';

  @override
  String get onboardingTitle2 => 'Vaši popisi ostaju na ovom uređaju';

  @override
  String get onboardingBody2 =>
      'Sve se pohranjuje lokalno. Izvezite sigurnosnu kopiju kad god želite.';

  @override
  String get onboardingTitle3 => 'Brzo pronađite stvari';

  @override
  String get onboardingBody3 =>
      'Organizirajte s popisima i oznakama. Prikvačite popis da ostane na vrhu.';

  @override
  String get onboardingNext => 'Dalje';

  @override
  String get onboardingStart => 'Započni';

  @override
  String get onboardingSample => 'Započni s primjerom popisa';

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingSwipeHint => 'Povucite za više';

  @override
  String get sampleListName => 'Namirnice';

  @override
  String get sampleItemMilk => 'Mlijeko';

  @override
  String get sampleItemEggs => 'Jaja';

  @override
  String get sampleItemBread => 'Kruh';

  @override
  String get sampleListAdded => 'Dodan je primjer popisa';

  @override
  String get emptyHomeTitle => 'Još nema popisa';

  @override
  String get emptyHomeBody => 'Izradite popis da biste počeli.';

  @override
  String get emptyHomeCta => 'Izradi popis';

  @override
  String get emptyListTitle => 'Ovdje još nema ničega';

  @override
  String get emptyListCta => 'Dodaj stavku';

  @override
  String get noResultsTitle => 'Nema rezultata';

  @override
  String noResultsMessage(Object query) {
    return 'Nijedna stavka ne odgovara \"$query\"';
  }

  @override
  String get clearSearch => 'Očisti pretragu';

  @override
  String get dueDate => 'Rok dospijeća';

  @override
  String get dueTime => 'Vrijeme dospijeća';

  @override
  String get clearDueDate => 'Očisti rok dospijeća';

  @override
  String get sortByDueDate => 'Sortiraj po roku dospijeća';

  @override
  String get showArchived => 'Prikaži arhivirane';

  @override
  String get accentGreen => 'Zelena';

  @override
  String get accentBlue => 'Plava';

  @override
  String get accentPurple => 'Ljubičasta';

  @override
  String get accentOrange => 'Narančasta';

  @override
  String get priority => 'Prioritet';

  @override
  String get priorityNone => 'Bez prioriteta';

  @override
  String get priorityLow => 'Nizak';

  @override
  String get priorityMedium => 'Srednji';

  @override
  String get priorityHigh => 'Visok';

  @override
  String get sortByPriority => 'Sortiraj po prioritetu';

  @override
  String get note => 'Bilješka';

  @override
  String get searchIncludeNotes => 'Pretraži bilješke';

  @override
  String get dragToReorder => 'Povucite za promjenu redoslijeda';

  @override
  String get tags => 'Oznake';

  @override
  String get addTagsHint => 'Dodajte oznake odvojene zarezima';

  @override
  String get noTagsYet => 'Još nema oznaka';

  @override
  String get notificationPermissionTitle => 'Uključi podsjetnike za rokove';

  @override
  String get notificationPermissionMessage =>
      'Pandoo vas može podsjetiti kada dođe vrijeme stavke s vremenom. Podsjetnici ostaju na ovom uređaju.';

  @override
  String get notificationPermissionAction => 'Uključi obavijesti';

  @override
  String get agendaTitle => 'Danas i nadolazeće';

  @override
  String get todayTab => 'Danas';

  @override
  String get upcomingTab => 'Nadolazeće';

  @override
  String get nothingDueToday => 'Danas ništa nije dospjelo';

  @override
  String get noUpcomingItems => 'Nema nadolazećih stavki';

  @override
  String get quickAddTitle => 'Brzo dodavanje';

  @override
  String get quickAddHint => 'Zadatak, npr. sutra 17:00';

  @override
  String get quickAddList => 'Popis';

  @override
  String get quickAddNoDate => 'Bez datuma';

  @override
  String get quickAddSave => 'Dodaj';

  @override
  String get customizeList => 'Prilagodi popis';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Boja';

  @override
  String get listDefault => 'Zadano';

  @override
  String get save => 'Spremi';

  @override
  String get addSubtask => 'Dodaj podzadatak';

  @override
  String get completeSubtasksTitle => 'Dovršiti podzadatke?';

  @override
  String get completeSubtasksAll => 'Dovrši podzadatke';

  @override
  String get completeOnlyItem => 'Samo ova stavka';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podzadataka bit će također izbrisano.',
      one: '1 podzadatak bit će također izbrisan.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Widget na početnom zaslonu';

  @override
  String get widgetSourceLabel => 'Widget prikazuje';

  @override
  String get widgetSourceHint =>
      'Widget se ažurira kada se Pandoo otvori ili kada se vaši popisi promijene.';

  @override
  String get repeat => 'Ponavljanje';

  @override
  String get repeatEvery => 'Svakih';

  @override
  String get repeatDaily => 'Dnevno';

  @override
  String get repeatWeekly => 'Tjedno';

  @override
  String get repeatMonthly => 'Mjesečno';

  @override
  String get repeatYearly => 'Godišnje';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count dana',
      one: 'Svaki dan',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count tjedana',
      one: 'Svaki tjedan',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count mjeseci',
      one: 'Svaki mjesec',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Svakih $count godina',
      one: 'Svaku godinu',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Što je novo';

  @override
  String get copyLink => 'Kopiraj poveznicu';

  @override
  String get linkCopied => 'Poveznica kopirana';

  @override
  String get linkCopyFailed => 'Nije bilo moguće kopirati poveznicu';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
