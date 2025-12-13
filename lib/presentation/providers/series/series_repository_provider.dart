import 'package:cinemapedia_220526/infrastructure/datasources/tmdb_series_datasource.dart';
import 'package:cinemapedia_220526/infrastructure/repositories/serie_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Este repositorio es inmutable
final serieRepositoryProvider = Provider((ref) {
  return SerieRepositoryImpl( TmdbSeriesDatasource() );
});


