class RegisterDto {
  final String name;
  final String email;
  final String password;

  RegisterDto({
    required this.name,
    required this.email,
    required this.password,
  });

  Map<String, String> toJson() {
    return {'name': name, 'email': email, 'password': password};
  }
}
