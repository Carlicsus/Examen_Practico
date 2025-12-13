class TmdbSeriesResponse {
  final int page;
  final List<SerieTmdb> results;
  final int totalPages;
  final int totalResults;

  TmdbSeriesResponse({
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory TmdbSeriesResponse.fromJson(Map<String, dynamic> json) =>
      TmdbSeriesResponse(
        page: json["page"] ?? 1,
        results: List<SerieTmdb>.from(
          json["results"].map((x) => SerieTmdb.fromJson(x)),
        ),
        totalPages: json["total_pages"] ?? 1,
        totalResults: json["total_results"] ?? 0,
      );
}

class SerieTmdb {
  final int id;
  final String? name;
  final String? originalName;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final String? firstAirDate;
  final String? lastAirDate;  // Campo agregado
  final double? voteAverage;
  final int? voteCount;  // Campo agregado
  final double? popularity;
  final String? originalLanguage;
  final List<dynamic>? originCountry;
  final int? numberOfSeasons;
  final int? numberOfEpisodes;
  final List<dynamic>? genres;
  final List<dynamic>? createdBy;
  final String? status;  // Campo agregado
  final String? type;    // Campo agregado
  final List<String>? languages;  // Campo agregado
  final List<dynamic>? productionCompanies;  // Campo agregado
  final List<dynamic>? productionCountries;  // Campo agregado

  SerieTmdb({
    required this.id,
    this.name,
    this.originalName,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.firstAirDate,
    this.lastAirDate,  // Campo agregado
    this.voteAverage,
    this.voteCount,  // Campo agregado
    this.popularity,
    this.originalLanguage,
    this.originCountry,
    this.numberOfSeasons,
    this.numberOfEpisodes,
    this.genres,
    this.createdBy,
    this.status,  // Campo agregado
    this.type,    // Campo agregado
    this.languages,  // Campo agregado
    this.productionCompanies,  // Campo agregado
    this.productionCountries,  // Campo agregado
  });

  factory SerieTmdb.fromJson(Map<String, dynamic> json) => SerieTmdb(
    id: json["id"],
    name: json["name"] ?? '',
    originalName: json["original_name"],  // Asegurándonos de que este campo existe en la respuesta
    overview: json["overview"] ?? '',
    posterPath: json["poster_path"],
    backdropPath: json["backdrop_path"],
    firstAirDate: json["first_air_date"],
    lastAirDate: json["last_air_date"],  // Agregamos el mapeo de lastAirDate
    voteAverage: (json["vote_average"] ?? 0).toDouble(),
    voteCount: json["vote_count"],  // Mapeamos el campo voteCount
    popularity: (json["popularity"] ?? 0).toDouble(),
    originalLanguage: json["original_language"] ?? '',
    originCountry: json["origin_country"] ?? [],
    numberOfSeasons: json["number_of_seasons"] ?? 1,
    numberOfEpisodes: json["number_of_episodes"] ?? 0,
    genres: json["genres"] ?? [],
    createdBy: json["created_by"] ?? [],
    status: json["status"],  // Agregamos el mapeo de status
    type: json["type"],      // Agregamos el mapeo de type
    languages: json["languages"]?.cast<String>(),  // Agregamos el mapeo de languages
    productionCompanies: json["production_companies"] ?? [],  // Agregamos el mapeo de productionCompanies
    productionCountries: json["production_countries"] ?? [],  // Agregamos el mapeo de productionCountries
  );
}
