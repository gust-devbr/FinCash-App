import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/core/api/api_response.dart';
import 'package:fincash/core/query/query_hooks.dart';

import '../queries/user_keys.dart';
import '../services/user_service.dart';
import '../dto/update-user.dto.dart';

final _userService = UserService();

MutationSnapshot<ApiResponse, Object, UpdateUserDto> useUpdateUserMutation() {
  return useAppMutation<ApiResponse, UpdateUserDto>(
    mutationKey: const ['update-user'],
    mutationFn: _userService.updateUser,
    invalidateQueries: [
      [UserKeys.details],
    ],
  );
}
