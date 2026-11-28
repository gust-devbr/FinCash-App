class Category {
  final String id;
  final String name;
  final String color;
  final String icon;
  final int transactionCount;
  final int totalAmount;

  Category({
    required this.id,
    required this.name,
    required this.color,
    required this.icon,
    required this.transactionCount,
    required this.totalAmount,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'],
      name: json['name'],
      color: json['color'],
      icon: json['icon'],
      transactionCount: (json['transactionCount'] as num).toInt(),
      totalAmount: (json['totalAmount'] as num).toInt(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'color': color, 'icon': icon};
  }
}
