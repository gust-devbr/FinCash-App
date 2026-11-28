import 'package:dio/dio.dart';
import 'package:fincash/core/auth/auth_storage.dart';

class RefreshTokenController {
  final AuthStorage authStorage;
  final Dio refreshDio;

  Future<String?>? _refreshing;

  RefreshTokenController({required this.authStorage, required this.refreshDio});

  Future<String?> refresh() async {
    // Evita várias renovações simultâneas.
    if (_refreshing != null) {
      return _refreshing;
    }

    _refreshing = _requestRefresh();

    try {
      return await _refreshing;
    } finally {
      _refreshing = null;
    }
  }

  Future<String?> _requestRefresh() async {
    final refreshToken = await authStorage.getRefreshToken();

    if (refreshToken == null) {
      throw Exception('Refresh token não encontrado');
    }

    final response = await refreshDio.post(
      '/auth/refresh',
      data: {'refreshToken': refreshToken},
    );

    final data = response.data['data'];

    final accessToken = data['accessToken'];

    await authStorage.saveAcessToken(accessToken: accessToken);

    return accessToken;
  }
}
