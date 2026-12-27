import 'package:fincash/widgets/common/skeleton_box.dart';
import 'package:flutter/material.dart';

class LoadingCategories extends StatelessWidget {
  const LoadingCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 10,
      children: [
        Expanded(child: SkeletonBox(height: 50, width: 100, borderRadius: 30)),
        Expanded(child: SkeletonBox(height: 50, width: 100, borderRadius: 30)),
        Expanded(child: SkeletonBox(height: 50, width: 100, borderRadius: 30)),
      ],
    );
  }
}
