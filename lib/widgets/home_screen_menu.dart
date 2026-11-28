import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/core/theme/theme_controller.dart';

import 'package:fincash/modules/auth/mutation/auth_mutations.dart';

import 'package:fincash/utils/api_error_handler.dart';
import 'package:fincash/utils/snackbar.dart';

class HomeScreenMenu extends HookWidget {
  const HomeScreenMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final logoutMutation = useLogoutMutation();

    Future<void> handleLogout() async {
      try {
        final response = await logoutMutation.mutateAsync(null);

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
        rethrow;
      }
    }

    return Builder(
      builder: (context) {
        return PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          onSelected: (value) {
            switch (value) {
              case 'profile':
                Navigator.pushNamed(context, '/home', arguments: 3);
                break;
              case 'theme':
                ThemeController.instace.changeTheme();
                break;
              case 'logout':
                handleLogout();
                break;
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'profile',
              child: ListTile(
                leading: Icon(Icons.person_outline),
                title: Text('Meu perfil'),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            PopupMenuItem(
              value: 'theme',
              child: ListenableBuilder(
                listenable: ThemeController.instace,
                builder: (context, child) {
                  final isDark = ThemeController.instace.isDarkTheme;

                  return ListTile(
                    leading: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
                    title: Text(isDark ? 'Escuro' : 'Claro'),
                    contentPadding: EdgeInsets.zero,
                  );
                },
              ),
            ),

            const PopupMenuDivider(),

            const PopupMenuItem(
              value: 'logout',
              child: ListTile(
                leading: Icon(Icons.logout, color: Colors.red),
                title: Text('Sair', style: TextStyle(color: Colors.red)),
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ],
        );
      },
    );
  }
}
