import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Compact status badge indicating CivQuiz is running offline.
class OfflineBadge extends StatelessWidget {
  const OfflineBadge({super.key, this.label = 'Offline ready'});

  final String label;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final foreground = isDark ? const Color(0xFF8BE284) : AppColors.green;
    final background = isDark ? const Color(0xFF0E4D08) : AppColors.greenSoft;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: foreground.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.wifi_off, size: 14, color: foreground),
          const SizedBox(width: 6),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: foreground,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}
