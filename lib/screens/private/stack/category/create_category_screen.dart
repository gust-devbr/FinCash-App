// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/category/dto/create_category.dto.dart';
import 'package:fincash/modules/category/widgets/category_preview.dart';
import 'package:fincash/modules/category/mutations/category_mutations.dart';

import 'package:fincash/utils/convert_colors.dart';
import 'package:fincash/utils/snackbar.dart';

import 'package:fincash/widgets/common/custom_button.dart';

import './widgets/name_field.dart';
import './widgets/goal_field.dart';
import './widgets/icon_selector.dart';
import './widgets/color_selector.dart';

class CreateCategoryScreen extends HookWidget {
  const CreateCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final createCategoryFn = useCreateCategoryMutation();

    final selectedColor = useState(const Color(0xFF2878F0));
    final selectedIcon = useState('health');

    final nameController = useTextEditingController();
    final goalController = useTextEditingController();

    Future<void> handleCreate() async {
      final name = nameController.text.trim();
      final goalText = goalController.text
          .trim()
          .replaceAll('.', '')
          .replaceAll(',', '.');
      final goal = double.tryParse(goalText);

      if (name.isEmpty) {
        Snackbar.warning(
          context: context,
          message: 'Insira um nome para categoria',
        );
        return;
      }

      if (goal == null || goal <= 0) {
        Snackbar.warning(context: context, message: 'Insira uma meta válida');
        return;
      }

      final dto = CreateCategoryDto(
        name: name,
        color: ConvertColors.colorToHex(selectedColor.value),
        icon: selectedIcon.value,
        goal: goal,
      );

      await createCategoryFn.mutateAsync(dto);

      if (!context.mounted) return;

      Navigator.pop(context);
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,

          title: const Text(
            'Nova categoria',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
          ),
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 24,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CategoryPreview(
                goalController: goalController,
                nameController: nameController,
                selectedIcon: selectedIcon.value,
              ),

              NameField(controller: nameController),

              ColorSelector(selectedColor: selectedColor),

              IconSelector(selectedIcon: selectedIcon),

              GoalField(controller: goalController),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: CustomButton(
              isLoading: createCategoryFn.isPending,
              onPressed: handleCreate,
              label: 'Salvar categoria',
            ),
          ),
        ),
      ),
    );
  }
}
