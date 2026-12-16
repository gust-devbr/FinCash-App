import 'package:fincash/modules/transaction/dto/update_transaction.dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/transaction/mutation/transaction_mutations.dart';
import 'package:fincash/modules/transaction/dto/create_transaction.dto.dart';
import 'package:fincash/modules/transaction/model/transaction_type.dart';
import 'package:fincash/modules/transaction/model/transaction.dart';

import 'package:fincash/modules/category/queries/category_queries.dart';
import 'package:fincash/modules/category/widgets/category_select.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/widgets/common/loading_button.dart';

class UpdateTransactionScreen extends HookWidget {
  final Transaction transaction;

  const UpdateTransactionScreen({super.key, required this.transaction});

  @override
  Widget build(BuildContext context) {
    // Hooks
    final updateTransactionFn = useUpdateTransactionMutation();

    final selectedCategoryId = useState<String?>(null);
    final selectedType = useState<TransactionType>(TransactionType.income);

    final categoriesQuery = useCategoriesQuery();

    final titleController = useTextEditingController();
    final amountController = useTextEditingController();

    useEffect(() {
      titleController.text = transaction.title;
      amountController.text = transaction.amount.toString();
      selectedType.value = transaction.type;
      selectedCategoryId.value = transaction.categoryId;
      return null;
    }, []);

    Future<void> handleUpdate() async {
      final name = titleController.text.trim();
      final amount = double.tryParse(
        amountController.text.replaceAll(',', '.'),
      );

      if (name.isEmpty) {
        Snackbar.warning(
          context: context,
          message: 'Insira um nome para a transação',
        );
        return;
      }

      if (amount == null || amount <= 0) {
        Snackbar.warning(context: context, message: 'Insira um valor válido');
        return;
      }

      if (selectedCategoryId.value == null) {
        Snackbar.warning(context: context, message: 'Selecione uma categoria');
        return;
      }

      final dto = UpdateTransactionDto(
        id: transaction.id,
        title: name,
        categoryId: selectedCategoryId.value!,
        amount: amount,
        type: selectedType.value,
      );

      await updateTransactionFn.mutateAsync(dto);

      if (!context.mounted) return;

      Navigator.pop(context);
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),

      child: Scaffold(
        appBar: AppBar(title: const Text('Editar Transação')),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _titleField(controller: titleController),

              _amountField(controller: amountController),

              _categorySelectField(selectedType: selectedType),

              // Exemplo considerando que a query retorna uma lista de categorias.
              switch (categoriesQuery) {
                QueryPending() => const Center(
                  child: CircularProgressIndicator(),
                ),

                QueryError(:final error) => Text('Erro: $error'),

                QuerySuccess(:final data) => CategorySelect(
                  categories: data,
                  selectedCategoryId: selectedCategoryId.value,
                  onChanged: (value) {
                    selectedCategoryId.value = value;
                  },
                ),
              },
            ],
          ),
        ),

        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: LoadingButton(
              isLoading: updateTransactionFn.isPending,
              onPressed: handleUpdate,
              label: 'Salvar transação',
            ),
          ),
        ),
      ),
    );
  }
}

Widget _titleField({required TextEditingController controller}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 5,
    children: [
      _fieldLabel(text: 'Título'),

      TextField(
        controller: controller,
        decoration: InputDecoration(
          hint: Text('Título da transação'),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    ],
  );
}

Widget _amountField({required TextEditingController controller}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 5,
    children: [
      _fieldLabel(text: 'Valor'),

      TextField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        decoration: InputDecoration(
          prefixText: 'R\$',
          border: OutlineInputBorder(),
        ),
      ),
    ],
  );
}

Widget _categorySelectField({
  required ValueNotifier<TransactionType> selectedType,
}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 5,
    children: [
      DropdownButtonFormField<TransactionType>(
        initialValue: selectedType.value,
        decoration: const InputDecoration(border: OutlineInputBorder()),
        items: TransactionType.values.map((type) {
          return DropdownMenuItem(
            value: type,
            child: Text(type == TransactionType.income ? 'Receita' : 'Despesa'),
          );
        }).toList(),
        onChanged: (value) {
          if (value != null) {
            selectedType.value = value;
          }
        },
      ),
    ],
  );
}

Widget _fieldLabel({required String text}) {
  return Text(
    text,
    style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
  );
}
