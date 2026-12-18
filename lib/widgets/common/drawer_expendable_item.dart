import 'package:flutter/material.dart';

class DrawerExpandableItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final ColorScheme colorScheme;
  final List<Widget> children;
  final bool initiallyExpanded;

  const DrawerExpandableItem({
    super.key,
    required this.label,
    required this.icon,
    required this.colorScheme,
    required this.children,
    this.initiallyExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: Theme.of(context).copyWith(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,
        dividerColor: Colors.transparent,
      ),
      child: ExpansionTile(
        initiallyExpanded: initiallyExpanded,
        tilePadding: const EdgeInsets.all(8),
        childrenPadding: const EdgeInsets.all(2),
        backgroundColor: colorScheme.primary.withValues(alpha: 0.02),
        collapsedBackgroundColor: colorScheme.primary.withValues(alpha: 0.02),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        leading: Icon(icon, color: colorScheme.primary, size: 24),
        title: Text(
          label,
          style: TextStyle(
            color: colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconColor: colorScheme.primary,
        collapsedIconColor: colorScheme.primary,
        children: children
            .map(
              (child) => Padding(
                padding: const EdgeInsets.only(bottom: 5),
                child: child,
              ),
            )
            .toList(),
      ),
    );
  }
}
