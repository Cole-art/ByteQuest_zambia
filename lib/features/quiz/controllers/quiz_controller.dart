import '../models/question.dart';

class QuizController {
  final List<Question> questions;

  int _currentIndex = 0;
  int _score = 0;

  QuizController(this.questions);

  Question get currentQuestion => questions[_currentIndex];

  int get score => _score;

  int get currentIndex => _currentIndex;

  bool get isFinished => _currentIndex >= questions.length - 1;

  void answer(int selectedIndex) {
    if (selectedIndex == currentQuestion.correctIndex) {
      _score++;
    }
  }

  void nextQuestion() {
    if (!isFinished) {
      _currentIndex++;
    }
  }

  void reset() {
    _currentIndex = 0;
    _score = 0;
  }
}