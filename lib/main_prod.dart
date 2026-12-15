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
    flavor: Flavor.prod,
    name: 'PROD',
    color: Colors.green,
    values: const FlavorValues(
      logNetworkInfo: false,
      showFullErrorMessages: false,
    ),
  );

  logger('Starting app from main_prod.dart');
  await bootstrap(() => const UssdLibApp());
}
