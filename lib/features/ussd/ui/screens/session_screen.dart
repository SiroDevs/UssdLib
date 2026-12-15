// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

// Project imports:
import '../../../../common/widgets/action/glass_app_bar.dart';
import '../../../../common/widgets/layout/glass_background.dart';
import '../../../../data/models/ussd/ussd_models.dart';
import '../../../../l10n/l10n.dart';
import '../../cubit/ussd_cubit.dart';
import '../widgets/session_composer.dart';
import '../widgets/session_transcript.dart';

// Interactive USSD session screen
class SessionScreen extends StatelessWidget {
  const SessionScreen({super.key, required this.args});

  final SessionArgs args;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocProvider(
      create: (_) => UssdCubit(),
      child: GlassBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: SafeArea(
            child: Column(
              children: [
                GlassAppBar(
                  title: args.name ?? l10n.newSession,
                  leading: IconButton(
                    tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                    icon: const Icon(Icons.arrow_back_rounded),
                    onPressed: () => context.pop(),
                  ),
                  actions: [
                    BlocBuilder<UssdCubit, UssdState>(
                      builder: (context, state) {
                        if (!state.isRunning) return const SizedBox.shrink();
                        return IconButton(
                          tooltip: l10n.cancelSession,
                          icon: const Icon(Icons.call_end_rounded),
                          onPressed: () => context.read<UssdCubit>().cancel(),
                        );
                      },
                    ),
                  ],
                ),
                const Expanded(child: SessionTranscript()),
                SessionComposer(initialCode: args.code, codeName: args.name),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
