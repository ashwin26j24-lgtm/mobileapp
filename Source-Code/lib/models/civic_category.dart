import 'package:material_ui/material_ui.dart';

/// Represents an Indian civic topic category in CivQuiz.
class CivicCategory {
  const CivicCategory({
    required this.id,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.lessonCount,
    required this.keyTopics,
  });

  final String id;
  final int number;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final int lessonCount;
  final List<String> keyTopics;

  String get formattedNumber => number.toString().padLeft(2, '0');
}
