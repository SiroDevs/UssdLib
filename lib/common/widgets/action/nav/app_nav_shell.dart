// Dart imports:
import 'dart:math';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../../core/router/app_routes.dart';
import '../../../../features/ussd_codes/cubit/ussd_codes_cubit.dart';
import '../../../../features/ussd_codes/ui/sheets/code_form_sheet.dart';
import '../../../../l10n/l10n.dart';
import '../../../utils/context_utils.dart';
import '../../glass/glass_app_bar.dart';
import '../../glass/glass_floating_action_button.dart';
import '../../glass/glass_navigation_bar.dart';
import '../../layout/glass_background.dart';

// Glass shell around the three main tabs
class AppNavShell extends StatelessWidget {
  const AppNavShell({super.key, required this.location, required this.child});

  static const List<String> tabRoutes = [AppRoutes.home, AppRoutes.codes, AppRoutes.settings];

  final String location;
  final Widget child;

  int get _selectedIndex => max(0, tabRoutes.indexOf(location));

  void _showFeedback(BuildContext context, CodesFeedback feedback) {
    final l10n = context.l10n;
    final message = switch (feedback) {
      CodesFeedback.duplicate => l10n.duplicateCode,
      CodesFeedback.defaultsRestored => l10n.defaultsRestored,
      CodesFeedback.none => '',
    };
    if (message.isEmpty) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<UssdCodesCubit, UssdCodesState>(
      listenWhen: (previous, current) => previous.feedbackVersion != current.feedbackVersion,
      listener: (context, state) => _showFeedback(context, state.feedback),
      child: GlassBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          extendBody: true,
          floatingActionButton: GlassFloatingActionButton(
            icon: Icons.dialpad_rounded,
            tooltip: l10n.newSession,
            onPressed: context.openSession,
          ),
          bottomNavigationBar: SafeArea(
            top: false,
            child: GlassNavigationBar(
              selectedIndex: _selectedIndex,
              onSelected: (index) => context.goNamed(tabRoutes[index]),
              items: [
                GlassNavigationItem(icon: Icons.home_rounded, label: l10n.navHome),
                GlassNavigationItem(icon: Icons.list_alt_rounded, label: l10n.navCodes),
                GlassNavigationItem(icon: Icons.settings_rounded, label: l10n.navSettings),
              ],
            ).padding(horizontal: 16, bottom: 12),
          ),
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                GlassAppBar(
                  title: l10n.appName,
                  actions: [
                    if (location == AppRoutes.codes)
                      IconButton(
                        tooltip: l10n.addCode,
                        icon: const Icon(Icons.add_rounded),
                        onPressed: () => showCodeFormSheet(context),
                      ),
                  ],
                ),
                Expanded(child: child),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
