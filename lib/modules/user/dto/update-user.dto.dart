class UpdateUserDto {
  final String name;
  final String email;

  UpdateUserDto({required this.name, required this.email});

  Map<String, String> toJson() {
    return {'name': name, 'email': email};
  }
}
