import 'package:fincash/core/api/api_response.dart';
import 'package:fincash/core/auth/auth_controller.dart';
import 'package:fincash/core/auth/auth_storage.dart';
import 'package:fincash/modules/auth/dto/auth_response.dto.dart';

import 'package:fincash/core/api/dio_client.dart';
import 'package:fincash/modules/auth/dto/register.dto.dart';
import 'package:fincash/modules/auth/dto/sign_in.dto.dart';

class AuthService {
  final _dio = DioClient.dio;
  final authStorage = AuthStorage();
  final authController = AuthController(AuthStorage());

  Future<ApiResponse<AuthResponseDto>> register(RegisterDto dto) async {
    final response = await _dio.post('/auth/register', data: dto.toJson());

    final tokens = response.data['data'];

    await authController.login(
      accessToken: tokens['accessToken'] as String,
      refreshToken: tokens['refreshToken'] as String,
    );

    return ApiResponse<AuthResponseDto>.fromJson(
      response.data,
      (json) => AuthResponseDto.fromJson(json),
    );
  }

  Future<ApiResponse<AuthResponseDto>> signIn(SignInDto dto) async {
    final response = await _dio.post('/auth/sign-in', data: dto.toJson());

    final tokens = response.data['data'];

    await authController.login(
      accessToken: tokens['accessToken'] as String,
      refreshToken: tokens['refreshToken'] as String,
    );

    return ApiResponse<AuthResponseDto>.fromJson(
      response.data,
      (json) => AuthResponseDto.fromJson(json),
    );
  }

  Future<ApiResponse<void>> logout() async {
    final refreshToken = await authStorage.getRefreshToken();
    final response = await _dio.post(
      '/auth/logout',
      data: {'refreshToken': refreshToken},
    );

    await authStorage.deleteTokens();

    return ApiResponse<void>.fromJson(response.data, (_) => {});
  }
}
