import 'question.dart';

/// Central settings for each playable quiz level, including pass requirements.
class QuizLevel {
  const QuizLevel({
    required this.number,
    required this.name,
    required this.difficulty,
    required this.passingPercent,
    this.questionCount = 10,
  });

  final int number;
  final String name;
  final Difficulty difficulty;
  final int passingPercent;
  final int questionCount;

  // The order here defines the level sequence and the unlock cap.
  static const List<QuizLevel> all = [
    QuizLevel(
      number: 1,
      name: 'Beginner',
      difficulty: Difficulty.beginner,
      passingPercent: 60,
    ),
    QuizLevel(
      number: 2,
      name: 'Easy / Intermediate',
      difficulty: Difficulty.easyIntermediate,
      passingPercent: 65,
    ),
    QuizLevel(
      number: 3,
      name: 'Intermediate',
      difficulty: Difficulty.intermediate,
      passingPercent: 70,
    ),
    QuizLevel(
      number: 4,
      name: 'Hard',
      difficulty: Difficulty.hard,
      passingPercent: 75,
    ),
    QuizLevel(
      number: 5,
      name: 'Expert',
      difficulty: Difficulty.expert,
      passingPercent: 80,
    ),
  ];

  static QuizLevel? forNumber(int number) =>
      number > 0 && number <= all.length ? all[number - 1] : null;
}
