import 'package:secure_wallet/core/storage/secure_store.dart';

/// In-memory [SecureStore] for tests.
///
/// [values] is public so tests can check exactly what was stored.
class InMemorySecureStore implements SecureStore {
  /// Everything written to this store, by key.
  final Map<String, String> values = {};

  @override
  Future<String?> read(String key) async => values[key];

  @override
  Future<void> write(String key, String value) async {
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    values.remove(key);
  }
}
