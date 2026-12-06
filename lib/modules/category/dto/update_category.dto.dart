class UpdateCategoryDto {
  final String id;
  final String? name;
  final String? color;
  final String? icon;

  UpdateCategoryDto({required this.id, this.name, this.color, this.icon});

  Map<String, dynamic> toJson() {
    return {
      if (name != null) 'name': name,
      if (color != null) 'color': color,
      if (icon != null) 'icon': icon,
    };
  }
}
