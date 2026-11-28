import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/user/queries/user_query.dart';
import 'package:fincash/modules/user/widgets/user_info_item.dart';
import 'package:fincash/modules/auth/mutation/auth_mutations.dart';

import 'package:fincash/widgets/common/skeleton_box.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:fincash/utils/api_error_handler.dart';

class ProfileScreen extends HookWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userQuery = useUserQuery();
    final logoutMutation = useLogoutMutation();

    Future<void> handleLogout() async {
      try {
        await logoutMutation.mutateAsync(null);

        if (!context.mounted) return;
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

    final List<Map<String, dynamic>> accountItems = [
      {
        'icon': Icons.account_circle_outlined,
        'label': 'Dados da conta',
        'onPressed': () => Navigator.of(context).pushNamed("/account"),
      },
      {
        'icon': Icons.category,
        'label': 'Categorias',
        'onPressed': () =>
            Navigator.of(context).pushNamed("/home", arguments: 2),
      },
      {
        'icon': Icons.lock_outline,
        'label': 'Alterar senha',
        'onPressed': () => Navigator.of(context).pushNamed("/change-password"),
      },
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          'Perfil',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (userQuery.isLoading) {
              return Center(child: SkeletonBox(height: 100));
            }

            if (userQuery.isError) {
              return Center(child: Text('Erro ao buscar dados do usuário'));
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Column(
                  children: [
                    UserInfoItem(user: userQuery.dataOrNull!),

                    const SizedBox(height: 30),

                    ListView.separated(
                      shrinkWrap: true,
                      separatorBuilder: (context, index) => SizedBox(height: 5),
                      physics: const NeverScrollableScrollPhysics(),

                      itemCount: accountItems.length,
                      itemBuilder: (context, index) {
                        final item = accountItems[index];

                        return _AccountItems(
                          icon: item['icon'],
                          label: item['label'],
                          onPressed: item['onPressed'],
                        );
                      },
                    ),

                    const SizedBox(height: 18),

                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                      ),
                      onPressed: logoutMutation.isPending ? null : handleLogout,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        spacing: 10,
                        children: [
                          Icon(Icons.logout, size: 22),
                          Text(
                            'Sair da conta',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _AccountItems extends StatelessWidget {
  final IconData icon;
  final String label;
  final Function onPressed;

  const _AccountItems({
    required this.icon,
    required this.onPressed,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      tileColor: colorScheme.onPrimary,
      contentPadding: const EdgeInsets.all(8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16),
      ),

      onTap: () => onPressed(),

      leading: CircleAvatar(child: Icon(icon)),

      title: Text(label),

      trailing: Icon(Icons.chevron_right, size: 28),
    );
  }
}
