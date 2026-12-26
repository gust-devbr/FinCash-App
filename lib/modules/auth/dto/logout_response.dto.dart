class LogoutResponseDto {
  final int revokedSessions;

  LogoutResponseDto({required this.revokedSessions});

  factory LogoutResponseDto.fromJson(Map<String, dynamic> json) {
    return LogoutResponseDto(
      revokedSessions: (json['revokedSessions'] as num).toInt(),
    );
  }
}
