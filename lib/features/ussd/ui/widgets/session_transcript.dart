// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../../common/utils/exceptions/ussd_error.dart';
import '../../../../common/widgets/action/glass_button.dart';
import '../../../../common/widgets/glass/glass_card.dart';
import '../../../../common/widgets/state/indicators/glass_loading_indicator.dart';
import '../../../../common/widgets/glass/glass_session_bubble.dart';
import '../../../../core/theme/glass_tokens.dart';
import '../../../../domain/repos/permissions_repo.dart';
import '../../../../l10n/l10n.dart';
import '../../../history/utils/status_presentation.dart';
import '../../../settings/cubit/settings_cubit.dart';
import '../../cubit/ussd_cubit.dart';

// Conversation view for the running or finished session
class SessionTranscript extends StatelessWidget {
  const SessionTranscript({super.key});

  Widget _notice(String message, {String? actionLabel, VoidCallback? onAction}) {
    return GlassCard(
      radius: GlassTokens.panelRadius,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(message),
          if (actionLabel != null) ...[
            const SizedBox(height: 10),
            GlassButton(
              horizontalPadding: 18,
              verticalPadding: 10,
              blurEnabled: false,
              onPressed: onAction,
              child: Text(actionLabel),
            ),
          ],
        ],
      ),
    ).padding(vertical: 6);
  }

  List<Widget> _items(BuildContext context, UssdState state, SettingsState settings) {
    final l10n = context.l10n;
    return [
      if (!settings.accessibilityEnabled)
        _notice(
          l10n.accessibilityMessage,
          actionLabel: l10n.openSettings,
          onAction: context.read<SettingsCubit>().openAccessibilitySettings,
        ),
      for (final message in state.messages)
        GlassSessionBubble(text: message.text, fromUser: message.fromUser),
      if (state.status == UssdSessionStatus.dialing) const GlassLoadingIndicator().padding(vertical: 8),
      if (state.error == UssdError.permissionDenied)
        _notice(
          l10n.permissionRequired,
          actionLabel: l10n.grantPermission,
          onAction: PermissionsRepo().openSettings,
        ),
      if (state.error == UssdError.platform) _notice(l10n.sessionError),
      if (state.result != null)
        Text(
          statusLabel(context, state.result!),
          textAlign: TextAlign.center,
          style: TextStyle(color: statusColor(context, state.result!), fontWeight: FontWeight.w700),
        ).padding(vertical: 8),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UssdCubit, UssdState>(
      builder: (context, state) {
        return BlocBuilder<SettingsCubit, SettingsState>(
          builder: (context, settings) {
            final items = _items(context, state, settings);
            return ListView(
              reverse: true,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: items.reversed.toList(),
            );
          },
        );
      },
    );
  }
}
