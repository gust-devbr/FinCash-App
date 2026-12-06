import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/category/model/category.dart';
import 'package:fincash/modules/category/dto/update_category.dto.dart';
import 'package:fincash/modules/category/mutations/category_mutations.dart';
import 'package:fincash/modules/category/widgets/category_color_picker.dart';
import 'package:fincash/modules/category/widgets/category_icon_picker.dart';

import 'package:fincash/utils/convert_colors.dart';
import 'package:fincash/utils/snackbar.dart';

class UpdateCategoryScreen extends HookWidget {
  final Category category;

  const UpdateCategoryScreen({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    // Hooks
    final updateCategoryMutation = useUpdateCategoryMutation();

    final selectedColor = useState(const Color(0xFF2878F0));
    final selectedIcon = useState('restaurant');

    final nameController = useTextEditingController();

    useEffect(() {
      selectedIcon.value = category.icon;
      nameController.text = category.name;
      selectedColor.value = ConvertColors.hexToColor(category.color);
      return null;
    }, [category]);

    Future<void> handleUpdate() async {
      final name = nameController.text.trim();

      if (name.isEmpty) {
        Snackbar.warning(
          context: context,
          message: 'Insira um nome para categoria',
        );
        return;
      }

      final dto = UpdateCategoryDto(
        id: category.id,
        name: name,
        color: ConvertColors.colorToHex(selectedColor.value),
        icon: selectedIcon.value,
      );

      await updateCategoryMutation.mutateAsync(dto);

      if (!context.mounted) return;

      Navigator.pop(context);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Editar Categoria')),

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
              onPressed: handleUpdate,
              child: updateCategoryMutation.isPending
                  ? CircularProgressIndicator()
                  : const Text('Salvar Categoria'),
            ),
          ),
        ),
      ),
    );
  }
}
