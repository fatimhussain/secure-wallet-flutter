import 'package:flutter_test/flutter_test.dart';
import 'package:secure_wallet/main.dart';

void main() {
  testWidgets('Unlock button opens the home screen', (tester) async {
    await tester.pumpWidget(const SecureWalletApp());

    // The app starts on the unlock screen.
    expect(find.text('Secure Wallet'), findsOneWidget);

    await tester.tap(find.text('Unlock'));
    await tester.pumpAndSettle();

    // After unlocking, the home screen is shown.
    expect(find.text('Home'), findsOneWidget);
  });
}
