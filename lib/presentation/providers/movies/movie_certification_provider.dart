import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia_220526/presentation/providers/providers.dart';

final movieCertificationProvider =
    FutureProvider.family<String, int>((ref, movieId) {
  final repository = ref.watch(movieRepositoryProvider);
  return repository.getMovieCertification(movieId:movieId);
});
