// Dart imports:
import 'dart:async';
import 'dart:developer';

// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import 'common/utils/env/environments.dart';
import 'common/utils/env/flavor_config.dart';
import 'common/utils/error_safety_net.dart';
import 'common/widgets/state/errors/startup_failure_app.dart';
import 'core/di/injection.dart';
import 'core/theme/font_scale_cubit.dart';
import 'core/theme/theme_cubit.dart';
import 'features/history/cubit/history_cubit.dart';
import 'features/settings/cubit/settings_cubit.dart';
import 'features/sim/cubit/sim_cubit.dart';
import 'features/ussd_codes/cubit/ussd_codes_cubit.dart';

class AppBlocObserver extends BlocObserver {
  const AppBlocObserver();

  @override
  void onChange(BlocBase<dynamic> bloc, Change<dynamic> change) {
    super.onChange(bloc, change);
    log('onChange(${bloc.runtimeType}, $change)');
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    log('onError(${bloc.runtimeType}, $error, $stackTrace)');
    super.onError(bloc, error, stackTrace);
  }
}

Future<void> bootstrap(FutureOr<Widget> Function() builder) async {
  installErrorSafetyNet();
  try {
    if (!FlavorConfig.isProd) Bloc.observer = const AppBlocObserver();

    await configureDependencies(FlavorConfig.isProd ? Environments.prod : Environments.dev);

    runApp(
      MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => ThemeCubit()),
          BlocProvider(create: (context) => FontScaleCubit()),
          BlocProvider(create: (context) => UssdCodesCubit()),
          BlocProvider(create: (context) => HistoryCubit()),
          BlocProvider(create: (context) => SimCubit()),
          BlocProvider(create: (context) => SettingsCubit()),
        ],
        child: await builder(),
      ),
    );
  } catch (error, stackTrace) {
    log(error.toString(), stackTrace: stackTrace);
    runApp(const StartupFailureApp());
  }
}
