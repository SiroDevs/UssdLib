// Flutter imports:
import 'package:flutter/widgets.dart';

// Project imports:
import 'gen/app_localizations.dart';
import 'gen/app_localizations_en.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

class L10n {
  L10n._();

  static AppLocalizations current = AppLocalizationsEn();
}
