/// Represents a single completed quiz attempt stored locally.
class QuizAttempt {
  const QuizAttempt({
    required this.id,
    required this.topic,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.completedAtIso,
    this.isDailyChallenge = false,
  });

  factory QuizAttempt.fromMap(Map<String, dynamic> map) {
    return QuizAttempt(
      id: map['id'] as String? ?? '',
      topic: map['topic'] as String? ?? 'General Civics',
      correctAnswers: map['correctAnswers'] as int? ?? 0,
      totalQuestions: map['totalQuestions'] as int? ?? 1,
      completedAtIso: map['completedAtIso'] as String? ?? '',
      isDailyChallenge: map['isDailyChallenge'] as bool? ?? false,
    );
  }

  final String id;
  final String topic;
  final int correctAnswers;
  final int totalQuestions;
  final String completedAtIso;
  final bool isDailyChallenge;

  int get percentage {
    if (totalQuestions <= 0) return 0;
    return ((correctAnswers / totalQuestions) * 100).round();
  }

  String get gradeLabel {
    final pct = percentage;
    if (pct >= 80) return 'Excellent';
    if (pct >= 50) return 'Good';
    return 'Keep practicing';
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'topic': topic,
      'correctAnswers': correctAnswers,
      'totalQuestions': totalQuestions,
      'completedAtIso': completedAtIso,
      'isDailyChallenge': isDailyChallenge,
    };
  }
}
