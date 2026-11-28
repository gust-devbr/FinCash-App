class Summary {
  final double income;
  final double expense;
  final double balance;

  Summary({required this.income, required this.expense, required this.balance});

  factory Summary.fromJson(Map<String, dynamic> json) {
    return Summary(
      income: (json['income'] as num).toDouble(),
      expense: (json['expense'] as num).toDouble(),
      balance: (json['balance'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'income': income, 'expense': expense, 'balance': balance};
  }
}
