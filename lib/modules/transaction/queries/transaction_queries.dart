import 'package:fincash/core/api/api_response.dart';
import 'package:fincash/modules/transaction/dto/transaction_response.dto.dart';
import 'package:fincash/modules/transaction/services/transaction_service.dart';
import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/core/query/query_hooks.dart';

import '../queries/transaction_keys.dart';

final _transactionService = TransactionService();

QuerySnapshot<ApiResponse<TransactionResponseDto>, Object>
useTransactionsQuery() {
  return useAppQuery<ApiResponse<TransactionResponseDto>>(
    queryKey: TransactionKeys.all,
    queryFn: _transactionService.getTransactions,
  );
}
