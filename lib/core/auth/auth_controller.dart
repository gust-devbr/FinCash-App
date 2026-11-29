import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import './auth_storage.dart';

import 'package:fincash/utils/api_error_handler.dart';

import 'package:fincash/modules/user/services/user_service.dart';
import 'package:fincash/modules/user/model/user.dart';

class AuthController extends ChangeNotifier {
  final AuthStorage storage;
  final userService = UserService();

  User? user;

  bool isAuthenticated = false;
  bool isLoading = true;

  AuthController(this.storage);

  Future<void> initialize() async {
    try {
      final accessToken = await storage.getAccessToken();

      if (accessToken == null) {
        isAuthenticated = false;
        return;
      }

      user = await userService.getUser();
      isAuthenticated = user != null;
    } catch (e) {
      debugPrint('Erro ao restaurar sessão: $e');
      user = null;
      isAuthenticated = false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> login({
    required String accessToken,
    required String refreshToken,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      await storage.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );

      user = await userService.getUser();

      if (user == null) {
        throw Exception('Não foi possível carregar o usuário.');
      }

      isAuthenticated = true;
    } catch (e) {
      user = null;
      isAuthenticated = false;
      await storage.deleteTokens();
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await storage.deleteTokens();

    user = null;
    isAuthenticated = false;

    notifyListeners();
  }
}
