// Project imports:
import '../../models/ussd/ussd_code.dart';

// Application-provided Safaricom codes
class DefaultUssdCodes {
  static const String safaricom = 'Safaricom';

  static List<UssdCode> build() {
    final now = DateTime.now().millisecondsSinceEpoch;
    UssdCode entry(String name, String code, String description) {
      return UssdCode(
        name: name,
        code: code,
        description: description,
        operator: safaricom,
        isDefault: true,
        createdAt: now,
        updatedAt: now,
      );
    }

    return [
      entry('M-PESA', '*334#', 'Safaricom M-PESA services'),
      entry('Offers', '*444#', 'Safaricom offers and promotions'),
      entry('Internet', '*544#', 'Safaricom internet and data services'),
    ];
  }
}
