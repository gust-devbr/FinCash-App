import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import '../dto/sign_in.dto.dart';
import '../mutation/auth_mutations.dart';

import 'package:fincash/utils/snackbar.dart';
import 'package:fincash/utils/api_error_handler.dart';

import 'package:fincash/widgets/common/loading_button.dart';

class LoginForm extends HookWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    // Controllers
    final emailController = useTextEditingController();
    final passwordController = useTextEditingController();

    // Estado da senha
    final showPass = useState(true);

    // Mutation
    final signInMutation = useSignInMutation();

    Future<void> handleLogin() async {
      final email = emailController.text.trim();
      final password = passwordController.text;

      if (email.isEmpty || password.isEmpty) {
        Snackbar.warning(context: context, message: 'Complete os campos');
        return;
      }

      if (!email.contains('@') || !email.endsWith('.com')) {
        Snackbar.show(context: context, message: 'E-mail inválido');
        return;
      }

      try {
        final response = await signInMutation.mutateAsync(
          SignInDto(email: email, password: password),
        );

        if (!context.mounted) return;

        Snackbar.success(context: context, message: response.message);

        Navigator.of(context)
            .pushNamedAndRemoveUntil('/home', (route) => false);

        emailController.clear();
        passwordController.clear();
      } on DioException catch (e) {
        if (!context.mounted) return;

        Snackbar.error(
          context: context,
          message: ApiErrorHandler.getMessage(e),
        );
      }
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextField(
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: 'E-mail',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(22)),
            prefixIcon: const Icon(Icons.email_outlined),
          ),
        ),

        const SizedBox(height: 12),

        TextField(
          controller: passwordController,
          obscureText: showPass.value,
          decoration: InputDecoration(
            labelText: 'Senha',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(22)),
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

        LoadingButton(
          isLoading: signInMutation.isPending,
          onPressed: handleLogin,
          label: 'Entrar',
        ),
      ],
    );
  }
}
