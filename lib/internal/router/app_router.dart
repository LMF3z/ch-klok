import 'package:go_router/go_router.dart';

import 'package:ch_klok/presentation/screens/index.dart';

class AppRoutes {
  static const String home = '/';
  static const String settings = '/settings';
}

class AppRouter {
  static final router = GoRouter(
    routes: [
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: AppRoutes.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
