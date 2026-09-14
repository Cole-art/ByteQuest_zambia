import 'package:flutter/material.dart';
import '../../data/progress_box.dart';
import 'controllers/quiz_controller.dart';
import 'data/question_bank.dart';
import 'models/question.dart';
import 'result_page.dart';
import '../../theme/verse_palette.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key, required this.category});

  final String category;

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  late QuizController controller;

  @override
  void initState() {
    super.initState();
    controller = QuizController(QuestionBank.questionsForCategory(widget.category));
  }

  void selectAnswer(int index) {
    setState(() {
      controller.answer(index);
    });
  }

  void goNext() {
    setState(() {
      controller.nextQuestion();
    });
  }

  Color _optionColor(int index, Question question) {
    if (controller.selectedIndex == null) return VersePalette.panel;
    if (index == question.correctIndex) return VersePalette.success;
    if (index == controller.selectedIndex) return VersePalette.error;
    return VersePalette.panel;
  }

  Future<void> finishQuiz() async {
    await ProgressBox.recordQuiz(
      score: controller.score,
      totalQuestions: controller.questions.length,
    );
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultPage(
          score: controller.score,
          totalQuestions: controller.questions.length,
          xpEarned: controller.score * ProgressBox.xpPerCorrectAnswer,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = controller.currentQuestion;

    return Scaffold(
      backgroundColor: VersePalette.midnight,
      appBar: AppBar(
        title: Text('${widget.category} Quiz'),
        backgroundColor: VersePalette.midnight,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Score: ${controller.score}",
              style: const TextStyle(color: VersePalette.mutedInk),
            ),

            const SizedBox(height: 20),

            Text(
              question.questionText,
              style: const TextStyle(
                color: VersePalette.ink,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ...List.generate(question.options.length, (index) {
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _optionColor(index, question),
                    foregroundColor: VersePalette.ink,
                    disabledBackgroundColor: _optionColor(index, question),
                    disabledForegroundColor: VersePalette.ink,
                    padding: const EdgeInsets.all(16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: VersePalette.violet.withValues(alpha: 0.45),
                      ),
                    ),
                  ),
                  onPressed: controller.selectedIndex == null
                      ? () => selectAnswer(index)
                      : null,
                  child: Text(question.options[index]),
                ),
              );
            }),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: controller.selectedIndex == null
                    ? null
                    : () {
                        if (controller.isFinished) {
                          finishQuiz();
                        } else {
                          goNext();
                        }
                      },
                child: Text(
                  controller.isFinished ? "Finish Quiz" : "Next Question",
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
