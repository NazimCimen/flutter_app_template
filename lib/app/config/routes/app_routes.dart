import 'package:flutter_template/feature/auth/view/signup_view.dart';
import 'package:flutter_template/feature/auth/view/login_view.dart';
import 'package:flutter_template/feature/layout/view/app_layout.dart';
import 'package:flutter_template/feature/onboard/view/onboard_view.dart';
import 'package:flutter_template/feature/splash/splash_view.dart';

import 'package:go_router/go_router.dart';

final class AppRoutes {
  const AppRoutes._();

  // Route names
  static const String initialRoute = '/';
  static const String onboard = '/onboard';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String mainLayout = '/main-layout';

  /// GoRouter configuration
  static final GoRouter router = GoRouter(
    initialLocation: initialRoute,

    routes: [
      GoRoute(path: initialRoute, name: 'splash', builder: (context, state) => const SplashView()),
      GoRoute(path: onboard, name: 'onboard', builder: (context, state) => const OnboardView()),
      GoRoute(path: login, name: 'login', builder: (context, state) => const LoginView()),
      GoRoute(path: signup, name: 'signup', builder: (context, state) => const SignupView()),
      GoRoute(path: mainLayout, name: 'app_layout', builder: (context, state) => const AppLayout()),
    ],
  );
}
