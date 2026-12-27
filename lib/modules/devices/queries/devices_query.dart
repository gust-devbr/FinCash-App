import 'package:flutter_query/flutter_query.dart';
import 'package:fincash/core/query/query_hooks.dart';

import '../model/device.dart';
import './devices_keys.dart';
import '../service/devices_service.dart';

final _deviceService = DevicesService();

QuerySnapshot<List<Device>, Object> useDevicesQuery() {
  return useAppQuery(
    queryKey: [DevicesKeys.all],
    queryFn: _deviceService.getDevices,
  );
}
