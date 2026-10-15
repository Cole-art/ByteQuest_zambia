import 'package:flutter/material.dart';

import 'quiz_answer_option.dart';

/// Builds answer options and applies the current selection state.
class QuizAnswerList extends StatelessWidget {
  const QuizAnswerList({
    super.key,
    required this.options,
    required this.questionIndex,
    required this.selectedIndex,
    required this.correctIndex,
    required this.onSelectAnswer,
  });

  final List<String> options;
  final int questionIndex;
  final int? selectedIndex;
  final int correctIndex;
  final ValueChanged<int> onSelectAnswer;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: List.generate(options.length, (index) {
        final isSelected = selectedIndex == index;
        final isCorrect = selectedIndex != null && index == correctIndex;
        return QuizAnswerOption(
          key: ValueKey('$questionIndex-$index'),
          label: options[index],
          questionKey: questionIndex,
          index: index,
          selected: isSelected,
          correct: isCorrect,
          enabled: selectedIndex == null,
          onPressed: () => onSelectAnswer(index),
        );
      }),
    );
  }
}
