import 'package:flutter/material.dart';

import 'package:fincash/modules/devices/model/device.dart';
import 'package:fincash/modules/devices/widget/device_item.dart';

class DevicesList extends StatelessWidget {
  final List<Device> devices;

  const DevicesList({super.key, required this.devices});

  @override
  Widget build(BuildContext context) {
    final currentDevices = devices.where((device) => device.isCurrent).toList();

    final otherDevices = devices.where((device) => !device.isCurrent).toList();

    return ListView(
      shrinkWrap: true,
      children: [
        if (currentDevices.isNotEmpty) ...[
          const Text('Este dispositivo'),
          const SizedBox(height: 12),

          ...currentDevices.map((device) => DeviceItem(device: device)),
        ],

        if (otherDevices.isNotEmpty) ...[
          const SizedBox(height: 24),
          const Text('Outras sessões'),
          const SizedBox(height: 12),

          ...otherDevices.map((device) => DeviceItem(device: device)),
        ],
      ],
    );
  }
}
