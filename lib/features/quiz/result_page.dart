import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../data/progress_box.dart';
import '../../models/player_model.dart';
import '../../theme/verse_palette.dart';

class ResultPage extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final int xpEarned;

  const ResultPage({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.xpEarned,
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
              const Icon(Icons.emoji_events, color: VersePalette.gold, size: 80),
              const SizedBox(height: 24),
              const Text(
                'Quiz complete!',
                style: TextStyle(
                  color: VersePalette.ink,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'You scored $score out of $totalQuestions',
                style: const TextStyle(color: VersePalette.mutedInk, fontSize: 20),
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
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back to Home'),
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
