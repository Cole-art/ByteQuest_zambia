import 'dart:math';

/// Difficulty bands used to group questions into progression levels.
enum Difficulty { beginner, easyIntermediate, intermediate, hard, expert }

/// One multiple-choice prompt, including its answer and syllabus metadata.
class Question {
  final String questionText;
  final List<String> options;
  final int correctIndex;
  final String category;
  final String syllabusTopic;
  final Difficulty difficulty;

  const Question({
    required this.questionText,
    required this.options,
    required this.correctIndex,
    required this.category,
    this.syllabusTopic = 'General Computing',
    this.difficulty = Difficulty.beginner,
  });

  /// Returns a new question with a shuffled option list and matching answer index.
  Question shuffledOptions(Random random) {
    final optionOrder = List<int>.generate(options.length, (index) => index)
      ..shuffle(random);
    return Question(
      questionText: questionText,
      options: optionOrder
          .map((index) => options[index])
          .toList(growable: false),
      correctIndex: optionOrder.indexOf(correctIndex),
      category: category,
      syllabusTopic: syllabusTopic,
      difficulty: difficulty,
    );
  }
}
