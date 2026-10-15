import 'package:hive/hive.dart';

/// Defines an earned badge for gamification.
class BadgeItem {
  const BadgeItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconName,
    required this.isUnlocked,
  });

  final String id;
  final String title;
  final String description;
  final String iconName;
  final bool isUnlocked;
}

/// Stores the signed-in player's profile and game progress.
class PlayerModel {
  const PlayerModel({
    required this.name,
    required this.email,
    this.xp = 0,
    this.quizzesCompleted = 0,
    this.lastQuizScore = 0,
    this.lastQuizTotal = 0,
    this.lastPlayedAt,
    this.unlockedQuizLevel = 1,
    this.badges = const [],
    this.streakCount = 0,
    this.topicScores = const {},
    this.role = 'player',
  });

  static const typeId = 0;
  static const xpPerLevel = 1000;

  final String name;
  final String email;
  final int xp;
  final int quizzesCompleted;
  final int lastQuizScore;
  final int lastQuizTotal;
  final DateTime? lastPlayedAt;
  final int unlockedQuizLevel;
  final List<String> badges;
  final int streakCount;
  final Map<String, int> topicScores;
  final String role;

  bool get isAdmin => role == 'admin';

  // Levels start at 1; each completed 1,000 XP advances the player.
  int get level => (xp ~/ xpPerLevel) + 1;
  int get xpIntoLevel => xp % xpPerLevel;
  double get levelProgress => xpIntoLevel / xpPerLevel;

  /// Returns all available badges and whether this player has earned them.
  List<BadgeItem> get allBadges {
    final unlockedSet = Set<String>.from(badges);
    return [
      BadgeItem(
        id: 'first_quest',
        title: 'First Quest',
        description: 'Completed your first Computer Science quiz.',
        iconName: 'bolt',
        isUnlocked: quizzesCompleted >= 1 || unlockedSet.contains('first_quest'),
      ),
      BadgeItem(
        id: 'digital_pioneer',
        title: 'Digital Pioneer',
        description: 'Earned 300+ XP in Zambian ICT fundamentals.',
        iconName: 'devices',
        isUnlocked: xp >= 300 || unlockedSet.contains('digital_pioneer'),
      ),
      BadgeItem(
        id: 'binary_boss',
        title: 'Binary Boss',
        description: 'Unlocked Quiz Level 2 or higher.',
        iconName: 'code',
        isUnlocked: unlockedQuizLevel >= 2 || unlockedSet.contains('binary_boss'),
      ),
      BadgeItem(
        id: 'logic_legend',
        title: 'Logic Legend',
        description: 'Completed 5 or more quizzes.',
        iconName: 'emoji_events',
        isUnlocked: quizzesCompleted >= 5 || unlockedSet.contains('logic_legend'),
      ),
      BadgeItem(
        id: 'master_scholar',
        title: 'Zambian CS Scholar',
        description: 'Reached Level 3 in the Zambian CS Syllabus.',
        iconName: 'school',
        isUnlocked: level >= 3 || unlockedSet.contains('master_scholar'),
      ),
    ];
  }

  int get earnedBadgeCount => allBadges.where((b) => b.isUnlocked).length;

  /// Creates an updated profile while preserving values that were not supplied.
  PlayerModel copyWith({
    String? name,
    String? email,
    int? xp,
    int? quizzesCompleted,
    int? lastQuizScore,
    int? lastQuizTotal,
    DateTime? lastPlayedAt,
    int? unlockedQuizLevel,
    List<String>? badges,
    int? streakCount,
    Map<String, int>? topicScores,
    String? role,
  }) {
    return PlayerModel(
      name: name ?? this.name,
      email: email ?? this.email,
      xp: xp ?? this.xp,
      quizzesCompleted: quizzesCompleted ?? this.quizzesCompleted,
      lastQuizScore: lastQuizScore ?? this.lastQuizScore,
      lastQuizTotal: lastQuizTotal ?? this.lastQuizTotal,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
      unlockedQuizLevel: unlockedQuizLevel ?? this.unlockedQuizLevel,
      badges: badges ?? this.badges,
      streakCount: streakCount ?? this.streakCount,
      topicScores: topicScores ?? this.topicScores,
      role: role ?? this.role,
    );
  }
}

/// Reads and writes PlayerModel records in Hive's compact binary format.
class PlayerModelAdapter extends TypeAdapter<PlayerModel> {
  @override
  final int typeId = PlayerModel.typeId;

  @override
  PlayerModel read(BinaryReader reader) {
    // Fields are keyed by stable numeric IDs so optional new fields can have defaults.
    final fields = <int, dynamic>{
      for (var index = 0; index < reader.readByte(); index++)
        reader.readByte(): reader.read(),
    };

    final rawPlayed = fields[6];
    DateTime? parsedPlayedAt;
    if (rawPlayed is DateTime) {
      parsedPlayedAt = rawPlayed;
    } else if (rawPlayed is int) {
      parsedPlayedAt = DateTime.fromMillisecondsSinceEpoch(rawPlayed);
    } else if (rawPlayed is String) {
      parsedPlayedAt = DateTime.tryParse(rawPlayed);
    }

    final rawBadges = fields[8] as List<dynamic>?;
    final rawTopicScores = fields[10] as Map<dynamic, dynamic>?;

    // Backward compatibility: field 11 could be String role or bool legacy isAdmin.
    String parsedRole = 'player';
    final rawRole = fields[11];
    if (rawRole is String) {
      parsedRole = rawRole;
    } else if (rawRole is bool) {
      parsedRole = rawRole ? 'admin' : 'player';
    }

    return PlayerModel(
      name: fields[0] as String? ?? 'Player',
      email: fields[1] as String? ?? '',
      xp: (fields[2] as num?)?.toInt() ?? 0,
      quizzesCompleted: (fields[3] as num?)?.toInt() ?? 0,
      lastQuizScore: (fields[4] as num?)?.toInt() ?? 0,
      lastQuizTotal: (fields[5] as num?)?.toInt() ?? 0,
      lastPlayedAt: parsedPlayedAt,
      unlockedQuizLevel: (fields[7] as num?)?.toInt() ?? 1,
      badges: rawBadges != null ? List<String>.from(rawBadges) : const [],
      streakCount: (fields[9] as num?)?.toInt() ?? 0,
      topicScores: rawTopicScores != null
          ? Map<String, int>.from(
              rawTopicScores.map(
                (key, value) =>
                    MapEntry(key.toString(), (value as num).toInt()),
              ),
            )
          : const {},
      role: parsedRole,
    );
  }

  @override
  void write(BinaryWriter writer, PlayerModel obj) {
    // Keep the field IDs in sync with the mapping in read().
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.name)
      ..writeByte(1)
      ..write(obj.email)
      ..writeByte(2)
      ..write(obj.xp)
      ..writeByte(3)
      ..write(obj.quizzesCompleted)
      ..writeByte(4)
      ..write(obj.lastQuizScore)
      ..writeByte(5)
      ..write(obj.lastQuizTotal)
      ..writeByte(6)
      ..write(obj.lastPlayedAt?.millisecondsSinceEpoch)
      ..writeByte(7)
      ..write(obj.unlockedQuizLevel)
      ..writeByte(8)
      ..write(obj.badges)
      ..writeByte(9)
      ..write(obj.streakCount)
      ..writeByte(10)
      ..write(obj.topicScores)
      ..writeByte(11)
      ..write(obj.role);
  }
}
