import 'package:banky/features/splash/presentation/screens/splash_screen.dart';
import 'package:banky/core/widgets/error_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:banky/features/base/presentation/screens/base_screen.dart';
import 'package:banky/features/service_guide/presentation/screens/service_guide_screen.dart';

abstract class AppRouter {
  static final router = GoRouter(
    initialLocation: SplashScreen.routeName,
    routes: [
      GoRoute(
        path: SplashScreen.routeName,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: ErrorScreen.routeName,
        builder: (context, state) => ErrorScreen(error: state.extra as String?),
      ),

      GoRoute(
        path: BaseScreen.routeName,
        builder: (context, state) => const BaseScreen(),
      ),
      GoRoute(
        path: ServiceGuideScreen.routeName,
        builder: (context, state) => const ServiceGuideScreen(),
      ),
    ],
  );
}
