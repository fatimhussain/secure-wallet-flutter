import 'dart:convert';
import 'dart:math';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';

/// Serves API responses from bundled JSON files instead of a real backend.
///
/// This keeps the demo fully offline: anyone can clone the repo and run it
/// without a server or API keys. Features depend only on [Dio], so this
/// interceptor can later be removed for a real backend without changing
/// any feature code.
class MockInterceptor extends Interceptor {
  /// Creates a mock interceptor.
  ///
  /// Set [simulateDelay] to `false` in tests so they run instantly.
  /// Pass a seeded [random] to make delays predictable.
  MockInterceptor({this.simulateDelay = true, Random? random})
    : _random = random ?? Random();

  /// Whether to add a short random delay that mimics network latency,
  /// so loading states are visible and testable in the UI.
  final bool simulateDelay;
  final Random _random;

  /// Maps each API path to the JSON file that answers it.
  static const Map<String, String> _routes = {
    '/account': 'assets/mock/account.json',
    '/transactions': 'assets/mock/transactions.json',
  };

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    final asset = _routes[options.path];

    // Unknown paths fail loudly, like a real 404, so a missing mock
    // is noticed immediately instead of returning empty data.
    if (asset == null) {
      handler.reject(
        DioException(
          requestOptions: options,
          message: 'No mock for ${options.path}',
        ),
      );
      return;
    }
    if (simulateDelay) {
      // 300–800 ms: long enough to show loading states,
      // short enough not to slow down a demo.
      await Future<void>.delayed(
        Duration(milliseconds: 300 + _random.nextInt(500)),
      );
    }
    final data = jsonDecode(await rootBundle.loadString(asset));
    handler.resolve(
      Response<dynamic>(requestOptions: options, data: data, statusCode: 200),
    );
  }
}
