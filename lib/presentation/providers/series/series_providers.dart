import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia_220526/infrastructure/datasources/tmdb_series_datasource.dart';
import 'package:cinemapedia_220526/domain/entities/series.dart';

typedef SeriesCallback = Future<List<Serie>> Function({int page});

final tmdbSeriesProvider = Provider((ref) => TmdbSeriesDatasource());

class SeriesNotifier extends Notifier<List<Serie>> {
  final SeriesCallback Function(Ref ref) callbackBuilder;
  late final SeriesCallback fetchMore;

  SeriesNotifier(this.callbackBuilder);

  int page = 0;
  bool loading = false;

  @override
  List<Serie> build() {
    fetchMore = callbackBuilder(ref);
    return [];
  }

  Future<void> loadNextPage() async {
    if (loading) return;

    loading = true;
    page++;
    final newSeries = await fetchMore(page: page);
    state = [...state, ...newSeries];
    loading = false;
  }
}

final topSeriesProvider = NotifierProvider<SeriesNotifier, List<Serie>>(
  () => SeriesNotifier((ref) => ref.watch(tmdbSeriesProvider).getTopRated),
);

final airingTodaySeriesProvider = NotifierProvider<SeriesNotifier, List<Serie>>(
  () => SeriesNotifier((ref) => ref.watch(tmdbSeriesProvider).getAiringToday),
);

final popularSeriesProvider = NotifierProvider<SeriesNotifier, List<Serie>>(
  () => SeriesNotifier((ref) => ref.watch(tmdbSeriesProvider).getPopular),
);

final upcomingSeriesProvider = NotifierProvider<SeriesNotifier, List<Serie>>(
  () => SeriesNotifier((ref) => ref.watch(tmdbSeriesProvider).getUpcomingSeries),
);

final mexicanSeriesProvider = NotifierProvider<SeriesNotifier, List<Serie>>(
  () => SeriesNotifier((ref) => ref.watch(tmdbSeriesProvider).getMexicanSeries),
);
