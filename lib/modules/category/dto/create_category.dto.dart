class CreateCategoryDto {
  final String name;
  final String color;
  final String icon;

  CreateCategoryDto({
    required this.name,
    required this.color,
    required this.icon,
  });

  Map<String, dynamic> toJson() {
    return {'name': name, 'color': color, 'icon': icon};
  }
}
