// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../../../../common/widgets/glass/glass_card.dart';
import '../../../../core/theme/theme_colors.dart';
import '../../../../data/models/ussd/ussd_code.dart';

// Compact glass tile for a favorited code
class FavoriteTile extends StatelessWidget {
  const FavoriteTile({super.key, required this.code, required this.onTap});

  final UssdCode code;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SizedBox(
      width: 200,
      child: GlassCard(
        onTap: onTap,
        horizontalPadding: 22,
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    code.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800),
                  ),
                  Text(code.code, style: textTheme.bodyMedium),
                ],
              ),
            ),
            Icon(Icons.star_rounded, color: context.colors.favorite),
          ],
        ),
      ),
    );
  }
}
