import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/core/api/api_response.dart';
import 'package:fincash/core/query/query_hooks.dart';

import '../queries/user_keys.dart';
import '../services/user_service.dart';
import '../dto/delete_user.dto.dart';

final _userService = UserService();

MutationSnapshot<ApiResponse, Object, DeleteUserDto>
useDeleteAccountMutation() {
  return useAppMutation<ApiResponse, DeleteUserDto>(
    mutationKey: const ['delete-user'],
    mutationFn: _userService.deleteAccount,
    setQueryData: [
      ([UserKeys.details], null),
    ],
    clearCache: true,
  );
}
