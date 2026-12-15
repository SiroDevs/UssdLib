// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../domain/repos/prefs/prefs_repo.dart';
import '../di/injection.dart';

// Holds the pinch-to-zoom font scale and persists it
class FontScaleCubit extends Cubit<double> {
  FontScaleCubit() : super(getIt<PrefsRepo>().getFontScale());

  static const double defaultScale = 1.0;
  static const double minScale = 0.85;
  static const double maxScale = 1.6;

  final _prefsRepo = getIt<PrefsRepo>();

  void updateScale(double scale) {
    emit(scale.clamp(minScale, maxScale));
  }

  Future<void> persistScale() => _prefsRepo.updateFontScale(state);

  Future<void> resetScale() async {
    emit(defaultScale);
    await persistScale();
  }
}
