import 'package:fincash/core/api/api_response.dart';
import 'package:fincash/core/api/dio_client.dart';
import 'package:fincash/modules/user/dto/delete_user.dto.dart';

import '../dto/change-password.dto.dart';
import '../dto/update-user.dto.dart';

import '../model/user.dart';

class UserService {
  final _dio = DioClient.dio;

  Future<User> getUser() async {
    final response = await _dio.get('/users/me');
    final data = response.data['data'];

    return User.fromJson(data['user']);
  }

  Future<ApiResponse> changePasssword(ChangePasswordDto dto) async {
    final response = await _dio.put('/users/me/password', data: dto.toJson());
    return ApiResponse.fromJson(response.data, (_) => {});
  }

  Future<ApiResponse> updateUser(UpdateUserDto dto) async {
    final response = await _dio.put('/users/me', data: dto.toJson());
    return ApiResponse.fromJson(response.data, (_) => {});
  }

  Future<ApiResponse> deleteAccount(DeleteUserDto dto) async {
    final response = await _dio.delete('/users/me', data: dto.toJson());
    return ApiResponse.fromJson(response.data, (_) => {});
  }
}
