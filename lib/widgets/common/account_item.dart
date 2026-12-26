import 'package:flutter/material.dart';

enum AccountItemVariant { standard, outlined, destructive }

class AccountItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? description;
  final VoidCallback onPressed;
  final ColorScheme colorScheme;
  final AccountItemVariant variant;
  final Widget? trailing;
  final bool? isDisabled;

  const AccountItem({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
    required this.colorScheme,
    this.description,
    this.variant = AccountItemVariant.standard,
    this.isDisabled = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isDestructive = variant == AccountItemVariant.destructive;

    final foregroundColor = isDestructive
        ? colorScheme.onErrorContainer
        : colorScheme.onSurface;

    return ListTile(
      tileColor: variant == AccountItemVariant.standard
          ? colorScheme.onPrimary
          : Colors.transparent,

      contentPadding: const EdgeInsets.all(8),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: variant == AccountItemVariant.outlined
            ? BorderSide(color: colorScheme.outline)
            : BorderSide.none,
      ),

      onTap: isDisabled == true ? null : onPressed,

      leading: CircleAvatar(
        backgroundColor: isDestructive ? colorScheme.errorContainer : null,
        child: Icon(
          icon,
          color: isDestructive ? colorScheme.onErrorContainer : null,
        ),
      ),

      title: Text(
        label,
        style: TextStyle(color: isDestructive ? foregroundColor : null),
      ),

      subtitle: description != null
          ? Text(
              description!,
              style: TextStyle(
                color: isDestructive
                    ? colorScheme.onErrorContainer.withValues(alpha: 0.8)
                    : null,
              ),
            )
          : null,

      trailing:
          trailing ??
          Icon(
            Icons.chevron_right,
            size: 28,
            color: isDestructive ? foregroundColor : null,
          ),
    );
  }
}
