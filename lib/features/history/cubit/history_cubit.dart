// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../core/di/injection.dart';
import '../../../data/models/ussd/ussd_models.dart';
import '../../../domain/repos/ussd_history_repo.dart';

part 'history_state.dart';

// Recent sessions from local storage
class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit() : super(const HistoryState()) {
    _repo.revision.addListener(load);
    load();
  }

  final _repo = getIt<UssdHistoryRepo>();

  Future<void> load() async {
    final entries = await _repo.fetchRecent();
    if (isClosed) return;
    emit(HistoryState(loading: false, entries: entries));
  }

  Future<void> clear() => _repo.clear();

  @override
  Future<void> close() {
    _repo.revision.removeListener(load);
    return super.close();
  }
}
