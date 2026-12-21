import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:secure_wallet/core/network/api_client.dart';

/// App-wide service locator.
final GetIt sl = GetIt.instance;

/// Registers every service the app needs. Call once, before `runApp`.
///
/// Services are lazy singletons: each is created on first use and then
/// reused, which keeps app start-up fast and avoids duplicate instances.
void configureDependencies() {
  sl.registerLazySingleton<Dio>(createApiClient);
}
