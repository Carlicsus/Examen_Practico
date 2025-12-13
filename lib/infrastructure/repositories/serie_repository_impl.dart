import 'package:cinemapedia_220526/domain/datasources/series_datasource.dart';
import 'package:cinemapedia_220526/domain/entities/series.dart';
import 'package:cinemapedia_220526/domain/repositories/series_repository.dart';


class SerieRepositoryImpl extends SeriesRepository {

  final SeriesDatasource datasource;
  SerieRepositoryImpl(this.datasource);

  
  @override
  Future<List<Serie>> getAiringToday({int page = 1}) {
    return datasource.getAiringToday(page: page);
  }

  @override
  Future<List<Serie>> getPopular({int page = 1}) {
    return datasource.getPopular(page: page);
  }

  @override
  Future<List<Serie>> getUpcomingSeries({int page = 1}) {
    return datasource.getUpcomingSeries(page: page);
  }

  @override
  Future<List<Serie>> getTopRated({int page = 1}) {
    return datasource.getTopRated(page: page);
  }

  @override
  Future<List<Serie>> getMexicanSeries({int page = 1}) {
    return datasource.getMexicanSeries(page: page);
  }

  @override
  Future<Serie> getSerieById({String id = '1'}) {
    return datasource.getSerieById(id:id);
  }

}