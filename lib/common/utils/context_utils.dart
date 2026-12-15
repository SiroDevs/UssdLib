// Flutter imports:
import 'package:flutter/widgets.dart';

// Package imports:
import 'package:go_router/go_router.dart';

// Project imports:
import '../../core/router/app_routes.dart';
import '../../data/models/ussd/ussd_models.dart';

extension SessionNavigation on BuildContext {
  // Opens the session screen, dialing the code straight away when given
  void openSession({String? code, String? name}) {
    pushNamed(AppRoutes.session, extra: SessionArgs(code: code, name: name));
  }
}
