import 'package:material_ui/material_ui.dart';

import '../models/models.dart';
import '../theme/app_colors.dart';

/// Featured saffron-accented card for the daily civic quiz challenge.
class DailyChallengeCard extends StatelessWidget {
  const DailyChallengeCard({
    super.key,
    required this.challenge,
    required this.onStart,
  });

  final DailyChallenge challenge;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final badgeBg = isDark ? const Color(0xFF4A2B00) : AppColors.saffronSoft;
    final badgeFg = isDark ? const Color(0xFFFFD8B0) : AppColors.saffronDeep;

    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(height: 5, color: AppColors.saffron),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.bolt_rounded, size: 15, color: badgeFg),
                          const SizedBox(width: 4),
                          Text(
                            'DAILY CHALLENGE',
                            style: textTheme.labelSmall?.copyWith(
                              color: badgeFg,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.7,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    if (challenge.completed)
                      const Icon(
                        Icons.check_circle,
                        color: AppColors.green,
                        size: 22,
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  challenge.title,
                  style: textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  challenge.subtitle,
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    _MetaItem(
                      icon: Icons.topic_outlined,
                      label: challenge.topic,
                    ),
                    _MetaItem(
                      icon: Icons.help_outline,
                      label: '${challenge.questionCount} questions',
                    ),
                    _MetaItem(
                      icon: Icons.schedule_outlined,
                      label: '~${challenge.estimatedMinutes} min',
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: FilledButton.icon(
                    onPressed: onStart,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.saffron,
                      foregroundColor: AppColors.navyDark,
                    ),
                    icon: Icon(
                      challenge.completed ? Icons.replay : Icons.play_arrow_rounded,
                    ),
                    label: Text(
                      challenge.completed ? 'Retake Challenge' : 'Start Challenge',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: colors.onSurfaceVariant),
        const SizedBox(width: 4),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}
