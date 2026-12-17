import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/transaction/widgets/transaction_type_selector.dart';
import 'package:fincash/modules/transaction/mutation/transaction_mutations.dart';
import 'package:fincash/modules/transaction/dto/update_transaction.dto.dart';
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

              _amountField(controller: amountController),

              _titleField(controller: titleController),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  _fieldLabel(text: 'Categoria'),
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
            child: LoadingButton(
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

Widget _titleField({required TextEditingController controller}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: 8,
    children: [
      _fieldLabel(text: 'Descrição'),

      TextField(
        controller: controller,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
        decoration: const InputDecoration(hintText: 'Descrição da transação'),
      ),
    ],
  );
}

Widget _amountField({required TextEditingController controller}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Builder(
        builder: (context) {
          final scheme = Theme.of(context).colorScheme;

          return Container(
            width: double.infinity,
            constraints: const BoxConstraints(minHeight: 128),
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            decoration: BoxDecoration(
              color: scheme.brightness == Brightness.dark
                  ? const Color(0xFF000000)
                  : const Color(0xFF111111),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Valor',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: controller,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 48,
                    height: 1,
                    fontWeight: FontWeight.w800,
                  ),
                  cursorColor: Colors.white,
                  decoration: const InputDecoration(
                    isDense: true,
                    filled: false,
                    prefixText: 'R\$ ',
                    prefixStyle: TextStyle(
                      color: Colors.white,
                      fontSize: 48,
                      height: 1,
                      fontWeight: FontWeight.w800,
                    ),
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              ],
            ),
          );
        },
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
