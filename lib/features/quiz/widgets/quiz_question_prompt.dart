import 'package:flutter/material.dart';

import '../../../theme/verse_palette.dart';

/// Displays the current quiz question with a slide-and-fade transition.
class QuizQuestionPrompt extends StatelessWidget {
  const QuizQuestionPrompt({
    super.key,
    required this.questionText,
    required this.questionIndex,
  });

  final String questionText;
  final int questionIndex;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 320),
      switchInCurve: Curves.easeOutCubic,
      switchOutCurve: Curves.easeInCubic,
      transitionBuilder: (child, animation) {
        final slide = Tween<Offset>(
          begin: const Offset(0.08, 0),
          end: Offset.zero,
        ).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: slide, child: child),
        );
      },
      child: Text(
        questionText,
        key: ValueKey(questionIndex),
        style: const TextStyle(
          color: VersePalette.ink,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
