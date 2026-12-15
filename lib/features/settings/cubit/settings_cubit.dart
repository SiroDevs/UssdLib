// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../core/di/injection.dart';
import '../../../domain/repos/ussd_repo.dart';

class SettingsState {
  const SettingsState({this.accessibilityEnabled = false});

  final bool accessibilityEnabled;
}

// Tracks native service status shown in settings and sessions
class SettingsCubit extends Cubit<SettingsState> {
  SettingsCubit() : super(const SettingsState());

  final _repo = getIt<UssdRepo>();

  Future<void> refresh() async {
    final enabled = await _repo.isAccessibilityEnabled();
    if (isClosed) return;
    emit(SettingsState(accessibilityEnabled: enabled));
  }

  Future<void> openAccessibilitySettings() => _repo.openAccessibilitySettings();
}
