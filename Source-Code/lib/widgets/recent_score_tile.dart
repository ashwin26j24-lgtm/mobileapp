import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/app_colors.dart';

/// Displays a single recent quiz attempt with a color-coded percentage badge.
class RecentScoreTile extends StatelessWidget {
  const RecentScoreTile({
    super.key,
    required this.attempt,
  });

  final QuizAttempt attempt;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final pct = attempt.percentage;

    final Color scoreColor;
    final Color badgeBg;
    if (pct >= 80) {
      scoreColor = isDark ? const Color(0xFF8BE284) : AppColors.green;
      badgeBg = isDark ? const Color(0xFF0E4D08) : AppColors.greenSoft;
    } else if (pct >= 50) {
      scoreColor = isDark ? const Color(0xFFFFD8B0) : AppColors.saffronDeep;
      badgeBg = isDark ? const Color(0xFF4A2B00) : AppColors.saffronSoft;
    } else {
      scoreColor = colors.primary;
      badgeBg = colors.primaryContainer;
    }

    return Card(
      child: ListTile(
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(14),
          ),
          alignment: Alignment.center,
          child: Text(
            '$pct%',
            style: TextStyle(
              color: scoreColor,
              fontWeight: FontWeight.w800,
              fontSize: 13,
            ),
          ),
        ),
        title: Text(
          attempt.topic,
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          '${attempt.correctAnswers}/${attempt.totalQuestions} correct • ${attempt.gradeLabel}',
        ),
        trailing: attempt.isDailyChallenge
            ? Icon(
                Icons.bolt_rounded,
                color: isDark ? AppColors.saffron : AppColors.saffronDeep,
              )
            : Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
      ),
    );
  }
}
