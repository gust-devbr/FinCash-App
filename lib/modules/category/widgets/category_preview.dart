import 'package:flutter/material.dart';

import '../constants/category_icons.dart';

class CategoryPreview extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController goalController;
  final String selectedIcon;

  const CategoryPreview({
    super.key,
    required this.goalController,
    required this.nameController,
    required this.selectedIcon,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([nameController, goalController]),
      builder: (context, _) {
        final name = nameController.text.trim();
        final goal = goalController.text.trim();

        return Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 132),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFF111111),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(
            children: [
              Container(
                width: 76,
                height: 76,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  CategoryIcons.getIcon(selectedIcon),
                  color: const Color(0xFF111111),
                  size: 34,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      name.isEmpty ? 'Saúde' : name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      goal.isEmpty ? 'Meta não definida' : 'Meta R\$ $goal',
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
