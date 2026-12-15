// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../core/di/injection.dart';
import '../../../data/models/platform/platform_models.dart';
import '../../../domain/repos/ussd_repo.dart';

class SimState {
  const SimState({this.sims = const [], this.selectedSubscriptionId, this.loaded = false});

  final List<SimInfo> sims;
  final int? selectedSubscriptionId;
  final bool loaded;
}

// Detects active SIMs and remembers the selected one
class SimCubit extends Cubit<SimState> {
  SimCubit() : super(const SimState());

  final _repo = getIt<UssdRepo>();

  SimInfo? get selectedSim {
    return state.sims
        .where((sim) => sim.subscriptionId == state.selectedSubscriptionId)
        .firstOrNull;
  }

  // Loads SIMs once; later calls reuse the result
  Future<void> ensureLoaded() async {
    if (state.loaded) return;
    final sims = await _repo.loadSims();
    final onlySim = sims.length == 1 ? sims.first.subscriptionId : null;
    emit(SimState(sims: sims, selectedSubscriptionId: onlySim, loaded: true));
  }

  void select(int subscriptionId) {
    emit(SimState(sims: state.sims, selectedSubscriptionId: subscriptionId, loaded: true));
  }
}
