enum TransactionType {
  income,
  expense;

  String toApi() {
    return name.toUpperCase();
  }

  static TransactionType fromApi(String value) {
    return TransactionType.values.firstWhere((type) => type.toApi() == value);
  }
}
