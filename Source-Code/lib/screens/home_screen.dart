import 'package:material_ui/material_ui.dart';

import '../core/app_constants.dart';
import '../models/models.dart';
import '../theme/app_colors.dart';
import '../widgets/widgets.dart';

/// Home dashboard displaying a welcome banner, daily challenge, and recent scores.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.onExploreQuizzes,
    this.onOpenGuide,
    this.onStartDailyChallenge,
    this.onViewProgress,
    this.currentUser,
    this.dailyChallenge = DailyChallenge.today,
    this.recentAttempts = const [],
  });

  final VoidCallback onExploreQuizzes;
  final VoidCallback? onOpenGuide;
  final VoidCallback? onStartDailyChallenge;
  final VoidCallback? onViewProgress;
  final UserAccount? currentUser;
  final DailyChallenge dailyChallenge;
  final List<QuizAttempt> recentAttempts;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final greeting = currentUser != null
        ? 'Welcome, ${currentUser!.fullName}'
        : AppConstants.tagline;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppConstants.appName,
                      style: textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: colors.primary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      greeting,
                      style: textTheme.titleSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const OfflineBadge(),
            ],
          ),
          const SizedBox(height: 16),
          const TricolorAccentBar(
            height: 4,
            borderRadius: BorderRadius.all(Radius.circular(999)),
          ),
          const SizedBox(height: 20),
          // Welcome Banner
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.navyBlue, AppColors.navyLight],
              ),
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'OFFLINE ANDROID APP',
                  style: TextStyle(
                    color: AppColors.saffron,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.0,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Build your civic knowledge every day',
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Learn constitutional guides and practice quizzes anytime without internet.',
                  style: TextStyle(
                    color: AppColors.white.withValues(alpha: 0.85),
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilledButton.icon(
                      onPressed: onExploreQuizzes,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.saffron,
                        foregroundColor: AppColors.navyDark,
                      ),
                      icon: const Icon(Icons.quiz),
                      label: const Text(
                        'Start quiz',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                    if (onOpenGuide != null)
                      OutlinedButton.icon(
                        onPressed: onOpenGuide,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.white,
                          side: const BorderSide(color: AppColors.white),
                        ),
                        icon: const Icon(Icons.menu_book_outlined),
                        label: const Text('Civic guide'),
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          // Daily Challenge
          Text(
            'Daily Challenge',
            style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          DailyChallengeCard(
            challenge: dailyChallenge,
            onStart: onStartDailyChallenge ?? onExploreQuizzes,
          ),
          const SizedBox(height: 24),
          // Recent Quiz Scores
          Row(
            children: [
              Text(
                'Recent Quiz Scores',
                style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              if (onViewProgress != null && recentAttempts.isNotEmpty)
                TextButton(
                  onPressed: onViewProgress,
                  child: const Text('View all'),
                ),
            ],
          ),
          const SizedBox(height: 10),
          if (recentAttempts.isEmpty)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.insights_outlined,
                      size: 36,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'No quiz scores yet',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Complete your first quiz or daily challenge to see scores here.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 14),
                    OutlinedButton.icon(
                      onPressed: onExploreQuizzes,
                      icon: const Icon(Icons.play_arrow_rounded),
                      label: const Text('Take first quiz'),
                    ),
                  ],
                ),
              ),
            )
          else
            ...recentAttempts.take(3).map(
                  (attempt) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: RecentScoreTile(attempt: attempt),
                  ),
                ),
        ],
      ),
    );
  }
}
