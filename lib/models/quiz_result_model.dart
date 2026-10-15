import 'package:hive/hive.dart';

/// Stores a single completed quiz attempt result for record-keeping and analytics.
class QuizResultModel {
  const QuizResultModel({
    required this.id,
    required this.playerId,
    required this.playerName,
    required this.category,
    required this.score,
    required this.totalQuestions,
    required this.scorePercent,
    required this.timestamp,
    this.completedLevel = 1,
  });

  static const typeId = 1;

  final String id;
  final String playerId;
  final String playerName;
  final String category;
  final int score;
  final int totalQuestions;
  final int scorePercent;
  final DateTime timestamp;
  final int completedLevel;
}

/// Reads and writes QuizResultModel records in Hive binary format.
class QuizResultModelAdapter extends TypeAdapter<QuizResultModel> {
  @override
  final int typeId = QuizResultModel.typeId;

  @override
  QuizResultModel read(BinaryReader reader) {
    final fields = <int, dynamic>{
      for (var index = 0; index < reader.readByte(); index++)
        reader.readByte(): reader.read(),
    };

    final rawTime = fields[7];
    DateTime parsedTime;
    if (rawTime is DateTime) {
      parsedTime = rawTime;
    } else if (rawTime is int) {
      parsedTime = DateTime.fromMillisecondsSinceEpoch(rawTime);
    } else if (rawTime is String) {
      parsedTime = DateTime.tryParse(rawTime) ?? DateTime.now();
    } else {
      parsedTime = DateTime.now();
    }

    return QuizResultModel(
      id: fields[0] as String? ?? '',
      playerId: fields[1] as String? ?? '',
      playerName: fields[2] as String? ?? 'Player',
      category: fields[3] as String? ?? 'General',
      score: (fields[4] as num?)?.toInt() ?? 0,
      totalQuestions: (fields[5] as num?)?.toInt() ?? 0,
      scorePercent: (fields[6] as num?)?.toInt() ?? 0,
      timestamp: parsedTime,
      completedLevel: (fields[8] as num?)?.toInt() ?? 1,
    );
  }

  @override
  void write(BinaryWriter writer, QuizResultModel obj) {
    writer
      ..writeByte(9)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.playerId)
      ..writeByte(2)
      ..write(obj.playerName)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.score)
      ..writeByte(5)
      ..write(obj.totalQuestions)
      ..writeByte(6)
      ..write(obj.scorePercent)
      ..writeByte(7)
      ..write(obj.timestamp.millisecondsSinceEpoch)
      ..writeByte(8)
      ..write(obj.completedLevel);
  }
}
