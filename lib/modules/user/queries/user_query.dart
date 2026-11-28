import 'package:flutter_query/flutter_query.dart';
import 'package:fincash/core/query/query_hooks.dart';

import '../model/user.dart';
import '../queries/user_keys.dart';

import '../services/user_service.dart';

final _userService = UserService();

QuerySnapshot<User, Object> useUserQuery() {
  return useAppQuery<User>(
    queryKey: [UserKeys.details],
    queryFn: _userService.getUser,
  );
}
