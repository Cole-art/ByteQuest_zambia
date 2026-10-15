import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../data/progress_box.dart';
import '../../models/player_model.dart';
import '../../theme/verse_palette.dart';
import 'models/quiz_level.dart';
import 'quiz_page.dart';

/// Summarizes a completed attempt and offers retry or level navigation.
class ResultPage extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final int xpEarned;
  final String category;
  final QuizLevel level;
  final bool passed;

  const ResultPage({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.xpEarned,
    required this.category,
    required this.level,
    required this.passed,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VersePalette.midnight,
      appBar: AppBar(
        title: const Text('Quiz Results'),
        backgroundColor: VersePalette.midnight,
      ),
      body: ValueListenableBuilder<Box<PlayerModel>>(
        valueListenable: ProgressBox.listenable,
        builder: (context, _, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // The trophy scales in when the result screen first appears.
                TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.45, end: 1),
                  duration: const Duration(milliseconds: 850),
                  curve: Curves.elasticOut,
                  builder: (context, scale, child) =>
                      Transform.scale(scale: scale, child: child),
                  child: Container(
                    width: 112,
                    height: 112,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: VersePalette.gold.withValues(alpha: 0.12),
                      border: Border.all(
                        color: VersePalette.gold.withValues(alpha: 0.4),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: VersePalette.gold.withValues(alpha: 0.18),
                          blurRadius: 28,
                          spreadRadius: 4,
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.emoji_events,
                      color: VersePalette.gold,
                      size: 72,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(
                  passed ? 'Level passed!' : 'Level not passed yet',
                  style: TextStyle(
                    color: VersePalette.ink,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'You scored $score out of $totalQuestions',
                  style: const TextStyle(
                    color: VersePalette.mutedInk,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  passed
                      ? level.number < QuizLevel.all.length
                            ? 'Level ${level.number + 1} is now unlocked.'
                            : 'You completed the final level.'
                      : 'You need ${level.passingPercent}% to pass Level ${level.number}. Give it another try!',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: VersePalette.mutedInk,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '+$xpEarned XP  •  ${ProgressBox.currentPlayer?.xp ?? 0} XP total',
                  style: const TextStyle(
                    color: VersePalette.cyan,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (!passed)
                        ElevatedButton.icon(
                          onPressed: () => Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  QuizPage(category: category, level: level),
                            ),
                          ),
                          icon: const Icon(Icons.refresh),
                          label: const Text('Retry Level'),
                        ),
                      const SizedBox(height: 8),
                      OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Choose Another Level'),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
