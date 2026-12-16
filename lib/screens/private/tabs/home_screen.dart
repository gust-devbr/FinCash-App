import 'package:fincash/widgets/home_screen_menu.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/user/queries/user_query.dart';
import 'package:fincash/modules/transaction/mutation/transaction_mutations.dart';
import 'package:fincash/modules/transaction/queries/transaction_queries.dart';

import 'package:fincash/modules/transaction/widgets/financial_summary.dart';
import 'package:fincash/modules/transaction/widgets/transaction_item.dart';

class HomeScreen extends HookWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final query = useTransactionsQuery();
    final userQuery = useUserQuery();
    final deleteTransaction = useDeleteTransactionMutation();

    // Carregamento
    if (query.isLoading || userQuery.isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // Erro ao carregar transações
    if (query.isError) _refreshWidget(onPressed: query.refetch);

    final data = query.dataOrNull?.data;
    final summary = data?.summary;
    final transactions = data?.transactions ?? [];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: _appBarTitle(name: userQuery.dataOrNull?.name ?? 'Usuário'),
        actions: <Widget>[const HomeScreenMenu()],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (summary != null)
                FinancialSummary(
                  balance: summary.balance,
                  expenses: summary.expense,
                  income: summary.income,
                )
              else
                const Text('Nenhum resumo disponível'),

              const SizedBox(height: 20),

              TransactionItem(
                transactions: transactions,
                deleteTransaction: deleteTransaction,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _refreshWidget({required Function onPressed}) {
  return Scaffold(
    body: Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Erro ao carregar resumo financeiro'),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () => onPressed(),
            child: const Text('Tentar novamente'),
          ),
        ],
      ),
    ),
  );
}

Widget _appBarTitle({required String? name}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('Olá, $name', style: const TextStyle(fontSize: 16)),
      const Text(
        'FinCash',
        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
      ),
    ],
  );
}
