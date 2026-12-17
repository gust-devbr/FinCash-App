import 'package:flutter/material.dart';

class CategoryIcons {
  static const Map<String, IconData> icons = {
    // Alimentação
    'food': Icons.restaurant,
    // 'fast_food': Icons.fastfood,
    // 'coffee': Icons.coffee,
    // 'groceries': Icons.local_grocery_store,

    // Transporte
    'car': Icons.directions_car,
    // 'motorcycle': Icons.motorcycle,
    // 'bus': Icons.directions_bus,
    // 'flight': Icons.flight,

    // Moradia
    'home': Icons.home,
    // 'bedroom': Icons.bed,
    // 'construction': Icons.construction,

    // Compras
    'shopping': Icons.shopping_bag,
    // 'shopping_cart': Icons.shopping_cart,
    // 'store': Icons.store,

    // Saúde
    'health': Icons.health_and_safety,
    // 'medical': Icons.medical_services,
    // 'fitness': Icons.fitness_center,

    // Educação
    'education': Icons.school,
    // 'book': Icons.menu_book,

    // Lazer
    'gaming': Icons.sports_esports,
    // 'movie': Icons.movie,
    // 'music': Icons.music_note,
    // 'travel': Icons.beach_access,

    // Outros
    'pets': Icons.pets,
    'work': Icons.work,
    // 'phone': Icons.phone_android,
    // 'gift': Icons.card_giftcard,
    'money': Icons.attach_money,
    // 'other': Icons.category,
  };

  static IconData getIcon(String? name) {
    return icons[name] ?? Icons.category;
  }
}
