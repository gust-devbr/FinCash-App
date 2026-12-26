import 'package:fincash/modules/auth/dto/logout_response.dto.dart';
import 'package:fincash/modules/auth/dto/sign_in.dto.dart';
import 'package:fincash/modules/user/queries/user_keys.dart';
import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/core/query/query_hooks.dart';
import 'package:fincash/core/api/api_response.dart';

import 'package:fincash/modules/auth/dto/register.dto.dart';
import 'package:fincash/modules/auth/services/auth_service.dart';

final _authService = AuthService();

MutationSnapshot<ApiResponse, Object, RegisterDto> useRegisterMutation() {
  return useAppMutation<ApiResponse, RegisterDto>(
    mutationKey: const ['register'],
    mutationFn: _authService.register,
  );
}

MutationSnapshot<ApiResponse, Object, SignInDto> useSignInMutation() {
  return useAppMutation<ApiResponse, SignInDto>(
    mutationKey: const ['sign-in'],
    mutationFn: _authService.signIn,
  );
}

MutationSnapshot<ApiResponse, Object, void> useLogoutMutation() {
  return useAppMutation<ApiResponse, void>(
    mutationKey: const ['logout'],
    mutationFn: (_) => _authService.logout(),
    setQueryData: [
      ([UserKeys.details], null),
    ],
    clearCache: true,
  );
}

MutationSnapshot<ApiResponse<LogoutResponseDto>, Object, void>
useLogoutAllMutation() {
  return useAppMutation<ApiResponse<LogoutResponseDto>, void>(
    mutationKey: const ['logout-all'],
    mutationFn: (_) => _authService.logoutAll(),
    setQueryData: [
      ([UserKeys.details], null),
    ],
    clearCache: true,
  );
}
