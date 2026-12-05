import 'package:flutter_query/flutter_query.dart';
import 'package:fincash/core/query/query_hooks.dart';
import 'package:fincash/core/api/api_response.dart';

import 'package:fincash/core/theme/theme_controller.dart';

import '../dto/update_settings.dto.dart';
import '../models/user_setttings.dart';
import '../queries/settings_keys.dart';
import '../services/settings_service.dart';

final _settingsService = SettingsService();

MutationSnapshot<ApiResponse<UserSettings>, Object, UpdateSettingsDto>
useUpdateUserSettingsMutation() {
  final queryClient = useQueryClient();

  return useAppMutation(
    mutationKey: ['update-user-settings'],
    mutationFn: _settingsService.updateSettings,
    onSuccess: (data, variables) {
      queryClient.setQueryData<UserSettings, Object?>(
        SettingsKeys.all,
        (_) => data.data,
      );

      ThemeController.instace.setTheme(data.data!.theme);
    },
  );
}
