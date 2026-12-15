// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../domain/repos/prefs/prefs_repo.dart';
import '../di/injection.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  ThemeCubit() : super(getIt<PrefsRepo>().getThemeMode());

  final _prefsRepo = getIt<PrefsRepo>();

  void updateThemeMode(ThemeMode mode) {
    if (state == mode) return;
    emit(mode);
    _prefsRepo.updateThemeMode(mode);
  }
}
