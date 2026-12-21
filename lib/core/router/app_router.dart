import 'package:go_router/go_router.dart';
import 'package:secure_wallet/core/router/app_routes.dart';
import 'package:secure_wallet/features/auth/presentation/login_page.dart';
import 'package:secure_wallet/features/home/presentation/home_page.dart';

/// App navigation, defined in one place.
///
/// go_router gives declarative, URL-based routes, which makes deep links
/// and redirects (for example, sending a locked user back to the unlock
/// screen) straightforward to add.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.login,
  routes: [
    GoRoute(
      path: AppRoutes.login,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomePage(),
    ),
  ],
);
