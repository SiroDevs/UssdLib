enum UssdPlatformEventType { message, ended, error }

// Event streamed from the native USSD layer
class UssdPlatformEvent {
  const UssdPlatformEvent({
    required this.type,
    required this.text,
    required this.expectsInput,
  });

  factory UssdPlatformEvent.fromMap(Map<Object?, Object?> map) {
    return UssdPlatformEvent(
      type: UssdPlatformEventType.values.firstWhere(
        (value) => value.name == map['type'],
        orElse: () => UssdPlatformEventType.error,
      ),
      text: (map['text'] as String?) ?? '',
      expectsInput: (map['expectsInput'] as bool?) ?? false,
    );
  }

  final UssdPlatformEventType type;
  final String text;
  final bool expectsInput;
}
