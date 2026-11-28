import 'package:fincash/modules/transaction/utils/transaction_type_extension.dart';

import './transaction_type.dart';

class CategoryTransaction {
  final String id;
  final String name;

  CategoryTransaction({required this.id, required this.name});

  factory CategoryTransaction.fromJson(Map<String, dynamic> json) {
    return CategoryTransaction(id: json['id'], name: json['name']);
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name};
  }
}

class Transaction {
  final String id;
  final String title;
  final num amount;
  final TransactionType type;
  final CategoryTransaction category;
  final String categoryId;

  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.categoryId,
    required this.category,
    required this.type,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num),
      type: TransactionTypeExtension.fromApi(json['type'] as String),
      categoryId: json['categoryId'] as String,
      category: CategoryTransaction.fromJson(json['category']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'amount': amount,
      'type': type.toApi(),
      'categoryId': categoryId,
    };
  }
}
