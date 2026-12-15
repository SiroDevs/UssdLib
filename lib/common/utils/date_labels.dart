// Flutter imports:
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:intl/intl.dart';

// Formats an epoch value for the active locale
String formatTimestamp(BuildContext context, int epochMillis) {
  final locale = Localizations.localeOf(context).toString();
  final date = DateTime.fromMillisecondsSinceEpoch(epochMillis);
  return DateFormat.MMMd(locale).add_jm().format(date);
}
