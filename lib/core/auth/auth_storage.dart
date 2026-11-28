import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthStorage {
  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> getAccessToken() async {
    return _storage.read(key: 'access_token');
  }

  Future<String?> getRefreshToken() async {
    return _storage.read(key: 'refresh_token');
  }

  Future<void> saveAcessToken({required String accessToken}) async {
    await _storage.write(key: 'access_token', value: accessToken);
  }

  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: 'access_token', value: accessToken);

    await _storage.write(key: 'refresh_token', value: refreshToken);
  }

  Future<void> deleteTokens() async {
    print('!!! DELETE TOKENS EXECUTADO !!!');
    await _storage.delete(key: 'access_token');
    await _storage.delete(key: 'refresh_token');
  }
}
