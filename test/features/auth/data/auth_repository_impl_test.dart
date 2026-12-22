import 'package:flutter_test/flutter_test.dart';
import 'package:secure_wallet/core/security/pin_hasher.dart';
import 'package:secure_wallet/features/auth/data/auth_repository_impl.dart';
import 'package:secure_wallet/features/auth/domain/pin_result.dart';

import '../../../helpers/in_memory_secure_store.dart';

void main() {
  late InMemorySecureStore store;
  late DateTime now;
  late AuthRepositoryImpl repository;

  setUp(() {
    store = InMemorySecureStore();
    now = DateTime(2026, 22, 10, 26);
    repository = AuthRepositoryImpl(
      store: store,
      hasher: PinHasher(),
      now: () => now,
    );
  });

  group('setPin', () {
    test('stores a salted hash, never the PIN itself', () async {
      await repository.setPin('1234');

      expect(await repository.hasPin(), isTrue);
      expect(store.values.values, isNot(contains('1234')));
    });

    test('ejects PINs that are not 4-6 digits', () async {
      for (final pin in ['', '123', '1234567', '12a4']) {
        await expectLater(repository.setPin(pin), throwsArgumentError);
      }
    });
  });

  group('verifyPin', () {
    setUp(() => repository.setPin('1234'));
    test('accepts the correct PIN and starts a session', () async {
      expect(await repository.verifyPin('1234'), isA<PinAccepted>());
      expect(await repository.hasActiveSession(), isTrue);
    });

    test('rejects a wrong PIN and reports attempts left', () async {
      final result = await repository.verifyPin('0000');

      expect(result, isA<PinRejected>());
      expect((result as PinRejected).attemptsLeft, 4);
      expect(await repository.hasActiveSession(), isFalse);
    });

    test('locks out after too many wrong attempts', () async {
      for (var i = 0; i < AuthRepositoryImpl.maxAttempts - 1; i++) {
        await repository.verifyPin('0000');
      }
      expect(await repository.verifyPin('0000'), isA<PinLockedOut>());

      // Even the correct PIN is refused during the lockout.
      expect(await repository.verifyPin('1234'), isA<PinLockedOut>());
    });

    test('accepts the correct PIN again once the lockout ends', () async {
      for (var i = 0; i < AuthRepositoryImpl.maxAttempts; i++) {
        await repository.verifyPin('0000');
      }
      now = now.add(AuthRepositoryImpl.lockoutDuration);

      expect(await repository.verifyPin('1234'), isA<PinAccepted>());
    });

    test('a correct PIN resets the wrong-attempt count', () async {
      await repository.verifyPin('0000');
      await repository.verifyPin('1234');

      final result = await repository.verifyPin('0000') as PinRejected;
      expect(result.attemptsLeft, AuthRepositoryImpl.maxAttempts - 1);
    });
  });

  test('logout ends the session but keeps the PIN', () async {
    await repository.setPin('1234');
    await repository.verifyPin('1234');

    await repository.logout();

    expect(await repository.hasActiveSession(), isFalse);
    expect(await repository.hasPin(), isTrue);
  });
}
