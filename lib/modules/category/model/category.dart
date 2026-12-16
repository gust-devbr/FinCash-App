import './category_progress.dart';

class Category {
  final String id;
  final String name;
  final String color;
  final String icon;
  final int transactionCount;
  final int totalAmount;
  final CategoryProgress progress;

  Category({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
    required this.transactionCount,
    required this.totalAmount,
    required this.progress,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      color: json['color'],
      icon: json['icon'],
      transactionCount: (json['transactionCount'] as num).toInt(),
      totalAmount: (json['totalAmount'] as num).toInt(),
      progress: CategoryProgress.fromJson(json['progress']),
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'color': color, 'icon': icon};
  }
}
