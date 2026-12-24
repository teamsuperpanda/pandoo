// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Lithuanian (`lt`).
class AppLocalizationsLt extends AppLocalizations {
  AppLocalizationsLt([String locale = 'lt']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Pervadinti Sąrašą';

  @override
  String get listName => 'Sąrašo Pavadinimas';

  @override
  String get cancel => 'Atšaukti';

  @override
  String get rename => 'Pervadinti';

  @override
  String get delete => 'Ištrinti';

  @override
  String get deleteList => 'Ištrinti Sąrašą';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Ar tikrai norite ištrinti \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Išvalyti Baigtus Elementus';

  @override
  String get cleanConfirmation =>
      'Pašalinti visus baigtus elementus iš šio sąrašo?';

  @override
  String get clean => 'Išvalyti';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementų',
      one: '1 elementas',
      zero: 'Nėra elementų',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Nustatymai';

  @override
  String get theme => 'Tema';

  @override
  String get toggleTheme => 'Pakeisti temą';

  @override
  String get system => 'Sistema';

  @override
  String get light => 'Šviesus';

  @override
  String get dark => 'Tamsus';

  @override
  String get close => 'Uždaryti';

  @override
  String get listExists => 'Sąrašas Jau Egzistuoja';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' jau egzistuoja';
  }

  @override
  String get addNewList => 'Pridėti naują sąrašą...';

  @override
  String get addNewItem => 'Pridėti naują elementą...';

  @override
  String get language => 'Kalba';

  @override
  String get nameCannotBeEmpty => 'Pavadinimas negali būti tuščias';

  @override
  String get pin => 'Prisegti';

  @override
  String get unpin => 'Atsegti';

  @override
  String get animateAddButton => 'Animacija';

  @override
  String get hapticFeedback => 'Haptinis atsakas';

  @override
  String get searchItems => 'Ieškoti elementų...';

  @override
  String completedItemLabel(Object title) {
    return 'Baigta: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nebaigta: $title';
  }

  @override
  String get reorderList => 'Pertvarkyti sąrašą';

  @override
  String get pinnedList => 'Prisegtas sąrašas';

  @override
  String get moreOptions => 'Daugiau parinkčių';

  @override
  String get pinnedBoundaryMessage =>
      'Prisegti sąrašai lieka viršuje. Naudokite meniu, kad prisegtumėte ar atsegintumėte.';

  @override
  String get about => 'Apie';

  @override
  String versionLabel(Object version) {
    return 'Versija $version';
  }

  @override
  String get builtBy => 'Sukūrė Team Super Panda';

  @override
  String get privacy => 'Privatumas';

  @override
  String get privacyStatement =>
      'Pandoo visa saugo jūsų įrenginyje. Nėra paskyrų, tinklo užklausų ar telemetrijos. Jūsų duomenys niekada nepalieka įrenginio.';

  @override
  String get thirdPartyLicenses => 'Trečiųjų šalių licencijos';

  @override
  String get sourceCode => 'Šaltinio kodas';

  @override
  String get license => 'Licencija';

  @override
  String get mitLicense => 'MIT licencija';

  @override
  String get settingsErrorTitle => 'Nepavyko išsaugoti nustatymo';

  @override
  String get settingsErrorMessage =>
      'Pakeitimas atšauktas. Bandykite dar kartą.';

  @override
  String get undo => 'Anuliuoti';

  @override
  String get itemDeleted => 'Elementas ištrintas';

  @override
  String get completedItemsRemoved => 'Baigti elementai pašalinti';

  @override
  String get listDeleted => 'Sąrašas ištrintas';

  @override
  String get storageErrorTitle => 'Nepavyko išsaugoti';

  @override
  String get storageErrorMessage =>
      'Pakeitimo išsaugoti nepavyko. Bandykite dar kartą.';

  @override
  String get startupErrorTitle => 'Nepavyko atidaryti vietinės saugyklos';

  @override
  String get startupErrorMessage =>
      'Jūsų duomenys vis dar yra šiame įrenginyje. Pirmiausia bandykite dar kartą. Jei kartojimas vis nepavyksta, nukopijuokite diagnostiką arba kaip paskutinę priemonę iš naujo nustatykite vietinius duomenis.';

  @override
  String get retry => 'Bandyti dar kartą';

  @override
  String get copyDiagnostics => 'Kopijuoti diagnostiką';

  @override
  String get diagnosticsCopied => 'Diagnostika nukopijuota';

  @override
  String get resetLocalData => 'Iš naujo nustatyti vietinius duomenis';

  @override
  String get resetConfirmTitle => 'Iš naujo nustatyti vietinius duomenis?';

  @override
  String get resetConfirmMessage =>
      'Tai ištrins visus šio įrenginio sąrašus ir nustatymus, ir to atšaukti negalima. Jei norite pagalbos atkuriant duomenis, pirmiausia nukopijuokite diagnostiką.';

  @override
  String get nameTooLong =>
      'Pavadinimas gali būti ne ilgesnis kaip 80 simbolių';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementų nepavyko perskaityti',
      one: '1 elemento nepavyko perskaityti',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Nepavyko perskaityti viso duomenų failo';

  @override
  String get exportRawData => 'Eksportuoti neapdorotus duomenis';

  @override
  String rawDataSaved(String path) {
    return 'Neapdoroti duomenys išsaugoti: $path';
  }

  @override
  String get rawDataExportFailed =>
      'Nepavyko išsaugoti neapdorotų duomenų. Bandykite dar kartą.';

  @override
  String get deepLinkNotFoundTitle => 'Nepavyko atidaryti nuorodos';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Nėra sąrašo pavadinimu \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'To elemento nebėra sąraše \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Tai ne Pandoo nuoroda';

  @override
  String get backup => 'Atsarginė kopija';

  @override
  String get storageUsed => 'Naudojama saugykla';

  @override
  String get exportBackup => 'Eksportuoti atsarginę kopiją';

  @override
  String get backupSavedTitle => 'Atsarginė kopija išsaugota';

  @override
  String backupSavedMessage(Object path) {
    return 'Išsaugota: $path';
  }

  @override
  String get backupFailedMessage =>
      'Nepavyko įrašyti atsarginės kopijos. Bandykite dar kartą.';

  @override
  String get importBackup => 'Importuoti atsarginę kopiją';

  @override
  String get importPreviewTitle => 'Importuoti atsarginę kopiją';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Šioje atsarginėje kopijoje yra $lists sąrašų ir $items elementų.\n$newLists sąrašų yra nauji, o $replacedLists jau egzistuoja.\n$newItems elementų yra nauji, o $replacedItems jau egzistuoja.';
  }

  @override
  String get importReplaceHint =>
      'Pakeitimas ištrina visus dabartinius sąrašus. Pirmiausia išsaugoma atsarginė kopija.';

  @override
  String get importMerge => 'Sujungti';

  @override
  String get importReplace => 'Pakeisti viską';

  @override
  String get importCompleteTitle => 'Importas baigtas';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Importuota $lists sąrašų ir $items elementų.';
  }

  @override
  String get importFailedTitle => 'Importuoti nepavyko';

  @override
  String get importFailedMessage =>
      'Nepavyko importuoti atsarginės kopijos. Jūsų sąrašai nepakeisti. Bandykite dar kartą.';

  @override
  String get importRestoreFailedMessage =>
      'Importuoti nepavyko, o ankstesnių sąrašų atkurti nepavyko. Importuokite atsarginę kopiją, kurią Pandoo išsaugojo prieš šį importavimą.';

  @override
  String get exportCalendar => 'Eksportuoti kalendorių';

  @override
  String get exportCsv => 'Eksportuoti CSV';

  @override
  String get csvFailedMessage => 'Nepavyko įrašyti failo. Bandykite dar kartą.';

  @override
  String get csvShareFailedMessage =>
      'Nepavyko bendrinti failo. Bandykite dar kartą.';

  @override
  String get encryptExport => 'Šifruoti atsarginę kopiją';

  @override
  String get encryptExportWarning =>
      'Pamirštos slaptafrazės atkurti neįmanoma. Jei ją pamiršite, atsarginės kopijos atidaryti nepavyks.';

  @override
  String get passphrase => 'Slaptafrazė';

  @override
  String get confirmPassphrase => 'Patvirtinkite slaptafrazę';

  @override
  String get passphraseMismatch => 'Slaptafrazės nesutampa.';

  @override
  String get archive => 'Archyvas';

  @override
  String get archiveEmpty => 'Archyvuotų elementų nėra';

  @override
  String get allArchivedTitle => 'Visi elementai archyvuoti';

  @override
  String get restore => 'Atkurti';

  @override
  String get permanentDelete => 'Ištrinti visam laikui';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Ištrinti \"$listTitle\" visam laikui? To atšaukti negalima.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Atlikta $completed iš $total';
  }

  @override
  String get onboardingTitle1 => 'Sveiki atvykę į Pandoo';

  @override
  String get onboardingBody1 =>
      'Nemokama ir privati užduočių sąrašų programėlė. Be paskyros ir be debesies.';

  @override
  String get onboardingTitle2 => 'Jūsų sąrašai lieka šiame įrenginyje';

  @override
  String get onboardingBody2 =>
      'Viskas saugoma vietoje. Eksportuokite atsarginę kopiją kada norite.';

  @override
  String get onboardingTitle3 => 'Raskite dalykus greitai';

  @override
  String get onboardingBody3 =>
      'Tvarkykite naudodami sąrašus ir žymas. Prisekite sąrašą, kad jis liktų viršuje.';

  @override
  String get onboardingNext => 'Toliau';

  @override
  String get onboardingStart => 'Pradėti';

  @override
  String get onboardingSample => 'Pradėti nuo pavyzdinio sąrašo';

  @override
  String get onboardingSkip => 'Praleisti';

  @override
  String get onboardingSwipeHint => 'Perbraukite, kad pamatytumėte daugiau';

  @override
  String get sampleListName => 'Maisto produktai';

  @override
  String get sampleItemMilk => 'Pienas';

  @override
  String get sampleItemEggs => 'Kiaušiniai';

  @override
  String get sampleItemBread => 'Duona';

  @override
  String get sampleListAdded => 'Pridėtas pavyzdinis sąrašas';

  @override
  String get emptyHomeTitle => 'Sąrašų dar nėra';

  @override
  String get emptyHomeBody => 'Pradėkite sukūrę sąrašą.';

  @override
  String get emptyHomeCta => 'Sukurti sąrašą';

  @override
  String get emptyListTitle => 'Čia dar nieko nėra';

  @override
  String get emptyListCta => 'Pridėti elementą';

  @override
  String get noResultsTitle => 'Rezultatų nėra';

  @override
  String noResultsMessage(Object query) {
    return 'Nė vienas elementas neatitinka paieškos \"$query\"';
  }

  @override
  String get clearSearch => 'Išvalyti paiešką';

  @override
  String get dueDate => 'Terminas';

  @override
  String get dueTime => 'Termino laikas';

  @override
  String get clearDueDate => 'Išvalyti terminą';

  @override
  String get sortByDueDate => 'Rikiuoti pagal terminą';

  @override
  String get showArchived => 'Rodyti archyvuotus';

  @override
  String get accentGreen => 'Žalia';

  @override
  String get accentBlue => 'Mėlyna';

  @override
  String get accentPurple => 'Violetinė';

  @override
  String get accentOrange => 'Oranžinė';

  @override
  String get priority => 'Prioritetas';

  @override
  String get priorityNone => 'Nėra';

  @override
  String get priorityLow => 'Žemas';

  @override
  String get priorityMedium => 'Vidutinis';

  @override
  String get priorityHigh => 'Aukštas';

  @override
  String get sortByPriority => 'Rikiuoti pagal prioritetą';

  @override
  String get note => 'Pastaba';

  @override
  String get searchIncludeNotes => 'Ieškoti pastabose';

  @override
  String get dragToReorder => 'Vilkite, kad pakeistumėte tvarką';

  @override
  String get tags => 'Žymos';

  @override
  String get addTagsHint => 'Pridėkite žymas, atskirtas kableliais';

  @override
  String get noTagsYet => 'Žymų dar nėra';

  @override
  String get notificationPermissionTitle => 'Įjungti terminų priminimus';

  @override
  String get notificationPermissionMessage =>
      'Pandoo gali priminti, kai ateina laiką turinčio elemento laikas. Priminimai lieka šiame įrenginyje.';

  @override
  String get notificationPermissionAction => 'Įjungti pranešimus';

  @override
  String get agendaTitle => 'Šiandien ir artėjantys';

  @override
  String get todayTab => 'Šiandien';

  @override
  String get upcomingTab => 'Artėjantys';

  @override
  String get nothingDueToday => 'Šiandien nieko nėra';

  @override
  String get noUpcomingItems => 'Nėra artėjančių elementų';

  @override
  String get quickAddTitle => 'Greitas pridėjimas';

  @override
  String get quickAddHint => 'Užduotis, pvz. rytoj 17:00';

  @override
  String get quickAddList => 'Sąrašas';

  @override
  String get quickAddNoDate => 'Be datos';

  @override
  String get quickAddSave => 'Pridėti';

  @override
  String get customizeList => 'Tinkinti sąrašą';

  @override
  String get listIcon => 'Piktograma';

  @override
  String get listColor => 'Spalva';

  @override
  String get listDefault => 'Numatytasis';

  @override
  String get save => 'Išsaugoti';

  @override
  String get addSubtask => 'Pridėti antrinę užduotį';

  @override
  String get completeSubtasksTitle => 'Užbaigti antrines užduotis?';

  @override
  String get completeSubtasksAll => 'Užbaigti antrines užduotis';

  @override
  String get completeOnlyItem => 'Tik šis elementas';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count antrinių užduočių taip pat bus ištrinta.',
      one: '1 antrinė užduotis taip pat bus ištrinta.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Pagrindinio ekrano valdiklis';

  @override
  String get widgetSourceLabel => 'Valdiklis rodo';

  @override
  String get widgetSourceHint =>
      'Valdiklis atnaujinamas, kai atidaromas Pandoo arba pasikeičia jūsų sąrašai.';

  @override
  String get repeat => 'Kartoti';

  @override
  String get repeatEvery => 'Kas';

  @override
  String get repeatDaily => 'Kasdien';

  @override
  String get repeatWeekly => 'Kas savaitę';

  @override
  String get repeatMonthly => 'Kas mėnesį';

  @override
  String get repeatYearly => 'Kasmet';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kas $count dienas',
      one: 'Kas dieną',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kas $count savaites',
      one: 'Kas savaitę',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kas $count mėnesius',
      one: 'Kas mėnesį',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kas $count metus',
      one: 'Kas metus',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Kas naujo';

  @override
  String get copyLink => 'Kopijuoti nuorodą';

  @override
  String get linkCopied => 'Nuoroda nukopijuota';

  @override
  String get linkCopyFailed => 'Nepavyko nukopijuoti nuorodos';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
