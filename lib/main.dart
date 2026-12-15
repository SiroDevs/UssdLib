// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import 'app.dart';
import 'bootstrap.dart';
import 'common/utils/env/flavor_config.dart';
import 'common/utils/logger.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  FlavorConfig(
    flavor: Flavor.dev,
    name: 'DEV',
    color: Colors.red,
    values: const FlavorValues(
      logNetworkInfo: true,
      showFullErrorMessages: true,
    ),
  );

  logger('Starting app from main.dart');
  await bootstrap(() => const UssdLibApp());
}
