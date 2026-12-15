// Flutter imports:
import 'package:flutter/services.dart';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import '../../models/platform/sim_info.dart';
import '../../models/platform/ussd_platform_event.dart';

// Dart side of the native Android USSD integration
@lazySingleton
class UssdPlatform {
  static const MethodChannel _methods = MethodChannel('com.ussdlib/ussd');
  static const EventChannel _eventChannel = EventChannel('com.ussdlib/ussd_events');

  Stream<UssdPlatformEvent> get events {
    return _eventChannel.receiveBroadcastStream().map(
          (raw) => UssdPlatformEvent.fromMap(raw as Map<Object?, Object?>),
        );
  }

  Future<void> dial({required String code, int? subscriptionId}) {
    return _methods.invokeMethod<void>('dial', {
      'code': code,
      'subscriptionId': subscriptionId,
    });
  }

  Future<bool> reply(String text) async {
    return await _methods.invokeMethod<bool>('reply', {'text': text}) ?? false;
  }

  Future<void> cancel() => _methods.invokeMethod<void>('cancel');

  Future<List<SimInfo>> getSims() async {
    final raw = await _methods.invokeListMethod<Map<Object?, Object?>>('getSims');
    return (raw ?? const []).map(SimInfo.fromMap).toList();
  }

  Future<bool> isAccessibilityEnabled() async {
    return await _methods.invokeMethod<bool>('isAccessibilityEnabled') ?? false;
  }

  Future<void> openAccessibilitySettings() {
    return _methods.invokeMethod<void>('openAccessibilitySettings');
  }
}
