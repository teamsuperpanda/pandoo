// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Preimenuj Seznam';

  @override
  String get listName => 'Ime Seznama';

  @override
  String get cancel => 'Prekliči';

  @override
  String get rename => 'Preimenuj';

  @override
  String get delete => 'Izbriši';

  @override
  String get deleteList => 'Izbriši Seznam';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Ali ste prepričani, da želite izbrisati \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Počisti Končane Elemente';

  @override
  String get cleanConfirmation =>
      'Odstrani vse končane elemente s tega seznama?';

  @override
  String get clean => 'Počisti';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementov',
      one: '1 element',
      zero: 'Ni elementov',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Nastavitve';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Preklopi temo';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Svetla';

  @override
  String get dark => 'Temna';

  @override
  String get close => 'Zapri';

  @override
  String get listExists => 'Seznam Že Obstaja';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' že obstaja';
  }

  @override
  String get addNewList => 'Dodaj nov seznam...';

  @override
  String get addNewItem => 'Dodaj nov element...';

  @override
  String get language => 'Jezik';

  @override
  String get nameCannotBeEmpty => 'Ime ne more biti prazno';

  @override
  String get pin => 'Pripni';

  @override
  String get unpin => 'Odpni';

  @override
  String get animateAddButton => 'Animacija';

  @override
  String get hapticFeedback => 'Haptična povratna informacija';

  @override
  String get searchItems => 'Iskanje elementov...';

  @override
  String completedItemLabel(Object title) {
    return 'Opravljeno: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Ni opravljeno: $title';
  }

  @override
  String get reorderList => 'Preuredi seznam';

  @override
  String get pinnedList => 'Pripet seznam';

  @override
  String get moreOptions => 'Več možnosti';

  @override
  String get pinnedBoundaryMessage =>
      'Pripeti seznami ostanejo na vrhu. Z menijem jih pripnite ali odpnete.';

  @override
  String get about => 'O aplikaciji';

  @override
  String versionLabel(Object version) {
    return 'Različica $version';
  }

  @override
  String get builtBy => 'Ustvarila ekipa Team Super Panda';

  @override
  String get privacy => 'Zasebnost';

  @override
  String get privacyStatement =>
      'Pandoo shranuje vse na vaši napravi. Ni računov, omrežnih zahtev niti telemetrije. Vaši podatki nikoli ne zapustijo naprave.';

  @override
  String get thirdPartyLicenses => 'Licence tretjih oseb';

  @override
  String get sourceCode => 'Izvorna koda';

  @override
  String get license => 'Licenca';

  @override
  String get mitLicense => 'Licenca MIT';

  @override
  String get settingsErrorTitle => 'Nastavitve ni bilo mogoče shraniti';

  @override
  String get settingsErrorMessage =>
      'Sprememba je bila razveljavljena. Poskusite znova.';

  @override
  String get undo => 'Razveljavi';

  @override
  String get itemDeleted => 'Element izbrisan';

  @override
  String get completedItemsRemoved => 'Končani elementi odstranjeni';

  @override
  String get listDeleted => 'Seznam izbrisan';

  @override
  String get storageErrorTitle => 'Ni bilo mogoče shraniti';

  @override
  String get storageErrorMessage =>
      'Spremembe ni bilo mogoče shraniti. Poskusite znova.';

  @override
  String get startupErrorTitle => 'Lokalne shrambe ni bilo mogoče odpreti';

  @override
  String get startupErrorMessage =>
      'Vaši podatki so še vedno v tej napravi. Najprej poskusite znova. Če ponavljanje ne uspe, kopirajte diagnostiko ali nazadnje ponastavite lokalne podatke.';

  @override
  String get retry => 'Poskusi znova';

  @override
  String get copyDiagnostics => 'Kopiraj diagnostiko';

  @override
  String get diagnosticsCopied => 'Diagnostika kopirana';

  @override
  String get resetLocalData => 'Ponastavi lokalne podatke';

  @override
  String get resetConfirmTitle => 'Ponastavim lokalne podatke?';

  @override
  String get resetConfirmMessage =>
      'To izbriše vse sezname in nastavitve v tej napravi in tega ni mogoče razveljaviti. Najprej kopirajte diagnostiko, če želite pomoč pri obnovitvi podatkov.';

  @override
  String get nameTooLong => 'Ime ima lahko največ 80 znakov';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementov ni bilo mogoče prebrati',
      one: '1 elementa ni bilo mogoče prebrati',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox =>
      'Celotne datoteke s podatki ni bilo mogoče prebrati';

  @override
  String get exportRawData => 'Izvozi surove podatke';

  @override
  String rawDataSaved(String path) {
    return 'Surovi podatki shranjeni v $path';
  }

  @override
  String get rawDataExportFailed =>
      'Surovih podatkov ni bilo mogoče shraniti. Poskusite znova.';

  @override
  String get deepLinkNotFoundTitle => 'Povezave ni bilo mogoče odpreti';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Ni seznama z imenom \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Tega elementa ni več na seznamu \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'To ni povezava Pandoo';

  @override
  String get backup => 'Varnostna kopija';

  @override
  String get storageUsed => 'Porabljen prostor';

  @override
  String get exportBackup => 'Izvozi varnostno kopijo';

  @override
  String get backupSavedTitle => 'Varnostna kopija shranjena';

  @override
  String backupSavedMessage(Object path) {
    return 'Shranjeno v $path';
  }

  @override
  String get backupFailedMessage =>
      'Varnostne kopije ni bilo mogoče zapisati. Poskusite znova.';

  @override
  String get importBackup => 'Uvozi varnostno kopijo';

  @override
  String get importPreviewTitle => 'Uvozi varnostno kopijo';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Ta varnostna kopija ima $lists seznamov in $items elementov.\n$newLists seznamov je novih in $replacedLists že obstaja.\n$newItems elementov je novih in $replacedItems že obstaja.';
  }

  @override
  String get importReplaceHint =>
      'Zamenjava izbriše vse trenutne sezname. Najprej se shrani varnostna kopija.';

  @override
  String get importMerge => 'Združi';

  @override
  String get importReplace => 'Zamenjaj vse';

  @override
  String get importCompleteTitle => 'Uvoz končan';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Uvoženih $lists seznamov in $items elementov.';
  }

  @override
  String get importFailedTitle => 'Uvoz ni uspel';

  @override
  String get importFailedMessage =>
      'Varnostne kopije ni bilo mogoče uvoziti. Tvoji seznami niso bili spremenjeni. Poskusi znova.';

  @override
  String get importRestoreFailedMessage =>
      'Uvoz ni uspel in prejšnjih seznamov ni bilo mogoče obnoviti. Uvozi varnostno kopijo, ki jo je Pandoo shranil pred tem uvozom.';

  @override
  String get exportCalendar => 'Izvozi koledar';

  @override
  String get exportCsv => 'Izvozi CSV';

  @override
  String get csvFailedMessage =>
      'Datoteke ni bilo mogoče zapisati. Poskusite znova.';

  @override
  String get csvShareFailedMessage =>
      'Datoteke ni bilo mogoče deliti. Poskusite znova.';

  @override
  String get encryptExport => 'Šifriraj varnostno kopijo';

  @override
  String get encryptExportWarning =>
      'Izgubljenega gesla ni mogoče obnoviti. Če ga pozabite, varnostne kopije ne bo mogoče odpreti.';

  @override
  String get passphrase => 'Geslo';

  @override
  String get confirmPassphrase => 'Potrdi geslo';

  @override
  String get passphraseMismatch => 'Gesli se ne ujemata.';

  @override
  String get archive => 'Arhiv';

  @override
  String get archiveEmpty => 'Ni arhiviranih elementov';

  @override
  String get allArchivedTitle => 'Vsi elementi so arhivirani';

  @override
  String get restore => 'Obnovi';

  @override
  String get permanentDelete => 'Trajno izbriši';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Trajno izbrisati \"$listTitle\"? Tega ni mogoče razveljaviti.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Opravljenih $completed od $total';
  }

  @override
  String get onboardingTitle1 => 'Dobrodošli v Pandoo';

  @override
  String get onboardingBody1 =>
      'Brezplačna in zasebna aplikacija za sezname opravil. Brez računa in brez oblaka.';

  @override
  String get onboardingTitle2 => 'Vaši seznami ostanejo v tej napravi';

  @override
  String get onboardingBody2 =>
      'Vse se shrani lokalno. Izvozite varnostno kopijo, kadar želite.';

  @override
  String get onboardingTitle3 => 'Hitro poiščite stvari';

  @override
  String get onboardingBody3 =>
      'Organizirajte s seznami in oznakami. Pripnite seznam, da ostane na vrhu.';

  @override
  String get onboardingNext => 'Naslednje';

  @override
  String get onboardingStart => 'Začni';

  @override
  String get onboardingSample => 'Začni s primerom seznama';

  @override
  String get onboardingSkip => 'Preskoči';

  @override
  String get onboardingSwipeHint => 'Povlecite za več';

  @override
  String get sampleListName => 'Živila';

  @override
  String get sampleItemMilk => 'Mleko';

  @override
  String get sampleItemEggs => 'Jajca';

  @override
  String get sampleItemBread => 'Kruh';

  @override
  String get sampleListAdded => 'Dodan je primer seznama';

  @override
  String get emptyHomeTitle => 'Ni še seznamov';

  @override
  String get emptyHomeBody => 'Za začetek ustvarite seznam.';

  @override
  String get emptyHomeCta => 'Ustvari seznam';

  @override
  String get emptyListTitle => 'Tu še ni ničesar';

  @override
  String get emptyListCta => 'Dodaj element';

  @override
  String get noResultsTitle => 'Ni rezultatov';

  @override
  String noResultsMessage(Object query) {
    return 'Noben element se ne ujema z \"$query\"';
  }

  @override
  String get clearSearch => 'Počisti iskanje';

  @override
  String get dueDate => 'Rok zapadlosti';

  @override
  String get dueTime => 'Čas zapadlosti';

  @override
  String get clearDueDate => 'Počisti rok zapadlosti';

  @override
  String get sortByDueDate => 'Razvrsti po roku zapadlosti';

  @override
  String get showArchived => 'Prikaži arhivirane';

  @override
  String get accentGreen => 'Zelena';

  @override
  String get accentBlue => 'Modra';

  @override
  String get accentPurple => 'Vijolična';

  @override
  String get accentOrange => 'Oranžna';

  @override
  String get priority => 'Prioriteta';

  @override
  String get priorityNone => 'Brez';

  @override
  String get priorityLow => 'Nizka';

  @override
  String get priorityMedium => 'Srednja';

  @override
  String get priorityHigh => 'Visoka';

  @override
  String get sortByPriority => 'Razvrsti po prioriteti';

  @override
  String get note => 'Opomba';

  @override
  String get searchIncludeNotes => 'Išči po opombah';

  @override
  String get dragToReorder => 'Povlecite za preureditev';

  @override
  String get tags => 'Oznake';

  @override
  String get addTagsHint => 'Dodajte oznake, ločene z vejicami';

  @override
  String get noTagsYet => 'Ni še oznak';

  @override
  String get notificationPermissionTitle => 'Vklopi opomnike za roke';

  @override
  String get notificationPermissionMessage =>
      'Pandoo vas lahko opomni, ko nastopi čas elementa z uro. Opomniki ostanejo v tej napravi.';

  @override
  String get notificationPermissionAction => 'Vklopi obvestila';

  @override
  String get agendaTitle => 'Danes in prihajajoče';

  @override
  String get todayTab => 'Danes';

  @override
  String get upcomingTab => 'Prihajajoče';

  @override
  String get nothingDueToday => 'Danes ni ničesar';

  @override
  String get noUpcomingItems => 'Ni prihajajočih elementov';

  @override
  String get quickAddTitle => 'Hitro dodajanje';

  @override
  String get quickAddHint => 'Opravilo, npr. jutri 17:00';

  @override
  String get quickAddList => 'Seznam';

  @override
  String get quickAddNoDate => 'Brez datuma';

  @override
  String get quickAddSave => 'Dodaj';

  @override
  String get customizeList => 'Prilagodi seznam';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Barva';

  @override
  String get listDefault => 'Privzeto';

  @override
  String get save => 'Shrani';

  @override
  String get addSubtask => 'Dodaj podopravilo';

  @override
  String get completeSubtasksTitle => 'Dokončati podopravila?';

  @override
  String get completeSubtasksAll => 'Dokončaj podopravila';

  @override
  String get completeOnlyItem => 'Samo ta element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podopravil bo prav tako izbrisanih.',
      one: '1 podopravilo bo prav tako izbrisano.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Pripomoček na domačem zaslonu';

  @override
  String get widgetSourceLabel => 'Pripomoček prikazuje';

  @override
  String get widgetSourceHint =>
      'Pripomoček se posodobi, ko odprete Pandoo ali se spremenijo vaši seznami.';

  @override
  String get repeat => 'Ponovi';

  @override
  String get repeatEvery => 'Vsakih';

  @override
  String get repeatDaily => 'Dnevno';

  @override
  String get repeatWeekly => 'Tedensko';

  @override
  String get repeatMonthly => 'Mesečno';

  @override
  String get repeatYearly => 'Letno';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vsakih $count dni',
      few: 'Vsake $count dni',
      two: 'Vsaka $count dneva',
      one: 'Vsak dan',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vsakih $count tednov',
      few: 'Vsake $count tedne',
      two: 'Vsaka $count tedna',
      one: 'Vsak teden',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vsakih $count mesecev',
      few: 'Vsake $count mesece',
      two: 'Vsaka $count meseca',
      one: 'Vsak mesec',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vsakih $count let',
      few: 'Vsaka $count leta',
      two: 'Vsaki $count leti',
      one: 'Vsako leto',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Kaj je novega';

  @override
  String get copyLink => 'Kopiraj povezavo';

  @override
  String get linkCopied => 'Povezava kopirana';

  @override
  String get linkCopyFailed => 'Povezave ni bilo mogoče kopirati';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
