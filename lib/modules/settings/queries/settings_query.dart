import 'package:fincash/core/query/query_hooks.dart';
import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/modules/settings/models/user_setttings.dart';
import 'package:fincash/modules/settings/queries/settings_keys.dart';
import 'package:fincash/modules/settings/services/settings_service.dart';

final _settingsService = SettingsService();

QuerySnapshot<UserSettings, Object> useUserSettingsQuery() {
  return useAppQuery(
    queryKey: SettingsKeys.all,
    queryFn: _settingsService.getSettings,
  );
}
