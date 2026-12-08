import 'package:banky/features/splash/presentation/screens/splash_screen.dart';
import 'package:banky/core/widgets/error_screen.dart';
import 'package:banky/features/reservation/data/models/reservation_draft.dart';
import 'package:banky/features/reservation/presentation/screens/appointment_selection_screen.dart';
import 'package:banky/features/reservation/presentation/screens/booking_review_screen.dart';
import 'package:banky/features/reservation/presentation/screens/booking_success_screen.dart';
import 'package:banky/features/reservation/presentation/screens/branch_selection_screen.dart';
import 'package:banky/features/reservation/presentation/screens/customer_info_screen.dart';
import 'package:banky/features/reservation/presentation/screens/service_selection_screen.dart';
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
      GoRoute(
        path: BranchSelectionScreen.routeName,
        builder: (context, state) => BranchSelectionScreen(
          initialDraft: state.extra as ReservationDraft?,
        ),
      ),
      GoRoute(
        path: ServiceSelectionScreen.routeName,
        builder: (context, state) =>
            ServiceSelectionScreen(draft: state.extra as ReservationDraft?),
      ),
      GoRoute(
        path: AppointmentSelectionScreen.routeName,
        builder: (context, state) =>
            AppointmentSelectionScreen(draft: state.extra as ReservationDraft?),
      ),
      GoRoute(
        path: CustomerInfoScreen.routeName,
        builder: (context, state) =>
            CustomerInfoScreen(draft: state.extra as ReservationDraft?),
      ),
      GoRoute(
        path: BookingReviewScreen.routeName,
        builder: (context, state) =>
            BookingReviewScreen(draft: state.extra as ReservationDraft?),
      ),
      GoRoute(
        path: BookingSuccessScreen.routeName,
        builder: (context, state) =>
            BookingSuccessScreen(draft: state.extra as ReservationDraft?),
      ),
    ],
  );
}
