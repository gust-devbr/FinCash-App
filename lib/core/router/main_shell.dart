import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class MainShell extends StatelessWidget {
  final Widget child;

  const MainShell({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.path;

    final index = switch (location) {
      '/categories' => 1,
      '/transactions' => 2,
      _ => 0,
    };

    return Scaffold(
      body: child,

      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (index) {
          const routes = ['/home', '/categories', '/transactions'];

          context.go(routes[index]);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Início'),
          NavigationDestination(
            icon: Icon(Icons.category),
            label: 'Categorias',
          ),
          NavigationDestination(icon: Icon(Icons.money), label: 'Transações'),
        ],
      ),
    );
  }
}
