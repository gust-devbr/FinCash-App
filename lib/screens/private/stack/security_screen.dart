import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:fincash/utils/api_error_handler.dart';

import 'package:fincash/widgets/common/account_item.dart';
import 'package:fincash/widgets/common/custom_button.dart';
import 'package:fincash/widgets/common/confirm_delete_dialog.dart';

import 'package:fincash/modules/auth/mutation/auth_mutations.dart';

class SecurityScreen extends HookWidget {
  const SecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final logoutAllMutation = useLogoutAllMutation();
    final colorScheme = Theme.of(context).colorScheme;

    Future<void> handleLogout() async {
      try {
        final response = await logoutAllMutation.mutateAsync(null);

        if (!context.mounted) return;

        Snackbar.success(
          context: context,
          message:
              "${response.data?.revokedSessions ?? 0} sessões foram encerradas.",
        );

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

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,

        centerTitle: true,
        title: Text(
          'Segurança',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5,
            children: [
              Text('Conta'),
              AccountItem(
                icon: Icons.lock_outline,
                label: 'Alterar senha',
                onPressed: () =>
                    Navigator.pushNamed(context, '/change-password'),
                colorScheme: colorScheme,
              ),
              AccountItem(
                isDisabled: true,
                icon: Icons.devices_outlined,
                label: 'Dispositivos conectados',
                onPressed: () => {},
                colorScheme: colorScheme,
                trailing: Text(
                  'Em breve',
                  style: TextStyle(fontSize: 12, color: colorScheme.secondary),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Zona de perigo',
                style: TextStyle(color: colorScheme.errorContainer),
              ),
              AccountItem(
                variant: AccountItemVariant.destructive,
                icon: Icons.devices_outlined,
                description: 'Apaga seus dados permanentemente',
                label: 'Excluir minha conta',
                onPressed: () =>
                    Navigator.pushNamed(context, '/delete-account'),
                colorScheme: colorScheme,
              ),

              const Spacer(),

              CustomButton(
                variant: ButtonVariant.contained,
                onPressed: () async {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return CustomAlertDialog(
                        title: 'Encerrar todas as sessões',
                        icon: Icons.info_outlined,
                        message: 'Todos os dispositivos que estiverem conectados à sua conta serão desconectados.',
                        onConfirm: () async {
                          await handleLogout();
                        },
                      );
                    },
                  );
                },
                icon: Icons.logout_outlined,
                label: 'Encerrar todas as sessões',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
