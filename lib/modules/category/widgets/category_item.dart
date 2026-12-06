import 'package:flutter/material.dart';

import 'package:fincash/utils/convert_colors.dart';
import 'package:flutter_query/flutter_query.dart';

import '../constants/category_icons.dart';
import '../model/category.dart';

class CategoryItem extends StatelessWidget {
  final List<Category> categories;
  final MutationSnapshot<void, Object, String> deleteCategory;

  const CategoryItem({
    super.key,
    required this.categories,
    required this.deleteCategory,
  });

  @override
  Widget build(BuildContext context) {
    if (categories.isEmpty) {
      return const Center(child: Text('Nenhuma categoria encontrada'));
    }

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (_, _) => const SizedBox(height: 8),

      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        final icon = CategoryIcons.getIcon(category.icon);
        final color = ConvertColors.hexToColor(category.color);

        return ListTile(
          leading: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Icon(icon, color: color),
          ),

          title: Text(
            category.name,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          subtitle: Text('${category.transactionCount} transações'),

          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/update-category',
                    arguments: category,
                  );
                },
                icon: Icon(Icons.edit_outlined),
              ),

              IconButton(
                onPressed: () async {
                  await deleteCategory.mutateAsync(category.id);
                },
                icon: Icon(Icons.delete_outline),
              ),
            ],
          ),
        );
      },
    );
  }
}
