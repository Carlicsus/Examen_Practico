import 'package:cinemapedia_220526/domain/entities/series.dart';


abstract class SeriesRepository {

  Future<List<Serie>> getAiringToday({ int page = 1 });
  Future<List<Serie>> getPopular({ int page = 1 });
  Future<List<Serie>> getUpcomingSeries({ int page = 1 });
  Future<List<Serie>> getTopRated({ int page = 1 });
  Future<List<Serie>> getMexicanSeries({ int page = 1 });
  Future<Serie> getSerieById( {String id} );

}