import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/transaction/mutation/transaction_mutations.dart';
import 'package:fincash/modules/transaction/dto/create_transaction.dto.dart';
import 'package:fincash/modules/transaction/model/transaction_type.dart';

import 'package:fincash/modules/category/queries/category_queries.dart';
import 'package:fincash/modules/category/widgets/category_select.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:flutter_query/flutter_query.dart';

class CreateTransactionScreen extends HookWidget {
  const CreateTransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Hooks
    final createTransactionFn = useCreateTransactionMutation();

    final selectedCategoryId = useState<String?>(null);
    final selectedType = useState<TransactionType>(TransactionType.income);

    final categoriesQuery = useCategoriesQuery();

    final titleController = useTextEditingController();
    final amountController = useTextEditingController();

    Future<void> handleCreate() async {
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

      final dto = CreateTransactionDto(
        title: name,
        categoryId: selectedCategoryId.value!,
        amount: amount,
        type: selectedType.value,
      );

      await createTransactionFn.mutateAsync(dto);

      if (!context.mounted) return;

      Navigator.pop(context);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Nova Transação')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(
                label: Text('Título da transação'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: amountController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: const InputDecoration(
                labelText: 'Valor',
                prefixText: 'R\$ ',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            const Text('Tipo da transação'),

            const SizedBox(height: 8),

            DropdownButtonFormField<TransactionType>(
              initialValue: selectedType.value,
              decoration: const InputDecoration(border: OutlineInputBorder()),
              items: TransactionType.values.map((type) {
                return DropdownMenuItem(
                  value: type,
                  child: Text(
                    type == TransactionType.income ? 'Receita' : 'Despesa',
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  selectedType.value = value;
                }
              },
            ),

            const SizedBox(height: 16),

            const Text('Categoria'),

            const SizedBox(height: 8),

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
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: createTransactionFn.isPending ? null : handleCreate,
              child: createTransactionFn.isPending
                  ? CircularProgressIndicator()
                  : const Text('Salvar Transação'),
            ),
          ),
        ),
      ),
    );
  }
}
