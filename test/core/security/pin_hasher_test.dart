import 'package:flutter_test/flutter_test.dart';
import 'package:secure_wallet/core/security/pin_hasher.dart';

void main() {
  final hasher = PinHasher();

  test('same PIN and salt always gives the same hash', () {
    final salt = hasher.generateSalt();
    expect(hasher.hash('1234', salt), hasher.hash('1234', salt));
  });

  test('a different salt gives the different hash with the same PIN', () {
    expect(
      hasher.hash('1234', hasher.generateSalt()),
      isNot(hasher.hash('1234', hasher.generateSalt())),
    );
  });

  test('salts are random', () {
    expect(hasher.generateSalt(), isNot(hasher.generateSalt()));
  });
}
