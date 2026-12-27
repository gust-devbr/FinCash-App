import 'package:fincash/core/api/dio_client.dart';

import '../model/device.dart';

class DevicesService {
  final _dio = DioClient.dio;

  Future<List<Device>> getDevices() async {
    final response = await _dio.get('/user-devices');
    final data = response.data['data']['devices'] as List<dynamic>;
    print(response.data);
    return data.map((item) => Device.fromJson(item)).toList();
  }
}
