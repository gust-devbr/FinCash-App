import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'package:fincash/modules/user/model/user.dart';
import 'package:fincash/modules/user/queries/user_query.dart';
import 'package:fincash/modules/user/dto/update-user.dto.dart';
import 'package:fincash/modules/user/mutations/update_user_mutation.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:fincash/utils/api_error_handler.dart';
import 'package:fincash/utils/get_avatar_initials.dart';

import 'package:fincash/widgets/common/loading_button.dart';

class AccountScreen extends HookWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final updateUserMutation = useUpdateUserMutation();
    final userQuery = useUserQuery();
    final user = userQuery.dataOrNull;

    final nameController = useTextEditingController();
    final emailController = useTextEditingController();

    final name = useValueListenable(nameController);
    final email = useValueListenable(emailController);

    final hasChanges =
        user != null && (user.name != name.text || user.email != email.text);

    useEffect(() {
      if (user == null) return;

      nameController.text = user.name;
      emailController.text = user.email;
      return null;
    }, [user]);

    void handleUpdate() async {
      try {
        if (name.text.isEmpty || email.text.isEmpty) {
          Snackbar.warning(context: context, message: 'Complete os campos');
          return;
        }

        if (!email.text.contains("@") || !email.text.endsWith(".com")) {
          Snackbar.warning(
            context: context,
            message: 'Insira um e-mail válido',
          );
          return;
        }

        final response = await updateUserMutation.mutateAsync(
          UpdateUserDto(name: name.text, email: email.text),
        );

        if (!context.mounted) return;

        Snackbar.success(context: context, message: response.message);

        Navigator.pop(context);

        nameController.clear();
        emailController.clear();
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
            'Dados da conta',
            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
          ),
        ),

        body: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: Column(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _userAvatar(colorScheme: colorScheme, user: user),

                const SizedBox(height: 20),

                _field(
                  controller: nameController,
                  label: 'Altera seu nome',
                  inputType: TextInputType.name,
                ),

                const SizedBox(height: 10),

                _field(
                  controller: emailController,
                  label: 'Altera seu e-mail',
                  inputType: TextInputType.emailAddress,
                ),

                const SizedBox(height: 10),

                _toChangePasswordItem(
                  colorScheme: colorScheme,
                  onPressed: () =>
                      Navigator.pushNamed(context, '/change-password'),
                ),

                const SizedBox(height: 30),

                LoadingButton(
                  isLoading: updateUserMutation.isPending,
                  isDisabled: !hasChanges,
                  onPressed: handleUpdate,
                  label: 'Salvar alterações',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _userAvatar({required ColorScheme colorScheme, required User? user}) {
  return SizedBox(
    width: 80,
    height: 80,
    child: CircleAvatar(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      child: Text(
        getAvatarInitials(user!.name),
        style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
      ),
    ),
  );
}

Widget _toChangePasswordItem({
  required ColorScheme colorScheme,
  required Function onPressed,
}) {
  return ListTile(
    tileColor: colorScheme.onPrimary,
    contentPadding: const EdgeInsets.all(8),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(16),
    ),
    onTap: () => onPressed(),
    leading: CircleAvatar(child: Icon(Icons.lock_outline)),
    title: Text('Alterar senha'),
    trailing: Icon(Icons.chevron_right, size: 28),
  );
}

Widget _field({
  required TextEditingController controller,
  required String label,
  required TextInputType inputType,
}) {
  return TextField(
    controller: controller,
    autofocus: false,
    keyboardType: inputType,
    decoration: InputDecoration(
      contentPadding: const EdgeInsets.fromLTRB(16, 22, 16, 22),
      label: Text(label),
    ),
  );
}
