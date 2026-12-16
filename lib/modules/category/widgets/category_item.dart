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

    void showOptions(BuildContext context, Category category) {
      showModalBottomSheet(
        context: context,
        builder: (bottomSheetContext) {
          return SafeArea(
            child: Wrap(
              children: [
                ListTile(
                  leading: const Icon(Icons.edit_outlined),
                  title: const Text('Editar'),
                  onTap: () {
                    Navigator.pop(bottomSheetContext);
                    Navigator.pushNamed(
                      context,
                      '/update-category',
                      arguments: category,
                    );
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.delete_outline, color: Colors.red),
                  title: const Text(
                    'Excluir',
                    style: TextStyle(color: Colors.red),
                  ),
                  onTap: () {
                    Navigator.pop(bottomSheetContext);
                    deleteCategory.mutate(category.id);
                  },
                ),
              ],
            ),
          );
        },
      );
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
        final rawPercentage = category.progress.percentage;
        final percentage = rawPercentage <= 1
            ? rawPercentage * 100
            : rawPercentage;
        final progress = percentage.clamp(0, 100) / 100;
        final progressColor = category.progress.exceeded ? Colors.red : color;

        return GestureDetector(
          onLongPress: () => showOptions(context, category),
          child: ListTile(
            contentPadding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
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
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('${category.transactionCount} transações'),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 6,
                        borderRadius: BorderRadius.circular(3),
                        backgroundColor: progressColor.withValues(alpha: 0.15),
                        valueColor: AlwaysStoppedAnimation(progressColor),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '${percentage.round()}%',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: progressColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
