import 'package:flutter/material.dart';

import 'package:fincash/widgets/custom_bottom_bar.dart';

// Screens
import 'package:fincash/screens/private/tabs/home_screen.dart';
import 'package:fincash/screens/private/tabs/profile_screen.dart';
import 'package:fincash/screens/private/tabs/category_screen.dart';
import 'package:fincash/screens/private/tabs/transactions_screen.dart';

class RootLayout extends StatefulWidget {
  final int initialIndex;

  const RootLayout({super.key, this.initialIndex = 0});

  @override
  State<RootLayout> createState() => _RootLayoutState();
}

class _RootLayoutState extends State<RootLayout> {
  late int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  void _changeIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> pages = [
    const HomeScreen(),
    const TransactionsScreen(),
    const CategoryScreen(),
    const ProfileScreen(),
    // Páginas
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[_selectedIndex],

      bottomNavigationBar: CustomBottomBar(
        selectedIndex: _selectedIndex,
        onTap: _changeIndex,
      ),
    );
  }
}
