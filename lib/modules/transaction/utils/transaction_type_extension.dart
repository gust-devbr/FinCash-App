import 'package:fincash/modules/transaction/model/transaction_type.dart';

extension TransactionTypeExtension on TransactionType {
  String toApi() {
    return name.toUpperCase();
  }

  static TransactionType fromApi(String value) {
    return TransactionType.values.firstWhere(
      (type) => type.name == value.toLowerCase(),
      orElse: () => TransactionType.income,
    );
  }
}
