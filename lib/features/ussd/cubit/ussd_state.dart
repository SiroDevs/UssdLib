part of 'ussd_cubit.dart';

enum UssdSessionStatus { idle, dialing, active, ended }

class SessionMessage {
  const SessionMessage({required this.text, required this.fromUser});

  final String text;
  final bool fromUser;
}

class UssdState {
  const UssdState({
    this.status = UssdSessionStatus.idle,
    this.messages = const [],
    this.expectsInput = false,
    this.error,
    this.result,
  });

  final UssdSessionStatus status;
  final List<SessionMessage> messages;
  final bool expectsInput;
  final UssdError? error;
  final UssdStatus? result;

  bool get isRunning => status == UssdSessionStatus.dialing || status == UssdSessionStatus.active;

  UssdState copyWith({
    UssdSessionStatus? status,
    List<SessionMessage>? messages,
    bool? expectsInput,
    UssdError? error,
    UssdStatus? result,
  }) {
    return UssdState(
      status: status ?? this.status,
      messages: messages ?? this.messages,
      expectsInput: expectsInput ?? this.expectsInput,
      error: error ?? this.error,
      result: result ?? this.result,
    );
  }
}
