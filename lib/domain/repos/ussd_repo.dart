// Flutter imports:
import 'package:flutter/services.dart';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import '../../data/models/platform/platform_models.dart';
import '../../data/sources/platform/ussd_platform.dart';
import 'permissions_repo.dart';

// Native USSD execution, SIM discovery and accessibility status
@lazySingleton
class UssdRepo {
  UssdRepo(this._platform, this._permissions);

  final UssdPlatform _platform;
  final PermissionsRepo _permissions;

  Stream<UssdPlatformEvent> get events => _platform.events;

  Future<bool> ensureDialing() => _permissions.ensureDialing();

  Future<void> dial({required String code, int? subscriptionId}) {
    return _platform.dial(code: code, subscriptionId: subscriptionId);
  }

  Future<bool> reply(String text) => _platform.reply(text);

  Future<void> cancel() => _platform.cancel();

  Future<List<SimInfo>> loadSims() async {
    if (!await _permissions.ensureDialing()) return const [];
    try {
      return await _platform.getSims();
    } on PlatformException {
      return const [];
    }
  }

  Future<bool> isAccessibilityEnabled() async {
    try {
      return await _platform.isAccessibilityEnabled();
    } on PlatformException {
      return false;
    }
  }

  Future<void> openAccessibilitySettings() => _platform.openAccessibilitySettings();
}
