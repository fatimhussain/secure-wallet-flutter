import 'package:dio/dio.dart';

import 'mock_interceptor.dart';

/// Backend base URL, chosen per environment at build time.
///
/// It is configurable so the
/// same code can target dev, staging or production without changes.
///
/// Set it with `--dart-define=API_BASE_URL=https://api.example.com`.
/// Defaults to the local mock so the project runs with no setup.
const String _baseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'https://mock.securewallet.local',
);

/// Creates the single [Dio] instance shared across the app.
///
/// Timeouts make a slow or unreachable backend fail with a clear error
/// instead of leaving the user on an endless loading spinner.
Dio createApiClient() {
  final dio = Dio(
    BaseOptions(
      baseUrl: _baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  dio.interceptors.add(MockInterceptor());
  return dio;
}
