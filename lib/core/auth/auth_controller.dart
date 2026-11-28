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

  // Verifica a sessão ao iniciar o aplicativo
  Future<void> initialize() async {
    try {
      user = await userService.getUser();
      isAuthenticated = user != null;
    } on DioException catch (e) {
      print(ApiErrorHandler.getMessage(e));
      user = null;
      isAuthenticated = false;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Após login
  Future<void> login({
    required String accessToken,
    required String refreshToken,
  }) async {
    isLoading = true;
    notifyListeners();

    await storage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );

    try {
      user = await userService.getUser();
      isAuthenticated = true;
    } catch (e) {
      user = null;
      isAuthenticated = false;
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // Logout
  Future<void> logout() async {
    await storage.deleteTokens();

    isAuthenticated = false;
    notifyListeners();
  }
}
