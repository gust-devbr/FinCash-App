import 'package:fincash/modules/settings/services/settings_service.dart';
import 'package:flutter_query/flutter_query.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';

import './core/theme/app_theme.dart';
import './core/query/query_config.dart';
import './core/theme/theme_controller.dart';

import './core/api/dio_client.dart';
import './core/auth/auth_storage.dart';
import './core/auth/auth_controller.dart';

// Public Screens
import './screens/public/register_screen.dart';
import './screens/public/login_screen.dart';
import './screens/public/welcome_screen.dart';

// Private Screens
import './widgets/layout/root_layout.dart';
import './screens/private/tabs/profile_screen.dart';

import './screens/private/stack/account_screen.dart';
import './screens/private/stack/change_password_screen.dart';
import './screens/private/stack/create_category_screen.dart';
import './screens/private/stack/create_transaction_screen.dart';

final navigatorKey = GlobalKey<NavigatorState>();

final authStorage = AuthStorage();

final authController = AuthController(authStorage);

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await dotenv.load(fileName: '.env');

  DioClient.initialize(authStorage: authStorage);

  await authController.initialize();

  if (authController.isAuthenticated) {
    final settingsService = SettingsService();
    final settings = await settingsService.getSettings();
    ThemeController.instace.setTheme(settings.theme);
  }

  runApp(
    QueryClientProvider(
      create: (context) => QueryConfig.create(),

      child: MainApp(),
    ),
  );
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: ThemeController.instace,
      builder: (context, child) {
        return MaterialApp(
          initialRoute: authController.isAuthenticated ? '/home' : '/welcome',

          navigatorKey: navigatorKey,
          debugShowCheckedModeBanner: false,
          title: 'Finance App',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,

          themeMode: ThemeController.instace.themeMode,

          onGenerateRoute: (settings) {
            final privateRoutes = [
              '/home',
              '/create-category',
              '/create-transaction',
              '/profile',
            ];

            if (privateRoutes.contains(settings.name) &&
                !authController.isAuthenticated) {
              return MaterialPageRoute(builder: (_) => const WelcomeScreen());
            }

            switch (settings.name) {
              case '/welcome':
                return MaterialPageRoute(builder: (_) => const WelcomeScreen());

              case '/login':
                return MaterialPageRoute(builder: (_) => const LoginScreen());

              case '/register':
                return MaterialPageRoute(
                  builder: (_) => const RegisterScreen(),
                );

              case '/home':
                final index = settings.arguments as int? ?? 0;
                return MaterialPageRoute(
                  builder: (_) => RootLayout(initialIndex: index),
                );

              case '/profile':
                return MaterialPageRoute(builder: (_) => const ProfileScreen());

              case '/account':
                return MaterialPageRoute(builder: (_) => const AccountScreen());

              case '/create-transaction':
                return MaterialPageRoute(
                  builder: (_) => const CreateTransactionScreen(),
                );

              case '/create-category':
                return MaterialPageRoute(
                  builder: (_) => const CreateCategoryScreen(),
                );

              case '/change-password':
                return MaterialPageRoute(
                  builder: (_) => const ChangePasswordScreen(),
                );

              default:
                return null;
            }
          },
        );
      },
    );
  }
}
