// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../core/di/injection.dart';
import '../../../data/models/ussd/ussd_models.dart';
import '../../../domain/repos/ussd_code_repo.dart';

part 'ussd_codes_state.dart';

// Saved codes, favorites and default restoration
class UssdCodesCubit extends Cubit<UssdCodesState> {
  UssdCodesCubit() : super(const UssdCodesState()) {
    _repo.revision.addListener(load);
    load();
  }

  final _repo = getIt<UssdCodeRepo>();

  Future<void> load() async {
    final codes = await _repo.fetchAll();
    if (isClosed) return;
    emit(state.copyWith(status: CodesStatus.loaded, codes: codes));
  }

  Future<void> save(UssdCode code) async {
    final result = await _repo.save(code);
    if (result == SaveCodeResult.duplicate) _notify(CodesFeedback.duplicate);
  }

  Future<void> delete(UssdCode code) => _repo.delete(code);

  Future<void> toggleFavorite(UssdCode code) => _repo.toggleFavorite(code);

  Future<void> restoreDefaults() async {
    await _repo.restoreDefaults();
    _notify(CodesFeedback.defaultsRestored);
  }

  void _notify(CodesFeedback feedback) {
    if (isClosed) return;
    emit(state.copyWith(feedback: feedback, feedbackVersion: state.feedbackVersion + 1));
  }

  @override
  Future<void> close() {
    _repo.revision.removeListener(load);
    return super.close();
  }
}
