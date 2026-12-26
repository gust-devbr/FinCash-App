import 'package:flutter/material.dart';

enum ButtonVariant { contained, outlined }

class CustomButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final String label;
  final ButtonVariant variant;
  final double borderRadius;
  final double height;
  final double? width;
  final IconData? icon;

  const CustomButton({
    super.key,
    required this.onPressed,
    required this.label,
    this.isLoading = false,
    this.isDisabled = false,
    this.variant = ButtonVariant.contained,
    this.borderRadius = 16.0,
    this.height = 60.0,
    this.width = double.infinity,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final isContained = variant == ButtonVariant.contained;

    final backgroundColor = isContained
        ? colorScheme.primary
        : colorScheme.surface;

    final foregroundColor = isContained
        ? colorScheme.onPrimary
        : colorScheme.onSurface;

    final isButtonDisabled = isLoading || isDisabled;

    return SizedBox(
      width: width,
      height: height,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          backgroundColor: isDisabled
              ? backgroundColor.withValues(alpha: 0.5)
              : backgroundColor,
          foregroundColor: foregroundColor,
          padding: const EdgeInsets.all(18),
          side: BorderSide(
            color: isContained ? Colors.transparent : colorScheme.outline,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: isButtonDisabled ? null : onPressed,
        child: isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: foregroundColor,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                spacing: 5,
                children: [
                  if (icon != null) Icon(icon, size: 25),
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: foregroundColor,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
