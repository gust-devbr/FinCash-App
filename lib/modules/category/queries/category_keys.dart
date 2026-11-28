abstract final class CategoryKeys {
  static const all = ['categories'];

  static const details = 'category';

  static List<Object?> byId(String id) {
    return ['categories', id];
  }
}
