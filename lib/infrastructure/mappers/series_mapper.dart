import 'package:cinemapedia_220526/domain/entities/series.dart';
import 'package:cinemapedia_220526/infrastructure/models/tmdb/tmdb_series_response.dart';

class SeriesMapper {
  static Serie jsonToEntity(SerieTmdb s) => Serie(
        id: s.id,
        name: s.name ?? '',
        overview: s.overview ?? '',
        posterPath: 'https://image.tmdb.org/t/p/w500${s.posterPath}',
        backdropPath: 'https://image.tmdb.org/t/p/w780${s.backdropPath}',
        firstAirDate: DateTime.tryParse(s.firstAirDate ?? '') ?? DateTime(2000),
        voteAverage: s.voteAverage?.toDouble() ?? 0.0,
        popularity: s.popularity?.toDouble() ?? 0.0,
        originalLanguage: s.originalLanguage ?? '',
        originCountry: s.originCountry?.map((e) => e.toString()).toList() ?? [],
        numberOfSeasons: s.numberOfSeasons ?? 1,
      );
}
