// ignore_for_file: unnecessary_null_comparison

import 'package:fincash/modules/category/widgets/category_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/category/dto/create_category.dto.dart';
import 'package:fincash/modules/category/mutations/category_mutations.dart';
import 'package:fincash/modules/category/widgets/category_color_picker.dart';
import 'package:fincash/modules/category/widgets/category_icon_picker.dart';
import 'package:fincash/modules/category/constants/category_icons.dart';

import 'package:fincash/utils/convert_colors.dart';
import 'package:fincash/utils/snackbar.dart';

import 'package:fincash/widgets/common/loading_button.dart';

class CreateCategoryScreen extends HookWidget {
  const CreateCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final createCategoryFn = useCreateCategoryMutation();

    final selectedColor = useState(const Color(0xFF2878F0));
    final selectedIcon = useState('health');

    final nameController = useTextEditingController();
    final goalController = useTextEditingController();

    useListenable(nameController);
    useListenable(goalController);

    final hasChange =
        nameController.text != null &&
        goalController.text != null &&
        selectedIcon.value != null &&
        selectedColor.value != null;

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
          toolbarHeight: 72,
          leadingWidth: 72,
          leading: Padding(
            padding: const EdgeInsets.only(left: 16),
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
              ),
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.chevron_left, size: 28),
              ),
            ),
          ),
          title: const Text(
            'Nova categoria',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CategoryPreview(
                goalController: goalController,
                nameController: nameController,
                selectedIcon: selectedIcon.value,
              ),
              const SizedBox(height: 24),
              _nameField(controller: nameController),
              const SizedBox(height: 24),
              _colorSelector(selectedColor: selectedColor),
              const SizedBox(height: 24),
              _iconSelector(selectedIcon: selectedIcon),
              const SizedBox(height: 24),
              _goalField(controller: goalController),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: LoadingButton(
              isDisabled: hasChange,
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

Widget _nameField({required TextEditingController controller}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      _fieldLabel(text: 'Nome'),
      TextField(
        controller: controller,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        decoration: const InputDecoration(hintText: 'Nome da categoria'),
      ),
    ],
  );
}

Widget _colorSelector({required ValueNotifier<Color> selectedColor}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      _fieldLabel(text: 'Cor'),
      CategoryColorPicker(
        selectedColor: selectedColor.value,
        onColorSelected: (color) => selectedColor.value = color,
      ),
    ],
  );
}

Widget _iconSelector({required ValueNotifier<String> selectedIcon}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      _fieldLabel(text: 'Ícone'),
      CategoryIconPicker(
        selectedIcon: selectedIcon.value,
        onIconSelected: (icon) => selectedIcon.value = icon,
      ),
    ],
  );
}

Widget _goalField({required TextEditingController controller}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      _fieldLabel(text: 'Meta mensal'),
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

Widget _fieldLabel({required String text}) {
  return Text(
    text,
    style: const TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w700,
      color: Color(0xFF6D6D6D),
    ),
  );
}
