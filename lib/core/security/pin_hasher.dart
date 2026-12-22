import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';

/// Hashes PINs so the PIN itself is never stored.
///
/// Each PIN gets its own random salt, so the same PIN never produces the
/// same stored value twice. A short PIN has few possible values, so hashing
/// alone cannot stop guessing if the hash leaks. The real protection is that
/// hashes live in the Keychain / Keystore and that wrong attempts are limited.
class PinHasher {
  /// Creates a hasher. Pass a custom [random] only in tests.
  PinHasher({Random? random}) : _random = random ?? Random.secure();

  final Random _random;

  /// Returns a new random 16-byte salt, Base64-encoded.
  String generateSalt() {
    final bytes = List<int>.generate(16, (_) => _random.nextInt(256));
    return base64Encode(bytes);
  }

  /// Returns the SHA-256 hash of [pin] combined with [salt].
  String hash(String pin, String salt) =>
      sha256.convert(utf8.encode('$salt:$pin')).toString();
}
