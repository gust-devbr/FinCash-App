// ignore_for_file: unnecessary_string_interpolations

import 'package:flutter/material.dart';

import '../model/device.dart';
import '../constants/platform_icons.dart';

class DeviceItem extends StatelessWidget {
  final Device device;

  const DeviceItem({super.key, required this.device});

  @override
  Widget build(BuildContext context) {
    final icon = PlatformIcons.get(device.platform);

    return ListTile(
      leading: CircleAvatar(child: Icon(icon)),
      title: Text('${device.appName ?? 'Desconhecido'}'),
      subtitle: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text('${device.platform}'),
          if (device.isActive) Text(' - Ativo agora'),
        ],
      ),
    );
  }
}
