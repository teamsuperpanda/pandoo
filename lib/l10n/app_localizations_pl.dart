// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Zmień Nazwę Listy';

  @override
  String get listName => 'Nazwa Listy';

  @override
  String get cancel => 'Anuluj';

  @override
  String get rename => 'Zmień Nazwę';

  @override
  String get delete => 'Usuń';

  @override
  String get deleteList => 'Usuń Listę';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Czy na pewno chcesz usunąć \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Wyczyść Ukończone Elementy';

  @override
  String get cleanConfirmation =>
      'Usunąć wszystkie ukończone elementy z tej listy?';

  @override
  String get clean => 'Wyczyść';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elementów',
      one: '1 element',
      zero: 'Brak elementów',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Ustawienia';

  @override
  String get theme => 'Motyw';

  @override
  String get toggleTheme => 'Zmień motyw';

  @override
  String get system => 'System';

  @override
  String get light => 'Jasny';

  @override
  String get dark => 'Ciemny';

  @override
  String get close => 'Zamknij';

  @override
  String get listExists => 'Lista Już Istnieje';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' już istnieje';
  }

  @override
  String get addNewList => 'Dodaj nową listę...';

  @override
  String get addNewItem => 'Dodaj nowy element...';

  @override
  String get language => 'Język';

  @override
  String get nameCannotBeEmpty => 'Nazwa nie może być pusta';

  @override
  String get pin => 'Przypnij';

  @override
  String get unpin => 'Odepnij';

  @override
  String get animateAddButton => 'Animacja';

  @override
  String get hapticFeedback => 'Dotykowe sprzężenie zwrotne';

  @override
  String get searchItems => 'Szukaj elementów...';

  @override
  String completedItemLabel(Object title) {
    return 'Ukończono: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nie ukończono: $title';
  }

  @override
  String get reorderList => 'Zmień kolejność listy';

  @override
  String get pinnedList => 'Przypięta lista';

  @override
  String get moreOptions => 'Więcej opcji';

  @override
  String get pinnedBoundaryMessage =>
      'Przypięte listy pozostają na górze. Użyj menu, aby przypiąć lub odpiąć.';

  @override
  String get about => 'O aplikacji';

  @override
  String versionLabel(Object version) {
    return 'Wersja $version';
  }

  @override
  String get builtBy => 'Stworzone przez zespół Team Super Panda';

  @override
  String get privacy => 'Prywatność';

  @override
  String get privacyStatement =>
      'Pandoo przechowuje wszystko na tym urządzeniu. Nie ma kont, żądań sieciowych ani telemetrii. Twoje dane nigdy nie opuszczają urządzenia.';

  @override
  String get thirdPartyLicenses => 'Licencje stron trzecich';

  @override
  String get sourceCode => 'Kod źródłowy';

  @override
  String get license => 'Licencja';

  @override
  String get mitLicense => 'Licencja MIT';

  @override
  String get settingsErrorTitle => 'Nie udało się zapisać ustawienia';

  @override
  String get settingsErrorMessage =>
      'Zmiana została cofnięta. Spróbuj ponownie.';

  @override
  String get undo => 'Cofnij';

  @override
  String get itemDeleted => 'Element usunięty';

  @override
  String get completedItemsRemoved => 'Ukończone elementy usunięte';

  @override
  String get listDeleted => 'Lista usunięta';

  @override
  String get storageErrorTitle => 'Nie udało się zapisać';

  @override
  String get storageErrorMessage =>
      'Nie udało się zapisać zmiany. Spróbuj ponownie.';

  @override
  String get startupErrorTitle => 'Nie udało się otworzyć lokalnego magazynu';

  @override
  String get startupErrorMessage =>
      'Twoje dane nadal są na tym urządzeniu. Najpierw spróbuj ponownie. Jeśli ponawianie wciąż się nie udaje, skopiuj diagnostykę lub w ostateczności zresetuj lokalne dane.';

  @override
  String get retry => 'Spróbuj ponownie';

  @override
  String get copyDiagnostics => 'Skopiuj diagnostykę';

  @override
  String get diagnosticsCopied => 'Skopiowano diagnostykę';

  @override
  String get resetLocalData => 'Zresetuj lokalne dane';

  @override
  String get resetConfirmTitle => 'Zresetować lokalne dane?';

  @override
  String get resetConfirmMessage =>
      'To usunie wszystkie listy i ustawienia na tym urządzeniu i nie można tego cofnąć. Najpierw skopiuj diagnostykę, jeśli chcesz uzyskać pomoc w odzyskaniu danych.';

  @override
  String get nameTooLong => 'Nazwa może mieć maksymalnie 80 znaków';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Nie udało się odczytać $count elementów',
      one: 'Nie udało się odczytać 1 elementu',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Nie udało się odczytać całego pliku danych';

  @override
  String get exportRawData => 'Eksportuj surowe dane';

  @override
  String rawDataSaved(String path) {
    return 'Surowe dane zapisane w $path';
  }

  @override
  String get rawDataExportFailed =>
      'Nie udało się zapisać surowych danych. Spróbuj ponownie.';

  @override
  String get deepLinkNotFoundTitle => 'Nie udało się otworzyć linku';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Brak listy o nazwie \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Tego elementu nie ma już na liście \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'To nie jest link Pandoo';

  @override
  String get backup => 'Kopia zapasowa';

  @override
  String get storageUsed => 'Użyte miejsce';

  @override
  String get exportBackup => 'Eksportuj kopię zapasową';

  @override
  String get backupSavedTitle => 'Kopia zapasowa zapisana';

  @override
  String backupSavedMessage(Object path) {
    return 'Zapisano w $path';
  }

  @override
  String get backupFailedMessage =>
      'Nie udało się zapisać kopii zapasowej. Spróbuj ponownie.';

  @override
  String get importBackup => 'Importuj kopię zapasową';

  @override
  String get importPreviewTitle => 'Importuj kopię zapasową';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Ta kopia zapasowa zawiera $lists list i $items elementów.\n$newLists list jest nowych, a $replacedLists już istnieje.\n$newItems elementów jest nowych, a $replacedItems już istnieje.';
  }

  @override
  String get importReplaceHint =>
      'Zamiana usuwa wszystkie bieżące listy. Najpierw zostanie zapisana kopia zapasowa.';

  @override
  String get importMerge => 'Scal';

  @override
  String get importReplace => 'Zamień wszystko';

  @override
  String get importCompleteTitle => 'Import zakończony';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'Zaimportowano $lists list i $items elementów.';
  }

  @override
  String get importFailedTitle => 'Import nie powiódł się';

  @override
  String get importFailedMessage =>
      'Nie udało się zaimportować kopii zapasowej. Twoje listy nie zostały zmienione. Spróbuj ponownie.';

  @override
  String get importRestoreFailedMessage =>
      'Import nie powiódł się i nie udało się przywrócić poprzednich list. Zaimportuj kopię zapasową zapisaną przez Pandoo przed tym importem.';

  @override
  String get exportCalendar => 'Eksportuj kalendarz';

  @override
  String get exportCsv => 'Eksportuj CSV';

  @override
  String get csvFailedMessage =>
      'Nie udało się zapisać pliku. Spróbuj ponownie.';

  @override
  String get csvShareFailedMessage =>
      'Nie udało się udostępnić pliku. Spróbuj ponownie.';

  @override
  String get encryptExport => 'Zaszyfruj kopię zapasową';

  @override
  String get encryptExportWarning =>
      'Nie ma sposobu na odzyskanie utraconej frazy hasła. Jeśli ją zapomnisz, kopii zapasowej nie będzie można otworzyć.';

  @override
  String get passphrase => 'Fraza hasła';

  @override
  String get confirmPassphrase => 'Potwierdź frazę hasła';

  @override
  String get passphraseMismatch => 'Frazy hasła nie są zgodne.';

  @override
  String get archive => 'Archiwum';

  @override
  String get archiveEmpty => 'Brak zarchiwizowanych elementów';

  @override
  String get allArchivedTitle => 'Wszystkie elementy są zarchiwizowane';

  @override
  String get restore => 'Przywróć';

  @override
  String get permanentDelete => 'Usuń trwale';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Trwale usunąć \"$listTitle\"? Tej operacji nie można cofnąć.';
  }

  @override
  String listProgress(int completed, int total) {
    return 'Ukończono $completed z $total';
  }

  @override
  String get onboardingTitle1 => 'Witamy w Pandoo';

  @override
  String get onboardingBody1 =>
      'Darmowa i prywatna aplikacja do list zadań. Bez konta i bez chmury.';

  @override
  String get onboardingTitle2 => 'Twoje listy pozostają na tym urządzeniu';

  @override
  String get onboardingBody2 =>
      'Wszystko jest przechowywane lokalnie. Wyeksportuj kopię zapasową, kiedy chcesz.';

  @override
  String get onboardingTitle3 => 'Szybko znajduj rzeczy';

  @override
  String get onboardingBody3 =>
      'Organizuj za pomocą list i tagów. Przypnij listę, aby została na górze.';

  @override
  String get onboardingNext => 'Dalej';

  @override
  String get onboardingStart => 'Rozpocznij';

  @override
  String get onboardingSample => 'Zacznij od listy przykładowej';

  @override
  String get onboardingSkip => 'Pomiń';

  @override
  String get onboardingSwipeHint => 'Przesuń, aby zobaczyć więcej';

  @override
  String get sampleListName => 'Zakupy';

  @override
  String get sampleItemMilk => 'Mleko';

  @override
  String get sampleItemEggs => 'Jajka';

  @override
  String get sampleItemBread => 'Chleb';

  @override
  String get sampleListAdded => 'Dodano listę przykładową';

  @override
  String get emptyHomeTitle => 'Jeszcze brak list';

  @override
  String get emptyHomeBody => 'Utwórz listę, aby zacząć.';

  @override
  String get emptyHomeCta => 'Utwórz listę';

  @override
  String get emptyListTitle => 'Jeszcze nic tu nie ma';

  @override
  String get emptyListCta => 'Dodaj element';

  @override
  String get noResultsTitle => 'Brak wyników';

  @override
  String noResultsMessage(Object query) {
    return 'Brak elementów pasujących do \"$query\"';
  }

  @override
  String get clearSearch => 'Wyczyść wyszukiwanie';

  @override
  String get dueDate => 'Termin';

  @override
  String get dueTime => 'Godzina terminu';

  @override
  String get clearDueDate => 'Wyczyść termin';

  @override
  String get sortByDueDate => 'Sortuj według terminu';

  @override
  String get showArchived => 'Pokaż zarchiwizowane';

  @override
  String get accentGreen => 'Zielony';

  @override
  String get accentBlue => 'Niebieski';

  @override
  String get accentPurple => 'Fioletowy';

  @override
  String get accentOrange => 'Pomarańczowy';

  @override
  String get priority => 'Priorytet';

  @override
  String get priorityNone => 'Brak';

  @override
  String get priorityLow => 'Niski';

  @override
  String get priorityMedium => 'Średni';

  @override
  String get priorityHigh => 'Wysoki';

  @override
  String get sortByPriority => 'Sortuj według priorytetu';

  @override
  String get note => 'Notatka';

  @override
  String get searchIncludeNotes => 'Szukaj w notatkach';

  @override
  String get dragToReorder => 'Przeciągnij, aby zmienić kolejność';

  @override
  String get tags => 'Tagi';

  @override
  String get addTagsHint => 'Dodaj tagi oddzielone przecinkami';

  @override
  String get noTagsYet => 'Nie ma jeszcze tagów';

  @override
  String get notificationPermissionTitle => 'Włącz przypomnienia o terminach';

  @override
  String get notificationPermissionMessage =>
      'Pandoo może przypomnieć, gdy nadejdzie czas elementu z godziną. Przypomnienia pozostają na tym urządzeniu.';

  @override
  String get notificationPermissionAction => 'Włącz powiadomienia';

  @override
  String get agendaTitle => 'Dzisiaj i nadchodzące';

  @override
  String get todayTab => 'Dzisiaj';

  @override
  String get upcomingTab => 'Nadchodzące';

  @override
  String get nothingDueToday => 'Nic na dzisiaj';

  @override
  String get noUpcomingItems => 'Brak nadchodzących elementów';

  @override
  String get quickAddTitle => 'Szybkie dodawanie';

  @override
  String get quickAddHint => 'Zadanie, np. jutro 17:00';

  @override
  String get quickAddList => 'Lista';

  @override
  String get quickAddNoDate => 'Bez daty';

  @override
  String get quickAddSave => 'Dodaj';

  @override
  String get customizeList => 'Dostosuj listę';

  @override
  String get listIcon => 'Ikona';

  @override
  String get listColor => 'Kolor';

  @override
  String get listDefault => 'Domyślny';

  @override
  String get save => 'Zapisz';

  @override
  String get addSubtask => 'Dodaj podzadanie';

  @override
  String get completeSubtasksTitle => 'Ukończyć podzadania?';

  @override
  String get completeSubtasksAll => 'Ukończ podzadania';

  @override
  String get completeOnlyItem => 'Tylko ten element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podzadań również zostanie usuniętych.',
      one: '1 podzadanie również zostanie usunięte.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Widget na ekranie głównym';

  @override
  String get widgetSourceLabel => 'Widget pokazuje';

  @override
  String get widgetSourceHint =>
      'Widget aktualizuje się, gdy Pandoo zostanie otwarte lub gdy zmienią się Twoje listy.';

  @override
  String get repeat => 'Powtarzaj';

  @override
  String get repeatEvery => 'Co';

  @override
  String get repeatDaily => 'Codziennie';

  @override
  String get repeatWeekly => 'Co tydzień';

  @override
  String get repeatMonthly => 'Co miesiąc';

  @override
  String get repeatYearly => 'Co rok';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count dnia',
      many: 'Co $count dni',
      few: 'Co $count dni',
      one: 'Co dzień',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count tygodnia',
      many: 'Co $count tygodni',
      few: 'Co $count tygodnie',
      one: 'Co tydzień',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count miesiąca',
      many: 'Co $count miesięcy',
      few: 'Co $count miesiące',
      one: 'Co miesiąc',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Co $count roku',
      many: 'Co $count lat',
      few: 'Co $count lata',
      one: 'Co rok',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Co nowego';

  @override
  String get copyLink => 'Kopiuj link';

  @override
  String get linkCopied => 'Skopiowano link';

  @override
  String get linkCopyFailed => 'Nie udało się skopiować linku';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
