import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/modules/category/queries/category_keys.dart';

import '../queries/transaction_keys.dart';
import '../dto/create_transaction.dto.dart';
import '../dto/update_transaction.dto.dart';
import '../services/transaction_service.dart';

import 'package:fincash/core/query/query_hooks.dart';

final _transactionService = TransactionService();

MutationSnapshot<void, Object, CreateTransactionDto>
useCreateTransactionMutation() {
  return useAppMutation<void, CreateTransactionDto>(
    mutationKey: const ['create-transaction'],
    mutationFn: _transactionService.createTransaction,
    invalidateQueries: [TransactionKeys.all, CategoryKeys.all],
  );
}

MutationSnapshot<void, Object, UpdateTransactionDto>
useUpdateTransactionMutation() {
  return useAppMutation<void, UpdateTransactionDto>(
    mutationKey: const ['update-transaction'],
    mutationFn: _transactionService.updateTransaction,
    invalidateQueries: [TransactionKeys.all, CategoryKeys.all],
  );
}

MutationSnapshot<void, Object, String> useDeleteTransactionMutation() {
  return useAppMutation<void, String>(
    mutationKey: const ['delete-transaction'],
    mutationFn: _transactionService.deleteTransaction,
    invalidateQueries: [TransactionKeys.all, CategoryKeys.all],
  );
}
