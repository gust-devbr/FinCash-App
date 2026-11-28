import 'package:fincash/modules/transaction/mutation/transaction_mutations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/modules/transaction/widgets/transaction_item.dart';
import 'package:fincash/modules/transaction/queries/transaction_queries.dart';

class TransactionsScreen extends HookWidget {
  const TransactionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = useTransactionsQuery();
    final deleteTransactionFn = useDeleteTransactionMutation();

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
          child: switch (data) {
            QueryPending() => const Center(child: CircularProgressIndicator()),

            QueryError(:final error) => Center(child: Text('Erro: $error')),

            QuerySuccess(:final data) => TransactionItem(
              transactions: data.data!.transactions,
              deleteTransaction: deleteTransactionFn,
            ),
          },
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).pushNamed('/create-transaction');
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}
