import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../data/progress_box.dart';
import '../../models/player_model.dart';
import '../../models/quiz_result_model.dart';
import '../../theme/verse_palette.dart';
import '../evaluation/usability_survey_page.dart';

enum ResultSortOption { newest, highestScore, lowestScore, playerName }

/// Authorized Admin/Teacher Dashboard displaying all learner attempts, scores, and analytics.
class TeacherDashboardPage extends StatefulWidget {
  const TeacherDashboardPage({super.key});

  @override
  State<TeacherDashboardPage> createState() => _TeacherDashboardPageState();
}

class _TeacherDashboardPageState extends State<TeacherDashboardPage> {
  String _searchQuery = '';
  String _selectedCategoryFilter = 'All Categories';
  String _selectedPlayerFilter = 'All Players';
  ResultSortOption _sortOption = ResultSortOption.newest;

  void _exportCsvReport(List<QuizResultModel> results, List<PlayerModel> players) {
    final buffer = StringBuffer();
    buffer.writeln('ResultID,PlayerName,PlayerEmail,Category,Score,TotalQuestions,ScorePercent,CompletedLevel,Timestamp');
    for (final r in results) {
      buffer.writeln(
        '"${r.id}","${r.playerName}","${r.playerId}","${r.category}",${r.score},${r.totalQuestions},${r.scorePercent},${r.completedLevel},"${r.timestamp.toIso8601String()}"',
      );
    }

    final csvText = buffer.toString();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: VersePalette.panel,
        title: const Text('Exported CSV Quiz Results',
            style: TextStyle(color: VersePalette.ink)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Copy this CSV report containing all recorded quiz attempts for offline monitoring:',
                style: TextStyle(color: VersePalette.mutedInk, fontSize: 13),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: VersePalette.navy,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SelectableText(
                  csvText,
                  style: const TextStyle(
                    color: VersePalette.cyan,
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Clipboard.setData(ClipboardData(text: csvText));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('CSV report copied to clipboard!')),
              );
            },
            child: const Text('Copy to Clipboard'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Security check: verify admin authorization at screen build
    final isAdmin = ProgressBox.isAdmin;

    return Scaffold(
      backgroundColor: VersePalette.midnight,
      appBar: AppBar(
        title: const Text('Teacher / Admin Dashboard'),
        backgroundColor: VersePalette.midnight,
        actions: [
          if (isAdmin) ...[
            IconButton(
              tooltip: 'Usability Survey (SUS)',
              icon: const Icon(Icons.assignment_outlined, color: VersePalette.cyan),
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const UsabilitySurveyPage(),
                ),
              ),
            ),
            IconButton(
              tooltip: 'Log Out',
              icon: const Icon(Icons.logout, color: VersePalette.ink),
              onPressed: () {
                ProgressBox.logout();
              },
            ),
          ],
        ],
      ),
      body: !isAdmin
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: VersePalette.red.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(color: VersePalette.red),
                      ),
                      child: const Icon(
                        Icons.lock_person_outlined,
                        color: VersePalette.red,
                        size: 44,
                      ),
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Admin Access Restricted',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: VersePalette.ink,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'All-player quiz scores and analytics are restricted to authorized Teacher / Admin accounts.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: VersePalette.mutedInk, fontSize: 14),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () {
                        ProgressBox.logout();
                      },
                      icon: const Icon(Icons.login),
                      label: const Text('Log in as Admin'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: VersePalette.red,
                        foregroundColor: VersePalette.ink,
                      ),
                    ),
                  ],
                ),
              ),
            )
          : ValueListenableBuilder<Box<QuizResultModel>>(
              valueListenable: ProgressBox.resultsListenable,
              builder: (context, resultsBox, _) {
                final allResults = ProgressBox.getAllQuizResults();
                final allPlayers = ProgressBox.allSavedPlayers;

                // Build category & player filter lists
                final categories = ['All Categories', ...{
                  for (final r in allResults) r.category
                }];
                final playerNames = ['All Players', ...{
                  for (final r in allResults) r.playerName
                }];

                // Filtering
                final filtered = allResults.where((r) {
                  final matchesQuery = _searchQuery.isEmpty ||
                      r.playerName.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                      r.playerId.toLowerCase().contains(_searchQuery.toLowerCase()) ||
                      r.category.toLowerCase().contains(_searchQuery.toLowerCase());
                  final matchesCat = _selectedCategoryFilter == 'All Categories' ||
                      r.category == _selectedCategoryFilter;
                  final matchesPlayer = _selectedPlayerFilter == 'All Players' ||
                      r.playerName == _selectedPlayerFilter;
                  return matchesQuery && matchesCat && matchesPlayer;
                }).toList();

                // Sorting
                filtered.sort((a, b) {
                  return switch (_sortOption) {
                    ResultSortOption.newest => b.timestamp.compareTo(a.timestamp),
                    ResultSortOption.highestScore => b.scorePercent.compareTo(a.scorePercent),
                    ResultSortOption.lowestScore => a.scorePercent.compareTo(b.scorePercent),
                    ResultSortOption.playerName => a.playerName.compareTo(b.playerName),
                  };
                });

                // Summary Statistics
                final totalAttempts = allResults.length;
                final uniquePlayerCount = allPlayers.length;
                final averageScore = allResults.isEmpty
                    ? 0
                    : (allResults.map((r) => r.scorePercent).reduce((a, b) => a + b) / allResults.length).round();

                return ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Learner Results & Scores',
                              style: TextStyle(
                                color: VersePalette.ink,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 2),
                            Text(
                              'All attempts saved in Hive local storage',
                              style: TextStyle(color: VersePalette.mutedInk, fontSize: 13),
                            ),
                          ],
                        ),
                        ElevatedButton.icon(
                          onPressed: allResults.isEmpty
                              ? null
                              : () => _exportCsvReport(allResults, allPlayers),
                          icon: const Icon(Icons.download, size: 16),
                          label: const Text('Export CSV'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: VersePalette.cyan,
                            foregroundColor: VersePalette.midnight,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Metrics Summary Cards
                    Row(
                      children: [
                        Expanded(
                          child: _SummaryMetric(
                            label: 'Total Attempts',
                            value: '$totalAttempts',
                            icon: Icons.fact_check_outlined,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _SummaryMetric(
                            label: 'Registered Players',
                            value: '$uniquePlayerCount',
                            icon: Icons.groups_outlined,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: _SummaryMetric(
                            label: 'Average Score',
                            value: '$averageScore%',
                            icon: Icons.insights_outlined,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Search Input
                    TextField(
                      onChanged: (val) => setState(() => _searchQuery = val.trim()),
                      style: const TextStyle(color: VersePalette.ink),
                      decoration: InputDecoration(
                        hintText: 'Search by player name, email, or category...',
                        hintStyle: const TextStyle(color: VersePalette.mutedInk),
                        prefixIcon: const Icon(Icons.search, color: VersePalette.cyan),
                        filled: true,
                        fillColor: VersePalette.navy,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Filters & Sorting Dropdowns
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        DropdownButton<String>(
                          value: categories.contains(_selectedCategoryFilter) ? _selectedCategoryFilter : 'All Categories',
                          dropdownColor: VersePalette.panel,
                          style: const TextStyle(color: VersePalette.ink, fontSize: 13),
                          underline: const SizedBox.shrink(),
                          items: categories
                              .map((c) => DropdownMenuItem(value: c, child: Text('Category: $c')))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedCategoryFilter = val);
                          },
                        ),
                        DropdownButton<String>(
                          value: playerNames.contains(_selectedPlayerFilter) ? _selectedPlayerFilter : 'All Players',
                          dropdownColor: VersePalette.panel,
                          style: const TextStyle(color: VersePalette.ink, fontSize: 13),
                          underline: const SizedBox.shrink(),
                          items: playerNames
                              .map((p) => DropdownMenuItem(value: p, child: Text('Player: $p')))
                              .toList(),
                          onChanged: (val) {
                            if (val != null) setState(() => _selectedPlayerFilter = val);
                          },
                        ),
                        DropdownButton<ResultSortOption>(
                          value: _sortOption,
                          dropdownColor: VersePalette.panel,
                          style: const TextStyle(color: VersePalette.ink, fontSize: 13),
                          underline: const SizedBox.shrink(),
                          items: const [
                            DropdownMenuItem(value: ResultSortOption.newest, child: Text('Sort: Most Recent')),
                            DropdownMenuItem(value: ResultSortOption.highestScore, child: Text('Sort: Highest Score')),
                            DropdownMenuItem(value: ResultSortOption.lowestScore, child: Text('Sort: Lowest Score')),
                            DropdownMenuItem(value: ResultSortOption.playerName, child: Text('Sort: Player Name')),
                          ],
                          onChanged: (val) {
                            if (val != null) setState(() => _sortOption = val);
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Results List
                    if (filtered.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 40),
                        child: Text(
                          allResults.isEmpty
                              ? 'No quiz results recorded in Hive storage yet.'
                              : 'No quiz attempts match your search & filters.',
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: VersePalette.mutedInk),
                        ),
                      )
                    else ...[
                      Text(
                        'Showing ${filtered.length} of ${allResults.length} result${allResults.length == 1 ? '' : 's'}',
                        style: const TextStyle(color: VersePalette.mutedInk, fontSize: 12),
                      ),
                      const SizedBox(height: 8),
                      for (final result in filtered) ...[
                        _QuizResultCard(result: result, players: allPlayers),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ],
                );
              },
            ),
    );
  }
}

class _SummaryMetric extends StatelessWidget {
  const _SummaryMetric({
    required this.label,
    required this.value,
    required this.icon,
  });

  final String label;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(minHeight: 88),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: VersePalette.panel,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: VersePalette.violet.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: VersePalette.cyan, size: 18),
          Text(
            value,
            style: const TextStyle(
              color: VersePalette.ink,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: VersePalette.mutedInk, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _QuizResultCard extends StatelessWidget {
  const _QuizResultCard({required this.result, required this.players});

  final QuizResultModel result;
  final List<PlayerModel> players;

  @override
  Widget build(BuildContext context) {
    final playerModel = players.firstWhere(
      (p) => p.email.trim().toLowerCase() == result.playerId.trim().toLowerCase(),
      orElse: () => PlayerModel(name: result.playerName, email: result.playerId),
    );

    final scorePercent = result.scorePercent;
    final scoreColor = scorePercent >= 70 ? VersePalette.success : VersePalette.gold;
    final timeStr =
        '${result.timestamp.year}-${result.timestamp.month.toString().padLeft(2, '0')}-${result.timestamp.day.toString().padLeft(2, '0')} ${result.timestamp.hour.toString().padLeft(2, '0')}:${result.timestamp.minute.toString().padLeft(2, '0')}';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: VersePalette.panel,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: VersePalette.violet.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: VersePalette.navy,
            foregroundColor: VersePalette.cyan,
            child: Text(
              result.playerName.isEmpty ? '?' : result.playerName[0].toUpperCase(),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  result.playerName,
                  style: const TextStyle(
                    color: VersePalette.ink,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
                Text(
                  result.playerId,
                  style: const TextStyle(color: VersePalette.mutedInk, fontSize: 12),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: VersePalette.navy,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        result.category,
                        style: const TextStyle(
                          color: VersePalette.cyan,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      'Lvl ${result.completedLevel} • ${playerModel.xp} Total XP',
                      style: const TextStyle(color: VersePalette.mutedInk, fontSize: 11),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  'Completed $timeStr',
                  style: const TextStyle(color: VersePalette.mutedInk, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${result.scorePercent}%',
                style: TextStyle(
                  color: scoreColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
              Text(
                '${result.score} / ${result.totalQuestions}',
                style: const TextStyle(color: VersePalette.mutedInk, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
