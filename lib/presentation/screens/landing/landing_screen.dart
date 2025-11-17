import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia_220526/presentation/providers/movies/initial_loading_provider.dart';
import 'package:cinemapedia_220526/presentation/widgets/shared/progressive_loader.dart';
import 'package:go_router/go_router.dart';

class LandingScreen extends ConsumerWidget {
  static const name = 'landing-screen';

  const LandingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final loading = ref.watch(initialLoadingProvider);

    if (loading.isCompleted) {
      Future.microtask(() => context.go('/home'));
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        // <-- Esto centra absolutamente todo
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Opacity(
              opacity: 0.25,
              child: Image.asset(
                'assets/icons/app_icon.png',
                width: 200,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 40),

            ProgressiveLoader(progress: loading.progress),
          ],
        ),
      ),
    );
  }
}
