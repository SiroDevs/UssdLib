// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

// Project imports:
import 'common/widgets/layout/lifecycle_refresher.dart';
import 'common/widgets/layout/pinch_zoom_detector.dart';
import 'core/di/injection.dart';
import 'core/router/app_router.dart';
import 'core/theme/font_scale_cubit.dart';
import 'core/theme/theme_cubit.dart';
import 'core/theme/theme_data.dart';
import 'features/settings/cubit/settings_cubit.dart';
import 'l10n/gen/app_localizations.dart';
import 'l10n/l10n.dart';

class UssdLibApp extends StatefulWidget {
  const UssdLibApp({super.key});

  @override
  State<UssdLibApp> createState() => UssdLibAppState();
}

class UssdLibAppState extends State<UssdLibApp> {
  final _appRouter = getIt<AppRouter>();

  // Applies the persisted font scale and watches for pinch gestures
  Widget _withScale(BuildContext context, Widget? child) {
    final l10n = AppLocalizations.of(context);
    if (l10n != null) {
      L10n.current = l10n;
      Intl.defaultLocale = l10n.localeName;
    }
    return BlocBuilder<FontScaleCubit, double>(
      builder: (context, scale) {
        final media = MediaQuery.of(context);
        final systemFactor = media.textScaler.scale(14) / 14;
        final cubit = context.read<FontScaleCubit>();
        return MediaQuery(
          data: media.copyWith(textScaler: TextScaler.linear(systemFactor * scale)),
          child: PinchZoomDetector(
            scale: scale,
            onScaleChanged: cubit.updateScale,
            onScaleEnd: cubit.persistScale,
            child: child ?? const SizedBox.shrink(),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return LifecycleRefresher(
      onRefresh: context.read<SettingsCubit>().refresh,
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) => MaterialApp.router(
          onGenerateTitle: (context) => context.l10n.appName,
          themeMode: themeMode,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          debugShowCheckedModeBanner: false,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: _appRouter.config(),
          builder: _withScale,
        ),
      ),
    );
  }
}
