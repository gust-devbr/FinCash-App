import 'package:flutter/material.dart';

class Snackbar {
  static void show({
    required BuildContext context,
    required String message,
    Color? backgroundColor,
    Color? foregroundColor,
    IconData icon = Icons.info_outline,
    Duration duration = const Duration(seconds: 3),
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final resolvedBackgroundColor =
        backgroundColor ?? colorScheme.inverseSurface;
    final resolvedForegroundColor =
        foregroundColor ?? colorScheme.onInverseSurface;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(icon, color: resolvedForegroundColor),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(color: resolvedForegroundColor, fontSize: 14),
              ),
            ),
          ],
        ),
        backgroundColor: resolvedBackgroundColor,
        duration: duration,
        behavior: SnackBarBehavior.floating,
        margin: const EdgeInsets.all(16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  static void success({
    required BuildContext context,
    required String message,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    show(
      context: context,
      message: message,
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      icon: Icons.check_circle,
    );
  }

  static void error({required BuildContext context, required String message}) {
    final colorScheme = Theme.of(context).colorScheme;
    show(
      context: context,
      message: message,
      backgroundColor: colorScheme.error,
      foregroundColor: colorScheme.onError,
      icon: Icons.error_outline,
    );
  }

  static void warning({
    required BuildContext context,
    required String message,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    show(
      context: context,
      message: message,
      backgroundColor: colorScheme.tertiary,
      foregroundColor: colorScheme.onTertiary,
      icon: Icons.warning_amber,
    );
  }
}
