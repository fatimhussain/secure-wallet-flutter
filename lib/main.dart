import 'package:material_ui/material_ui.dart';
import 'package:secure_wallet/core/di/injection.dart';
import 'package:secure_wallet/core/router/app_router.dart';
import 'package:secure_wallet/core/theme/app_theme.dart';

/// App entry point.
///
/// Dependencies are registered before the first frame, so every screen
/// can rely on them being ready.
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const SecureWalletApp());
}

/// Root widget that connects the theme and the router.
///
/// Follows the device's light or dark setting automatically.
class SecureWalletApp extends StatelessWidget {
  const SecureWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Secure Wallet',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: true,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      routerConfig: appRouter,
    );
  }
}
