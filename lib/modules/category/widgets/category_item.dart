import 'package:flutter/material.dart';

import 'package:fincash/utils/app_formaters.dart';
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

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.78,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        final icon = CategoryIcons.getIcon(category.icon);
        final color = ConvertColors.hexToColor(category.color);
        final rawPercentage = category.progress.percentage;
        final percentage = rawPercentage <= 1
            ? rawPercentage * 100
            : rawPercentage;
        final progress = percentage.clamp(0, 100).toDouble() / 100;
        final goalReached = percentage >= 100 || category.progress.exceeded;
        final progressColor = goalReached ? Colors.red : color;

        return GestureDetector(
          onLongPress: () => showOptions(context, category),
          child: Card(
            margin: EdgeInsets.zero,
            clipBehavior: Clip.antiAlias,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(icon, color: color),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    category.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Valor total',
                    style: TextStyle(
                      fontSize: 11,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    AppFormatters.formatCurrency(category.totalAmount),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${category.transactionCount} tarefas',
                    style: TextStyle(
                      fontSize: 12,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      Expanded(
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 7,
                          borderRadius: BorderRadius.circular(4),
                          backgroundColor: progressColor.withValues(
                            alpha: 0.15,
                          ),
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
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: goalReached
                          ? Colors.red.withValues(alpha: 0.12)
                          : color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      goalReached ? 'Meta batida' : 'Meta não batida',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: goalReached ? Colors.red : color,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
