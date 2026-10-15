import 'package:flutter/material.dart';

import '../../../models/player_model.dart';
import '../../../theme/verse_palette.dart';

/// Displays the player's level, XP progress, streak, and earned badges.
class PlayerStatsCard extends StatelessWidget {
  const PlayerStatsCard({super.key, required this.player});

  final PlayerModel? player;

  IconData _iconForName(String name) {
    return switch (name) {
      'devices' => Icons.devices_outlined,
      'code' => Icons.code_rounded,
      'emoji_events' => Icons.emoji_events_outlined,
      'school' => Icons.school_outlined,
      _ => Icons.bolt_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    final xp = player?.xp ?? 0;
    final progress = player?.levelProgress ?? 0;
    final streak = player?.streakCount ?? 0;
    final allBadges = player?.allBadges ?? [];
    final earnedCount = player?.earnedBadgeCount ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: VersePalette.panel,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VersePalette.violet.withValues(alpha: 0.55)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Player Level ${player?.level ?? 1}',
                style: const TextStyle(
                  color: VersePalette.ink,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: VersePalette.navy,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: VersePalette.red.withValues(alpha: 0.6),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🔥', style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 4),
                    Text(
                      '$streak Streak',
                      style: const TextStyle(
                        color: VersePalette.ink,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Unlocked Quiz Level ${player?.unlockedQuizLevel ?? 1}',
            style: const TextStyle(color: VersePalette.mutedInk),
          ),
          const SizedBox(height: 10),
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: progress),
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeOutCubic,
            builder: (context, value, _) => ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: value,
                minHeight: 9,
                backgroundColor: VersePalette.navy,
                color: VersePalette.cyan,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '$xp XP total',
                style: const TextStyle(
                  color: VersePalette.cyan,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                '${player?.quizzesCompleted ?? 0} quizzes completed',
                style: const TextStyle(color: VersePalette.mutedInk),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: VersePalette.navy, height: 1),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Badges & Achievements',
                style: TextStyle(
                  color: VersePalette.ink,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '$earnedCount/${allBadges.length} Earned',
                style: const TextStyle(
                  color: VersePalette.gold,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 62,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: allBadges.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final badge = allBadges[index];
                return Tooltip(
                  message: '${badge.title}: ${badge.description}',
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: badge.isUnlocked
                          ? VersePalette.panelHighlight
                          : VersePalette.navy.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: badge.isUnlocked
                            ? VersePalette.gold
                            : VersePalette.violet.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _iconForName(badge.iconName),
                          size: 20,
                          color: badge.isUnlocked
                              ? VersePalette.gold
                              : VersePalette.mutedInk,
                        ),
                        const SizedBox(width: 6),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              badge.title,
                              style: TextStyle(
                                color: badge.isUnlocked
                                    ? VersePalette.ink
                                    : VersePalette.mutedInk,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              badge.isUnlocked ? 'Unlocked' : 'Locked',
                              style: TextStyle(
                                color: badge.isUnlocked
                                    ? VersePalette.success
                                    : VersePalette.mutedInk,
                                fontSize: 9,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
