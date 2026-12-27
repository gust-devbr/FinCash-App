import 'package:flutter_query/flutter_query.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';

import 'package:fincash/modules/category/model/category.dart';
import 'package:fincash/modules/transaction/model/transaction.dart';
import 'package:fincash/modules/settings/services/settings_service.dart';

import './core/theme/app_theme.dart';
import './core/query/query_config.dart';
import './core/theme/theme_controller.dart';

import './core/api/dio_client.dart';
import './core/auth/auth_state.dart';

/** PUBLIC SCREENS */
import './screens/public/register_screen.dart';
import './screens/public/login_screen.dart';
import './screens/public/welcome_screen.dart';

/** PRIVATE SCREENS */
// Tabs
import './widgets/layout/root_layout.dart';
import './screens/private/tabs/profile_screen.dart';
/** Stack */
import './screens/private/stack/account_screen.dart';
import './screens/private/stack/devices_screen.dart';
import './screens/private/stack/delete_account_screen.dart';
import './screens/private/stack/security_screen.dart';
import './screens/private/stack/change_password_screen.dart';
// Category
import 'screens/private/stack/category/update_category_screen.dart';
import 'screens/private/stack/category/create_category_screen.dart';
// Transaction
import 'screens/private/stack/transaction/create_transaction_screen.dart';
import 'screens/private/stack/transaction/update_transaction_screen.dart';

final navigatorKey = GlobalKey<NavigatorState>();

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

            final route = routes[settings.name];
            return route?.call(settings);
          },
        );
      },
    );
  }
}

final Map<String, Route Function(RouteSettings)> routes = {
  '/welcome': (_) => MaterialPageRoute(builder: (_) => const WelcomeScreen()),

  '/login': (_) => MaterialPageRoute(builder: (_) => const LoginScreen()),

  '/register': (_) => MaterialPageRoute(builder: (_) => const RegisterScreen()),

  '/home': (settings) {
    final index = settings.arguments as int? ?? 0;
    return MaterialPageRoute(builder: (_) => RootLayout(initialIndex: index));
  },

  '/profile': (_) => MaterialPageRoute(builder: (_) => const ProfileScreen()),
  '/account': (_) => MaterialPageRoute(builder: (_) => const AccountScreen()),
  '/security': (_) => MaterialPageRoute(builder: (_) => const SecurityScreen()),
  '/devices': (_) => MaterialPageRoute(builder: (_) => const DevicesScreen()),

  '/delete-account': (_) =>
      MaterialPageRoute(builder: (_) => const DeleteAccountScreen()),

  '/create-transaction': (_) =>
      MaterialPageRoute(builder: (_) => const CreateTransactionScreen()),

  '/update-transaction': (settings) {
    final transaction = settings.arguments as Transaction;
    return MaterialPageRoute(
      builder: (_) => UpdateTransactionScreen(transaction: transaction),
    );
  },

  '/create-category': (_) =>
      MaterialPageRoute(builder: (_) => const CreateCategoryScreen()),

  '/change-password': (_) =>
      MaterialPageRoute(builder: (_) => const ChangePasswordScreen()),

  '/update-category': (settings) {
    final category = settings.arguments as Category;
    return MaterialPageRoute(
      builder: (_) => UpdateCategoryScreen(category: category),
    );
  },
};
