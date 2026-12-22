import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Minimal key-value storage for sensitive data.
///
/// Features depend on this interface rather than on the plugin directly,
/// so business logic can be unit-tested with an in-memory fake, and the
/// storage technology can change without touching feature code.
abstract interface class SecureStore {
  /// Returns the value for [key], or `null` if nothing is stored.
  Future<String?> read(String key);

  /// Stores [value] under [key], replacing any existing value.
  Future<void> write(String key, String value);

  /// Removes the value for [key], if any.
  Future<void> delete(String key);
}

class FlutterSecureStore implements SecureStore {
  FlutterSecureStore([FlutterSecureStorage? storage])
    : _storage =
          storage ??
          const FlutterSecureStorage(
            // Readable only on this device after its first unlock, and
            // never moved to another device through backups.
            iOptions: IOSOptions(
              accessibility: KeychainAccessibility.first_unlock_this_device,
            ),
          );

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);

  @override
  Future<void> delete(String key) => _storage.delete(key: key);
}
