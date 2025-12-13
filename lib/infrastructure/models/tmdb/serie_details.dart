class SerieDetails {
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
  final List<Genre> genres;
  final List<Creator> createdBy;
  final String status;
  final String type;
  final List<String> languages;
  final List<ProductionCompany> productionCompanies;
  final List<ProductionCountry> productionCountries;

  SerieDetails({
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

  factory SerieDetails.fromJson(Map<String, dynamic> json) {
    return SerieDetails(
      id: json['id'],
      name: json['name'],
      originalName: json['original_name'],
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'] ?? '',
      backdropPath: json['backdrop_path'] ?? '',
      firstAirDate: DateTime.parse(json['first_air_date']),
      lastAirDate: DateTime.parse(json['last_air_date']),
      voteAverage: json['vote_average']?.toDouble() ?? 0.0,
      voteCount: json['vote_count'],
      popularity: json['popularity']?.toDouble() ?? 0.0,
      originalLanguage: json['original_language'],
      originCountry: List<String>.from(json['origin_country'] ?? []),
      numberOfSeasons: json['number_of_seasons'],
      numberOfEpisodes: json['number_of_episodes'],
      genres: List<Genre>.from(json['genres']?.map((x) => Genre.fromJson(x)) ?? []),
      createdBy: List<Creator>.from(
          json['created_by']?.map((x) => Creator.fromJson(x)) ?? []),
      status: json['status'] ?? '',
      type: json['type'] ?? '',
      languages: List<String>.from(json['languages'] ?? []),
      productionCompanies: List<ProductionCompany>.from(
          json['production_companies']?.map((x) => ProductionCompany.fromJson(x)) ?? []),
      productionCountries: List<ProductionCountry>.from(
          json['production_countries']?.map((x) => ProductionCountry.fromJson(x)) ?? []),
    );
  }
}

class Genre {
  final int id;
  final String name;

  Genre({
    required this.id,
    required this.name,
  });

  factory Genre.fromJson(Map<String, dynamic> json) {
    return Genre(
      id: json['id'],
      name: json['name'],
    );
  }
}

class Creator {
  final int id;
  final String name;
  final String originalName;
  final int gender;
  final String profilePath;

  Creator({
    required this.id,
    required this.name,
    required this.originalName,
    required this.gender,
    required this.profilePath,
  });

  factory Creator.fromJson(Map<String, dynamic> json) {
    return Creator(
      id: json['id'],
      name: json['name'],
      originalName: json['original_name'],
      gender: json['gender'] ?? 0,
      profilePath: json['profile_path'] ?? '',
    );
  }
}

class ProductionCompany {
  final int id;
  final String name;
  final String? logoPath;
  final String originCountry;

  ProductionCompany({
    required this.id,
    required this.name,
    this.logoPath,
    required this.originCountry,
  });

  factory ProductionCompany.fromJson(Map<String, dynamic> json) {
    return ProductionCompany(
      id: json['id'],
      name: json['name'],
      logoPath: json['logo_path'],
      originCountry: json['origin_country'],
    );
  }
}

class ProductionCountry {
  final String iso3166_1;
  final String name;

  ProductionCountry({
    required this.iso3166_1,
    required this.name,
  });

  factory ProductionCountry.fromJson(Map<String, dynamic> json) {
    return ProductionCountry(
      iso3166_1: json['iso_3166_1'],
      name: json['name'],
    );
  }
}
