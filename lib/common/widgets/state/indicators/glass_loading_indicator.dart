// Flutter imports:
import 'package:flutter/material.dart';

// Project imports:
import '../../glass/glass_surface.dart';

// Small glass spinner
class GlassLoadingIndicator extends StatelessWidget {
  const GlassLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: GlassSurface(
        blurEnabled: false,
        horizontalPadding: 14,
        verticalPadding: 14,
        child: SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2.5),
        ),
      ),
    );
  }
}
