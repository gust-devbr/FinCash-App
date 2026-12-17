import 'package:flutter/material.dart';

import '../model/category.dart';

class CategorySelect extends StatelessWidget {
  final List<Category> categories;
  final String? selectedCategoryId;
  final ValueChanged<String?> onChanged;
  final VoidCallback? onCreateCategory;

  const CategorySelect({
    super.key,
    required this.categories,
    required this.selectedCategoryId,
    required this.onChanged,
    this.onCreateCategory,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final itemWidth = (constraints.maxWidth - 24) / 3;

        Widget categoryChip(Category category) {
          final selected = category.id == selectedCategoryId;

          return SizedBox(
            width: itemWidth,
            height: 54,
            child: Material(
              color: selected ? colorScheme.primary : colorScheme.surface,
              borderRadius: BorderRadius.circular(28),
              child: InkWell(
                borderRadius: BorderRadius.circular(28),
                onTap: () => onChanged(category.id),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(28),
                    border: selected
                        ? null
                        : Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Text(
                    category.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: selected
                          ? colorScheme.onPrimary
                          : colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
            ),
          );
        }

        final chips = <Widget>[
          for (final category in categories) categoryChip(category),
          if (onCreateCategory != null)
            SizedBox(
              width: itemWidth,
              height: 54,
              child: Material(
                color: colorScheme.surface,
                borderRadius: BorderRadius.circular(28),
                child: InkWell(
                  borderRadius: BorderRadius.circular(28),
                  onTap: onCreateCategory,
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: colorScheme.outlineVariant),
                    ),
                    child: Text(
                      '+ Nova',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: colorScheme.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ];

        return Wrap(spacing: 12, runSpacing: 12, children: chips);
      },
    );
  }
}
