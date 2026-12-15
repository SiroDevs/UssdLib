import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/app_localizations.dart';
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
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'UssdLib'**
  String get appName;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navCodes.
  ///
  /// In en, this message translates to:
  /// **'Codes'**
  String get navCodes;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @savedCodes.
  ///
  /// In en, this message translates to:
  /// **'Saved codes'**
  String get savedCodes;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @newSession.
  ///
  /// In en, this message translates to:
  /// **'New session'**
  String get newSession;

  /// No description provided for @dial.
  ///
  /// In en, this message translates to:
  /// **'Dial'**
  String get dial;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @noFavoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get noFavoritesTitle;

  /// No description provided for @noFavoritesMessage.
  ///
  /// In en, this message translates to:
  /// **'Star a code to keep it one tap away.'**
  String get noFavoritesMessage;

  /// No description provided for @addFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add favorite'**
  String get addFavorite;

  /// No description provided for @noHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet'**
  String get noHistoryTitle;

  /// No description provided for @noHistoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Your recent USSD sessions will appear here.'**
  String get noHistoryMessage;

  /// No description provided for @noCodesTitle.
  ///
  /// In en, this message translates to:
  /// **'No saved codes'**
  String get noCodesTitle;

  /// No description provided for @noCodesMessage.
  ///
  /// In en, this message translates to:
  /// **'Add a code to get started.'**
  String get noCodesMessage;

  /// No description provided for @addCode.
  ///
  /// In en, this message translates to:
  /// **'Add code'**
  String get addCode;

  /// No description provided for @editCode.
  ///
  /// In en, this message translates to:
  /// **'Edit code'**
  String get editCode;

  /// No description provided for @codeNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get codeNameLabel;

  /// No description provided for @codeValueLabel.
  ///
  /// In en, this message translates to:
  /// **'USSD code'**
  String get codeValueLabel;

  /// No description provided for @codeDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description (optional)'**
  String get codeDescriptionLabel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @deleteCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete code?'**
  String get deleteCodeTitle;

  /// No description provided for @deleteCodeMessage.
  ///
  /// In en, this message translates to:
  /// **'This removes the saved code from your device.'**
  String get deleteCodeMessage;

  /// No description provided for @defaultBadge.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get defaultBadge;

  /// No description provided for @favoriteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Toggle favorite'**
  String get favoriteTooltip;

  /// No description provided for @duplicateCode.
  ///
  /// In en, this message translates to:
  /// **'That USSD code is already saved.'**
  String get duplicateCode;

  /// No description provided for @invalidCode.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid USSD code such as *123#.'**
  String get invalidCode;

  /// No description provided for @nameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name for this code.'**
  String get nameRequired;

  /// No description provided for @restoreDefaults.
  ///
  /// In en, this message translates to:
  /// **'Restore default codes'**
  String get restoreDefaults;

  /// No description provided for @restoreDefaultsDescription.
  ///
  /// In en, this message translates to:
  /// **'Bring back the original M-PESA, Offers and Internet codes.'**
  String get restoreDefaultsDescription;

  /// No description provided for @defaultsRestored.
  ///
  /// In en, this message translates to:
  /// **'Default codes restored.'**
  String get defaultsRestored;

  /// No description provided for @themeSection.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeSection;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @fontScaleSection.
  ///
  /// In en, this message translates to:
  /// **'Text size'**
  String get fontScaleSection;

  /// No description provided for @fontScaleHint.
  ///
  /// In en, this message translates to:
  /// **'Pinch anywhere to zoom text.'**
  String get fontScaleHint;

  /// No description provided for @resetFontScale.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetFontScale;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get clearHistory;

  /// No description provided for @clearHistoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Delete all recorded sessions?'**
  String get clearHistoryMessage;

  /// No description provided for @statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get statusCompleted;

  /// No description provided for @statusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get statusFailed;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusTimedOut.
  ///
  /// In en, this message translates to:
  /// **'Timed out'**
  String get statusTimedOut;

  /// No description provided for @enterUssdCode.
  ///
  /// In en, this message translates to:
  /// **'Enter a USSD code'**
  String get enterUssdCode;

  /// No description provided for @enterReply.
  ///
  /// In en, this message translates to:
  /// **'Type your reply'**
  String get enterReply;

  /// No description provided for @pasteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get pasteTooltip;

  /// No description provided for @contactsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Contacts'**
  String get contactsTooltip;

  /// No description provided for @deleteTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteTooltip;

  /// No description provided for @keyboardAbc.
  ///
  /// In en, this message translates to:
  /// **'ABC'**
  String get keyboardAbc;

  /// No description provided for @keyboard123.
  ///
  /// In en, this message translates to:
  /// **'123'**
  String get keyboard123;

  /// No description provided for @cancelSession.
  ///
  /// In en, this message translates to:
  /// **'End session'**
  String get cancelSession;

  /// No description provided for @selectSim.
  ///
  /// In en, this message translates to:
  /// **'Choose a SIM'**
  String get selectSim;

  /// No description provided for @simSlot.
  ///
  /// In en, this message translates to:
  /// **'SIM {slot}'**
  String simSlot(int slot);

  /// No description provided for @permissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone permission is needed to run USSD codes.'**
  String get permissionRequired;

  /// No description provided for @grantPermission.
  ///
  /// In en, this message translates to:
  /// **'Open app settings'**
  String get grantPermission;

  /// No description provided for @accessibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Interactive menus'**
  String get accessibilityTitle;

  /// No description provided for @accessibilityMessage.
  ///
  /// In en, this message translates to:
  /// **'Turn on the UssdLib accessibility service to reply inside USSD menus.'**
  String get accessibilityMessage;

  /// No description provided for @accessibilityEnabled.
  ///
  /// In en, this message translates to:
  /// **'Accessibility service is on.'**
  String get accessibilityEnabled;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @searchContacts.
  ///
  /// In en, this message translates to:
  /// **'Search contacts'**
  String get searchContacts;

  /// No description provided for @noContacts.
  ///
  /// In en, this message translates to:
  /// **'No contacts found.'**
  String get noContacts;

  /// No description provided for @contactsPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Contacts permission is needed to pick a number.'**
  String get contactsPermissionRequired;

  /// No description provided for @sessionError.
  ///
  /// In en, this message translates to:
  /// **'The session could not be completed.'**
  String get sessionError;

  /// No description provided for @sessionStarting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get sessionStarting;

  /// No description provided for @startupFailure.
  ///
  /// In en, this message translates to:
  /// **'UssdLib could not start. Please restart the app.'**
  String get startupFailure;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
