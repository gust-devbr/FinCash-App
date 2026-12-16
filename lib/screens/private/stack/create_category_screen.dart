import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/category/dto/create_category.dto.dart';
import 'package:fincash/modules/category/mutations/category_mutations.dart';
import 'package:fincash/modules/category/widgets/category_color_picker.dart';
import 'package:fincash/modules/category/widgets/category_icon_picker.dart';

import 'package:fincash/utils/convert_colors.dart';
import 'package:fincash/utils/snackbar.dart';

class CreateCategoryScreen extends HookWidget {
  const CreateCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Hooks
    final createCategoryFn = useCreateCategoryMutation();

    final selectedColor = useState(const Color(0xFF2878F0));
    final selectedIcon = useState('restaurant');

    final nameController = useTextEditingController();
    final goalController = useTextEditingController();

    Future<void> handleCreate() async {
      final name = nameController.text.trim();
      final goal = goalController.text.trim();

      if (name.isEmpty) {
        Snackbar.warning(
          context: context,
          message: 'Insira um nome para categoria',
        );
        return;
      }

      final dto = CreateCategoryDto(
        name: name,
        color: ConvertColors.colorToHex(selectedColor.value),
        icon: selectedIcon.value,
        goal: double.parse(goal),
      );

      await createCategoryFn.mutateAsync(dto);

      if (!context.mounted) return;

      Navigator.pop(context);
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),

      child: Scaffold(
        appBar: AppBar(title: const Text('Nova Categoria')),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  label: Text('Nome da categoria'),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              const Text('Cor da categoria'),

              CategoryColorPicker(
                selectedColor: selectedColor.value,
                onColorSelected: (color) {
                  selectedColor.value = color;
                },
              ),

              const SizedBox(height: 24),

              const Text('Ícone da categoria'),

              CategoryIconPicker(
                selectedIcon: selectedIcon.value,
                onIconSelected: (icon) {
                  selectedIcon.value = icon;
                },
              ),

              const SizedBox(height: 24),

              const Text('Meta da categoria'),

              TextField(
                controller: goalController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  hintText: 'Ex.: 300,00',
                  prefixText: 'R\$ ',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),

        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: handleCreate,
                child: createCategoryFn.isPending
                    ? CircularProgressIndicator()
                    : const Text('Salvar Categoria'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
