// Active SIM reported by the Android telephony stack
class SimInfo {
  const SimInfo({
    required this.subscriptionId,
    required this.slotIndex,
    required this.carrierName,
  });

  factory SimInfo.fromMap(Map<Object?, Object?> map) {
    return SimInfo(
      subscriptionId: map['subscriptionId'] as int,
      slotIndex: map['slotIndex'] as int,
      carrierName: (map['carrierName'] as String?) ?? '',
    );
  }

  final int subscriptionId;
  final int slotIndex;
  final String carrierName;
}
