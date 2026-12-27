import 'package:flutter/material.dart';

import 'package:fincash/modules/category/widgets/category_icon_picker.dart';
import 'package:fincash/widgets/shared/field_label.dart';

class IconSelector extends StatelessWidget {
  final ValueNotifier<String> selectedIcon;

  const IconSelector({super.key, required this.selectedIcon});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        FieldLabel(text: 'Ícone'),
        CategoryIconPicker(
          selectedIcon: selectedIcon.value,
          onIconSelected: (icon) => selectedIcon.value = icon,
        ),
      ],
    );
  }
}
