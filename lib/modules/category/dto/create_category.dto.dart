class CreateCategoryDto {
  final String name;
  final String color;
  final String icon;
  final double goal;

  CreateCategoryDto({
    required this.name,
    required this.color,
    required this.icon,
    required this.goal,
  });

  Map<String, dynamic> toJson() {
    return {'name': name, 'color': color, 'icon': icon, 'goal': goal};
  }
}
