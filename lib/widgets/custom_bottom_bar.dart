import 'dart:ui';

import 'package:flutter/material.dart';

class CustomBottomBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const CustomBottomBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final items = [
      (icon: Icons.home_outlined, activeIcon: Icons.home, label: 'Início'),
      (
        icon: Icons.list_outlined,
        activeIcon: Icons.list_sharp,
        label: 'Transações',
      ),
      (
        icon: Icons.pie_chart_outline_rounded,
        activeIcon: Icons.pie_chart_rounded,
        label: 'Categorias',
      ),
      (icon: Icons.person_outlined, activeIcon: Icons.person, label: 'Perfil'),
    ];

    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: colors.shadow.withValues(alpha: 0.16),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
            BoxShadow(
              color: colors.primary.withValues(alpha: 0.05),
              blurRadius: 18,
              spreadRadius: 1,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                border: Border.all(
                  color: colors.onSurface.withValues(alpha: 0.10),
                  width: 1,
                ),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    colors.surface.withValues(alpha: 0.88),
                    colors.surface.withValues(alpha: 0.66),
                    colors.surface.withValues(alpha: 0.78),
                  ],
                  stops: const [0, 0.55, 1],
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: 28,
                    right: 28,
                    child: IgnorePointer(
                      child: Container(
                        height: 1,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.white.withValues(alpha: 0),
                              Colors.white.withValues(alpha: 0.72),
                              Colors.white.withValues(alpha: 0),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Row(
                    children: List.generate(items.length, (index) {
                      final item = items[index];
                      final isSelected = selectedIndex == index;

                      return Expanded(
                        child: Semantics(
                          button: true,
                          selected: isSelected,
                          label: item.label,
                          child: InkWell(
                            onTap: () => onTap(index),
                            borderRadius: BorderRadius.circular(21),
                            splashColor: colors.primary.withValues(alpha: 0.08),
                            highlightColor: Colors.transparent,
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 260),
                              curve: Curves.easeOutCubic,
                              height: 58,
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(19),
                                gradient: isSelected
                                    ? LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          colors.primary.withValues(
                                            alpha: 0.15,
                                          ),
                                          colors.primary.withValues(
                                            alpha: 0.07,
                                          ),
                                        ],
                                      )
                                    : null,
                                border: isSelected
                                    ? Border.all(
                                        color: colors.onSurface.withValues(
                                          alpha: 0.07,
                                        ),
                                      )
                                    : null,
                                boxShadow: isSelected
                                    ? [
                                        BoxShadow(
                                          color: colors.shadow.withValues(
                                            alpha: 0.06,
                                          ),
                                          blurRadius: 8,
                                          offset: const Offset(0, 3),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  AnimatedScale(
                                    scale: isSelected ? 1.08 : 1,
                                    duration: const Duration(milliseconds: 260),
                                    curve: Curves.easeOutBack,
                                    child: Icon(
                                      isSelected ? item.activeIcon : item.icon,
                                      color: isSelected
                                          ? colors.primary
                                          : colors.onSurfaceVariant,
                                      size: 22,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 200),
                                    style: TextStyle(
                                      color: isSelected
                                          ? colors.primary
                                          : colors.onSurfaceVariant,
                                      fontSize: 9.5,
                                      height: 1,
                                      fontWeight: isSelected
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                    ),
                                    child: Text(
                                      item.label,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
