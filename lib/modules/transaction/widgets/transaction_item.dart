import 'package:flutter/material.dart';
import 'package:fincash/utils/app_formaters.dart';

import 'package:fincash/modules/transaction/model/transaction.dart';
import 'package:fincash/modules/transaction/model/transaction_type.dart';
import 'package:flutter_query/flutter_query.dart';

class TransactionItem extends StatelessWidget {
  final List<Transaction> transactions;
  final MutationSnapshot<void, Object, String> deleteTransaction;

  const TransactionItem({
    super.key,
    required this.transactions,
    required this.deleteTransaction,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    if (transactions.isEmpty) {
      return const Center(child: Text('Nenhuma transação encontrada'));
    }

    void showOptions(BuildContext context, Transaction transaction) {
      showModalBottomSheet(
        context: context,
        builder: (context) {
          return SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: const Text('Editar'),
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(
                      context,
                      '/update-transaction',
                      arguments: transaction,
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.delete, color: Colors.red),
                  title: const Text(
                    'Excluir',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    deleteTransaction.mutate(transaction.id);
                  },
                ),
              ],
            ),
          );
        },
      );
    }

    final Map<TransactionType, Color> transactionColor = {
      TransactionType.income: colorScheme.onPrimary,
      TransactionType.expense: colorScheme.secondary,
    };

    final Map<TransactionType, Icon> transactionIcon = {
      TransactionType.income: Icon(
        Icons.arrow_upward_outlined,
        color: colorScheme.primary,
        fontWeight: FontWeight.bold,
      ),
      TransactionType.expense: Icon(
        Icons.arrow_downward_outlined,
        color: colorScheme.onSecondary,
        fontWeight: FontWeight.bold,
      ),
    };

    return ListView.separated(
      shrinkWrap: true,
      separatorBuilder: (_, _) => const SizedBox(height: 8),

      itemCount: transactions.length,
      itemBuilder: (context, index) {
        final transaction = transactions[index];

        return GestureDetector(
          onLongPress: () => showOptions(context, transaction),
          child: ListTile(
            tileColor: colorScheme.primaryContainer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15),
            ),

            leading: _tileLeading(
              color: transactionColor[transaction.type],
              child: transactionIcon[transaction.type],
            ),

            title: Text(
              transaction.title,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            subtitle: Text(transaction.category.name),

            trailing: Text(
              AppFormatters.formatCurrency(transaction.amount),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
          ),
        );
      },
    );
  }
}

Widget _tileLeading({required Color? color, required Widget? child}) {
  return Container(
    width: 44,
    height: 44,
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(12),
    ),

    child: child,
  );
}
