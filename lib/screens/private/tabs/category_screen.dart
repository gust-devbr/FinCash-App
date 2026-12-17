import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/modules/category/mutations/category_mutations.dart';
import 'package:fincash/modules/category/queries/category_queries.dart';
import 'package:fincash/modules/category/widgets/category_item.dart';

import 'package:fincash/widgets/common/skeleton_box.dart';

class CategoryScreen extends HookWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = useCategoriesQuery();
    final deleteCategory = useDeleteCategoryMutation();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Categorias',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              switch (categories) {
                QueryPending() => _loadingWidget(),

                QueryError(:final error) => Center(child: Text('Erro: $error')),

                QuerySuccess(:final data) => CategoryItem(
                  categories: data,
                  deleteCategory: deleteCategory,
                ),
              },
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed('/create-category'),
        child: const Icon(Icons.add),
      ),
    );
  }
}

Widget _loadingWidget() {
  return Row(
    spacing: 10,
    children: [
      Expanded(child: SkeletonBox(height: 200)),
      Expanded(child: SkeletonBox(height: 200)),
    ],
  );
}
