class Serie {
  final int id;
  final String name;
  final String originalName;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final DateTime firstAirDate;
  final DateTime lastAirDate;
  final double voteAverage;
  final int voteCount;
  final double popularity;
  final String originalLanguage;
  final List<String> originCountry;
  final int numberOfSeasons;
  final int numberOfEpisodes;
  final List<String> genres;
  final List<String> createdBy;
  final String status;
  final String type;
  final List<String> languages;
  final List<String> productionCompanies;
  final List<String> productionCountries;

  Serie({
    required this.id,
    required this.name,
    required this.originalName,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.firstAirDate,
    required this.lastAirDate,
    required this.voteAverage,
    required this.voteCount,
    required this.popularity,
    required this.originalLanguage,
    required this.originCountry,
    required this.numberOfSeasons,
    required this.numberOfEpisodes,
    required this.genres,
    required this.createdBy,
    required this.status,
    required this.type,
    required this.languages,
    required this.productionCompanies,
    required this.productionCountries,
  });
}
