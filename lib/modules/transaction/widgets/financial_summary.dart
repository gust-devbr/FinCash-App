import 'package:fincash/modules/transaction/widgets/transaction_cards.dart';
import 'package:flutter/material.dart';

class FinancialSummary extends StatelessWidget {
  final double balance;
  final double income;
  final double expenses;

  const FinancialSummary({
    super.key,
    required this.balance,
    required this.expenses,
    required this.income,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TransactionBalanceCard(balance: balance),

        const SizedBox(height: 18),

        Row(
          children: [
            Expanded(
              child: TransactionSummaryCard(
                title: 'Receitas',
                amount: income,
                icon: Icons.arrow_upward,
              ),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: TransactionSummaryCard(
                title: 'Despesas',
                amount: expenses,
                icon: Icons.arrow_downward,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
