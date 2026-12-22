import 'dart:convert';
import 'dart:math';

import 'package:secure_wallet/core/security/pin_hasher.dart';
import 'package:secure_wallet/core/storage/secure_store.dart';
import 'package:secure_wallet/features/auth/domain/auth_repository.dart';
import 'package:secure_wallet/features/auth/domain/pin_result.dart';

/// [AuthRepository] that keeps all auth data in a [SecureStore].
///
/// Only a salted hash of the PIN is stored. After [maxAttempts] wrong PINs
/// in a row, PIN entry is blocked for [lockoutDuration] to slow down
/// guessing. A production app would also enforce limits on the server,
/// because the device clock can be changed.
class AuthRepositoryImpl implements AuthRepository {
  /// Creates the repository.
  AuthRepositoryImpl({
    required this._store,
    required this._hasher,
    DateTime Function()? now,
    Random? random,
  }) : _now = now ?? DateTime.now,
       _random = random ?? Random.secure();

  /// Wrong attempts allowed before PIN entry is blocked.
  static const int maxAttempts = 5;

  /// How long PIN entry stays blocked after too many wrong attempts.
  static const Duration lockoutDuration = Duration(minutes: 5);

  // Storage keys stay private so no other code depends on them.
  static const String _pinHashKey = 'auth.pin_hash';
  static const String _pinSaltKey = 'auth.pin_salt';
  static const String _failedAttemptsKey = 'auth.failed_attempts';
  static const String _lockedUntilKey = 'auth.locked_until';
  static const String _sessionTokenKey = 'auth.session_token';

  final SecureStore _store;
  final PinHasher _hasher;
  final DateTime Function() _now;
  final Random _random;

  @override
  Future<bool> hasActiveSession() async =>
      await _store.read(_sessionTokenKey) != null;

  @override
  Future<bool> hasPin() async => await _store.read(_pinHashKey) != null;

  @override
  Future<void> logout() async => _store.delete(_sessionTokenKey);

  @override
  Future<void> setPin(String pin) async {
    if (!PinPolicy.isValid(pin)) {
      throw ArgumentError('PIN must be 4-6 digits.');
    }

    final salt = _hasher.generateSalt();
    final hash = _hasher.hash(pin, salt);
    await _store.write(_pinSaltKey, salt);
    await _store.write(_pinHashKey, hash);
    await _resetFailedAttempts();
  }

  @override
  Future<PinResult> verifyPin(String pin) async {
    /// check for locked out
    final lockedUntil = await _readLockedUntil();
    if (lockedUntil != null && _now().isBefore(lockedUntil)) {
      return PinLockedOut(until: lockedUntil);
    }

    /// check if PIN is already set
    final salt = await _store.read(_pinSaltKey);
    final storedHash = await _store.read(_pinHashKey);
    if (salt == null || storedHash == null) {
      throw StateError('No PIN has been set.');
    }

    if (_hasher.hash(pin, salt) == storedHash) {
      await _resetFailedAttempts();
      await _store.write(_sessionTokenKey, _newSessionToken());
      return const PinAccepted();
    }

    final failed = await _readFailedAttempts() + 1;
    if (failed >= maxAttempts) {
      final until = _now().add(lockoutDuration);
      await _store.write(_lockedUntilKey, until.toIso8601String());
      // Start counting again from zero once the lockout ends.
      await _store.delete(_failedAttemptsKey);
      return PinLockedOut(until: until);
    }
    await _store.write(_failedAttemptsKey, '$failed');
    return PinRejected(attemptsLeft: maxAttempts - failed);
  }

  Future<int> _readFailedAttempts() async =>
      int.tryParse(await _store.read(_failedAttemptsKey) ?? '') ?? 0;

  Future<DateTime?> _readLockedUntil() async {
    final value = await _store.read(_lockedUntilKey);
    return value == null ? null : DateTime.tryParse(value);
  }

  Future<void> _resetFailedAttempts() async {
    await _store.delete(_failedAttemptsKey);
    await _store.delete(_lockedUntilKey);
  }

  /// A random token standing in for one a real server would issue.
  String _newSessionToken() {
    final bytes = List<int>.generate(32, (_) => _random.nextInt(256));
    return base64UrlEncode(bytes);
  }
}
