import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../data/progress_box.dart';
import '../../models/player_model.dart';
import '../../theme/verse_palette.dart';
import 'data/question_bank.dart';
import 'models/quiz_level.dart';
import 'quiz_page.dart';

/// Lists quiz levels and enables only unlocked levels that have questions.
class LevelSelectionPage extends StatelessWidget {
  const LevelSelectionPage({super.key, required this.category});

  final String category;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VersePalette.midnight,
      appBar: AppBar(title: const Text('Choose Level')),
      body: ValueListenableBuilder<Box<PlayerModel>>(
        valueListenable: ProgressBox.listenable,
        builder: (context, _, _) {
          // The player's latest saved unlock determines which tiles are playable.
          final unlockedLevel =
              ProgressBox.currentPlayer?.unlockedQuizLevel ?? 1;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                category,
                style: const TextStyle(color: VersePalette.mutedInk),
              ),
              const SizedBox(height: 12),
              for (final level in QuizLevel.all)
                _LevelTile(
                  level: level,
                  unlocked: level.number <= unlockedLevel,
                  hasQuestions: QuestionBank.hasQuestionsForLevel(
                    category,
                    level,
                  ),
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          QuizPage(category: category, level: level),
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _LevelTile extends StatelessWidget {
  // A tile owns no state; its availability is computed by the parent list.
  const _LevelTile({
    required this.level,
    required this.unlocked,
    required this.hasQuestions,
    required this.onTap,
  });

  final QuizLevel level;
  final bool unlocked;
  final bool hasQuestions;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final playable = unlocked && hasQuestions;
    return Card(
      color: playable ? VersePalette.panel : VersePalette.navy,
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        enabled: playable,
        onTap: playable ? onTap : null,
        leading: Icon(
          playable ? Icons.lock_open_rounded : Icons.lock_rounded,
          color: playable ? VersePalette.cyan : VersePalette.mutedInk,
        ),
        title: Text(
          'Level ${level.number} · ${level.name}',
          style: TextStyle(
            color: playable ? VersePalette.ink : VersePalette.mutedInk,
          ),
        ),
        subtitle: Text(
          hasQuestions
              ? '${level.passingPercent}% to pass · ${playable ? 'Unlocked' : 'Locked'}'
              : 'No questions available for this level',
          style: const TextStyle(color: VersePalette.mutedInk),
        ),
        trailing: const Icon(Icons.chevron_right, color: VersePalette.mutedInk),
      ),
    );
  }
}
