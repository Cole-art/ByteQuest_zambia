import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/quiz_result_model.dart';

/// Owns local storage and querying for individual completed quiz results.
class QuizResultRepository {
  QuizResultRepository(this._box);

  final Box<QuizResultModel> _box;

  ValueListenable<Box<QuizResultModel>> get listenable => _box.listenable();

  /// Returns all stored quiz attempt results sorted by most recent first.
  List<QuizResultModel> get allResults {
    final list = _box.values.toList();
    list.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return list;
  }

  /// Returns quiz attempt results for a specific player ID.
  List<QuizResultModel> resultsForPlayer(String playerId) {
    final target = playerId.trim().toLowerCase();
    final list = _box.values
        .where((result) => result.playerId.trim().toLowerCase() == target)
        .toList();
    list.sort((a, b) => b.timestamp.compareTo(a.timestamp));
    return list;
  }

  /// Saves a single completed quiz attempt result.
  Future<void> saveResult(QuizResultModel result) async {
    await _box.put(result.id, result);
    await _box.flush();
  }
}
