class ReleaseDatesResponse {
  final List<ReleaseDateResult> results;

  ReleaseDatesResponse({required this.results});

  factory ReleaseDatesResponse.fromJson(Map<String, dynamic> json) =>
      ReleaseDatesResponse(
        results: (json["results"] as List)
            .map((e) => ReleaseDateResult.fromJson(e))
            .toList(),
      );
}

class ReleaseDateResult {
  final String iso3166_1;
  final List<ReleaseDateInfo> releaseDates;

  ReleaseDateResult({
    required this.iso3166_1,
    required this.releaseDates,
  });

  factory ReleaseDateResult.fromJson(Map<String, dynamic> json) =>
      ReleaseDateResult(
        iso3166_1: json["iso_3166_1"],
        releaseDates: (json["release_dates"] as List)
            .map((e) => ReleaseDateInfo.fromJson(e))
            .toList(),
      );
}

class ReleaseDateInfo {
  final String certification;

  ReleaseDateInfo({required this.certification});

  factory ReleaseDateInfo.fromJson(Map<String, dynamic> json) =>
      ReleaseDateInfo(
        certification: json["certification"] ?? "",
      );
}
