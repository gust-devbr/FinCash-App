import '../model/summary.dart';
import '../model/transaction.dart';

class TransactionResponseDto {
  final List<Transaction> transactions;
  final Summary summary;

  const TransactionResponseDto({
    required this.summary,
    required this.transactions,
  });

  factory TransactionResponseDto.fromJson(Map<String, dynamic> json) {
    return TransactionResponseDto(
      transactions: (json['transactions'] as List)
          .map((item) => Transaction.fromJson(item))
          .toList(),

      summary: Summary.fromJson(json['summary'] as Map<String, dynamic>),
    );
  }
}
