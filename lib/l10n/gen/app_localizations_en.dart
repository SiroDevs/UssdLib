// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'UssdLib';

  @override
  String get navHome => 'Home';

  @override
  String get navCodes => 'Codes';

  @override
  String get navSettings => 'Settings';

  @override
  String get favorites => 'Favorites';

  @override
  String get savedCodes => 'Saved codes';

  @override
  String get history => 'History';

  @override
  String get newSession => 'New session';

  @override
  String get dial => 'Dial';

  @override
  String get send => 'Send';

  @override
  String get noFavoritesTitle => 'No favorites yet';

  @override
  String get noFavoritesMessage => 'Star a code to keep it one tap away.';

  @override
  String get addFavorite => 'Add favorite';

  @override
  String get noHistoryTitle => 'No sessions yet';

  @override
  String get noHistoryMessage => 'Your recent USSD sessions will appear here.';

  @override
  String get noCodesTitle => 'No saved codes';

  @override
  String get noCodesMessage => 'Add a code to get started.';

  @override
  String get addCode => 'Add code';

  @override
  String get editCode => 'Edit code';

  @override
  String get codeNameLabel => 'Name';

  @override
  String get codeValueLabel => 'USSD code';

  @override
  String get codeDescriptionLabel => 'Description (optional)';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get deleteCodeTitle => 'Delete code?';

  @override
  String get deleteCodeMessage =>
      'This removes the saved code from your device.';

  @override
  String get defaultBadge => 'Default';

  @override
  String get favoriteTooltip => 'Toggle favorite';

  @override
  String get duplicateCode => 'That USSD code is already saved.';

  @override
  String get invalidCode => 'Enter a valid USSD code such as *123#.';

  @override
  String get nameRequired => 'Enter a name for this code.';

  @override
  String get restoreDefaults => 'Restore default codes';

  @override
  String get restoreDefaultsDescription =>
      'Bring back the original M-PESA, Offers and Internet codes.';

  @override
  String get defaultsRestored => 'Default codes restored.';

  @override
  String get themeSection => 'Theme';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get fontScaleSection => 'Text size';

  @override
  String get fontScaleHint => 'Pinch anywhere to zoom text.';

  @override
  String get resetFontScale => 'Reset';

  @override
  String get clearHistory => 'Clear history';

  @override
  String get clearHistoryMessage => 'Delete all recorded sessions?';

  @override
  String get statusCompleted => 'Completed';

  @override
  String get statusFailed => 'Failed';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusTimedOut => 'Timed out';

  @override
  String get enterUssdCode => 'Enter a USSD code';

  @override
  String get enterReply => 'Type your reply';

  @override
  String get pasteTooltip => 'Paste';

  @override
  String get contactsTooltip => 'Contacts';

  @override
  String get deleteTooltip => 'Delete';

  @override
  String get keyboardAbc => 'ABC';

  @override
  String get keyboard123 => '123';

  @override
  String get cancelSession => 'End session';

  @override
  String get selectSim => 'Choose a SIM';

  @override
  String simSlot(int slot) {
    return 'SIM $slot';
  }

  @override
  String get permissionRequired =>
      'Phone permission is needed to run USSD codes.';

  @override
  String get grantPermission => 'Open app settings';

  @override
  String get accessibilityTitle => 'Interactive menus';

  @override
  String get accessibilityMessage =>
      'Turn on the UssdLib accessibility service to reply inside USSD menus.';

  @override
  String get accessibilityEnabled => 'Accessibility service is on.';

  @override
  String get openSettings => 'Open settings';

  @override
  String get searchContacts => 'Search contacts';

  @override
  String get noContacts => 'No contacts found.';

  @override
  String get contactsPermissionRequired =>
      'Contacts permission is needed to pick a number.';

  @override
  String get sessionError => 'The session could not be completed.';

  @override
  String get sessionStarting => 'Connecting…';

  @override
  String get startupFailure =>
      'UssdLib could not start. Please restart the app.';
}
