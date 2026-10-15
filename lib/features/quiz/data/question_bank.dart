import 'dart:math';

import '../models/question.dart';
import '../models/quiz_level.dart';
import 'math_questions.dart';
import 'programming_questions.dart';

/// Selects questions from the category banks for each quiz attempt.
class QuestionBank {
  const QuestionBank._();

  /// All available questions, kept in their source category files.
  static const List<Question> questionBank = [
    ...mathQuestions,
    ...programmingQuestions,
  ];

  /// Core Zambian Computer Science Syllabus Modules.
  static const List<({String title, String description, String iconName})>
      zambianModules = [
    (
      title: 'Digital Literacy',
      description: 'ICT fundamentals, operating systems, and file management.',
      iconName: 'devices',
    ),
    (
      title: 'Hardware & Software',
      description: 'CPU components, RAM/ROM storage, input/output devices.',
      iconName: 'memory',
    ),
    (
      title: 'Data Representation',
      description: 'Binary numbers, ASCII, Hexadecimal, and Logic Gates.',
      iconName: 'pin',
    ),
    (
      title: 'Programming Concepts',
      description: 'Algorithms, Flowcharts, Pseudocode, and Python basics.',
      iconName: 'code',
    ),
    (
      title: 'Networks & Security',
      description: 'LAN/WAN, Cyber Security, Encryption, and Safe Computing.',
      iconName: 'security',
    ),
  ];

  /// Returns questions for a category or Zambian syllabus module.
  static List<Question> questionsForCategory(String category) {
    final filtered = questionBank.where((question) {
      if (question.category == category || question.syllabusTopic == category) {
        return true;
      }
      if (category == 'Programming' &&
          (question.category == 'Computer Science' ||
              question.syllabusTopic.contains('Programming'))) {
        return true;
      }
      if (category == 'Math' && question.category == 'Mathematics') {
        return true;
      }
      if (category == 'Digital Literacy' &&
          (question.syllabusTopic.contains('Digital') ||
              question.syllabusTopic.contains('Operating') ||
              question.syllabusTopic.contains('Web'))) {
        return true;
      }
      if (category == 'Hardware & Software' &&
          (question.syllabusTopic.contains('Fundamentals') ||
              question.syllabusTopic.contains('Hardware') ||
              question.syllabusTopic.contains('Electronics'))) {
        return true;
      }
      if (category == 'Data Representation' &&
          (question.syllabusTopic.contains('Data') ||
              question.syllabusTopic.contains('Blockchain') ||
              question.syllabusTopic.contains('Electronics'))) {
        return true;
      }
      if (category == 'Programming Concepts' &&
          (question.syllabusTopic.contains('Python') ||
              question.syllabusTopic.contains('Algorithms') ||
              question.syllabusTopic.contains('Computational') ||
              question.syllabusTopic.contains('Java'))) {
        return true;
      }
      if (category == 'Networks & Security' &&
          (question.syllabusTopic.contains('Cybersecurity') ||
              question.syllabusTopic.contains('Networking'))) {
        return true;
      }
      return false;
    }).toList(growable: false);

    if (filtered.isNotEmpty) return filtered;

    // Fallback if no specific module match exists
    return questionBank
        .where((q) => q.category == 'Computer Science' || q.category == 'Mathematics')
        .toList(growable: false);
  }

  /// Returns a randomized, size-limited set of questions for a level.
  static List<Question> questionsForLevel(
    String category,
    QuizLevel level, {
    Random? random,
  }) {
    final source = _questionsForDifficulty(category, level.difficulty);
    if (source.isEmpty) return const [];
    final pool = List<Question>.from(source);
    pool.shuffle(random ?? Random());
    return pool.take(level.questionCount).toList(growable: false);
  }

  /// Checks availability without creating a randomized quiz list.
  static bool hasQuestionsForLevel(String category, QuizLevel level) =>
      _questionsForDifficulty(category, level.difficulty).isNotEmpty;

  static List<Question> _questionsForDifficulty(
    String category,
    Difficulty difficulty,
  ) {
    final catQuestions = questionsForCategory(category);
    final diffMatch = catQuestions
        .where((question) => question.difficulty == difficulty)
        .toList(growable: false);

    if (diffMatch.isNotEmpty) return diffMatch;

    // Fall back to any questions of that difficulty if the sub-module pool is small
    return questionBank
        .where((question) => question.difficulty == difficulty)
        .toList(growable: false);
  }
}
