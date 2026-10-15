import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../features/quiz/models/quiz_level.dart';
import '../models/player_model.dart';
import 'auth_repository.dart';

/// Reads and updates game progress independently from authentication details.
class PlayerProgressRepository {
  PlayerProgressRepository(this._box);

  static const xpPerCorrectAnswer = 100;
  final Box<PlayerModel> _box;

  ValueListenable<Box<PlayerModel>> get listenable => _box.listenable();

  List<PlayerModel> get allPlayers => _box.values.toList();

  PlayerModel? playerFor(String userId) => _box.get(userId);

  bool hasPlayer(String userId) => _box.containsKey(userId);

  Future<void> createPlayer({
    required String userId,
    required String name,
    required String email,
    String role = 'player',
  }) async {
    // Never replace an existing player's saved progress.
    if (_box.containsKey(userId)) {
      debugPrint('Player already exists; preserving saved progress.');
      return;
    }

    await _box.put(
      userId,
      PlayerModel(
        name: name,
        email: email,
        role: role,
      ),
    );
    await _box.flush();

    debugPrint('Created a new player profile: $userId (role=$role)');
  }

  Future<void> updatePlayerRole(String userId, String role) async {
    final player = _box.get(userId);
    if (player != null) {
      final updated = player.copyWith(role: role);
      await _box.put(userId, updated);
      await _box.flush();
    }
  }

  Future<void> deletePlayer(String userId) async {
    await _box.delete(userId);
    await _box.flush();
  }

  Future<PlayerModel> recordQuiz({
    required String userId,
    required int score,
    required int totalQuestions,
    int? completedLevel,
    bool passed = false,
    String? category,
  }) async {
    final current = _box.get(userId);
    if (current == null) {
      throw const AuthException('Please log in before saving quiz progress.');
    }

    final now = DateTime.now();
    final lastPlayed = current.lastPlayedAt;
    var newStreak = current.streakCount;
    if (lastPlayed == null) {
      newStreak = 1;
    } else {
      final difference = now.difference(lastPlayed);
      if (difference.inHours < 36) {
        if (difference.inHours >= 12) newStreak += 1;
      } else {
        newStreak = 1;
      }
    }

    // Update topic score percentage for the attempted category
    final updatedTopicScores = Map<String, int>.from(current.topicScores);
    if (category != null && totalQuestions > 0) {
      final scorePercent = (score * 100) ~/ totalQuestions;
      updatedTopicScores[category] = scorePercent;
    }

    final requestedUnlock = completedLevel != null && passed
        ? (completedLevel < QuizLevel.all.length
              ? completedLevel + 1
              : QuizLevel.all.length)
        : current.unlockedQuizLevel;

    final newXp = current.xp + score * xpPerCorrectAnswer;
    final newQuizzes = current.quizzesCompleted + 1;

    // Check for earned badge IDs
    final newBadges = List<String>.from(current.badges);
    if (newQuizzes >= 1 && !newBadges.contains('first_quest')) {
      newBadges.add('first_quest');
    }
    if (newXp >= 300 && !newBadges.contains('digital_pioneer')) {
      newBadges.add('digital_pioneer');
    }
    if (requestedUnlock >= 2 && !newBadges.contains('binary_boss')) {
      newBadges.add('binary_boss');
    }
    if (newQuizzes >= 5 && !newBadges.contains('logic_legend')) {
      newBadges.add('logic_legend');
    }
    if (newXp >= 2000 && !newBadges.contains('master_scholar')) {
      newBadges.add('master_scholar');
    }

    final updated = current.copyWith(
      xp: newXp,
      quizzesCompleted: newQuizzes,
      lastQuizScore: score,
      lastQuizTotal: totalQuestions,
      lastPlayedAt: now,
      unlockedQuizLevel: requestedUnlock > current.unlockedQuizLevel
          ? requestedUnlock
          : current.unlockedQuizLevel,
      badges: newBadges,
      streakCount: newStreak,
      topicScores: updatedTopicScores,
    );

    await _box.put(userId, updated);
    await _box.flush();

    debugPrint('RECORD QUIZ: Saved $userId with XP=$newXp, Level=$requestedUnlock');
    return updated;
  }
}
