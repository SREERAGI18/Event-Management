import 'package:event_management/screens/second_screen/second_screen.dart';
import 'package:go_router/go_router.dart';

import '../screens/event_session/event_session_screen.dart';
import '../screens/home/home_screen.dart';
import 'app_routes.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.home,
  routes: [
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.intermediate,
      builder: (context, state) => const SecondScreen(),
    ),
    GoRoute(
      path: AppRoutes.eventSessions,
      builder: (context, state) => const EventSessionScreen(),
    ),
  ],
);