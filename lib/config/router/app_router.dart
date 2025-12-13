import 'package:cinemapedia_220526/presentation/screens/series/series_info.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import 'package:cinemapedia_220526/presentation/screens/screens.dart';
import 'package:cinemapedia_220526/presentation/screens/series/series_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',

  routes: [

    /// ———————————————— SPLASH SCREEN ————————————————
    GoRoute(
      path: '/splash',
      builder: (_, __) => const AnimatedSplashScreen(),
    ),

    /// ———————————————— LOADER PROGRESIVO ————————————————
    GoRoute(
      path: '/landing',
      builder: (_, __) => const LandingScreen(),
    ),

    /// ———————————————— HOME (PELÍCULAS) ————————————————
    GoRoute(
      path: '/home',
      name: HomeScreen.name,
      builder: (_, __) => const HomeScreen(),
      routes: [
         GoRoute(
          path: '/movie/:id',
          name: MovieScreen.name,
          builder: (context, state) {
            final movieId = state.pathParameters['id'] ?? 'no-id';

            return MovieScreen( movieId: movieId );
          },
        ),
      ]
    ),

    /// ———————————————— SERIES SCREEN ————————————————
    GoRoute(
      path: '/series',
      name: 'series-screen',
      builder: (_, __) => const SeriesScreen(),
      routes: [
         GoRoute(
          path: '/info/:id',
          name: SerieInfoScreen.name,
          builder: (context, state) {
            final serieId = state.pathParameters['id'] ?? 'no-id';

            return SerieInfoScreen( serieId: serieId );
          },
        ),
      ]
    ),

    /// ———————————————— FAVORITOS (Vacía por ahora) ————————————————
    GoRoute(
      path: '/favorites',
      name: 'favorites-screen',
      builder: (_, __) => const _EmptyFavoritesScreen(),
    ),
  ],
);



/// ———————————————————————————————
///  Pantalla Temporal para "Favoritas"
/// ———————————————————————————————
class _EmptyFavoritesScreen extends StatelessWidget {
  const _EmptyFavoritesScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text(
          "No hay favoritas todavía",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
