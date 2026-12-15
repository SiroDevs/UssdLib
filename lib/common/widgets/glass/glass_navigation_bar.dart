// Flutter imports:
import 'package:flutter/material.dart';

// Package imports:
import 'package:styled_widget/styled_widget.dart';

// Project imports:
import '../../../core/theme/glass_tokens.dart';
import 'glass_surface.dart';

// Destination shown in the glass navigation bar
class GlassNavigationItem {
  const GlassNavigationItem({required this.icon, required this.label});

  final IconData icon;
  final String label;
}

// Floating glass navigation bar
class GlassNavigationBar extends StatelessWidget {
  const GlassNavigationBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<GlassNavigationItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      horizontalPadding: 8,
      verticalPadding: 8,
      child: Row(
        children: [
          for (var index = 0; index < items.length; index++)
            Expanded(
              child: _NavigationTile(
                item: items[index],
                selected: index == selectedIndex,
              ).gestures(onTap: () => onSelected(index)),
            ),
        ],
      ),
    );
  }
}

class _NavigationTile extends StatelessWidget {
  const _NavigationTile({required this.item, required this.selected});

  final GlassNavigationItem item;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: selected ? scheme.primary.withValues(alpha: 0.2) : Colors.transparent,
        borderRadius: BorderRadius.circular(GlassTokens.pillRadius),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(item.icon, color: selected ? scheme.primary : null),
          Text(
            item.label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
