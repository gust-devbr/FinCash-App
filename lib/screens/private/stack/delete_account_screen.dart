import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/user/mutations/delete_user_mutation.dart';
import 'package:fincash/modules/user/dto/delete_user.dto.dart';

import 'package:fincash/widgets/common/confirm_delete_dialog.dart';
import 'package:fincash/widgets/common/custom_button.dart';

import 'package:fincash/utils/api_error_handler.dart';
import 'package:fincash/utils/snackbar.dart';

class DeleteAccountScreen extends HookWidget {
  const DeleteAccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isKeyboardOpen = MediaQuery.of(context).viewInsets.bottom > 0;

    final deleteAccountMutation = useDeleteAccountMutation();

    final passwordController = useTextEditingController();
    final password = passwordController.text.trim();

    useListenable(passwordController);

    final hasChange = password.isNotEmpty;

    Future<void> handleDelete() async {
      try {
        if (password.isEmpty) return;

        final response = await deleteAccountMutation.mutateAsync(
          DeleteUserDto(password: password),
        );

        if (!context.mounted) return;

        Snackbar.success(context: context, message: response.message);

        Navigator.pushNamedAndRemoveUntil(
          context,
          '/welcome',
          (route) => false,
        );
      } on DioException catch (e) {
        if (!context.mounted) return;
        Snackbar.error(
          context: context,
          message: ApiErrorHandler.getMessage(e),
        );
      }
    }

    Future<void> confirmDialog() async {
      showDialog(
        context: context,
        builder: (context) {
          return CustomAlertDialog(
            title: 'Confirmar esta ação?',
            message: '',
            isLoading: deleteAccountMutation.isPending,
            icon: Icons.info_outlined,
            onConfirm: () async {
              await handleDelete();
            },
          );
        },
      );
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),

      child: Scaffold(
        appBar: AppBar(elevation: 0, backgroundColor: Colors.transparent),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsetsGeometry.all(16),
            child: Column(
              crossAxisAlignment: .start,
              spacing: 5,
              children: [
                Text(
                  "Excluir conta",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
                Text(
                  "Para confirmar a exclusão, digite sua senha",
                  style: TextStyle(fontSize: 16, color: colorScheme.secondary),
                ),

                const SizedBox(height: 20),

                ListTile(
                  tileColor: colorScheme.primaryContainer,
                  contentPadding: const EdgeInsets.all(10),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(16),
                  ),
                  title: Text(
                    "Essa ação não pode ser desfeita",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    "Todos os seus dados e transações serão apagados permanentemente.",
                  ),
                ),

                const SizedBox(height: 10),

                Text('Senha', style: TextStyle(color: colorScheme.secondary)),
                TextField(
                  autofocus: false,
                  controller: passwordController,
                  decoration: InputDecoration(hint: Text('Digite sua senha')),
                ),

                const Spacer(),

                if (!isKeyboardOpen)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 10,
                    children: [
                      CustomButton(
                        isDisabled: password.isEmpty,
                        isLoading: deleteAccountMutation.isPending,
                        variant: ButtonVariant.contained,
                        onPressed: () async {
                          await confirmDialog();
                        },
                        label: 'Excluir minha conta',
                      ),
                      CustomButton(
                        variant: ButtonVariant.outlined,
                        onPressed: () {
                          passwordController.clear();
                          Navigator.pop(context);
                        },
                        label: 'Cancelar',
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
