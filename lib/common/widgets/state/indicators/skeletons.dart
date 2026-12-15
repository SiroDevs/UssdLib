// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../glass/glass_surface.dart';
import 'shimmer_box.dart';

// Placeholder shaped like a glass list tile
class SkeletonTile extends StatelessWidget {
  const SkeletonTile({super.key, this.width});

  final double? width;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      blurEnabled: false,
      horizontalPadding: 22,
      verticalPadding: 16,
      child: Row(
        children: [
          const ShimmerBox(width: 40, height: 40),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: const [
                ShimmerBox(height: 14, radius: 8),
                SizedBox(height: 8),
                ShimmerBox(width: 90, height: 12, radius: 8),
              ],
            ),
          ),
        ],
      ),
    ).constrained(width: width);
  }
}

// Horizontal skeleton matching the favorites row
class SkeletonRow extends StatelessWidget {
  const SkeletonRow({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 84,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        itemCount: 3,
        separatorBuilder: (context, index) => const SizedBox(width: 12),
        itemBuilder: (context, index) => const SkeletonTile(width: 200),
      ),
    );
  }
}

// Vertical skeleton matching list screens
class SkeletonColumn extends StatelessWidget {
  const SkeletonColumn({super.key, this.itemCount = 4});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var index = 0; index < itemCount; index++)
          const SkeletonTile().padding(horizontal: 16, vertical: 6),
      ],
    );
  }
}
