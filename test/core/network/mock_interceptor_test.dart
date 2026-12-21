import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:secure_wallet/core/network/mock_interceptor.dart';

void main() {
  // Lets rootBundle load the JSON assets during tests.
  TestWidgetsFlutterBinding.ensureInitialized();

  late Dio dio;

  setUp(() {
    // No delay, so tests stay fast and predictable.
    dio = Dio(BaseOptions(baseUrl: 'https://mock.test'))
      ..interceptors.add(MockInterceptor(simulateDelay: false));
  });

  group('MockInterceptor', () {
    test('returns account data from the bundled JSON', () async {
      final response = await dio.get<Map<String, dynamic>>('/account');

      expect(response.statusCode, 200);
      expect(response.data?['currency'], 'AED');
      expect(response.data?['balance'], isA<num>());
    });

    test('returns a non-empty list of transactions', () async {
      final response = await dio.get<List<dynamic>>('/transactions');

      expect(response.statusCode, 200);
      expect(response.data, isNotEmpty);
    });

    test('rejects paths that have no mock', () async {
      await expectLater(
        dio.get<dynamic>('/unknown'),
        throwsA(isA<DioException>()),
      );
    });
  });
}
