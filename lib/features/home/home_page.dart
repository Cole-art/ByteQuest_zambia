import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

import '../../data/progress_box.dart';
import '../../models/player_model.dart';
import '../../theme/verse_palette.dart';
import '../quiz/quiz_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String? _selectedCategory;

  static const _categories = <({String title, IconData icon})>[
    (title: 'Programming', icon: Icons.code),
    (title: 'Math', icon: Icons.calculate),
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box<PlayerModel>>(
      valueListenable: ProgressBox.listenable,
      builder: (context, _, _) => _buildHome(context, ProgressBox.currentPlayer),
    );
  }

  Widget _buildHome(BuildContext context, PlayerModel? player) {
    final playerName = player?.name ?? 'Player';
    final xp = player?.xp ?? 0;
    final level = player?.level ?? 1;
    final levelProgress = player?.levelProgress ?? 0;

    return Scaffold(
      backgroundColor: VersePalette.midnight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'ByteQuest',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: VersePalette.ink,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Welcome back, $playerName!',
                style: const TextStyle(
                  fontSize: 16,
                  color: VersePalette.mutedInk,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: VersePalette.panel,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: VersePalette.violet.withValues(alpha: 0.55),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Level $level',
                      style: TextStyle(color: VersePalette.ink, fontSize: 18),
                    ),
                    SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: levelProgress,
                      backgroundColor: VersePalette.navy,
                      color: VersePalette.cyan,
                    ),
                    SizedBox(height: 8),
                    Text(
                      '$xp XP  •  ${player?.quizzesCompleted ?? 0} quizzes completed',
                      style: TextStyle(color: VersePalette.mutedInk),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              const Text(
                'Choose a category',
                style: TextStyle(
                  color: VersePalette.ink,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _selectedCategory == null
                    ? 'Select a category to unlock your quiz.'
                    : '$_selectedCategory selected',
                style: const TextStyle(color: VersePalette.mutedInk),
              ),
              const SizedBox(height: 12),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.2,
                children: _categories
                    .map(
                      (category) => CategoryCard(
                        title: category.title,
                        icon: category.icon,
                        selected: _selectedCategory == category.title,
                        onTap: () {
                          setState(() => _selectedCategory = category.title);
                        },
                      ),
                    )
                    .toList(),
              ),
              AnimatedSize(
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                child: _selectedCategory == null
                    ? const SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.only(top: 24),
                        child: SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: VersePalette.red,
                              foregroundColor: VersePalette.ink,
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => QuizPage(
                                    category: _selectedCategory!,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: Text('Start $_selectedCategory Quiz'),
                          ),
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = selected ? VersePalette.cyan : VersePalette.violet;

    return Semantics(
      button: true,
      selected: selected,
      label: '$title category',
      child: Material(
        color: selected ? VersePalette.panelHighlight : VersePalette.panel,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: borderColor.withValues(alpha: selected ? 1 : 0.5),
                width: selected ? 2 : 1,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: selected ? VersePalette.cyan : VersePalette.ink,
                  size: 40,
                ),
                const SizedBox(height: 10),
                Text(
                  title,
                  style: const TextStyle(color: VersePalette.ink),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
