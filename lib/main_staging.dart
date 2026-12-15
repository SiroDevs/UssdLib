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
    flavor: Flavor.staging,
    name: 'STAGING',
    color: Colors.orange,
    values: const FlavorValues(
      logNetworkInfo: true,
      showFullErrorMessages: false,
    ),
  );

  logger('Starting app from main_staging.dart');
  await bootstrap(() => const UssdLibApp());
}
