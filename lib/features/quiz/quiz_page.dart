import 'package:flutter/material.dart';
import '../../data/progress_box.dart';
import 'controllers/quiz_controller.dart';
import 'data/question_bank.dart';
import 'models/quiz_level.dart';
import 'result_page.dart';
import '../../theme/verse_palette.dart';
import 'widgets/quiz_answer_list.dart';
import 'widgets/quiz_progress_header.dart';
import 'widgets/quiz_question_prompt.dart';

/// Presents one quiz attempt and saves its score when the player finishes.
class QuizPage extends StatefulWidget {
  const QuizPage({super.key, required this.category, required this.level});

  final String category;
  final QuizLevel level;

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  // The controller keeps quiz rules separate from this screen's presentation.
  late QuizController controller;

  @override
  void initState() {
    super.initState();
    final questions = QuestionBank.questionsForLevel(
      widget.category,
      widget.level,
    );
    controller = QuizController(questions);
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

  Future<void> finishQuiz() async {
    // Convert the score to a percentage using integer math before saving progress.
    final totalQuestions = controller.questions.length;
    final passed =
        totalQuestions > 0 &&
        controller.score * 100 >= widget.level.passingPercent * totalQuestions;
    try {
      await ProgressBox.recordQuiz(
        score: controller.score,
        totalQuestions: totalQuestions,
        completedLevel: widget.level.number,
        passed: passed,
        category: widget.category,
      );
    } on AuthException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error.message)));
      return;
    } catch (error, stackTrace) {
      debugPrint('Quiz progress save failed: $error\n$stackTrace');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save quiz progress. Please try again.'),
        ),
      );
      return;
    }
    if (!mounted) return;

    // Replace the quiz route so Back does not return to a completed attempt.
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ResultPage(
          score: controller.score,
          totalQuestions: totalQuestions,
          xpEarned: controller.score * ProgressBox.xpPerCorrectAnswer,
          category: widget.category,
          level: widget.level,
          passed: passed,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Handle empty levels before reading currentQuestion from the controller.
    if (controller.questions.isEmpty) {
      return Scaffold(
        backgroundColor: VersePalette.midnight,
        appBar: AppBar(title: Text('${widget.category} Quiz')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'No questions are available for this level yet.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: VersePalette.ink, fontSize: 18),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back to levels'),
                ),
              ],
            ),
          ),
        ),
      );
    }
    final question = controller.currentQuestion;

    return Scaffold(
      backgroundColor: VersePalette.midnight,
      appBar: AppBar(
        title: Text('${widget.category} · Level ${widget.level.number}'),
        backgroundColor: VersePalette.midnight,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            QuizProgressHeader(
              questionIndex: controller.currentIndex,
              totalQuestions: controller.questions.length,
              score: controller.score,
            ),

            const SizedBox(height: 20),

            QuizQuestionPrompt(
              questionText: question.questionText,
              questionIndex: controller.currentIndex,
            ),

            const SizedBox(height: 20),

            QuizAnswerList(
              options: question.options,
              questionIndex: controller.currentIndex,
              selectedIndex: controller.selectedIndex,
              correctIndex: question.correctIndex,
              onSelectAnswer: selectAnswer,
            ),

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
            ),
          ],
        ),
      ),
    );
  }
}
