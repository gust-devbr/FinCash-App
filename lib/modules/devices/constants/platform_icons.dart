import 'package:flutter/material.dart';

class PlatformIcons {
  static const Map<String, IconData> icons = {
    'WEB': Icons.language,
    'ANDROID': Icons.android,
    'IOS': Icons.phone_iphone,
    'WINDOWS': Icons.desktop_windows,
    'MACOS': Icons.laptop_mac,
    'LINUX': Icons.computer,
    'UNKNOWN': Icons.devices,
  };

  static IconData get(String? platform) {
    return icons[platform?.toUpperCase()] ?? Icons.devices;
  }
}
