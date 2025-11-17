import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'movies_providers.dart';

class LoadingState {
  final int progress;
  final bool isCompleted;

  LoadingState({
    required this.progress,
    required this.isCompleted,
  });

  LoadingState copyWith({int? progress, bool? isCompleted}) {
    return LoadingState(
      progress: progress ?? this.progress,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

class InitialLoadingNotifier extends StateNotifier<LoadingState> {
  InitialLoadingNotifier() : super(LoadingState(progress: 0, isCompleted: false));

  Future<void> startLoading(Ref ref) async {
    // Paso 1 — Now Playing
    state = state.copyWith(progress: 20);
    await ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();

    // Paso 2 — Popular
    state = state.copyWith(progress: 45);
    await ref.read(popularMoviesProvider.notifier).loadNextPage();

    // Paso 3 — Top Rated
    state = state.copyWith(progress: 70);
    await ref.read(topRatedMoviesProvider.notifier).loadNextPage();

    // Paso 4 — Upcoming
    state = state.copyWith(progress: 85);
    await ref.read(upComingMoviesProvider.notifier).loadNextPage();

    // Paso 5 — Mexican Movies
    state = state.copyWith(progress: 100);

    await Future.delayed(const Duration(milliseconds: 400));

    state = state.copyWith(isCompleted: true);
  }
}

final initialLoadingProvider =
    StateNotifierProvider<InitialLoadingNotifier, LoadingState>((ref) {
  final notifier = InitialLoadingNotifier();
  notifier.startLoading(ref);
  return notifier;
});
