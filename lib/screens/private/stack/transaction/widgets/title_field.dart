import 'package:flutter/material.dart';

import 'package:fincash/widgets/shared/field_label.dart';

class TitleField extends StatelessWidget {
  final TextEditingController controller;

  const TitleField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        FieldLabel(text: 'Descrição'),

        TextField(
          controller: controller,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          decoration: const InputDecoration(hintText: 'Padaria'),
        ),
      ],
    );
  }
}
