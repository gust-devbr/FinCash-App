import 'dart:io';

import 'package:dio/dio.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'package:fincash/core/api/dio_client.dart';
import 'package:fincash/core/api/api_response.dart';
import 'package:fincash/core/auth/auth_state.dart';

import '../dto/logout_response.dto.dart';
import '../dto/auth_response.dto.dart';
import '../dto/register.dto.dart';
import '../dto/sign_in.dto.dart';

class AuthService {
  final _dio = DioClient.dio;

  Future<ApiResponse<AuthResponseDto>> register(RegisterDto dto) async {
    final info = await PackageInfo.fromPlatform();

    final response = await _dio.post(
      '/auth/register',
      data: dto.toJson(),
      options: _headerOptions(info: info),
    );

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
    final info = await PackageInfo.fromPlatform();

    final response = await _dio.post(
      '/auth/sign-in',
      data: dto.toJson(),
      options: _headerOptions(info: info),
    );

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

    await authController.logout();

    return ApiResponse<void>.fromJson(response.data, (_) => {});
  }

  Future<ApiResponse<LogoutResponseDto>> logoutAll() async {
    final response = await _dio.post('/auth/logout-all');
    await authController.logout();

    return ApiResponse<LogoutResponseDto>.fromJson(
      response.data,
      (json) => LogoutResponseDto.fromJson(json),
    );
  }

  Options _headerOptions({required PackageInfo info}) {
    return Options(
      headers: {
        'X-Platform': platform,
        'X-App-Name': '${info.appName} Flutter',
        'X-App-Version': info.version,
      },
    );
  }

  String get platform {
    if (Platform.isAndroid) return 'ANDROID';
    if (Platform.isIOS) return 'IOS';
    if (Platform.isWindows) return 'WINDOWS';
    if (Platform.isMacOS) return 'MACOS';
    return 'UNKNOWN';
  }
}
