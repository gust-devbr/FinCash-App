import 'package:fincash/widgets/shared/field_label.dart';
import 'package:flutter/material.dart';

class GoalField extends StatelessWidget {
  final TextEditingController controller;
  const GoalField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 8,
      children: [
        FieldLabel(text: 'Meta mensal'),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          decoration: const InputDecoration(
            hintText: '300,00',
            prefixText: 'R\$ ',
          ),
        ),
      ],
    );
  }
}
