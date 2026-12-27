import 'package:fincash/widgets/common/skeleton_box.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_query/flutter_query.dart';

import 'package:fincash/modules/devices/queries/devices_query.dart';
import 'package:fincash/modules/devices/widget/devices_list.dart';

class DevicesScreen extends HookWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final devicesQuery = useDevicesQuery();

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: Text(
          "Dispositivos conectados",
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.w800),
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsetsGeometry.all(16),
          child: Column(
            children: [
              Expanded(
                child: switch (devicesQuery) {
                  QueryPending() => SkeletonBox(height: 50, width: 100),
                  QueryError(:final error) => Text("Error: $error"),
                  QuerySuccess(:final data) => DevicesList(devices: data),
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
