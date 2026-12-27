import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/modules/transaction/widgets/transaction_type_selector.dart';
import 'package:fincash/modules/transaction/mutation/transaction_mutations.dart';
import 'package:fincash/modules/transaction/dto/update_transaction.dto.dart';
import 'package:fincash/modules/transaction/model/transaction_type.dart';
import 'package:fincash/modules/transaction/model/transaction.dart';

import 'package:fincash/modules/category/queries/category_queries.dart';
import 'package:fincash/modules/category/widgets/category_select.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:fincash/widgets/common/custom_button.dart';
import 'package:fincash/widgets/shared/field_label.dart';

import './widgets/amount_field.dart';
import './widgets/title_field.dart';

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

    useListenable(titleController);
    useListenable(amountController);

    final hasChange =
        selectedCategoryId.value == transaction.categoryId &&
        selectedType.value == transaction.type &&
        titleController.text == transaction.title &&
        amountController.text == transaction.amount.toString();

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
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,

          title: const Text(
            'Editar transação',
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

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  FieldLabel(text: 'Categoria'),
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
                      onCreateCategory: () {
                        Navigator.pushNamed(context, '/create-category');
                      },
                    ),
                  },
                ],
              ),
            ],
          ),
        ),

        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: CustomButton(
              isDisabled: hasChange,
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
