// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Romanian Moldavian Moldovan (`ro`).
class AppLocalizationsRo extends AppLocalizations {
  AppLocalizationsRo([String locale = 'ro']) : super(locale);

  @override
  String get appTitle => 'Pandoo';

  @override
  String get renameList => 'Redenumește Lista';

  @override
  String get listName => 'Numele Listei';

  @override
  String get cancel => 'Anulează';

  @override
  String get rename => 'Redenumește';

  @override
  String get delete => 'Șterge';

  @override
  String get deleteList => 'Șterge Lista';

  @override
  String deleteConfirmation(Object listTitle) {
    return 'Sigur doriți să ștergeți \"$listTitle\"?';
  }

  @override
  String get cleanCompleted => 'Curăță Elementele Completate';

  @override
  String get cleanConfirmation =>
      'Eliminați toate elementele completate din această listă?';

  @override
  String get clean => 'Curăță';

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elemente',
      one: '1 element',
      zero: 'Niciun element',
    );
    return '$_temp0';
  }

  @override
  String get settings => 'Setări';

  @override
  String get theme => 'Temă';

  @override
  String get toggleTheme => 'Schimbă tema';

  @override
  String get system => 'Sistem';

  @override
  String get light => 'Luminos';

  @override
  String get dark => 'Întunecat';

  @override
  String get close => 'Închide';

  @override
  String get listExists => 'Lista Există Deja';

  @override
  String listExistsMessage(Object name) {
    return '\'$name\' există deja';
  }

  @override
  String get addNewList => 'Adaugă listă nouă...';

  @override
  String get addNewItem => 'Adaugă element nou...';

  @override
  String get language => 'Limbă';

  @override
  String get nameCannotBeEmpty => 'Numele nu poate fi gol';

  @override
  String get pin => 'Fixează';

  @override
  String get unpin => 'Anulează fixarea';

  @override
  String get animateAddButton => 'Animație';

  @override
  String get hapticFeedback => 'Feedback haptic';

  @override
  String get searchItems => 'Caută elemente...';

  @override
  String completedItemLabel(Object title) {
    return 'Finalizat: $title';
  }

  @override
  String incompleteItemLabel(Object title) {
    return 'Nefinalizat: $title';
  }

  @override
  String get reorderList => 'Reordonează lista';

  @override
  String get pinnedList => 'Listă fixată';

  @override
  String get moreOptions => 'Mai multe opțiuni';

  @override
  String get pinnedBoundaryMessage =>
      'Listele fixate rămân în partea de sus. Folosește meniul pentru a le fixa sau a le anula.';

  @override
  String get about => 'Despre';

  @override
  String versionLabel(Object version) {
    return 'Versiunea $version';
  }

  @override
  String get builtBy => 'Creat de Team Super Panda';

  @override
  String get privacy => 'Confidențialitate';

  @override
  String get privacyStatement =>
      'Pandoo stochează totul pe dispozitivul tău. Nu există conturi, cereri de rețea sau telemetrie. Datele tale nu părăsesc niciodată dispozitivul.';

  @override
  String get thirdPartyLicenses => 'Licențe ale terților';

  @override
  String get sourceCode => 'Cod sursă';

  @override
  String get license => 'Licență';

  @override
  String get mitLicense => 'Licență MIT';

  @override
  String get settingsErrorTitle => 'Setarea nu a putut fi salvată';

  @override
  String get settingsErrorMessage =>
      'Modificarea a fost anulată. Încearcă din nou.';

  @override
  String get undo => 'Anulează';

  @override
  String get itemDeleted => 'Element șters';

  @override
  String get completedItemsRemoved => 'Elementele completate au fost eliminate';

  @override
  String get listDeleted => 'Listă ștearsă';

  @override
  String get storageErrorTitle => 'Nu s-a putut salva';

  @override
  String get storageErrorMessage =>
      'Modificarea nu a putut fi salvată. Încearcă din nou.';

  @override
  String get startupErrorTitle => 'Stocarea locală nu a putut fi deschisă';

  @override
  String get startupErrorMessage =>
      'Datele tale sunt încă pe acest dispozitiv. Încearcă din nou mai întâi. Dacă continuă să eșueze, copiază diagnosticile sau resetează datele locale ca ultimă soluție.';

  @override
  String get retry => 'Reîncearcă';

  @override
  String get copyDiagnostics => 'Copiază diagnosticile';

  @override
  String get diagnosticsCopied => 'Diagnosticile au fost copiate';

  @override
  String get resetLocalData => 'Resetează datele locale';

  @override
  String get resetConfirmTitle => 'Resetezi datele locale?';

  @override
  String get resetConfirmMessage =>
      'Aceasta șterge toate listele și setările de pe acest dispozitiv și nu poate fi anulată. Copiază mai întâi diagnosticile dacă vrei ajutor pentru recuperarea datelor.';

  @override
  String get nameTooLong => 'Numele trebuie să aibă cel mult 80 de caractere';

  @override
  String unreadableRecords(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count elemente nu au putut fi citite',
      one: '1 element nu a putut fi citit',
    );
    return '$_temp0';
  }

  @override
  String get unreadableBox => 'Tot fișierul de date nu a putut fi citit';

  @override
  String get exportRawData => 'Exportă datele brute';

  @override
  String rawDataSaved(String path) {
    return 'Datele brute au fost salvate în $path';
  }

  @override
  String get rawDataExportFailed =>
      'Datele brute nu au putut fi salvate. Încearcă din nou.';

  @override
  String get deepLinkNotFoundTitle => 'Linkul nu a putut fi deschis';

  @override
  String deepLinkListNotFound(Object name) {
    return 'Nu există nicio listă numită \"$name\"';
  }

  @override
  String deepLinkItemNotFound(Object name) {
    return 'Acest element nu mai este în \"$name\"';
  }

  @override
  String get deepLinkInvalid => 'Acesta nu este un link Pandoo';

  @override
  String get backup => 'Copie de rezervă';

  @override
  String get storageUsed => 'Spațiu de stocare folosit';

  @override
  String get exportBackup => 'Exportă copia de siguranță';

  @override
  String get backupSavedTitle => 'Copie de siguranță salvată';

  @override
  String backupSavedMessage(Object path) {
    return 'Salvat în $path';
  }

  @override
  String get backupFailedMessage =>
      'Copia de siguranță nu a putut fi scrisă. Încearcă din nou.';

  @override
  String get importBackup => 'Importă copie de siguranță';

  @override
  String get importPreviewTitle => 'Importă copie de siguranță';

  @override
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  ) {
    return 'Această copie de siguranță are $lists liste și $items elemente.\n$newLists liste sunt noi și $replacedLists există deja.\n$newItems elemente sunt noi și $replacedItems există deja.';
  }

  @override
  String get importReplaceHint =>
      'Înlocuirea șterge toate listele curente. Mai întâi se salvează o copie de siguranță.';

  @override
  String get importMerge => 'Îmbină';

  @override
  String get importReplace => 'Înlocuiește tot';

  @override
  String get importCompleteTitle => 'Import finalizat';

  @override
  String importCompleteMessage(Object lists, Object items) {
    return 'S-au importat $lists liste și $items elemente.';
  }

  @override
  String get importFailedTitle => 'Importul a eșuat';

  @override
  String get importFailedMessage =>
      'Copia de siguranță nu a putut fi importată. Listele tale nu au fost modificate. Încearcă din nou.';

  @override
  String get importRestoreFailedMessage =>
      'Importul a eșuat și listele anterioare nu au putut fi restaurate. Importă copia de siguranță pe care Pandoo a salvat-o înainte de acest import.';

  @override
  String get exportCalendar => 'Exportă calendarul';

  @override
  String get exportCsv => 'Exportă CSV';

  @override
  String get csvFailedMessage =>
      'Fișierul nu a putut fi scris. Încearcă din nou.';

  @override
  String get csvShareFailedMessage =>
      'Fișierul nu a putut fi partajat. Încearcă din nou.';

  @override
  String get encryptExport => 'Criptează copia de rezervă';

  @override
  String get encryptExportWarning =>
      'Nu există nicio modalitate de a recupera o frază de acces pierdută. Dacă o uitați, copia de rezervă nu va putea fi deschisă.';

  @override
  String get passphrase => 'Frază de acces';

  @override
  String get confirmPassphrase => 'Confirmați fraza de acces';

  @override
  String get passphraseMismatch => 'Frazele de acces nu coincid.';

  @override
  String get archive => 'Arhivă';

  @override
  String get archiveEmpty => 'Niciun element arhivat';

  @override
  String get allArchivedTitle => 'Toate elementele sunt arhivate';

  @override
  String get restore => 'Restabilește';

  @override
  String get permanentDelete => 'Șterge definitiv';

  @override
  String permanentDeleteConfirmation(Object listTitle) {
    return 'Ștergi definitiv \"$listTitle\"? Această acțiune nu poate fi anulată.';
  }

  @override
  String listProgress(int completed, int total) {
    return '$completed din $total finalizate';
  }

  @override
  String get onboardingTitle1 => 'Bine ați venit în Pandoo';

  @override
  String get onboardingBody1 =>
      'O aplicație gratuită și privată pentru liste de sarcini. Fără cont și fără cloud.';

  @override
  String get onboardingTitle2 => 'Listele tale rămân pe acest dispozitiv';

  @override
  String get onboardingBody2 =>
      'Totul este stocat local. Exportă o copie de rezervă când vrei.';

  @override
  String get onboardingTitle3 => 'Găsește lucrurile repede';

  @override
  String get onboardingBody3 =>
      'Organizează cu liste și etichete. Fixează o listă ca să rămână sus.';

  @override
  String get onboardingNext => 'Următorul';

  @override
  String get onboardingStart => 'Începe';

  @override
  String get onboardingSample => 'Începeți cu o listă exemplu';

  @override
  String get onboardingSkip => 'Omite';

  @override
  String get onboardingSwipeHint => 'Glisează pentru a vedea mai mult';

  @override
  String get sampleListName => 'Cumpărături';

  @override
  String get sampleItemMilk => 'Lapte';

  @override
  String get sampleItemEggs => 'Ouă';

  @override
  String get sampleItemBread => 'Pâine';

  @override
  String get sampleListAdded => 'Lista exemplu a fost adăugată';

  @override
  String get emptyHomeTitle => 'Încă nu există liste';

  @override
  String get emptyHomeBody => 'Creează o listă pentru a începe.';

  @override
  String get emptyHomeCta => 'Creează o listă';

  @override
  String get emptyListTitle => 'Încă nu e nimic aici';

  @override
  String get emptyListCta => 'Adaugă un element';

  @override
  String get noResultsTitle => 'Niciun rezultat';

  @override
  String noResultsMessage(Object query) {
    return 'Niciun element nu corespunde cu \"$query\"';
  }

  @override
  String get clearSearch => 'Șterge căutarea';

  @override
  String get dueDate => 'Data scadenței';

  @override
  String get dueTime => 'Ora scadenței';

  @override
  String get clearDueDate => 'Șterge data scadenței';

  @override
  String get sortByDueDate => 'Sortează după data scadenței';

  @override
  String get showArchived => 'Afișează arhivate';

  @override
  String get accentGreen => 'Verde';

  @override
  String get accentBlue => 'Albastru';

  @override
  String get accentPurple => 'Violet';

  @override
  String get accentOrange => 'Portocaliu';

  @override
  String get priority => 'Prioritate';

  @override
  String get priorityNone => 'Fără';

  @override
  String get priorityLow => 'Scăzută';

  @override
  String get priorityMedium => 'Medie';

  @override
  String get priorityHigh => 'Ridicată';

  @override
  String get sortByPriority => 'Sortează după prioritate';

  @override
  String get note => 'Notă';

  @override
  String get searchIncludeNotes => 'Caută în note';

  @override
  String get dragToReorder => 'Trageți pentru a reordona';

  @override
  String get tags => 'Etichete';

  @override
  String get addTagsHint => 'Adaugă etichete separate prin virgule';

  @override
  String get noTagsYet => 'Încă nu există etichete';

  @override
  String get notificationPermissionTitle =>
      'Activează memento-urile pentru termene';

  @override
  String get notificationPermissionMessage =>
      'Pandoo te poate anunța când sosește ora unui element cu oră. Memento-urile rămân pe acest dispozitiv.';

  @override
  String get notificationPermissionAction => 'Activează notificările';

  @override
  String get agendaTitle => 'Astăzi și următoare';

  @override
  String get todayTab => 'Astăzi';

  @override
  String get upcomingTab => 'Următoare';

  @override
  String get nothingDueToday => 'Nimic pentru astăzi';

  @override
  String get noUpcomingItems => 'Niciun element viitor';

  @override
  String get quickAddTitle => 'Adăugare rapidă';

  @override
  String get quickAddHint => 'Sarcină, ex. mâine 17:00';

  @override
  String get quickAddList => 'Listă';

  @override
  String get quickAddNoDate => 'Fără dată';

  @override
  String get quickAddSave => 'Adaugă';

  @override
  String get customizeList => 'Personalizează lista';

  @override
  String get listIcon => 'Pictogramă';

  @override
  String get listColor => 'Culoare';

  @override
  String get listDefault => 'Implicit';

  @override
  String get save => 'Salvează';

  @override
  String get addSubtask => 'Adaugă o subtask';

  @override
  String get completeSubtasksTitle => 'Finalizezi subtask-urile?';

  @override
  String get completeSubtasksAll => 'Finalizează subtask-urile';

  @override
  String get completeOnlyItem => 'Doar acest element';

  @override
  String subtasksWillBeDeleted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subtask-uri vor fi șterse și ele.',
      one: '1 subtask va fi șters și el.',
    );
    return '$_temp0';
  }

  @override
  String get widgetSectionTitle => 'Widget pentru ecranul principal';

  @override
  String get widgetSourceLabel => 'Widgetul afișează';

  @override
  String get widgetSourceHint =>
      'Widgetul se actualizează când deschizi Pandoo sau când se schimbă listele tale.';

  @override
  String get repeat => 'Repetă';

  @override
  String get repeatEvery => 'La fiecare';

  @override
  String get repeatDaily => 'Zilnic';

  @override
  String get repeatWeekly => 'Săptămânal';

  @override
  String get repeatMonthly => 'Lunar';

  @override
  String get repeatYearly => 'Anual';

  @override
  String repeatEveryDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de zile',
      few: 'La fiecare $count zile',
      one: 'În fiecare zi',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de săptămâni',
      few: 'La fiecare $count săptămâni',
      one: 'În fiecare săptămână',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de luni',
      few: 'La fiecare $count luni',
      one: 'În fiecare lună',
    );
    return '$_temp0';
  }

  @override
  String repeatEveryYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'La fiecare $count de ani',
      few: 'La fiecare $count ani',
      one: 'În fiecare an',
    );
    return '$_temp0';
  }

  @override
  String get whatsNew => 'Ce este nou';

  @override
  String get copyLink => 'Copiază linkul';

  @override
  String get linkCopied => 'Link copiat';

  @override
  String get linkCopyFailed => 'Linkul nu a putut fi copiat';

  @override
  String get googlePlay => 'Google Play';

  @override
  String get appStore => 'App Store';
}
