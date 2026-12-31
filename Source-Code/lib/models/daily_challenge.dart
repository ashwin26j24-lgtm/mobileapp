/// Represents the featured daily civic challenge shown on the Home dashboard.
class DailyChallenge {
  const DailyChallenge({
    required this.id,
    required this.title,
    required this.topic,
    required this.subtitle,
    required this.questionCount,
    required this.estimatedMinutes,
    this.completed = false,
  });

  final String id;
  final String title;
  final String topic;
  final String subtitle;
  final int questionCount;
  final int estimatedMinutes;
  final bool completed;

  static const DailyChallenge today = DailyChallenge(
    id: 'daily-constitution-basics',
    title: 'Constitution Quick Check',
    topic: 'Indian Constitution',
    subtitle: 'Refresh key Preamble values and Fundamental Rights in minutes.',
    questionCount: 5,
    estimatedMinutes: 3,
  );
}
