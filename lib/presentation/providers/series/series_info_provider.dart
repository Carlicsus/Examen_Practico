import 'package:cinemapedia_220526/domain/entities/series.dart';
import 'package:cinemapedia_220526/presentation/providers/series/series_repository_provider.dart';
import 'package:riverpod/legacy.dart';

final seriesInfoProvider = StateNotifierProvider<SerieMapNotifier, Map<String, Serie>>((ref) {
  final serieRepository = ref.watch(serieRepositoryProvider);
  return SerieMapNotifier(getSerie: serieRepository.getSerieById);
});

typedef GetSerieCallback = Future<Serie> Function(String serieId);

class SerieMapNotifier extends StateNotifier<Map<String, Serie>> {

  final GetSerieCallback getSerie;

  SerieMapNotifier({
    required this.getSerie,
  }) : super({});

  Future<void> loadSerie(String serieId) async {
    if (state[serieId] != null) return;

    final serie = await getSerie(serieId);  // Cambié el nombre de la función aquí
    state = {...state, serieId: serie};
  }
}