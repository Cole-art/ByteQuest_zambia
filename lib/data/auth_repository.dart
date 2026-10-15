import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';

/// Owns account credentials and the current local session.
abstract interface class AuthRepository {
  ValueListenable<bool> get authState;
  String? get currentUserId;
  bool hasAccount(String userId);
  Future<void> createAccount({required String email, required String password});
  Future<void> deleteAccount(String userId);
  Future<void> authenticate({required String email, required String password});
  Future<void> startSession(String userId);
  Future<void> logout();
}

/// Hive-backed authentication for the app's offline mode.
class LocalAuthRepository implements AuthRepository {
  LocalAuthRepository(this._box) {
    _box.listenable().addListener(_refreshAuthState);
  }

  static const _sessionKey = 'current_user_id';
  static const _accountPrefix = 'account:';
  static const _hashPrefix = 'pbkdf2-sha256';
  static const _iterations = 10000;

  final Box<String> _box;
  late final ValueNotifier<bool> _authState = ValueNotifier<bool>(
    currentUserId != null && hasAccount(currentUserId!),
  );

  @override
  ValueListenable<bool> get authState => _authState;

  @override
  String? get currentUserId => _box.get(_sessionKey);

  @override
  bool hasAccount(String userId) => _box.containsKey('$_accountPrefix$userId');

  @override
  Future<void> createAccount({
    required String email,
    required String password,
  }) async {
    final userId = _userIdForEmail(email);
    final key = '$_accountPrefix$userId';
    if (_box.containsKey(key)) {
      throw const AuthException('An account already exists for this email.');
    }

    await _box.put(key, await _hashPassword(password));
    await _box.flush();
  }

  @override
  Future<void> authenticate({
    required String email,
    required String password,
  }) async {
    final userId = _userIdForEmail(email);
    final key = '$_accountPrefix$userId';
    final stored = _box.get(key);

    if (stored == null) {
      throw const AuthException('Invalid email or password.');
    }

    final isHashed = stored.startsWith('$_hashPrefix:');
    final passwordMatches = await _verifyPassword(password, stored);

    if (!passwordMatches) {
      throw const AuthException('Invalid email or password.');
    }

    if (!isHashed) {
      await _box.put(key, await _hashPassword(password));
      await _box.flush();
    }
  }

  @override
  Future<void> startSession(String userId) async {
    await _box.put(_sessionKey, userId);
    await _box.flush();
  }

  @override
  Future<void> deleteAccount(String userId) async {
    await _box.delete('$_accountPrefix$userId');
    await _box.flush();
  }

  @override
  Future<void> logout() async {
    await _box.delete(_sessionKey);
    await _box.flush();
  }

  void _refreshAuthState() {
    final userId = currentUserId;
    _authState.value = userId != null && hasAccount(userId);
  }

  static String userIdForEmail(String email) => _userIdForEmail(email);

  static String _userIdForEmail(String email) => email.trim().toLowerCase();

  Future<bool> _verifyPassword(String password, String stored) async {
    final fields = stored.split(':');
    if (fields.length == 4 && fields[0] == _hashPrefix) {
      final iterations = int.tryParse(fields[1]);
      if (iterations == null || iterations < 1) return false;
      final salt = _decode(fields[2]);
      final expected = _decode(fields[3]);
      final actual = await _derivePassword(password, salt, iterations);
      return _constantTimeEquals(actual, expected);
    }

    // Older app versions stored the password directly; migrate it after login.
    if (stored != password) return false;
    return true;
  }

  Future<String> _hashPassword(String password) async {
    final salt = List<int>.generate(16, (_) => Random.secure().nextInt(256));
    final digest = await _derivePassword(password, salt, _iterations);
    return '$_hashPrefix:$_iterations:${_encode(salt)}:${_encode(digest)}';
  }

  static Future<List<int>> _derivePassword(
    String password,
    List<int> salt,
    int iterations,
  ) => compute(_pbkdf2Sha256, <String, Object>{
    'password': password,
    'salt': salt,
    'iterations': iterations,
  });

  static List<int> _pbkdf2Sha256(Map<String, Object> parameters) {
    final password = utf8.encode(parameters['password']! as String);
    final salt = parameters['salt']! as List<int>;
    final iterations = parameters['iterations']! as int;
    final hmac = Hmac(sha256, password);
    var block = hmac.convert([...salt, 0, 0, 0, 1]).bytes;
    final result = List<int>.of(block);

    for (var round = 1; round < iterations; round++) {
      block = hmac.convert(block).bytes;
      for (var byte = 0; byte < result.length; byte++) {
        result[byte] ^= block[byte];
      }
    }
    return result;
  }

  static bool _constantTimeEquals(List<int> left, List<int> right) {
    if (left.length != right.length) return false;
    var difference = 0;
    for (var index = 0; index < left.length; index++) {
      difference |= left[index] ^ right[index];
    }
    return difference == 0;
  }

  static String _encode(List<int> bytes) =>
      base64Url.encode(bytes).replaceAll('=', '');

  static List<int> _decode(String value) =>
      base64Url.decode(base64Url.normalize(value));
}

class AuthException implements Exception {
  const AuthException(this.message);

  final String message;
}
