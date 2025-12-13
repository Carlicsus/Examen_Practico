import 'package:cinemapedia_220526/domain/entities/series.dart';
import 'package:cinemapedia_220526/infrastructure/models/tmdb/tmdb_series_response.dart';
import 'package:cinemapedia_220526/infrastructure/models/tmdb/serie_details.dart';

class SeriesMapper {
  // Mapeo de SerieTmdb a Serie
  static Serie jsonToEntity(SerieTmdb s) => Serie(
    id: s.id,
    name: s.name ?? '',
    originalName: s.originalName ?? '',
    overview: s.overview ?? '',
    posterPath: 'https://image.tmdb.org/t/p/w500${s.posterPath}',
    backdropPath: 'https://image.tmdb.org/t/p/w780${s.backdropPath}',
    firstAirDate: DateTime.tryParse(s.firstAirDate ?? '') ?? DateTime(2000),
    lastAirDate: DateTime.tryParse(s.lastAirDate ?? '') ?? DateTime(2000),
    voteAverage: s.voteAverage?.toDouble() ?? 0.0,
    voteCount: s.voteCount ?? 0,
    popularity: s.popularity?.toDouble() ?? 0.0,
    originalLanguage: s.originalLanguage ?? '',
    originCountry: List<String>.from(s.originCountry ?? []),
    numberOfSeasons: s.numberOfSeasons ?? 1,
    numberOfEpisodes: s.numberOfEpisodes ?? 0,
    genres: List<String>.from(s.genres?.map((e) => e['name']) ?? []),
    createdBy: List<String>.from(s.createdBy?.map((creator) => creator['name']) ?? []),
    status: s.status ?? '',
    type: s.type ?? '',
    languages: List<String>.from(s.languages ?? []),
    productionCompanies: List<String>.from(s.productionCompanies?.map((company) => company['name']) ?? []),
    productionCountries: List<String>.from(s.productionCountries?.map((country) => country['name']) ?? []),
  );

  // Mapeo de SerieDetails a Serie
  static Serie serieDBToEntity(SerieDetails s) => Serie(
    id: s.id,
    name: s.name,
    originalName: s.originalName,
    overview: s.overview,
    posterPath: 'https://image.tmdb.org/t/p/w500${s.posterPath}',
    backdropPath: 'https://image.tmdb.org/t/p/w780${s.backdropPath}',
    firstAirDate: s.firstAirDate,
    lastAirDate: s.lastAirDate,
    voteAverage: s.voteAverage,
    voteCount: s.voteCount,
    popularity: s.popularity,
    originalLanguage: s.originalLanguage,
    originCountry: s.originCountry,
    numberOfSeasons: s.numberOfSeasons,
    numberOfEpisodes: s.numberOfEpisodes,
    genres: s.genres.map((e) => e.name).toList(),
    createdBy: s.createdBy.map((e) => e.name).toList(),
    status: s.status,
    type: s.type,
    languages: s.languages,
    productionCompanies: s.productionCompanies.map((e) => e.name).toList(),
    productionCountries: s.productionCountries.map((e) => e.name).toList(),
  );
}
