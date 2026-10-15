import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../models/player_model.dart';
import '../models/quiz_result_model.dart';
import 'auth_repository.dart';
import 'player_progress_repository.dart';
import 'quiz_result_repository.dart';

export 'auth_repository.dart' show AuthException;

/// Composes authentication, player progress, and quiz attempt result repositories.
abstract final class ProgressBox {
  static const _playerBoxName = 'player_progress';
  static const _authBoxName = 'player_auth';
  static const _resultsBoxName = 'quiz_results';

  static const xpPerCorrectAnswer =
      PlayerProgressRepository.xpPerCorrectAnswer;

  /// Development-only set of authorized admin emails.
  static final Set<String> _authorizedAdminEmails = {
    'admin@bytequest.zm',
    'teacher@school.zm',
  };

  static AuthRepository? _auth;
  static PlayerProgressRepository? _players;
  static QuizResultRepository? _results;

  static AuthRepository get _authRepository => _auth!;
  static PlayerProgressRepository get _playerRepository => _players!;
  static QuizResultRepository get _resultRepository => _results!;

  /// Initializes Hive storage boxes and registers model adapters.
  static Future<void> init({String? directory}) async {
    try {
      if (directory == null) {
        await Hive.initFlutter();
      } else {
        Hive.init(directory);
      }

      if (!Hive.isAdapterRegistered(PlayerModel.typeId)) {
        Hive.registerAdapter(PlayerModelAdapter());
      }
      if (!Hive.isAdapterRegistered(QuizResultModel.typeId)) {
        Hive.registerAdapter(QuizResultModelAdapter());
      }

      if (!Hive.isBoxOpen(_playerBoxName)) {
        await Hive.openBox<PlayerModel>(_playerBoxName);
      }
      if (!Hive.isBoxOpen(_authBoxName)) {
        await Hive.openBox<String>(_authBoxName);
      }
      if (!Hive.isBoxOpen(_resultsBoxName)) {
        await Hive.openBox<QuizResultModel>(_resultsBoxName);
      }

      _players = PlayerProgressRepository(
        Hive.box<PlayerModel>(_playerBoxName),
      );
      _auth = LocalAuthRepository(
        Hive.box<String>(_authBoxName),
      );
      _results = QuizResultRepository(
        Hive.box<QuizResultModel>(_resultsBoxName),
      );

      // Seed authorized admin accounts if not already present
      for (final adminEmail in _authorizedAdminEmails) {
        final adminUserId = LocalAuthRepository.userIdForEmail(adminEmail);
        if (!_authRepository.hasAccount(adminUserId)) {
          try {
            await _authRepository.createAccount(
              email: adminEmail,
              password: 'adminpassword123',
            );
            await _playerRepository.createPlayer(
              userId: adminUserId,
              name: 'System Admin ($adminEmail)',
              email: adminEmail,
              role: 'admin',
            );
          } catch (_) {}
        } else {
          // Ensure authorized email maintains admin role
          await _playerRepository.updatePlayerRole(adminUserId, 'admin');
        }
      }
    } catch (error, stackTrace) {
      debugPrint('Could not load saved player data: $error\n$stackTrace');
      rethrow;
    }
  }

  /// Explicitly authorizes an email as an admin for development/testing.
  static Future<void> grantAdminRole(String email) async {
    final cleanEmail = email.trim().toLowerCase();
    _authorizedAdminEmails.add(cleanEmail);
    final userId = LocalAuthRepository.userIdForEmail(cleanEmail);
    if (_playerRepository.hasPlayer(userId)) {
      await _playerRepository.updatePlayerRole(userId, 'admin');
    }
  }

  static String? get currentUserId => _authRepository.currentUserId;

  static PlayerModel? get currentPlayer {
    final userId = currentUserId;
    return userId == null ? null : _playerRepository.playerFor(userId);
  }

  static bool get isAdmin => currentPlayer?.isAdmin ?? false;

  static List<PlayerModel> get allSavedPlayers => _playerRepository.allPlayers;

  static ValueListenable<Box<PlayerModel>> get listenable =>
      _playerRepository.listenable;

  static ValueListenable<Box<QuizResultModel>> get resultsListenable =>
      _resultRepository.listenable;

  static ValueListenable<bool> get authListenable => _authRepository.authState;

  static bool get isAuthenticated {
    final userId = currentUserId;
    return userId != null &&
        _authRepository.hasAccount(userId) &&
        _playerRepository.hasPlayer(userId);
  }

  /// Creates a standard user account with 'player' role.
  static Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    final userId = LocalAuthRepository.userIdForEmail(email);

    if (_authRepository.hasAccount(userId)) {
      throw const AuthException('An account already exists for this email.');
    }

    // New registrations ALWAYS receive 'player' role unless explicitly pre-authorized in dev config
    final assignedRole =
        _authorizedAdminEmails.contains(email.trim().toLowerCase())
            ? 'admin'
            : 'player';

    try {
      await _authRepository.createAccount(
        email: email,
        password: password,
      );

      await _playerRepository.createPlayer(
        userId: userId,
        name: name,
        email: email,
        role: assignedRole,
      );

      await _authRepository.startSession(userId);
    } catch (error, stackTrace) {
      try {
        await _playerRepository.deletePlayer(userId);
        await _authRepository.deleteAccount(userId);
      } catch (rollbackError, rollbackStackTrace) {
        debugPrint(
          'Signup rollback failed: $rollbackError\n$rollbackStackTrace',
        );
      }

      debugPrint('Could not create account: $error\n$stackTrace');
      rethrow;
    }
  }

  /// Logs in an existing local account.
  static Future<void> logIn({
    required String email,
    required String password,
  }) async {
    final userId = LocalAuthRepository.userIdForEmail(email);

    await _authRepository.authenticate(
      email: email,
      password: password,
    );

    if (!_playerRepository.hasPlayer(userId)) {
      throw const AuthException(
        'This account is unavailable. Please sign up again.',
      );
    }

    await _authRepository.startSession(userId);
  }

  /// Switches to an account already saved on this device.
  static Future<void> quickSwitchPlayer(String email) async {
    final userId = LocalAuthRepository.userIdForEmail(email);

    if (!_authRepository.hasAccount(userId) ||
        !_playerRepository.hasPlayer(userId)) {
      throw const AuthException('Account not found on this device.');
    }

    await _authRepository.startSession(userId);
  }

  static Future<void> logout() => _authRepository.logout();

  /// Saves a completed quiz attempt and updates overall player progress.
  static Future<PlayerModel> recordQuiz({
    required int score,
    required int totalQuestions,
    int? completedLevel,
    bool passed = false,
    String? category,
  }) async {
    final userId = currentUserId;
    final player = currentPlayer;

    if (userId == null || player == null || !isAuthenticated) {
      throw const AuthException('Please log in before saving quiz progress.');
    }

    final quizCategory = category ?? 'General Computing';
    final scorePercent = totalQuestions > 0 ? (score * 100) ~/ totalQuestions : 0;
    final timestamp = DateTime.now();
    final resultId = 'res_${timestamp.millisecondsSinceEpoch}_${score}_$totalQuestions';

    // 1. Save discrete quiz attempt result
    final attemptResult = QuizResultModel(
      id: resultId,
      playerId: userId,
      playerName: player.name,
      category: quizCategory,
      score: score,
      totalQuestions: totalQuestions,
      scorePercent: scorePercent,
      timestamp: timestamp,
      completedLevel: completedLevel ?? 1,
    );
    await _resultRepository.saveResult(attemptResult);

    // 2. Update player XP, level, and streak stats
    final updated = await _playerRepository.recordQuiz(
      userId: userId,
      score: score,
      totalQuestions: totalQuestions,
      completedLevel: completedLevel,
      passed: passed,
      category: quizCategory,
    );

    return updated;
  }

  /// Returns quiz attempt history for the current logged-in player.
  static List<QuizResultModel> getResultsForCurrentPlayer() {
    final userId = currentUserId;
    if (userId == null) return const [];
    return _resultRepository.resultsForPlayer(userId);
  }

  /// Returns all stored quiz attempt results (Admin Only).
  static List<QuizResultModel> getAllQuizResults() {
    if (!isAdmin) {
      throw const AuthException('Access denied: Admin role required.');
    }
    return _resultRepository.allResults;
  }
}
