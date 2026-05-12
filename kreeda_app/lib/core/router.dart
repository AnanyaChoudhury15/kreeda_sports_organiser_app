import 'package:go_router/go_router.dart';
import '../ui/welcome_screen.dart';
import '../ui/login_screen.dart';
import '../ui/team_registration_screen.dart';
import '../ui/booking_screen.dart';
import '../ui/challenges_screen.dart';
import '../ui/score_wall_screen.dart';
import '../ui/profile_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => WelcomeScreen(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => TeamRegistrationScreen(),
    ),
    GoRoute(
      path: '/booking',
      builder: (context, state) => BookingScreen(),
    ),
    GoRoute(
      path: '/challenges',
      builder: (context, state) => ChallengesScreen(),
    ),
    GoRoute(
      path: '/scores',
      builder: (context, state) => ScoreWallScreen(),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => const ProfileScreen(),
    ),
  ],
);
