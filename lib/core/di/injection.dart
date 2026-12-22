import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:secure_wallet/core/network/api_client.dart';
import 'package:secure_wallet/core/security/pin_hasher.dart';
import 'package:secure_wallet/core/storage/secure_store.dart';
import 'package:secure_wallet/features/auth/data/auth_repository_impl.dart';
import 'package:secure_wallet/features/auth/domain/auth_repository.dart';

/// App-wide service locator.
final GetIt sl = GetIt.instance;

/// Registers every service the app needs. Call once, before `runApp`.
///
/// Services are lazy singletons: each is created on first use and then
/// reused, which keeps app start-up fast and avoids duplicate instances.
void configureDependencies() {
  sl
    // Networking
    ..registerLazySingleton<Dio>(createApiClient)
    // Security and Storage
    ..registerLazySingleton<SecureStore>(FlutterSecureStore.new)
    ..registerLazySingleton<PinHasher>(PinHasher.new)
    // Auth
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(store: sl(), hasher: sl()),
    );
}
