import 'dart:math';

import 'package:fincash/widgets/common/skeleton_box.dart';
import 'package:fincash/widgets/home_screen_menu.dart';
import 'package:fincash/widgets/layout/app_sidebar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/user/queries/user_query.dart';
import 'package:fincash/modules/transaction/mutation/transaction_mutations.dart';
import 'package:fincash/modules/transaction/queries/transaction_queries.dart';

import 'package:fincash/modules/transaction/widgets/financial_summary.dart';
import 'package:fincash/modules/transaction/widgets/transaction_item.dart';
import 'package:flutter_query/flutter_query.dart';

class HomeScreen extends HookWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final query = useTransactionsQuery();
    final userQuery = useUserQuery();
    final deleteTransaction = useDeleteTransactionMutation();

    final data = query.dataOrNull?.data;
    final transactions = data?.transactions ?? [];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: _appBarTitle(name: userQuery.dataOrNull?.name ?? 'Usuário'),
        actions: <Widget>[const HomeScreenMenu()],
      ),

      drawer: switch (userQuery) {
        QueryPending() => CircularProgressIndicator(),
        QueryError() => null,
        QuerySuccess(:final data) => AppSidebar(user: data),
      },

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              switch (query) {
                QueryPending() => _loadingWidget(),

                QueryError() => _refreshWidget(onPressed: query.refetch),

                QuerySuccess(:final data) => FinancialSummary(
                  balance: data.data!.summary.balance,
                  expenses: data.data!.summary.expense,
                  income: data.data!.summary.income,
                ),
              },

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

Widget _loadingWidget() {
  return Column(
    spacing: 15,
    children: [
      SkeletonBox(height: 120, width: double.infinity),

      Row(
        spacing: 15,
        children: [
          Expanded(child: SkeletonBox(height: 120)),
          Expanded(child: SkeletonBox(height: 120)),
        ],
      ),

      SkeletonBox(height: 70, width: double.infinity),
    ],
  );
}
