// Dart imports:
import 'dart:async';

// Flutter imports:
import 'package:flutter/services.dart';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';

// Project imports:
import '../../../common/utils/exceptions/ussd_error.dart';
import '../../../core/di/injection.dart';
import '../../../data/models/platform/platform_models.dart';
import '../../../data/models/ussd/ussd_models.dart';
import '../../../domain/repos/ussd_history_repo.dart';
import '../../../domain/repos/ussd_repo.dart';

part 'ussd_state.dart';

class _DialRequest {
  const _DialRequest({required this.code, this.name, this.subscriptionId, this.operator});

  final String code;
  final String? name;
  final int? subscriptionId;
  final String? operator;
}

// Runs one USSD session and records it in history
class UssdCubit extends Cubit<UssdState> {
  UssdCubit() : super(const UssdState()) {
    _eventSubscription = _repo.events.listen(_onPlatformEvent);
  }

  static const Duration sessionTimeout = Duration(seconds: 60);

  final _repo = getIt<UssdRepo>();
  final _history = getIt<UssdHistoryRepo>();
  late final StreamSubscription<UssdPlatformEvent> _eventSubscription;
  Timer? _timeoutTimer;
  _DialRequest? _request;
  int _startedAt = 0;

  void _restartTimeout() {
    _timeoutTimer?.cancel();
    _timeoutTimer = Timer(sessionTimeout, timeOut);
  }

  Future<void> _safeCancel() async {
    try {
      await _repo.cancel();
    } on PlatformException {
      return;
    }
  }

  Future<void> _record(UssdStatus result) async {
    final request = _request;
    _request = null;
    if (request == null) return;
    await _history.record(
      UssdHistory(
        ussdCode: request.code,
        name: request.name,
        simSubscriptionId: request.subscriptionId,
        operator: request.operator,
        executedAt: _startedAt,
        status: result.name,
        sessionReference: _startedAt.toString(),
      ),
    );
  }

  Future<void> _finish(UssdStatus result, {UssdError? error}) async {
    _timeoutTimer?.cancel();
    if (!isClosed) {
      emit(
        state.copyWith(
          status: UssdSessionStatus.ended,
          expectsInput: false,
          result: result,
          error: error,
        ),
      );
    }
    await _record(result);
  }

  Future<void> dial({
    required String code,
    String? name,
    int? subscriptionId,
    String? operator,
  }) async {
    if (state.isRunning) return;
    if (!await _repo.ensureDialing()) {
      if (!isClosed) emit(const UssdState(error: UssdError.permissionDenied));
      return;
    }
    _request = _DialRequest(
      code: code,
      name: name,
      subscriptionId: subscriptionId,
      operator: operator,
    );
    _startedAt = DateTime.now().millisecondsSinceEpoch;
    emit(
      UssdState(
        status: UssdSessionStatus.dialing,
        messages: [SessionMessage(text: code, fromUser: true)],
      ),
    );
    _restartTimeout();
    try {
      await _repo.dial(code: code, subscriptionId: subscriptionId);
    } on PlatformException {
      await _finish(UssdStatus.failed, error: UssdError.platform);
    }
  }

  Future<void> reply(String text) async {
    if (state.status != UssdSessionStatus.active || !state.expectsInput) return;
    try {
      if (!await _repo.reply(text)) {
        await _finish(UssdStatus.failed, error: UssdError.platform);
        return;
      }
    } on PlatformException {
      await _finish(UssdStatus.failed, error: UssdError.platform);
      return;
    }
    if (isClosed) return;
    emit(
      state.copyWith(
        messages: [...state.messages, SessionMessage(text: text, fromUser: true)],
        expectsInput: false,
      ),
    );
    _restartTimeout();
  }

  Future<void> cancel() async {
    if (!state.isRunning) return;
    await _safeCancel();
    await _finish(UssdStatus.cancelled);
  }

  Future<void> timeOut() async {
    if (!state.isRunning) return;
    await _safeCancel();
    await _finish(UssdStatus.timedOut);
  }

  Future<void> _onPlatformEvent(UssdPlatformEvent event) async {
    if (!state.isRunning || isClosed) return;
    final messages = event.text.isEmpty
        ? state.messages
        : [...state.messages, SessionMessage(text: event.text, fromUser: false)];

    switch (event.type) {
      case UssdPlatformEventType.message:
        emit(
          state.copyWith(
            status: UssdSessionStatus.active,
            messages: messages,
            expectsInput: event.expectsInput,
          ),
        );
        _restartTimeout();
      case UssdPlatformEventType.ended:
        emit(state.copyWith(messages: messages));
        await _finish(UssdStatus.completed);
      case UssdPlatformEventType.error:
        emit(state.copyWith(messages: messages));
        await _finish(UssdStatus.failed, error: UssdError.platform);
    }
  }

  @override
  Future<void> close() async {
    _timeoutTimer?.cancel();
    await _eventSubscription.cancel();
    if (state.isRunning) {
      await _safeCancel();
      await _record(UssdStatus.cancelled);
    }
    return super.close();
  }
}
