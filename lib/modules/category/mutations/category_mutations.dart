import 'package:flutter_query/flutter_query.dart';

import '../queries/category_keys.dart';
import '../dto/create_category.dto.dart';
import '../services/category_service.dart';

import 'package:fincash/modules/transaction/queries/transaction_keys.dart';

import 'package:fincash/core/query/query_hooks.dart';

final _categoryService = CategoryService();

MutationSnapshot<void, Object, CreateCategoryDto> useCreateCategoryMutation() {
  return useAppMutation<void, CreateCategoryDto>(
    mutationKey: const ['create-category'],
    mutationFn: _categoryService.createCategory,
    invalidateQueries: [CategoryKeys.all],
  );
}

MutationSnapshot<void, Object, String> useDeleteCategoryMutation() {
  return useAppMutation<void, String>(
    mutationKey: const ['delete-category'],
    mutationFn: _categoryService.deleteCategory,
    invalidateQueries: [CategoryKeys.all, TransactionKeys.all],
  );
}
