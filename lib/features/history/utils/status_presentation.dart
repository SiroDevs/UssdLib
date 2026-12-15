// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../../../core/theme/theme_colors.dart';
import '../../../data/models/ussd/ussd_history.dart';
import '../../../l10n/l10n.dart';

// Localized label for a session outcome
String statusLabel(BuildContext context, UssdStatus status) {
  final l10n = context.l10n;
  return switch (status) {
    UssdStatus.completed => l10n.statusCompleted,
    UssdStatus.failed => l10n.statusFailed,
    UssdStatus.cancelled => l10n.statusCancelled,
    UssdStatus.timedOut => l10n.statusTimedOut,
  };
}

IconData statusIcon(UssdStatus status) {
  return switch (status) {
    UssdStatus.completed => Icons.check_circle_rounded,
    UssdStatus.failed => Icons.error_rounded,
    UssdStatus.cancelled => Icons.cancel_rounded,
    UssdStatus.timedOut => Icons.timer_off_rounded,
  };
}

Color statusColor(BuildContext context, UssdStatus status) {
  final colors = context.colors;
  return switch (status) {
    UssdStatus.completed => colors.success,
    UssdStatus.failed => colors.error,
    UssdStatus.cancelled => colors.textMuted,
    UssdStatus.timedOut => colors.warning,
  };
}
