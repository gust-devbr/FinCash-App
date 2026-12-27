import 'package:flutter/material.dart';

import 'package:fincash/modules/category/widgets/category_color_picker.dart';
import 'package:fincash/widgets/shared/field_label.dart';

class ColorSelector extends StatelessWidget {
  final ValueNotifier<Color> selectedColor;

  const ColorSelector({super.key, required this.selectedColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        FieldLabel(text: 'Cor'),
        CategoryColorPicker(
          selectedColor: selectedColor.value,
          onColorSelected: (color) => selectedColor.value = color,
        ),
      ],
    );
  }
}
