import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

import 'package:fincash/core/auth/auth_storage.dart';
import 'package:fincash/core/auth/refresh_token_controller.dart';

final navigatorKey = GlobalKey<NavigatorState>();

class DioClient {
  static final String baseUrl = dotenv.env['API_URL'] ?? '';

  static late AuthStorage authStorage;

  static final dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static final refreshDio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      headers: {'Content-Type': 'application/json'},
    ),
  );

  static void initialize({required AuthStorage authStorage}) {
    final refreshController = RefreshTokenController(
      authStorage: authStorage,
      refreshDio: refreshDio,
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          final token = await authStorage.getAccessToken();

          if (token != null) {
            options.headers['Authorization'] = 'Bearer $token';
          }

          handler.next(options);
        },

        onError: (DioException error, handler) async {
          final options = error.requestOptions;

          if (error.response?.statusCode != 401 ||
              options.extra['retried'] == true) {
            return handler.next(error);
          }

          try {
            final newToken = await refreshController.refresh();

            if (newToken == null) {
              return handler.next(error);
            }

            options.headers['Authorization'] = 'Bearer $newToken';
            options.extra['retried'] = true;

            final response = await dio.fetch(options);

            return handler.resolve(response);
          } catch (e) {
            debugPrint('Erro ao renovar token: $e');

            if (e is DioException && e.response?.statusCode == 401) {
              await authStorage.deleteTokens();

              navigatorKey.currentState?.pushNamedAndRemoveUntil(
                '/login',
                (route) => false,
              );
            }

            return handler.next(error);
          }
        },
      ),
    );
  }
}
