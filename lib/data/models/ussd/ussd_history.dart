// Package imports:
import 'package:froom/froom.dart';

enum UssdStatus { completed, failed, cancelled, timedOut }

// One recorded session; replies and PINs are never stored
@Entity(tableName: 'ussd_history')
class UssdHistory {
  @PrimaryKey(autoGenerate: true)
  int? id;
  String ussdCode;
  String? name;
  int? simSubscriptionId;
  String? operator;
  int executedAt;
  String status;
  String? sessionReference;

  UssdHistory({
    this.id,
    required this.ussdCode,
    this.name,
    this.simSubscriptionId,
    this.operator,
    required this.executedAt,
    required this.status,
    this.sessionReference,
  });

  UssdStatus get statusValue {
    return UssdStatus.values.firstWhere(
      (value) => value.name == status,
      orElse: () => UssdStatus.failed,
    );
  }
}
