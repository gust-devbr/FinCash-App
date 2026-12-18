import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/user/model/user.dart';
import 'package:fincash/modules/auth/mutation/auth_mutations.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:fincash/utils/api_error_handler.dart';
import 'package:fincash/utils/get_avatar_initials.dart';

import 'package:fincash/widgets/common/drawer_expendable_item.dart';

class AppSidebar extends HookWidget {
  final User user;

  const AppSidebar({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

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
      }
    }

    void onNavigate({required String route, Object? arguments}) =>
        Navigator.pushNamed(context, route, arguments: arguments);

    return Drawer(
      width: 300,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _userInfo(user: user, context: context),

              const SizedBox(height: 20),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  _groupLabel(text: 'PRINCIPAL', context: context),
                  DrawerExpandableItem(
                    label: 'Início',
                    icon: Icons.home_outlined,
                    colorScheme: colorScheme,
                    children: [
                      _drawerItem(
                        label: 'Início',
                        icon: Icons.home_outlined,
                        colorScheme: colorScheme,
                        onPressed: () {},
                        isActive: true,
                      ),
                      _drawerItem(
                        label: 'Transações',
                        icon: Icons.list_outlined,
                        colorScheme: colorScheme,
                        onPressed: () =>
                            onNavigate(route: '/home', arguments: 1),
                      ),
                      _drawerItem(
                        label: 'Nova transação',
                        icon: Icons.add_outlined,
                        colorScheme: colorScheme,
                        onPressed: () =>
                            onNavigate(route: '/create-transaction'),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  _groupLabel(text: 'CATEGORIAS', context: context),
                  DrawerExpandableItem(
                    label: 'Categorias',
                    icon: Icons.category_outlined,
                    colorScheme: colorScheme,
                    children: [
                      _drawerItem(
                        label: 'Todas as categorias',
                        icon: Icons.list_outlined,
                        colorScheme: colorScheme,
                        onPressed: () =>
                            onNavigate(route: '/home', arguments: 2),
                      ),
                      _drawerItem(
                        label: 'Nova categoria',
                        icon: Icons.add_outlined,
                        colorScheme: colorScheme,
                        onPressed: () => onNavigate(route: '/create-category'),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 5,
                children: [
                  _groupLabel(text: 'CONTA', context: context),

                  DrawerExpandableItem(
                    label: 'Conta',
                    icon: Icons.person_outlined,
                    colorScheme: colorScheme,
                    children: [
                      _drawerItem(
                        label: 'Perfil',
                        icon: Icons.person_outline,
                        colorScheme: colorScheme,
                        onPressed: () =>
                            onNavigate(route: '/home', arguments: 3),
                      ),
                      _drawerItem(
                        label: 'Dados da conta',
                        icon: Icons.person_2_rounded,
                        colorScheme: colorScheme,
                        onPressed: () => onNavigate(route: '/account'),
                      ),
                      _drawerItem(
                        label: 'Alterar senha',
                        icon: Icons.lock_outlined,
                        colorScheme: colorScheme,
                        onPressed: () => onNavigate(route: '/change-password'),
                      ),
                    ],
                  ),
                ],
              ),

              const Spacer(),

              _drawerItem(
                label: 'Sair',
                icon: Icons.logout_outlined,
                colorScheme: colorScheme,
                onPressed: handleLogout,
                variant: ItemStyle.destructive,
                isDisabled: logoutMutation.isPending,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget _groupLabel({required String text, required BuildContext context}) {
  final colorScheme = Theme.of(context).colorScheme;
  return Text(
    text,
    style: TextStyle(
      color: colorScheme.secondary,
      fontSize: 16,
      fontWeight: FontWeight.bold,
    ),
  );
}

Widget _drawerItem({
  required String label,
  required IconData icon,
  required ColorScheme colorScheme,
  required Function onPressed,
  bool isDisabled = false,
  ItemStyle variant = ItemStyle.normal,
  bool isActive = false,
}) {
  final Map<ItemStyle, dynamic> style = {
    ItemStyle.destructive: {
      "background": colorScheme.errorContainer.withValues(alpha: 0.3),
      "foreground": colorScheme.error,
    },
    ItemStyle.normal: {
      "background": isActive
          ? colorScheme.primary
          : colorScheme.primary.withValues(alpha: 0.02),
      "foreground": isActive ? colorScheme.onPrimary : colorScheme.primary,
    },
  };

  return GestureDetector(
    onTap: isDisabled ? null : () => onPressed(),
    child: Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: style[variant]['background'],
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        spacing: 10,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(icon, color: style[variant]['foreground'], size: 24),
          Text(
            label,
            style: TextStyle(
              color: style[variant]['foreground'],
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _userInfo({required User user, required BuildContext context}) {
  final colorScheme = Theme.of(context).colorScheme;
  final textTheme = Theme.of(context).textTheme;

  return ListTile(
    tileColor: colorScheme.primary.withValues(alpha: 0.1),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(16),
    ),

    leading: SizedBox(
      width: 50,
      height: 50,
      child: CircleAvatar(
        backgroundColor: colorScheme.onPrimary,
        child: Text(
          getAvatarInitials(user.name),
          style: TextStyle(fontSize: 20),
        ),
      ),
    ),
    title: Text(user.name, style: textTheme.titleLarge),
    subtitle: Text(user.email),
  );
}

enum ItemStyle { normal, destructive }
