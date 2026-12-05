import 'package:fincash/core/api/api_response.dart';
import 'package:fincash/core/api/dio_client.dart';

import '../dto/update_settings.dto.dart';
import '../models/user_setttings.dart';

class SettingsService {
  final _dio = DioClient.dio;

  Future<UserSettings> getSettings() async {
    final response = await _dio.get('/user-settings');
    final data = response.data['data']['settings'] as Map<String, dynamic>;

    return UserSettings.fromJson(data);
  }

  Future<ApiResponse<UserSettings>> updateSettings(
    UpdateSettingsDto dto,
  ) async {
    final response = await _dio.patch("/user-settings", data: dto.toJson());

    return ApiResponse.fromJson(
      response.data,
      (item) => UserSettings.fromJson(item['settings']),
    );
  }
}
