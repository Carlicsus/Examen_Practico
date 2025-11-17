class Serie {
  final int id;
  final String name;
  final String overview;
  final String posterPath;
  final String backdropPath;
  final DateTime firstAirDate;
  final double voteAverage;
  final double popularity;
  final String originalLanguage;
  final List<String> originCountry;
  final int numberOfSeasons;

  Serie({
    required this.id,
    required this.name,
    required this.overview,
    required this.posterPath,
    required this.backdropPath,
    required this.firstAirDate,
    required this.voteAverage,
    required this.popularity,
    required this.originalLanguage,
    required this.originCountry,
    required this.numberOfSeasons,
  });
}
