import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/player_model.dart';

/// Provides the single local player profile and its saved quiz progress.
abstract final class ProgressBox {
  static const _boxName = 'player_progress';
  static const _playerKey = 'current_player';
  static const xpPerCorrectAnswer = 100;

  static Future<void> init({String? directory}) async {
    if (directory == null) {
      await Hive.initFlutter();
    } else {
      Hive.init(directory);
    }

    if (!Hive.isAdapterRegistered(PlayerModel.typeId)) {
      Hive.registerAdapter(PlayerModelAdapter());
    }

    if (!Hive.isBoxOpen(_boxName)) {
      await Hive.openBox<PlayerModel>(_boxName);
    }
  }

  static Box<PlayerModel> get _box => Hive.box<PlayerModel>(_boxName);

  static PlayerModel? get currentPlayer => _box.get(_playerKey);

  static ValueListenable<Box<PlayerModel>> get listenable =>
      _box.listenable(keys: [_playerKey]);

  static Future<PlayerModel> saveProfile({
    required String name,
    required String email,
  }) async {
    final current = currentPlayer;
    final player = (current ?? PlayerModel(name: name, email: email)).copyWith(
      name: name,
      email: email,
    );
    await _box.put(_playerKey, player);
    return player;
  }

  static Future<PlayerModel> recordQuiz({
    required int score,
    required int totalQuestions,
  }) async {
    final current = currentPlayer ?? const PlayerModel(name: 'Player', email: '');
    final player = current.copyWith(
      xp: current.xp + (score * xpPerCorrectAnswer),
      quizzesCompleted: current.quizzesCompleted + 1,
      lastQuizScore: score,
      lastQuizTotal: totalQuestions,
      lastPlayedAt: DateTime.now(),
    );
    await _box.put(_playerKey, player);
    return player;
  }
}
