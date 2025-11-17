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
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final String? firstAirDate;
  final double? voteAverage;
  final double? popularity;
  final String? originalLanguage;
  final List<dynamic>? originCountry;
  final int? numberOfSeasons;

  SerieTmdb({
    required this.id,
    this.name,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.firstAirDate,
    this.voteAverage,
    this.popularity,
    this.originalLanguage,
    this.originCountry,
    this.numberOfSeasons,
  });

  factory SerieTmdb.fromJson(Map<String, dynamic> json) => SerieTmdb(
        id: json["id"],
        name: json["name"] ?? '',
        overview: json["overview"] ?? '',
        posterPath: json["poster_path"],
        backdropPath: json["backdrop_path"],
        firstAirDate: json["first_air_date"],
        voteAverage: (json["vote_average"] ?? 0).toDouble(),
        popularity: (json["popularity"] ?? 0).toDouble(),
        originalLanguage: json["original_language"] ?? '',
        originCountry: json["origin_country"] ?? [],
        numberOfSeasons: json["number_of_seasons"] ?? 1,
      );
}
