// Package imports:
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Project imports:
import '../../common/utils/logger.dart';
import '../../data/sources/local/app_database.dart';
import '../../data/sources/local/database_seed.dart';
import 'injection.config.dart';

final getIt = GetIt.instance;

@InjectableInit(initializerName: r'initGetIt', generateForDir: ['lib'])
Future<void> configureDependencies(String environment) async {
  logger('Using environment: $environment');

  await getIt.initGetIt(environment: environment);
  await getIt.allReady();
}

@module
abstract class RegisterModule {
  @singleton
  @preResolve
  Future<SharedPreferences> sharedPrefs() => SharedPreferences.getInstance();

  @singleton
  @preResolve
  Future<AppDatabase> appDatabase() async {
    final folder = await getApplicationDocumentsDirectory();
    return $FroomAppDatabase
        .databaseBuilder(p.join(folder.path, 'ussdlib.db'))
        .addCallback(seedDefaultsCallback())
        .build();
  }
}
