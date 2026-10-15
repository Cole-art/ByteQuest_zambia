import 'dart:math';

import '../models/question.dart';

/// Holds the state and scoring rules for one shuffled quiz attempt.
class QuizController {
  final List<Question> questions;

  int _currentIndex = 0;
  int _score = 0;
  int? _selectedIndex;

  QuizController(List<Question> questionPool, {Random? random})
    : questions = _prepareQuestions(questionPool, random ?? Random());

  static List<Question> _prepareQuestions(List<Question> pool, Random random) {
    // Shuffle both the answer choices and the question order for each new attempt.
    final attemptQuestions = pool
        .map((question) => question.shuffledOptions(random))
        .toList();
    attemptQuestions.shuffle(random);
    return List<Question>.unmodifiable(attemptQuestions);
  }

  Question get currentQuestion => questions[_currentIndex];

  int get score => _score;

  int get currentIndex => _currentIndex;

  int? get selectedIndex => _selectedIndex;

  bool get isFinished => _currentIndex >= questions.length - 1;

  void answer(int selectedIndex) {
    // Ignore repeat taps so one question can only affect the score once.
    if (_selectedIndex != null) return;

    _selectedIndex = selectedIndex;
    if (selectedIndex == currentQuestion.correctIndex) {
      _score++;
    }
  }

  void nextQuestion() {
    if (!isFinished) {
      _currentIndex++;
      _selectedIndex = null;
    }
  }

  void reset() {
    _currentIndex = 0;
    _score = 0;
    _selectedIndex = null;
  }
}
