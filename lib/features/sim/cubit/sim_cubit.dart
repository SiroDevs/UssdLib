// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../core/di/injection.dart';
import '../../../data/models/platform/platform_models.dart';
import '../../../domain/repos/ussd_repo.dart';

class SimState {
  const SimState({this.sims = const []});

  final List<SimInfo> sims;
}

// Detects the active SIMs. The choice itself is never stored, so the
// user is asked again for every session.
class SimCubit extends Cubit<SimState> {
  SimCubit() : super(const SimState());

  final _repo = getIt<UssdRepo>();

  // Re-reads the SIMs on every call so a swapped SIM or a permission
  // granted after launch is picked up
  Future<List<SimInfo>> refresh() async {
    final sims = await _repo.loadSims();
    if (!isClosed) emit(SimState(sims: sims));
    return sims;
  }
}
