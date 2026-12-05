import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/settings/mutation/update_settings_mutation.dart';
import 'package:fincash/modules/settings/dto/update_settings.dto.dart';
import 'package:fincash/modules/settings/models/theme_preference.dart';

import 'package:fincash/core/theme/theme_controller.dart';

import 'package:fincash/modules/auth/mutation/auth_mutations.dart';

import 'package:fincash/utils/api_error_handler.dart';
import 'package:fincash/utils/snackbar.dart';

class HomeScreenMenu extends HookWidget {
  const HomeScreenMenu({super.key});

  @override
  Widget build(BuildContext context) {
    final logoutMutation = useLogoutMutation();
    final updateSettingsMutation = useUpdateUserSettingsMutation();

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
      }
    }

    Future<void> handleThemeChange() async {
      final controller = ThemeController.instace;

      final currentTheme = controller.themePreference;

      final newTheme = currentTheme == ThemePreference.dark
          ? ThemePreference.light
          : ThemePreference.dark;

      try {
        await updateSettingsMutation.mutateAsync(
          UpdateSettingsDto(theme: newTheme),
        );
      } on DioException catch (e) {
        if (!context.mounted) return;

        Snackbar.error(
          context: context,
          message: ApiErrorHandler.getMessage(e),
        );
      }
    }

    return PopupMenuButton<String>(
      icon: const Icon(Icons.more_vert),
      onSelected: (value) {
        switch (value) {
          case 'profile':
            Navigator.pushNamed(context, '/home', arguments: 3);
            break;

          case 'theme':
            handleThemeChange();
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
              final theme = ThemeController.instace.themePreference;

              return ListTile(
                leading: Icon(
                  theme == ThemePreference.dark
                      ? Icons.dark_mode
                      : theme == ThemePreference.light
                      ? Icons.light_mode
                      : Icons.brightness_auto,
                ),
                title: Text(switch (theme) {
                  ThemePreference.dark => 'Tema escuro',
                  ThemePreference.light => 'Tema claro',
                  ThemePreference.system => 'Tema automático',
                }),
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
  }
}
