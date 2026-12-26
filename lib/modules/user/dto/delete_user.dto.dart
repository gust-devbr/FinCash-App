class DeleteUserDto {
  final String password;

  DeleteUserDto({required this.password});

  Map<String, dynamic> toJson() {
    return {'password': password};
  }
}
