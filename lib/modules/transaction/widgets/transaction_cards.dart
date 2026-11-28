import 'package:flutter/material.dart';

import 'package:fincash/utils/app_formaters.dart';

class TransactionBalanceCard extends StatelessWidget {
  final double balance;

  const TransactionBalanceCard({super.key, required this.balance});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colorScheme.primary,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Saldo total",
            style: TextStyle(fontSize: 16, color: colorScheme.onPrimary),
          ),

          const SizedBox(height: 8),

          Text(
            AppFormatters.formatCurrency(balance),
            style: TextStyle(
              color: colorScheme.onPrimary,
              fontSize: 40,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class TransactionSummaryCard extends StatelessWidget {
  final String title;
  final double amount;
  final IconData icon;

  const TransactionSummaryCard({
    super.key,
    required this.title,
    required this.amount,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      decoration: BoxDecoration(
        color: colorScheme.onPrimary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8,
            children: [
              Icon(icon, color: colorScheme.primary, size: 20),
              Text(
                title,
                style: TextStyle(fontSize: 18, color: colorScheme.secondary),
              ),
            ],
          ),

          const SizedBox(height: 5),

          SizedBox(
            child: Text(
              AppFormatters.formatCurrency(amount),
              style: TextStyle(
                color: colorScheme.primary,
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
