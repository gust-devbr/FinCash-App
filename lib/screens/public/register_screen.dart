import 'package:flutter/material.dart';

import 'package:fincash/modules/auth/widgets/register_form.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          style: IconButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadiusGeometry.circular(15),
            ),
            backgroundColor: colorScheme.secondary,
            foregroundColor: colorScheme.onPrimary,
          ),
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.chevron_left, size: 25),
        ),
      ),

      body: Center(
        child: Column(
          children: [
            const Text(
              'Entrar na conta',
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),

            const Text(
              'Entre e continue a controlar suas finanças',
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 24),

            Padding(
              padding: const EdgeInsets.all(22),

              child: Column(
                children: [
                  const RegisterForm(),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 5,
                    children: [
                      Text(
                        'Já tem uma conta?',
                        style: TextStyle(
                          fontSize: 16,
                          color: colorScheme.secondary,
                        ),
                      ),

                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, '/login');
                        },
                        child: Text(
                          'Entrar',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
