import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/core/query/query_hooks.dart';

import '../model/category.dart';
import '../queries/category_keys.dart';
import '../services/category_service.dart';

final _categoryService = CategoryService();

QuerySnapshot<List<Category>, Object> useCategoriesQuery() {
  return useAppQuery<List<Category>>(
    queryKey: CategoryKeys.all,
    queryFn: _categoryService.getCategories,
  );
}
