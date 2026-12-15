// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import '../../common/widgets/action/nav/app_nav_shell.dart';
import '../../data/models/ussd/ussd_models.dart';
import '../../features/home/ui/screens/home_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/ussd/ui/screens/session_screen.dart';
import '../../features/ussd_codes/ui/screens/codes_screen.dart';
import 'app_routes.dart';

@singleton
class AppRouter {
  static GoRouter get router => _router;

  GoRouter config() => router;

  static final GlobalKey<NavigatorState> globalNavigatorKey = GlobalKey<NavigatorState>();

  static final _router = GoRouter(
    initialLocation: AppRoutes.home,
    navigatorKey: globalNavigatorKey,
    routes: [
      ShellRoute(
        builder: (context, state, child) => AppNavShell(location: state.uri.path, child: child),
        routes: [
          GoRoute(
            path: AppRoutes.home,
            name: AppRoutes.home,
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: AppRoutes.codes,
            name: AppRoutes.codes,
            builder: (context, state) => const CodesScreen(),
          ),
          GoRoute(
            path: AppRoutes.settings,
            name: AppRoutes.settings,
            builder: (context, state) => SettingsScreen(),
          ),
        ],
      ),
      GoRoute(
        path: AppRoutes.session,
        name: AppRoutes.session,
        builder: (context, state) {
          final extra = state.extra;
          return SessionScreen(args: extra is SessionArgs ? extra : const SessionArgs());
        },
      ),
    ],
  );
}
