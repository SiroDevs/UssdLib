// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;
import 'package:ussdlib/core/di/injection.dart' as _i592;
import 'package:ussdlib/core/router/app_router.dart' as _i369;
import 'package:ussdlib/data/sources/local/app_database.dart' as _i286;
import 'package:ussdlib/data/sources/platform/ussd_platform.dart' as _i516;
import 'package:ussdlib/domain/repos/contacts_repo.dart' as _i659;
import 'package:ussdlib/domain/repos/permissions_repo.dart' as _i772;
import 'package:ussdlib/domain/repos/prefs/prefs_repo.dart' as _i766;
import 'package:ussdlib/domain/repos/ussd_code_repo.dart' as _i537;
import 'package:ussdlib/domain/repos/ussd_history_repo.dart' as _i193;
import 'package:ussdlib/domain/repos/ussd_repo.dart' as _i308;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> initGetIt({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    await gh.singletonAsync<_i460.SharedPreferences>(
      () => registerModule.sharedPrefs(),
      preResolve: true,
    );
    await gh.singletonAsync<_i286.AppDatabase>(
      () => registerModule.appDatabase(),
      preResolve: true,
    );
    gh.singleton<_i369.AppRouter>(() => _i369.AppRouter());
    gh.lazySingleton<_i516.UssdPlatform>(() => _i516.UssdPlatform());
    gh.lazySingleton<_i772.PermissionsRepo>(() => _i772.PermissionsRepo());
    gh.lazySingleton<_i537.UssdCodeRepo>(
      () => _i537.UssdCodeRepo(gh<_i286.AppDatabase>()),
    );
    gh.lazySingleton<_i193.UssdHistoryRepo>(
      () => _i193.UssdHistoryRepo(gh<_i286.AppDatabase>()),
    );
    gh.lazySingleton<_i659.ContactsRepo>(
      () => _i659.ContactsRepo(gh<_i772.PermissionsRepo>()),
    );
    gh.lazySingleton<_i308.UssdRepo>(
      () =>
          _i308.UssdRepo(gh<_i516.UssdPlatform>(), gh<_i772.PermissionsRepo>()),
    );
    gh.singleton<_i766.PrefsRepo>(
      () => _i766.PrefsRepo(gh<_i460.SharedPreferences>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i592.RegisterModule {}
