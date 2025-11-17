import 'package:go_router/go_router.dart';

import 'package:cinemapedia_220526/presentation/screens/screens.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [

    GoRoute(
      path: '/splash',
      builder: (context, state) => const AnimatedSplashScreen(),
    ),

    // LANDING PROGRESIVO
    GoRoute(
      path: '/landing',
      builder: (context, state) => const LandingScreen(),
    ),

    // HOME FINAL
    GoRoute(
      path: '/home',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(),
    ),



  ]
);