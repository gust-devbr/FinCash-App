abstract final class TransactionKeys {
  static const all = ['transactions'];

  static const details = 'transaction';

  static List<Object?> byId(String id) {
    return ['transactions', id];
  }
}
