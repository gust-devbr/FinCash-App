import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/category/model/category.dart';
import 'package:fincash/modules/category/dto/update_category.dto.dart';
import 'package:fincash/modules/category/mutations/category_mutations.dart';
import 'package:fincash/modules/category/widgets/category_color_picker.dart';
import 'package:fincash/modules/category/widgets/category_icon_picker.dart';

import 'package:fincash/utils/convert_colors.dart';
import 'package:fincash/utils/snackbar.dart';

import 'package:fincash/widgets/common/loading_button.dart';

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
            _nameField(controller: nameController),

            const SizedBox(height: 24),

            _colorSelector(selectedColor: selectedColor),

            const SizedBox(height: 24),

            _iconSelector(selectedIcon: selectedIcon),
          ],
        ),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: LoadingButton(
            isLoading: updateCategoryMutation.isPending,
            onPressed: handleUpdate,
            label: 'Salvar categoria',
          ),
        ),
      ),
    );
  }
}

Widget _nameField({required TextEditingController controller}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 5,
    children: [
      _fieldLabel(text: 'Nome'),
      TextField(
        controller: controller,
        decoration: InputDecoration(
          hint: Text('Nome da categoria'),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    ],
  );
}

Widget _colorSelector({required ValueNotifier<Color> selectedColor}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 5,
    children: [
      _fieldLabel(text: 'Cor'),

      CategoryColorPicker(
        selectedColor: selectedColor.value,
        onColorSelected: (color) {
          selectedColor.value = color;
        },
      ),
    ],
  );
}

Widget _iconSelector({required ValueNotifier<String> selectedIcon}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 5,
    children: [
      _fieldLabel(text: 'Ícone'),

      CategoryIconPicker(
        selectedIcon: selectedIcon.value,
        onIconSelected: (icon) {
          selectedIcon.value = icon;
        },
      ),
    ],
  );
}

// Widget _goalField({required TextEditingController controller}) {
//   return Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     spacing: 5,
//     children: [
//       _fieldLabel(text: 'Meta'),
//       TextField(
//         controller: controller,
//         keyboardType: const TextInputType.numberWithOptions(decimal: true),
//         decoration: InputDecoration(
//           hintText: 'Ex.: 300,00',
//           prefixText: 'R\$ ',
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//       ),
//     ],
//   );
// }

Widget _fieldLabel({required String text}) {
  return Text(
    text,
    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
  );
}
