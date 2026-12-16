import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/utils/api_error_handler.dart';
import 'package:fincash/utils/snackbar.dart';

import 'package:fincash/modules/user/mutations/change_password_mutation.dart';
import 'package:fincash/modules/user/dto/change-password.dto.dart';

import 'package:fincash/widgets/common/loading_button.dart';

class ChangePasswordScreen extends HookWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final changePasswordMutation = useChangePasswordMutation();

    final currentPassword = useTextEditingController();
    final newPassword = useTextEditingController();
    final confirmNewPassword = useTextEditingController();

    void handleChange() async {
      try {
        if (!context.mounted) return;

        if (currentPassword.value.text.isEmpty ||
            newPassword.value.text.isEmpty ||
            confirmNewPassword.value.text.isEmpty) {
          Snackbar.warning(context: context, message: 'Complete os campos');
          return;
        }

        if (newPassword.text != confirmNewPassword.text) {
          Snackbar.warning(
            context: context,
            message: 'Senha de confirmação não é igual a nova senha',
          );
          return;
        }

        final response = await changePasswordMutation.mutateAsync(
          ChangePasswordDto(
            currentPassword: currentPassword.value.text,
            newPassword: newPassword.value.text,
          ),
        );

        Snackbar.success(context: context, message: response.message);

        Navigator.pop(context);
      } on DioException catch (e) {
        if (!context.mounted) return;
        Snackbar.error(
          context: context,
          message: ApiErrorHandler.getMessage(e),
        );
      }
    }

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          centerTitle: true,
          backgroundColor: Colors.transparent,
          title: Text(
            'Alterar senha',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Column(
            spacing: 18,
            children: [
              Text(
                'Para sua segurança, confirme a nova senha',
                style: TextStyle(fontSize: 18, color: colorScheme.secondary),
              ),

              TextField(
                controller: currentPassword,
                decoration: InputDecoration(
                  label: Text('Senha atual'),
                  errorBorder: changePasswordMutation.isError
                      ? InputBorder.none
                      : null,
                ),
              ),

              TextField(
                controller: newPassword,
                decoration: InputDecoration(
                  label: Text('Nova senha'),
                  helperText: 'Mínimo 6 caracteres',
                ),
              ),

              TextField(
                controller: confirmNewPassword,
                decoration: InputDecoration(
                  label: Text('Confirmar nova senha'),
                  helper: Row(
                    spacing: 5,
                    children: const [
                      Icon(Icons.info_outline, size: 18),
                      Text("As duas novas senhas precisam ser iguais."),
                    ],
                  ),
                ),
              ),

              LoadingButton(
                isLoading: changePasswordMutation.isPending,
                onPressed: handleChange,
                label: 'Salvar nova senha',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
