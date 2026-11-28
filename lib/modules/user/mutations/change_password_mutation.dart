import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/core/api/api_response.dart';
import 'package:fincash/core/query/query_hooks.dart';

import '../queries/user_keys.dart';
import '../services/user_service.dart';
import '../dto/change-password.dto.dart';

final _userService = UserService();

MutationSnapshot<ApiResponse, Object, ChangePasswordDto>
useChangePasswordMutation() {
  return useAppMutation<ApiResponse, ChangePasswordDto>(
    mutationKey: const ['change-password'],
    mutationFn: _userService.changePasssword,
    invalidateQueries: [
      [UserKeys.details],
    ],
  );
}
