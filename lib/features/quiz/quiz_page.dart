import 'package:flutter/material.dart';
import 'data/question_bank.dart';
import 'controllers/quiz_controller.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  late QuizController controller;

  @override
  void initState() {
    super.initState();
    controller = QuizController(QuestionBank.programmingQuestions);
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

  @override
  Widget build(BuildContext context) {
    final question = controller.currentQuestion;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        title: const Text("ByteQuest Quiz"),
        backgroundColor: const Color(0xFF0F172A),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Score: ${controller.score}",
              style: const TextStyle(color: Colors.white),
            ),

            const SizedBox(height: 20),

            Text(
              question.questionText,
              style: const TextStyle(
                color: Colors.white,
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
                    backgroundColor: const Color(0xFF1E293B),
                    padding: const EdgeInsets.all(16),
                  ),
                  onPressed: () => selectAnswer(index),
                  child: Text(question.options[index]),
                ),
              );
            }),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (controller.isFinished) {
                      Navigator.pop(context);
                    } else {
                      goNext();
                    }
                  });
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