import 'package:fincash/modules/transaction/model/transaction_type.dart';
import 'package:fincash/modules/transaction/utils/transaction_type_extension.dart';

class CreateTransactionDto {
  final String title;
  final num amount;
  final String categoryId;
  final TransactionType type;

  CreateTransactionDto({
    required this.amount,
    required this.categoryId,
    required this.title,
    required this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'amount': amount,
      'categoryId': categoryId,
      'type': type.toApi(),
    };
  }
}
