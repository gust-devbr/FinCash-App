import 'package:flutter/material.dart';

import 'package:fincash/widgets/shared/field_label.dart';

class NameField extends StatelessWidget {
  final TextEditingController controller;
  const NameField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        FieldLabel(text: 'Nome'),
        TextField(
          controller: controller,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          decoration: const InputDecoration(hintText: 'Nome da categoria'),
        ),
      ],
    );
  }
}
