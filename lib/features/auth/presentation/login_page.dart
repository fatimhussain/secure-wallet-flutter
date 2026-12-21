import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:secure_wallet/core/router/app_routes.dart';

/// Unlock screen shown when the app starts.
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lock_outline,
                size: 64,
                color: theme.colorScheme.primary,
              ),
              const SizedBox(height: 16),
              Text('Secure Wallet', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 32),
              FilledButton(
                // TODO(fatimhussain): Replace with PIN and biometric unlock.
                onPressed: () => context.go(AppRoutes.home),
                child: const Text('Unlock'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
