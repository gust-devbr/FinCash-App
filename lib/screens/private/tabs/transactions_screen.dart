import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/modules/transaction/widgets/transaction_type_filter.dart';
import 'package:fincash/modules/transaction/model/transaction_type.dart';
import 'package:fincash/modules/transaction/widgets/transaction_item.dart';

import 'package:fincash/modules/transaction/mutation/transaction_mutations.dart';
import 'package:fincash/modules/transaction/queries/transaction_queries.dart';

class TransactionsScreen extends HookWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selectedType = useState<FilterTypes>(FilterTypes.all);

    final data = useTransactionsQuery();
    final deleteTransactionFn = useDeleteTransactionMutation();

    final transactions = data.dataOrNull?.data?.transactions ?? [];

    final filtered = transactions.where((transaction) {
      switch (selectedType.value) {
        case FilterTypes.all:
          return true;
        case FilterTypes.expense:
          return transaction.type == TransactionType.fromApi("EXPENSE");
        case FilterTypes.income:
          return transaction.type == TransactionType.fromApi("INCOME");
      }
    }).toList();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Transações',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            spacing: 20,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TransactionTypeFilter(
                selectedType: selectedType.value,
                onChanged: (type) {
                  selectedType.value = type;
                },
              ),

              switch (data) {
                QueryPending() => const Center(
                  child: CircularProgressIndicator(),
                ),

                QueryError(:final error) => Center(child: Text('Erro: $error')),

                QuerySuccess() => TransactionItem(
                  transactions: filtered,
                  deleteTransaction: deleteTransactionFn,
                ),
              },
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed('/create-transaction'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
