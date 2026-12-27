// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:flutter_query/flutter_query.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/transaction/mutation/transaction_mutations.dart';
import 'package:fincash/modules/transaction/dto/create_transaction.dto.dart';
import 'package:fincash/modules/transaction/model/transaction_type.dart';
import 'package:fincash/modules/transaction/widgets/transaction_type_selector.dart';

import 'package:fincash/modules/category/queries/category_queries.dart';
import 'package:fincash/modules/category/widgets/category_select.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:fincash/widgets/common/custom_button.dart';

import 'widgets/title_field.dart';
import 'widgets/loading_categories.dart';
import 'widgets/amount_field.dart';

class CreateTransactionScreen extends HookWidget {
  const CreateTransactionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Hooks
    final createTransactionFn = useCreateTransactionMutation();

    final selectedCategoryId = useState<String?>(null);
    final selectedType = useState<TransactionType>(TransactionType.expense);

    final categoriesQuery = useCategoriesQuery();

    final titleController = useTextEditingController();
    final amountController = useTextEditingController();

    useListenable(titleController);
    useListenable(amountController);

    final hasChange =
        selectedCategoryId.value != null &&
        selectedType.value != null &&
        titleController.text.isNotEmpty &&
        amountController.text.isNotEmpty;

    Future<void> handleCreate() async {
      final name = titleController.text.trim();
      final amount = double.tryParse(
        amountController.text.replaceAll(',', '.'),
      );

      if (amount == null || amount <= 0) {
        Snackbar.warning(context: context, message: 'Insira um valor válido');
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

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),

      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,

          title: const Text(
            'Nova transação',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
          ),
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              TransactionTypeSelector(
                selectedType: selectedType.value,
                onChanged: (value) => selectedType.value = value,
              ),

              AmountField(controller: amountController),

              TitleField(controller: titleController),

              // Exemplo considerando que a query retorna uma lista de categorias.
              switch (categoriesQuery) {
                QueryPending() => LoadingCategories(),

                QueryError(:final error) => Text('Erro: $error'),

                QuerySuccess(:final data) => CategorySelect(
                  categories: data,
                  selectedCategoryId: selectedCategoryId.value,
                  onChanged: (value) {
                    selectedCategoryId.value = value;
                  },
                  onCreateCategory: () {
                    Navigator.pushNamed(context, '/create-category');
                  },
                ),
              },
            ],
          ),
        ),

        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: CustomButton(
              isDisabled: !hasChange,
              isLoading: createTransactionFn.isPending,
              onPressed: handleCreate,
              label: 'Salvar transação',
            ),
          ),
        ),
      ),
    );
  }
}
