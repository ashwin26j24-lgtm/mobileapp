import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Subtle saffron, white, and green stripe reflecting CivQuiz's brand palette.
class TricolorAccentBar extends StatelessWidget {
  const TricolorAccentBar({
    super.key,
    this.height = 4,
    this.borderRadius = BorderRadius.zero,
  });

  final double height;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: const Row(
          children: [
            Expanded(child: ColoredBox(color: AppColors.saffron)),
            Expanded(child: ColoredBox(color: AppColors.white)),
            Expanded(child: ColoredBox(color: AppColors.green)),
          ],
        ),
      ),
    );
  }
}
