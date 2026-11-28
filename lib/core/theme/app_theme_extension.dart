import 'package:flutter/material.dart';

@immutable
class AppThemeExtension extends ThemeExtension<AppThemeExtension> {
  final Color background;
  final Color onBackground;

  final Color surfaceVariant;
  final Color onSurfaceVariant;

  final Color surfaceDisabled;
  final Color onSurfaceDisabled;
  final Color backdrop;

  final Color elevation0;
  final Color elevation1;
  final Color elevation2;
  final Color elevation3;
  final Color elevation4;
  final Color elevation5;

  const AppThemeExtension({
    required this.background,
    required this.onBackground,
    required this.surfaceVariant,
    required this.onSurfaceVariant,
    required this.surfaceDisabled,
    required this.onSurfaceDisabled,
    required this.backdrop,
    required this.elevation0,
    required this.elevation1,
    required this.elevation2,
    required this.elevation3,
    required this.elevation4,
    required this.elevation5,
  });

  @override
  AppThemeExtension copyWith({
    Color? background,
    Color? onBackground,
    Color? surfaceVariant,
    Color? onSurfaceVariant,
    Color? surfaceDisabled,
    Color? onSurfaceDisabled,
    Color? backdrop,
    Color? elevation0,
    Color? elevation1,
    Color? elevation2,
    Color? elevation3,
    Color? elevation4,
    Color? elevation5,
  }) {
    return AppThemeExtension(
      background: background ?? this.background,
      onBackground: onBackground ?? this.onBackground,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      onSurfaceVariant: onSurfaceVariant ?? this.onSurfaceVariant,
      surfaceDisabled: surfaceDisabled ?? this.surfaceDisabled,
      onSurfaceDisabled: onSurfaceDisabled ?? this.onSurfaceDisabled,
      backdrop: backdrop ?? this.backdrop,
      elevation0: elevation0 ?? this.elevation0,
      elevation1: elevation1 ?? this.elevation1,
      elevation2: elevation2 ?? this.elevation2,
      elevation3: elevation3 ?? this.elevation3,
      elevation4: elevation4 ?? this.elevation4,
      elevation5: elevation5 ?? this.elevation5,
    );
  }

  @override
  AppThemeExtension lerp(covariant AppThemeExtension? other, double t) {
    if (other == null) return this;

    return AppThemeExtension(
      background: Color.lerp(background, other.background, t)!,
      onBackground: Color.lerp(onBackground, other.onBackground, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      onSurfaceVariant: Color.lerp(
        onSurfaceVariant,
        other.onSurfaceVariant,
        t,
      )!,
      surfaceDisabled: Color.lerp(surfaceDisabled, other.surfaceDisabled, t)!,
      onSurfaceDisabled: Color.lerp(
        onSurfaceDisabled,
        other.onSurfaceDisabled,
        t,
      )!,
      backdrop: Color.lerp(backdrop, other.backdrop, t)!,
      elevation0: Color.lerp(elevation0, other.elevation0, t)!,
      elevation1: Color.lerp(elevation1, other.elevation1, t)!,
      elevation2: Color.lerp(elevation2, other.elevation2, t)!,
      elevation3: Color.lerp(elevation3, other.elevation3, t)!,
      elevation4: Color.lerp(elevation4, other.elevation4, t)!,
      elevation5: Color.lerp(elevation5, other.elevation5, t)!,
    );
  }
}
