// ignore_for_file: use_build_context_synchronously

import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:fincash/utils/api_error_handler.dart';

import 'package:fincash/modules/auth/dto/register.dto.dart';
import 'package:fincash/modules/auth/mutation/auth_mutations.dart';

class RegisterForm extends HookWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    final registerMutation = useRegisterMutation();

    final _nameController = useTextEditingController();
    final _emailController = useTextEditingController();
    final _passwordController = useTextEditingController();

    final showPass = useState(true);

    Future<void> handleLogin() async {
      final name = _nameController.text.trim();
      final email = _emailController.text.trim();
      final password = _passwordController.text;

      if (name.isEmpty || email.isEmpty || password.isEmpty) {
        Snackbar.warning(context: context, message: 'Complete os campos');
        return;
      }

      if (!_emailController.text.trim().contains('@') ||
          !_emailController.text.trim().endsWith('.com')) {
        Snackbar.error(context: context, message: 'E-mail inválido');
        return;
      }

      try {
        final response = await registerMutation.mutateAsync(
          RegisterDto(name: name, email: email, password: password),
        );

        if (!context.mounted) return;

        Snackbar.success(context: context, message: response.message);

        Navigator.of(context)
            .pushNamedAndRemoveUntil('/home', (route) => false);

        _nameController.clear();
        _emailController.clear();
        _passwordController.clear();
      } on DioException catch (e) {
        if (!context.mounted) return;

        Snackbar.error(
          context: context,
          message: ApiErrorHandler.getMessage(e),
        );
      }
    }

    final colorScheme = Theme.of(context).colorScheme;

    return Builder(
      builder: (context) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _nameController,
              keyboardType: TextInputType.name,
              decoration: InputDecoration(
                labelText: 'Nome',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                prefixIcon: const Icon(Icons.account_box),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'E-mail',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                prefixIcon: const Icon(Icons.email_outlined),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: _passwordController,
              obscureText: showPass.value,
              decoration: InputDecoration(
                labelText: 'Senha',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
                prefixIcon: const Icon(Icons.lock_outlined),
                suffixIcon: IconButton(
                  onPressed: () {
                    showPass.value = !showPass.value;
                  },
                  icon: Icon(
                    showPass.value ? Icons.visibility_off : Icons.visibility,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  padding: EdgeInsets.fromLTRB(0, 15, 0, 15),
                ),
                onPressed: handleLogin,
                child: registerMutation.isPending
                    ? CircularProgressIndicator(color: colorScheme.onPrimary)
                    : const Text(
                        'Criar conta',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
              ),
            ),
          ],
        );
      },
    );
  }
}
