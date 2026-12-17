import 'package:flutter/material.dart';

import '../constants/category_icons.dart';

class CategoryIconPicker extends StatelessWidget {
  final String selectedIcon;
  final ValueChanged<String> onIconSelected;

  const CategoryIconPicker({
    super.key,
    required this.selectedIcon,
    required this.onIconSelected,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: CategoryIcons.icons.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.08,
      ),
      itemBuilder: (context, index) {
        final iconName = CategoryIcons.icons.keys.elementAt(index);
        final isSelected = selectedIcon == iconName;

        return InkWell(
          onTap: () => onIconSelected(iconName),
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              color: isSelected ? Colors.black : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? Colors.black : Colors.grey.shade300,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Icon(
              CategoryIcons.getIcon(iconName),
              color: isSelected ? Colors.white : Colors.black,
              size: 24,
            ),
          ),
        );
      },
    );
  }
}
