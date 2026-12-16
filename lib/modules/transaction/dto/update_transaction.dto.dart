import 'package:fincash/modules/transaction/model/transaction_type.dart';

class UpdateTransactionDto {
  final String id;
  final String? title;
  final num? amount;
  final String? categoryId;
  final TransactionType? type;

  UpdateTransactionDto({
    required this.id,
    this.amount,
    this.categoryId,
    this.title,
    this.type,
  });

  Map<String, dynamic> toJson() {
    return {
      if (title != null) 'title': title,
      if (amount != null) 'amount': amount,
      if (categoryId != null) 'categoryId': categoryId,
      if (type != null) 'type': type?.toApi(),
    };
  }
}
