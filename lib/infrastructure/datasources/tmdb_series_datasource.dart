import 'package:cinemapedia_220526/infrastructure/models/tmdb/serie_details.dart';
import 'package:dio/dio.dart';
import 'package:cinemapedia_220526/config/constants/environment.dart';
import 'package:cinemapedia_220526/domain/entities/series.dart';
import 'package:cinemapedia_220526/infrastructure/models/tmdb/tmdb_series_response.dart';
import 'package:cinemapedia_220526/infrastructure/mappers/series_mapper.dart';
import 'package:cinemapedia_220526/domain/datasources/series_datasource.dart';

class TmdbSeriesDatasource extends SeriesDatasource {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3',
      queryParameters: {
        'api_key': Environment.theMovieDbKey,
        'language': 'es-MX',
      },
    ),
  );

  @override
  Future<List<Serie>> getAiringToday({int page = 1}) async {
    final response = await dio.get('/tv/airing_today', queryParameters: {'page': page});
    final seriesResponse = TmdbSeriesResponse.fromJson(response.data);
    return seriesResponse.results
        .map((s) => SeriesMapper.jsonToEntity(s))
        .toList();
  }
  @override
  Future<List<Serie>> getPopular({int page = 1}) async {
    final response = await dio.get('/tv/popular', queryParameters: {'page': page});
    final seriesResponse = TmdbSeriesResponse.fromJson(response.data);
    return seriesResponse.results.map((s) => SeriesMapper.jsonToEntity(s)).toList();
  }
  @override
  Future<List<Serie>> getTopRated({int page = 1}) async {
    final response = await dio.get('/tv/top_rated', queryParameters: {'page': page});
    final seriesResponse = TmdbSeriesResponse.fromJson(response.data);
    return seriesResponse.results.map((s) => SeriesMapper.jsonToEntity(s)).toList();
  }
  @override
  Future<List<Serie>> getUpcomingSeries({int page = 1}) async {
    final response = await dio.get('/tv/on_the_air', queryParameters: {'page': page});
    final seriesResponse = TmdbSeriesResponse.fromJson(response.data);
    return seriesResponse.results.map((s) => SeriesMapper.jsonToEntity(s)).toList();
  }
  @override
  Future<List<Serie>> getMexicanSeries({int page = 1}) async {
    final response = await dio.get('/discover/tv', queryParameters: {
      'page': page,
      'with_origin_country': 'MX',
      'sort_by': 'popularity.desc',
    });
  @override
    final seriesResponse = TmdbSeriesResponse.fromJson(response.data);
    return seriesResponse.results
        .map((s) => SeriesMapper.jsonToEntity(s))
        .toList();
  }

  @override
  Future<Serie> getSerieById( {String id = '1'} ) async {

    final response = await dio.get('/movie/$id');
    if ( response.statusCode != 200 ) throw Exception('Movie with id: $id not found');
    
    final movieDetails = SerieDetails.fromJson( response.data );
    final Serie movie = SeriesMapper.serieDBToEntity(movieDetails);
    return movie;
  }
}
