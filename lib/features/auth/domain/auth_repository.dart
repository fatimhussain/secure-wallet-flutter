import 'package:secure_wallet/features/auth/domain/pin_result.dart';

/// Rules every PIN must follow.
abstract final class PinPolicy {
  /// Shortest allowed PIN.
  static const int minLength = 4;

  /// Longest allowed PIN.
  static const int maxLength = 6;

  /// Whether [pin] contains only digits and has an allowed length.
  static bool isValid(String pin) =>
      pin.length >= minLength &&
      pin.length <= maxLength &&
      RegExp(r'^\d+$').hasMatch(pin);
}

/// Handles the user's PIN and login session.
///
/// The UI depends only on this interface, so storage and security details
/// can change without affecting any screen.
abstract interface class AuthRepository {
  /// Whether the user has already created a PIN.
  Future<bool> hasPin();

  /// Saves a new [pin]. Throws [ArgumentError] if it breaks [PinPolicy].
  Future<void> setPin(String pin);

  /// Checks [pin] and starts a session if it is correct
  Future<PinResult> verifyPin(String pin);

  /// Whether a session is currently active.
  Future<bool> hasActiveSession();

  /// Ends the session. The PIN is kept.
  Future<void> logout();
}
