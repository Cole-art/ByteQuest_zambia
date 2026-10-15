import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../data/progress_box.dart';
import '../../models/player_model.dart';
import '../../models/quiz_result_model.dart';
import '../../theme/verse_palette.dart';
import 'widgets/player_stats_card.dart';
import '../quiz/level_selection_page.dart';
import '../teacher/teacher_dashboard_page.dart';

/// Player Hub displaying personal progress, Zambian CS syllabus modules, and personal attempt history.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Keep the module choice local to this visit to the home screen.
  String? _selectedCategory;

  static const _categories = <({String title, IconData icon, String subtitle})>[
    (
      title: 'Digital Literacy',
      icon: Icons.devices_outlined,
      subtitle: 'ICT & OS Fundamentals',
    ),
    (
      title: 'Hardware & Software',
      icon: Icons.memory_outlined,
      subtitle: 'CPU, RAM, ROM & Devices',
    ),
    (
      title: 'Data Representation',
      icon: Icons.pin_outlined,
      subtitle: 'Binary, ASCII & Hex',
    ),
    (
      title: 'Programming Concepts',
      icon: Icons.code_rounded,
      subtitle: 'Algorithms & Python Logic',
    ),
    (
      title: 'Networks & Security',
      icon: Icons.security_outlined,
      subtitle: 'LAN, Cyber Security & VPN',
    ),
    (
      title: 'Math',
      icon: Icons.calculate_outlined,
      subtitle: 'Computer Mathematics',
    ),
  ];

  Future<void> _logout() async {
    try {
      await ProgressBox.logout();
    } catch (error, stackTrace) {
      debugPrint('Logout failed: $error\n$stackTrace');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not log out. Please try again.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box<PlayerModel>>(
      valueListenable: ProgressBox.listenable,
      builder: (context, _, _) =>
          _buildHome(context, ProgressBox.currentPlayer),
    );
  }

  Widget _buildHome(BuildContext context, PlayerModel? player) {
    final playerName = player?.name ?? 'Player';
    final topicScores = player?.topicScores ?? {};
    final isAdmin = player?.isAdmin ?? false;

    return Scaffold(
      backgroundColor: VersePalette.midnight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'ByteQuest Zambia',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: VersePalette.ink,
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Only display Teacher / Admin navigation to authorized admins
                      if (isAdmin)
                        TextButton.icon(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const TeacherDashboardPage(),
                            ),
                          ),
                          icon: const Icon(
                            Icons.admin_panel_settings,
                            size: 18,
                            color: VersePalette.gold,
                          ),
                          label: const Text(
                            'Admin View',
                            style: TextStyle(color: VersePalette.gold),
                          ),
                        ),
                      IconButton(
                        tooltip: 'Log out',
                        onPressed: _logout,
                        icon: const Icon(Icons.logout, color: VersePalette.ink),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    'Zambian CS Syllabus • Welcome, $playerName!',
                    style: const TextStyle(
                      fontSize: 13,
                      color: VersePalette.mutedInk,
                    ),
                  ),
                  if (isAdmin) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: VersePalette.navy,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(color: VersePalette.gold),
                      ),
                      child: const Text(
                        'ADMIN',
                        style: TextStyle(
                          color: VersePalette.gold,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 18),
              PlayerStatsCard(player: player),
              const SizedBox(height: 26),
              const Text(
                'Zambian Syllabus Modules',
                style: TextStyle(
                  color: VersePalette.ink,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _selectedCategory == null
                    ? 'Select a syllabus topic module to begin your quest.'
                    : 'Module "$_selectedCategory" selected.',
                style: const TextStyle(color: VersePalette.mutedInk),
              ),
              const SizedBox(height: 14),
              GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: 1.05,
                children: _categories
                    .map(
                      (category) => CategoryCard(
                        title: category.title,
                        subtitle: category.subtitle,
                        icon: category.icon,
                        scorePercent: topicScores[category.title],
                        selected: _selectedCategory == category.title,
                        onTap: () {
                          setState(() => _selectedCategory = category.title);
                        },
                      ),
                    )
                    .toList(),
              ),

              // Reveal the level button only after a module is selected.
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
                                  builder: (_) => LevelSelectionPage(
                                    category: _selectedCategory!,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: Text('Start $_selectedCategory Quest'),
                          ),
                        ),
                      ),
              ),

              const SizedBox(height: 30),
              const Text(
                'My Quiz Attempt History',
                style: TextStyle(
                  color: VersePalette.ink,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Your personal quiz results saved locally',
                style: TextStyle(color: VersePalette.mutedInk),
              ),
              const SizedBox(height: 12),

              ValueListenableBuilder<Box<QuizResultModel>>(
                valueListenable: ProgressBox.resultsListenable,
                builder: (context, _, _) {
                  final results = ProgressBox.getResultsForCurrentPlayer();
                  if (results.isEmpty) {
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: VersePalette.panel,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: VersePalette.violet.withValues(alpha: 0.3)),
                      ),
                      child: const Text(
                        'No completed quiz attempts yet. Select a module above to start your first quest!',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: VersePalette.mutedInk),
                      ),
                    );
                  }

                  return Column(
                    children: [
                      for (final result in results) ...[
                        _MyResultTile(result: result),
                        const SizedBox(height: 8),
                      ],
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Selectable Zambian CS syllabus module tile with visual selected state.
class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    this.scorePercent,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final int? scorePercent;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = selected ? VersePalette.cyan : VersePalette.violet;

    return Semantics(
      button: true,
      selected: selected,
      label: '$title module',
      child: AnimatedScale(
        scale: selected ? 1.035 : 1,
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutBack,
        child: Material(
          color: selected ? VersePalette.panelHighlight : VersePalette.panel,
          borderRadius: BorderRadius.circular(16),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: borderColor.withValues(alpha: selected ? 1 : 0.5),
                  width: selected ? 2 : 1,
                ),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: VersePalette.cyan.withValues(alpha: 0.18),
                          blurRadius: 18,
                          spreadRadius: 1,
                        ),
                      ]
                    : const [],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    color: selected ? VersePalette.cyan : VersePalette.ink,
                    size: 34,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: VersePalette.ink,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: VersePalette.mutedInk,
                      fontSize: 10,
                    ),
                  ),
                  if (scorePercent != null) ...[
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: VersePalette.navy,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '$scorePercent% Mastery',
                        style: TextStyle(
                          color: scorePercent! >= 70
                              ? VersePalette.success
                              : VersePalette.gold,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _MyResultTile extends StatelessWidget {
  const _MyResultTile({required this.result});

  final QuizResultModel result;

  @override
  Widget build(BuildContext context) {
    final scorePercent = result.scorePercent;
    final scoreColor = scorePercent >= 70 ? VersePalette.success : VersePalette.gold;
    final timeStr =
        '${result.timestamp.year}-${result.timestamp.month.toString().padLeft(2, '0')}-${result.timestamp.day.toString().padLeft(2, '0')} ${result.timestamp.hour.toString().padLeft(2, '0')}:${result.timestamp.minute.toString().padLeft(2, '0')}';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: VersePalette.panel,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: VersePalette.violet.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: VersePalette.navy,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.quiz_outlined, color: VersePalette.cyan, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${result.category} (Level ${result.completedLevel})',
                  style: const TextStyle(
                    color: VersePalette.ink,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  timeStr,
                  style: const TextStyle(color: VersePalette.mutedInk, fontSize: 11),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '$scorePercent%',
                style: TextStyle(
                  color: scoreColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              Text(
                '${result.score}/${result.totalQuestions}',
                style: const TextStyle(color: VersePalette.mutedInk, fontSize: 11),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
