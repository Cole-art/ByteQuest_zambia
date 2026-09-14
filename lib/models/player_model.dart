import 'package:hive/hive.dart';

class PlayerModel {
  const PlayerModel({
    required this.name,
    required this.email,
    this.xp = 0,
    this.quizzesCompleted = 0,
    this.lastQuizScore = 0,
    this.lastQuizTotal = 0,
    this.lastPlayedAt,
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

  int get level => (xp ~/ xpPerLevel) + 1;
  int get xpIntoLevel => xp % xpPerLevel;
  double get levelProgress => xpIntoLevel / xpPerLevel;

  PlayerModel copyWith({
    String? name,
    String? email,
    int? xp,
    int? quizzesCompleted,
    int? lastQuizScore,
    int? lastQuizTotal,
    DateTime? lastPlayedAt,
  }) {
    return PlayerModel(
      name: name ?? this.name,
      email: email ?? this.email,
      xp: xp ?? this.xp,
      quizzesCompleted: quizzesCompleted ?? this.quizzesCompleted,
      lastQuizScore: lastQuizScore ?? this.lastQuizScore,
      lastQuizTotal: lastQuizTotal ?? this.lastQuizTotal,
      lastPlayedAt: lastPlayedAt ?? this.lastPlayedAt,
    );
  }
}

class PlayerModelAdapter extends TypeAdapter<PlayerModel> {
  @override
  final int typeId = PlayerModel.typeId;

  @override
  PlayerModel read(BinaryReader reader) {
    final fields = <int, dynamic>{
      for (var index = 0; index < reader.readByte(); index++)
        reader.readByte(): reader.read(),
    };

    return PlayerModel(
      name: fields[0] as String? ?? 'Player',
      email: fields[1] as String? ?? '',
      xp: fields[2] as int? ?? 0,
      quizzesCompleted: fields[3] as int? ?? 0,
      lastQuizScore: fields[4] as int? ?? 0,
      lastQuizTotal: fields[5] as int? ?? 0,
      lastPlayedAt: fields[6] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, PlayerModel obj) {
    writer
      ..writeByte(7)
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
      ..write(obj.lastPlayedAt);
  }
}
