// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../common/widgets/action/glass_button.dart';
import '../../../common/widgets/glass/glass_card.dart';
import '../../../common/widgets/glass/glass_dialog.dart';
import '../../../core/theme/font_scale_cubit.dart';
import '../../../core/theme/glass_tokens.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../../l10n/l10n.dart';
import '../../history/cubit/history_cubit.dart';
import '../../ussd_codes/cubit/ussd_codes_cubit.dart';
import '../cubit/settings_cubit.dart';

// Theme, text size, defaults, history and service status
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  Widget _section(BuildContext context, String title, Widget child) {
    return GlassCard(
      radius: GlassTokens.panelRadius,
      horizontalPadding: 24,
      verticalPadding: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 12),
          child,
        ],
      ),
    ).padding(horizontal: 16, vertical: 6);
  }

  Widget _themeButton(BuildContext context, ThemeMode mode, ThemeMode current, String label) {
    final selected = mode == current;
    return GlassButton(
      horizontalPadding: 16,
      verticalPadding: 10,
      blurEnabled: false,
      tint: selected ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.28) : null,
      onPressed: () => context.read<ThemeCubit>().updateThemeMode(mode),
      child: Text(label),
    );
  }

  Future<void> _confirmClearHistory(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<HistoryCubit>();
    return showGlassDialog<void>(
      context,
      title: l10n.clearHistory,
      content: Text(l10n.clearHistoryMessage),
      actions: [
        Builder(
          builder: (dialogContext) => GlassButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
        ),
        Builder(
          builder: (dialogContext) => GlassButton(
            tint: Theme.of(dialogContext).colorScheme.error.withValues(alpha: 0.25),
            onPressed: () {
              bloc.clear();
              Navigator.pop(dialogContext);
            },
            child: Text(l10n.delete),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 140),
      children: [
        _section(
          context,
          l10n.themeSection,
          BlocBuilder<ThemeCubit, ThemeMode>(
            builder: (context, mode) => Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _themeButton(context, ThemeMode.system, mode, l10n.themeSystem),
                _themeButton(context, ThemeMode.light, mode, l10n.themeLight),
                _themeButton(context, ThemeMode.dark, mode, l10n.themeDark),
              ],
            ),
          ),
        ),
        _section(
          context,
          l10n.fontScaleSection,
          BlocBuilder<FontScaleCubit, double>(
            builder: (context, scale) {
              final cubit = context.read<FontScaleCubit>();
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.fontScaleHint),
                  Slider(
                    value: scale,
                    min: FontScaleCubit.minScale,
                    max: FontScaleCubit.maxScale,
                    onChanged: cubit.updateScale,
                    onChangeEnd: (_) => cubit.persistScale(),
                  ),
                  GlassButton(
                    horizontalPadding: 18,
                    verticalPadding: 10,
                    blurEnabled: false,
                    onPressed: cubit.resetScale,
                    child: Text(l10n.resetFontScale),
                  ),
                ],
              );
            },
          ),
        ),
        _section(
          context,
          l10n.accessibilityTitle,
          BlocBuilder<SettingsCubit, SettingsState>(
            builder: (context, state) {
              if (state.accessibilityEnabled) return Text(l10n.accessibilityEnabled);
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.accessibilityMessage),
                  const SizedBox(height: 12),
                  GlassButton(
                    horizontalPadding: 18,
                    verticalPadding: 10,
                    blurEnabled: false,
                    onPressed: context.read<SettingsCubit>().openAccessibilitySettings,
                    child: Text(l10n.openSettings),
                  ),
                ],
              );
            },
          ),
        ),
        _section(
          context,
          l10n.restoreDefaults,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.restoreDefaultsDescription),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  GlassButton(
                    horizontalPadding: 18,
                    verticalPadding: 10,
                    blurEnabled: false,
                    onPressed: () => context.read<UssdCodesCubit>().restoreDefaults(),
                    child: Text(l10n.restoreDefaults),
                  ),
                  GlassButton(
                    horizontalPadding: 18,
                    verticalPadding: 10,
                    blurEnabled: false,
                    onPressed: () => _confirmClearHistory(context),
                    child: Text(l10n.clearHistory),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
