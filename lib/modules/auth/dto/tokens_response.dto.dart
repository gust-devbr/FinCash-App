class TokensResponseDto {
  final String accessToken;
  final String refreshToken;

  const TokensResponseDto({
    required this.accessToken,
    required this.refreshToken,
  });

  factory TokensResponseDto.fromJson(Map<String, dynamic> json) {
    return TokensResponseDto(
      accessToken: json['accessToken'] as String,
      refreshToken: json['refreshToken'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {'accessToken': accessToken, 'refreshToken': refreshToken};
  }
}
