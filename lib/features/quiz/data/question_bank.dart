import '../models/question.dart';

class QuestionBank {
  const QuestionBank._();

  static const List<Question> programmingQuestions = [
    Question(
      questionText: 'Which language is primarily used to build Flutter apps?',
      options: ['Dart', 'Java', 'Python', 'Swift'],
      correctIndex: 0,
    ),
    Question(
      questionText: 'Which widget is best for displaying a scrollable list?',
      options: ['Container', 'ListView', 'Column', 'Text'],
      correctIndex: 1,
    ),
    Question(
      questionText: 'What does UI stand for?',
      options: [
        'User Interface',
        'Unified Internet',
        'User Input',
        'Universal Interaction',
      ],
      correctIndex: 0,
    ),
    Question(
      questionText: 'Which symbol starts a single-line comment in Dart?',
      options: ['//', '/*', '#', '--'],
      correctIndex: 0,
    ),
    Question(
      questionText: 'Which keyword creates an immutable variable in Dart?',
      options: ['var', 'final', 'dynamic', 'late'],
      correctIndex: 1,
    ),
  ];
}
