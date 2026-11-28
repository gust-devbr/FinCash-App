import 'package:flutter/material.dart';

import 'package:fincash/modules/user/model/user.dart';

import 'package:fincash/utils/get_avatar_initials.dart';

class UserInfoItem extends StatelessWidget {
  final User user;

  const UserInfoItem({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return ListTile(
      contentPadding: const EdgeInsets.all(20),
      tileColor: colorScheme.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(16),
      ),

      leading: CircleAvatar(
        child: Text(
          getAvatarInitials(user.name),
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
      ),

      title: Text(
        user.name,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: colorScheme.onPrimary,
        ),
      ),
      subtitle: Text(
        user.email,
        style: TextStyle(fontSize: 16, color: colorScheme.onPrimary),
      ),
    );
  }
}
