// Dart imports:
import 'dart:ui';

// Flutter imports:
import 'package:flutter/foundation.dart';

// Project imports:
import 'logger.dart';

// Logs uncaught framework and platform errors instead of crashing silently
void installErrorSafetyNet() {
  FlutterError.onError = (details) {
    logger('FlutterError: ${details.exceptionAsString()}');
    FlutterError.presentError(details);
  };
  PlatformDispatcher.instance.onError = (error, stackTrace) {
    logger('Uncaught: $error');
    return true;
  };
}
