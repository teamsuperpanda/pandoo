import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_af.dart';
import 'app_localizations_am.dart';
import 'app_localizations_ar.dart';
import 'app_localizations_az.dart';
import 'app_localizations_be.dart';
import 'app_localizations_bg.dart';
import 'app_localizations_bn.dart';
import 'app_localizations_ca.dart';
import 'app_localizations_cs.dart';
import 'app_localizations_da.dart';
import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_et.dart';
import 'app_localizations_eu.dart';
import 'app_localizations_fa.dart';
import 'app_localizations_fi.dart';
import 'app_localizations_fil.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_gl.dart';
import 'app_localizations_gu.dart';
import 'app_localizations_he.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_hr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_hy.dart';
import 'app_localizations_id.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ka.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_kn.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_lt.dart';
import 'app_localizations_lv.dart';
import 'app_localizations_mk.dart';
import 'app_localizations_ml.dart';
import 'app_localizations_mn.dart';
import 'app_localizations_mr.dart';
import 'app_localizations_ms.dart';
import 'app_localizations_my.dart';
import 'app_localizations_nb.dart';
import 'app_localizations_nl.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_sk.dart';
import 'app_localizations_sl.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_sr.dart';
import 'app_localizations_sv.dart';
import 'app_localizations_ta.dart';
import 'app_localizations_te.dart';
import 'app_localizations_th.dart';
import 'app_localizations_tr.dart';
import 'app_localizations_uk.dart';
import 'app_localizations_ur.dart';
import 'app_localizations_vi.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('af'),
    Locale('am'),
    Locale('ar'),
    Locale('az'),
    Locale('be'),
    Locale('bg'),
    Locale('bn'),
    Locale('ca'),
    Locale('cs'),
    Locale('da'),
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('en', 'AU'),
    Locale('en', 'CA'),
    Locale('en', 'GB'),
    Locale('en', 'IN'),
    Locale('en', 'SG'),
    Locale('en', 'ZA'),
    Locale('es'),
    Locale('es', '419'),
    Locale('et'),
    Locale('eu'),
    Locale('fa'),
    Locale('fi'),
    Locale('fil'),
    Locale('fr'),
    Locale('fr', 'CA'),
    Locale('fr', 'FR'),
    Locale('gl'),
    Locale('gu'),
    Locale('hi'),
    Locale('hr'),
    Locale('hu'),
    Locale('hy'),
    Locale('id'),
    Locale('it'),
    Locale('he'),
    Locale('ja'),
    Locale('ka'),
    Locale('kk'),
    Locale('kn'),
    Locale('ko'),
    Locale('lt'),
    Locale('lv'),
    Locale('mk'),
    Locale('ml'),
    Locale('mn'),
    Locale('mr'),
    Locale('ms'),
    Locale('my'),
    Locale('nb'),
    Locale('nl'),
    Locale('pl'),
    Locale('pt'),
    Locale('pt', 'BR'),
    Locale('pt', 'PT'),
    Locale('ro'),
    Locale('ru'),
    Locale('sk'),
    Locale('sl'),
    Locale('sq'),
    Locale('sr'),
    Locale('sv'),
    Locale('ta'),
    Locale('te'),
    Locale('th'),
    Locale('tr'),
    Locale('uk'),
    Locale('ur'),
    Locale('vi'),
    Locale('zh'),
    Locale('zh', 'CN'),
    Locale('zh', 'HK'),
    Locale('zh', 'TW'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Pandoo'**
  String get appTitle;

  /// No description provided for @renameList.
  ///
  /// In en, this message translates to:
  /// **'Rename List'**
  String get renameList;

  /// No description provided for @listName.
  ///
  /// In en, this message translates to:
  /// **'List Name'**
  String get listName;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @deleteList.
  ///
  /// In en, this message translates to:
  /// **'Delete List'**
  String get deleteList;

  /// No description provided for @deleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{listTitle}\"?'**
  String deleteConfirmation(Object listTitle);

  /// No description provided for @cleanCompleted.
  ///
  /// In en, this message translates to:
  /// **'Clean Completed Items'**
  String get cleanCompleted;

  /// No description provided for @cleanConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Remove all completed items from this list?'**
  String get cleanConfirmation;

  /// No description provided for @clean.
  ///
  /// In en, this message translates to:
  /// **'Clean'**
  String get clean;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No items} =1{1 item} other{{count} items}}'**
  String itemsCount(int count);

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme color'**
  String get theme;

  /// No description provided for @toggleTheme.
  ///
  /// In en, this message translates to:
  /// **'Toggle theme'**
  String get toggleTheme;

  /// No description provided for @system.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get system;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @listExists.
  ///
  /// In en, this message translates to:
  /// **'List Already Exists'**
  String get listExists;

  /// No description provided for @listExistsMessage.
  ///
  /// In en, this message translates to:
  /// **'A list named \'{name}\' already exists'**
  String listExistsMessage(Object name);

  /// No description provided for @addNewList.
  ///
  /// In en, this message translates to:
  /// **'Add new list...'**
  String get addNewList;

  /// No description provided for @addNewItem.
  ///
  /// In en, this message translates to:
  /// **'Add new item...'**
  String get addNewItem;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @nameCannotBeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Name cannot be empty'**
  String get nameCannotBeEmpty;

  /// No description provided for @pin.
  ///
  /// In en, this message translates to:
  /// **'Pin'**
  String get pin;

  /// No description provided for @unpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get unpin;

  /// No description provided for @animateAddButton.
  ///
  /// In en, this message translates to:
  /// **'Animation'**
  String get animateAddButton;

  /// No description provided for @hapticFeedback.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get hapticFeedback;

  /// No description provided for @searchItems.
  ///
  /// In en, this message translates to:
  /// **'Search items...'**
  String get searchItems;

  /// No description provided for @completedItemLabel.
  ///
  /// In en, this message translates to:
  /// **'Completed: {title}'**
  String completedItemLabel(Object title);

  /// No description provided for @incompleteItemLabel.
  ///
  /// In en, this message translates to:
  /// **'Incomplete: {title}'**
  String incompleteItemLabel(Object title);

  /// No description provided for @reorderList.
  ///
  /// In en, this message translates to:
  /// **'Reorder list'**
  String get reorderList;

  /// No description provided for @pinnedList.
  ///
  /// In en, this message translates to:
  /// **'Pinned list'**
  String get pinnedList;

  /// No description provided for @moreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get moreOptions;

  /// No description provided for @pinnedBoundaryMessage.
  ///
  /// In en, this message translates to:
  /// **'Pinned lists stay at the top. Use the menu to pin or unpin.'**
  String get pinnedBoundaryMessage;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @versionLabel.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionLabel(Object version);

  /// No description provided for @builtBy.
  ///
  /// In en, this message translates to:
  /// **'Built by Team Super Panda'**
  String get builtBy;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @privacyStatement.
  ///
  /// In en, this message translates to:
  /// **'Pandoo stores everything on your device. There are no accounts, no network requests and no telemetry. Your data never leaves the device.'**
  String get privacyStatement;

  /// No description provided for @thirdPartyLicenses.
  ///
  /// In en, this message translates to:
  /// **'Third-party licenses'**
  String get thirdPartyLicenses;

  /// No description provided for @sourceCode.
  ///
  /// In en, this message translates to:
  /// **'Source code'**
  String get sourceCode;

  /// No description provided for @license.
  ///
  /// In en, this message translates to:
  /// **'License'**
  String get license;

  /// No description provided for @mitLicense.
  ///
  /// In en, this message translates to:
  /// **'MIT License'**
  String get mitLicense;

  /// No description provided for @settingsErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not save setting'**
  String get settingsErrorTitle;

  /// No description provided for @settingsErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'The change was reverted. Try again.'**
  String get settingsErrorMessage;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @itemDeleted.
  ///
  /// In en, this message translates to:
  /// **'Item deleted'**
  String get itemDeleted;

  /// No description provided for @completedItemsRemoved.
  ///
  /// In en, this message translates to:
  /// **'Completed items removed'**
  String get completedItemsRemoved;

  /// No description provided for @listDeleted.
  ///
  /// In en, this message translates to:
  /// **'List deleted'**
  String get listDeleted;

  /// No description provided for @storageErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not save'**
  String get storageErrorTitle;

  /// No description provided for @storageErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'The change could not be saved. Try again.'**
  String get storageErrorMessage;

  /// No description provided for @startupErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Local storage could not be opened'**
  String get startupErrorTitle;

  /// No description provided for @startupErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Your data is still on this device. Retry first. If retrying keeps failing, copy the diagnostics or reset local data as a last resort.'**
  String get startupErrorMessage;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @copyDiagnostics.
  ///
  /// In en, this message translates to:
  /// **'Copy diagnostics'**
  String get copyDiagnostics;

  /// No description provided for @diagnosticsCopied.
  ///
  /// In en, this message translates to:
  /// **'Diagnostics copied'**
  String get diagnosticsCopied;

  /// No description provided for @resetLocalData.
  ///
  /// In en, this message translates to:
  /// **'Reset local data'**
  String get resetLocalData;

  /// No description provided for @resetConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset local data?'**
  String get resetConfirmTitle;

  /// No description provided for @resetConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'This deletes every list and setting on this device and cannot be undone. Copy the diagnostics first if you want help recovering the data.'**
  String get resetConfirmMessage;

  /// No description provided for @nameTooLong.
  ///
  /// In en, this message translates to:
  /// **'Name must be 80 characters or fewer'**
  String get nameTooLong;

  /// No description provided for @unreadableRecords.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item could not be read} other{{count} items could not be read}}'**
  String unreadableRecords(int count);

  /// No description provided for @unreadableBox.
  ///
  /// In en, this message translates to:
  /// **'The whole data file could not be read'**
  String get unreadableBox;

  /// No description provided for @exportRawData.
  ///
  /// In en, this message translates to:
  /// **'Export raw data'**
  String get exportRawData;

  /// No description provided for @rawDataSaved.
  ///
  /// In en, this message translates to:
  /// **'Raw data saved to {path}'**
  String rawDataSaved(String path);

  /// No description provided for @rawDataExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the raw data. Try again.'**
  String get rawDataExportFailed;

  /// No description provided for @deepLinkNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Could not open link'**
  String get deepLinkNotFoundTitle;

  /// No description provided for @deepLinkListNotFound.
  ///
  /// In en, this message translates to:
  /// **'No list named \"{name}\"'**
  String deepLinkListNotFound(Object name);

  /// No description provided for @deepLinkItemNotFound.
  ///
  /// In en, this message translates to:
  /// **'That item is no longer in \"{name}\"'**
  String deepLinkItemNotFound(Object name);

  /// No description provided for @deepLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'That is not a Pandoo link'**
  String get deepLinkInvalid;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @storageUsed.
  ///
  /// In en, this message translates to:
  /// **'Storage used'**
  String get storageUsed;

  /// No description provided for @exportBackup.
  ///
  /// In en, this message translates to:
  /// **'Export backup'**
  String get exportBackup;

  /// No description provided for @backupSavedTitle.
  ///
  /// In en, this message translates to:
  /// **'Backup saved'**
  String get backupSavedTitle;

  /// No description provided for @backupSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}'**
  String backupSavedMessage(Object path);

  /// No description provided for @backupFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'The backup could not be written. Try again.'**
  String get backupFailedMessage;

  /// No description provided for @importBackup.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get importBackup;

  /// No description provided for @importPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Import backup'**
  String get importPreviewTitle;

  /// No description provided for @importPreviewMessage.
  ///
  /// In en, this message translates to:
  /// **'This backup has {lists} lists and {items} items.\n{newLists} lists are new and {replacedLists} already exist.\n{newItems} items are new and {replacedItems} already exist.'**
  String importPreviewMessage(
    Object lists,
    Object items,
    Object newLists,
    Object replacedLists,
    Object newItems,
    Object replacedItems,
  );

  /// No description provided for @importReplaceHint.
  ///
  /// In en, this message translates to:
  /// **'Replace deletes every current list. A backup is saved first.'**
  String get importReplaceHint;

  /// No description provided for @importMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get importMerge;

  /// No description provided for @importReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace all'**
  String get importReplace;

  /// No description provided for @importCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Import complete'**
  String get importCompleteTitle;

  /// No description provided for @importCompleteMessage.
  ///
  /// In en, this message translates to:
  /// **'Imported {lists} lists and {items} items.'**
  String importCompleteMessage(Object lists, Object items);

  /// No description provided for @importFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Import failed'**
  String get importFailedTitle;

  /// No description provided for @importFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'The backup could not be imported. Your lists were not changed. Try again.'**
  String get importFailedMessage;

  /// No description provided for @importRestoreFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'The import failed and your previous lists could not be restored. Import the backup Pandoo saved before this import.'**
  String get importRestoreFailedMessage;

  /// No description provided for @exportCalendar.
  ///
  /// In en, this message translates to:
  /// **'Export calendar'**
  String get exportCalendar;

  /// No description provided for @exportCsv.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsv;

  /// No description provided for @csvFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'The file could not be written. Try again.'**
  String get csvFailedMessage;

  /// No description provided for @csvShareFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'The file could not be shared. Try again.'**
  String get csvShareFailedMessage;

  /// No description provided for @encryptExport.
  ///
  /// In en, this message translates to:
  /// **'Encrypt export'**
  String get encryptExport;

  /// No description provided for @encryptExportWarning.
  ///
  /// In en, this message translates to:
  /// **'There is no way to recover a lost passphrase. If you forget it, the backup cannot be opened.'**
  String get encryptExportWarning;

  /// No description provided for @passphrase.
  ///
  /// In en, this message translates to:
  /// **'Passphrase'**
  String get passphrase;

  /// No description provided for @confirmPassphrase.
  ///
  /// In en, this message translates to:
  /// **'Confirm passphrase'**
  String get confirmPassphrase;

  /// No description provided for @passphraseMismatch.
  ///
  /// In en, this message translates to:
  /// **'Passphrases do not match.'**
  String get passphraseMismatch;

  /// No description provided for @archive.
  ///
  /// In en, this message translates to:
  /// **'Archive'**
  String get archive;

  /// No description provided for @archiveEmpty.
  ///
  /// In en, this message translates to:
  /// **'No archived items'**
  String get archiveEmpty;

  /// No description provided for @allArchivedTitle.
  ///
  /// In en, this message translates to:
  /// **'All items archived'**
  String get allArchivedTitle;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @permanentDelete.
  ///
  /// In en, this message translates to:
  /// **'Permanently Delete'**
  String get permanentDelete;

  /// No description provided for @permanentDeleteConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete \"{listTitle}\"? This cannot be undone.'**
  String permanentDeleteConfirmation(Object listTitle);

  /// No description provided for @listProgress.
  ///
  /// In en, this message translates to:
  /// **'{completed} of {total} completed'**
  String listProgress(int completed, int total);

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Pandoo'**
  String get onboardingTitle1;

  /// No description provided for @onboardingBody1.
  ///
  /// In en, this message translates to:
  /// **'A free, private to-do list app. No account and no cloud.'**
  String get onboardingBody1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'Your lists stay on this device'**
  String get onboardingTitle2;

  /// No description provided for @onboardingBody2.
  ///
  /// In en, this message translates to:
  /// **'Everything is stored locally. Export a backup whenever you want.'**
  String get onboardingBody2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Find things fast'**
  String get onboardingTitle3;

  /// No description provided for @onboardingBody3.
  ///
  /// In en, this message translates to:
  /// **'Organise with lists and tags. Pin a list to keep it at the top.'**
  String get onboardingBody3;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingStart;

  /// No description provided for @onboardingSample.
  ///
  /// In en, this message translates to:
  /// **'Start with a sample list'**
  String get onboardingSample;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingSwipeHint.
  ///
  /// In en, this message translates to:
  /// **'Swipe to see more'**
  String get onboardingSwipeHint;

  /// No description provided for @sampleListName.
  ///
  /// In en, this message translates to:
  /// **'Groceries'**
  String get sampleListName;

  /// No description provided for @sampleItemMilk.
  ///
  /// In en, this message translates to:
  /// **'Milk'**
  String get sampleItemMilk;

  /// No description provided for @sampleItemEggs.
  ///
  /// In en, this message translates to:
  /// **'Eggs'**
  String get sampleItemEggs;

  /// No description provided for @sampleItemBread.
  ///
  /// In en, this message translates to:
  /// **'Bread'**
  String get sampleItemBread;

  /// No description provided for @sampleListAdded.
  ///
  /// In en, this message translates to:
  /// **'Sample list added'**
  String get sampleListAdded;

  /// No description provided for @emptyHomeTitle.
  ///
  /// In en, this message translates to:
  /// **'No lists yet'**
  String get emptyHomeTitle;

  /// No description provided for @emptyHomeBody.
  ///
  /// In en, this message translates to:
  /// **'Create a list to get started.'**
  String get emptyHomeBody;

  /// No description provided for @emptyHomeCta.
  ///
  /// In en, this message translates to:
  /// **'Create a list'**
  String get emptyHomeCta;

  /// No description provided for @emptyListTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get emptyListTitle;

  /// No description provided for @emptyListCta.
  ///
  /// In en, this message translates to:
  /// **'Add an item'**
  String get emptyListCta;

  /// No description provided for @noResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get noResultsTitle;

  /// No description provided for @noResultsMessage.
  ///
  /// In en, this message translates to:
  /// **'No items match \"{query}\"'**
  String noResultsMessage(Object query);

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @dueDate.
  ///
  /// In en, this message translates to:
  /// **'Due date'**
  String get dueDate;

  /// No description provided for @dueTime.
  ///
  /// In en, this message translates to:
  /// **'Due time'**
  String get dueTime;

  /// No description provided for @clearDueDate.
  ///
  /// In en, this message translates to:
  /// **'Clear due date'**
  String get clearDueDate;

  /// No description provided for @sortByDueDate.
  ///
  /// In en, this message translates to:
  /// **'Sort by due date'**
  String get sortByDueDate;

  /// No description provided for @showArchived.
  ///
  /// In en, this message translates to:
  /// **'Show archived'**
  String get showArchived;

  /// No description provided for @accentGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get accentGreen;

  /// No description provided for @accentBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get accentBlue;

  /// No description provided for @accentPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get accentPurple;

  /// No description provided for @accentOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get accentOrange;

  /// No description provided for @priority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get priority;

  /// No description provided for @priorityNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get priorityNone;

  /// No description provided for @priorityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get priorityLow;

  /// No description provided for @priorityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get priorityMedium;

  /// No description provided for @priorityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get priorityHigh;

  /// No description provided for @sortByPriority.
  ///
  /// In en, this message translates to:
  /// **'Sort by priority'**
  String get sortByPriority;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @searchIncludeNotes.
  ///
  /// In en, this message translates to:
  /// **'Search notes'**
  String get searchIncludeNotes;

  /// No description provided for @dragToReorder.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder'**
  String get dragToReorder;

  /// No description provided for @tags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tags;

  /// No description provided for @addTagsHint.
  ///
  /// In en, this message translates to:
  /// **'Add tags, separated by commas'**
  String get addTagsHint;

  /// No description provided for @noTagsYet.
  ///
  /// In en, this message translates to:
  /// **'No tags yet'**
  String get noTagsYet;

  /// No description provided for @notificationPermissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on due date reminders'**
  String get notificationPermissionTitle;

  /// No description provided for @notificationPermissionMessage.
  ///
  /// In en, this message translates to:
  /// **'Pandoo can remind you when an item with a due time is due. Reminders stay on this device.'**
  String get notificationPermissionMessage;

  /// No description provided for @notificationPermissionAction.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications'**
  String get notificationPermissionAction;

  /// No description provided for @agendaTitle.
  ///
  /// In en, this message translates to:
  /// **'Today and upcoming'**
  String get agendaTitle;

  /// No description provided for @todayTab.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get todayTab;

  /// No description provided for @upcomingTab.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcomingTab;

  /// No description provided for @nothingDueToday.
  ///
  /// In en, this message translates to:
  /// **'Nothing due today'**
  String get nothingDueToday;

  /// No description provided for @noUpcomingItems.
  ///
  /// In en, this message translates to:
  /// **'No upcoming items'**
  String get noUpcomingItems;

  /// No description provided for @quickAddTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick add'**
  String get quickAddTitle;

  /// No description provided for @quickAddHint.
  ///
  /// In en, this message translates to:
  /// **'Task, e.g. tomorrow 5pm'**
  String get quickAddHint;

  /// No description provided for @quickAddList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get quickAddList;

  /// No description provided for @quickAddNoDate.
  ///
  /// In en, this message translates to:
  /// **'No date'**
  String get quickAddNoDate;

  /// No description provided for @quickAddSave.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get quickAddSave;

  /// No description provided for @customizeList.
  ///
  /// In en, this message translates to:
  /// **'Customize list'**
  String get customizeList;

  /// No description provided for @listIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get listIcon;

  /// No description provided for @listColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get listColor;

  /// No description provided for @listDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get listDefault;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @addSubtask.
  ///
  /// In en, this message translates to:
  /// **'Add subtask'**
  String get addSubtask;

  /// No description provided for @completeSubtasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Complete subtasks?'**
  String get completeSubtasksTitle;

  /// No description provided for @completeSubtasksAll.
  ///
  /// In en, this message translates to:
  /// **'Complete subtasks'**
  String get completeSubtasksAll;

  /// No description provided for @completeOnlyItem.
  ///
  /// In en, this message translates to:
  /// **'Only this item'**
  String get completeOnlyItem;

  /// No description provided for @subtasksWillBeDeleted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 subtask will also be deleted.} other{{count} subtasks will also be deleted.}}'**
  String subtasksWillBeDeleted(int count);

  /// No description provided for @widgetSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Home-screen widget'**
  String get widgetSectionTitle;

  /// No description provided for @widgetSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Widget shows'**
  String get widgetSourceLabel;

  /// No description provided for @widgetSourceHint.
  ///
  /// In en, this message translates to:
  /// **'The widget updates when Pandoo opens or your lists change.'**
  String get widgetSourceHint;

  /// No description provided for @repeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get repeat;

  /// No description provided for @repeatEvery.
  ///
  /// In en, this message translates to:
  /// **'Every'**
  String get repeatEvery;

  /// No description provided for @repeatDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get repeatDaily;

  /// No description provided for @repeatWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get repeatWeekly;

  /// No description provided for @repeatMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get repeatMonthly;

  /// No description provided for @repeatYearly.
  ///
  /// In en, this message translates to:
  /// **'Yearly'**
  String get repeatYearly;

  /// No description provided for @repeatEveryDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every day} other{Every {count} days}}'**
  String repeatEveryDays(int count);

  /// No description provided for @repeatEveryWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every week} other{Every {count} weeks}}'**
  String repeatEveryWeeks(int count);

  /// No description provided for @repeatEveryMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every month} other{Every {count} months}}'**
  String repeatEveryMonths(int count);

  /// No description provided for @repeatEveryYears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Every year} other{Every {count} years}}'**
  String repeatEveryYears(int count);

  /// No description provided for @whatsNew.
  ///
  /// In en, this message translates to:
  /// **'What\'s new'**
  String get whatsNew;

  /// No description provided for @copyLink.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get copyLink;

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get linkCopied;

  /// No description provided for @linkCopyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not copy the link'**
  String get linkCopyFailed;

  /// No description provided for @googlePlay.
  ///
  /// In en, this message translates to:
  /// **'Google Play'**
  String get googlePlay;

  /// No description provided for @appStore.
  ///
  /// In en, this message translates to:
  /// **'App Store'**
  String get appStore;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'af',
    'am',
    'ar',
    'az',
    'be',
    'bg',
    'bn',
    'ca',
    'cs',
    'da',
    'de',
    'el',
    'en',
    'es',
    'et',
    'eu',
    'fa',
    'fi',
    'fil',
    'fr',
    'gl',
    'gu',
    'hi',
    'hr',
    'hu',
    'hy',
    'id',
    'it',
    'he',
    'ja',
    'ka',
    'kk',
    'kn',
    'ko',
    'lt',
    'lv',
    'mk',
    'ml',
    'mn',
    'mr',
    'ms',
    'my',
    'nb',
    'nl',
    'pl',
    'pt',
    'ro',
    'ru',
    'sk',
    'sl',
    'sq',
    'sr',
    'sv',
    'ta',
    'te',
    'th',
    'tr',
    'uk',
    'ur',
    'vi',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when language+country codes are specified.
  switch (locale.languageCode) {
    case 'en':
      {
        switch (locale.countryCode) {
          case 'AU':
            return AppLocalizationsEnAu();
          case 'CA':
            return AppLocalizationsEnCa();
          case 'GB':
            return AppLocalizationsEnGb();
          case 'IN':
            return AppLocalizationsEnIn();
          case 'SG':
            return AppLocalizationsEnSg();
          case 'ZA':
            return AppLocalizationsEnZa();
        }
        break;
      }
    case 'es':
      {
        switch (locale.countryCode) {
          case '419':
            return AppLocalizationsEs419();
        }
        break;
      }
    case 'fr':
      {
        switch (locale.countryCode) {
          case 'CA':
            return AppLocalizationsFrCa();
          case 'FR':
            return AppLocalizationsFrFr();
        }
        break;
      }
    case 'pt':
      {
        switch (locale.countryCode) {
          case 'BR':
            return AppLocalizationsPtBr();
          case 'PT':
            return AppLocalizationsPtPt();
        }
        break;
      }
    case 'zh':
      {
        switch (locale.countryCode) {
          case 'CN':
            return AppLocalizationsZhCn();
          case 'HK':
            return AppLocalizationsZhHk();
          case 'TW':
            return AppLocalizationsZhTw();
        }
        break;
      }
  }

  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'af':
      return AppLocalizationsAf();
    case 'am':
      return AppLocalizationsAm();
    case 'ar':
      return AppLocalizationsAr();
    case 'az':
      return AppLocalizationsAz();
    case 'be':
      return AppLocalizationsBe();
    case 'bg':
      return AppLocalizationsBg();
    case 'bn':
      return AppLocalizationsBn();
    case 'ca':
      return AppLocalizationsCa();
    case 'cs':
      return AppLocalizationsCs();
    case 'da':
      return AppLocalizationsDa();
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'et':
      return AppLocalizationsEt();
    case 'eu':
      return AppLocalizationsEu();
    case 'fa':
      return AppLocalizationsFa();
    case 'fi':
      return AppLocalizationsFi();
    case 'fil':
      return AppLocalizationsFil();
    case 'fr':
      return AppLocalizationsFr();
    case 'gl':
      return AppLocalizationsGl();
    case 'gu':
      return AppLocalizationsGu();
    case 'hi':
      return AppLocalizationsHi();
    case 'hr':
      return AppLocalizationsHr();
    case 'hu':
      return AppLocalizationsHu();
    case 'hy':
      return AppLocalizationsHy();
    case 'id':
      return AppLocalizationsId();
    case 'it':
      return AppLocalizationsIt();
    case 'he':
      return AppLocalizationsHe();
    case 'ja':
      return AppLocalizationsJa();
    case 'ka':
      return AppLocalizationsKa();
    case 'kk':
      return AppLocalizationsKk();
    case 'kn':
      return AppLocalizationsKn();
    case 'ko':
      return AppLocalizationsKo();
    case 'lt':
      return AppLocalizationsLt();
    case 'lv':
      return AppLocalizationsLv();
    case 'mk':
      return AppLocalizationsMk();
    case 'ml':
      return AppLocalizationsMl();
    case 'mn':
      return AppLocalizationsMn();
    case 'mr':
      return AppLocalizationsMr();
    case 'ms':
      return AppLocalizationsMs();
    case 'my':
      return AppLocalizationsMy();
    case 'nb':
      return AppLocalizationsNb();
    case 'nl':
      return AppLocalizationsNl();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'sk':
      return AppLocalizationsSk();
    case 'sl':
      return AppLocalizationsSl();
    case 'sq':
      return AppLocalizationsSq();
    case 'sr':
      return AppLocalizationsSr();
    case 'sv':
      return AppLocalizationsSv();
    case 'ta':
      return AppLocalizationsTa();
    case 'te':
      return AppLocalizationsTe();
    case 'th':
      return AppLocalizationsTh();
    case 'tr':
      return AppLocalizationsTr();
    case 'uk':
      return AppLocalizationsUk();
    case 'ur':
      return AppLocalizationsUr();
    case 'vi':
      return AppLocalizationsVi();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
