import 'package:flutter/material.dart';

import '../../../theme/verse_palette.dart';

/// Shows quiz progress and the player's current score.
class QuizProgressHeader extends StatelessWidget {
  const QuizProgressHeader({
    super.key,
    required this.questionIndex,
    required this.totalQuestions,
    required this.score,
  });

  final int questionIndex;
  final int totalQuestions;
  final int score;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: TweenAnimationBuilder<double>(
              key: ValueKey(questionIndex),
              tween: Tween<double>(
                begin: questionIndex / totalQuestions,
                end: (questionIndex + 1) / totalQuestions,
              ),
              duration: const Duration(milliseconds: 450),
              curve: Curves.easeOutCubic,
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                minHeight: 9,
                backgroundColor: VersePalette.navy,
                color: VersePalette.cyan,
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 220),
          transitionBuilder: (child, animation) => ScaleTransition(
            scale: animation,
            child: FadeTransition(opacity: animation, child: child),
          ),
          child: Container(
            key: ValueKey(score),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            decoration: BoxDecoration(
              color: VersePalette.panel,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: VersePalette.gold.withValues(alpha: 0.6),
              ),
            ),
            child: Text(
              '⭐ $score',
              style: const TextStyle(
                color: VersePalette.gold,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
