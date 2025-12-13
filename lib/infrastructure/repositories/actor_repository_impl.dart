import 'package:cinemapedia_220526/domain/datasources/actors_datasource.dart';
import 'package:cinemapedia_220526/domain/entities/actor.dart';
import 'package:cinemapedia_220526/domain/repositories/actors_repository.dart';

class ActorRepositoryImpl extends ActorsRepository {

  final ActorsDatasource datasource;
  ActorRepositoryImpl(this.datasource);


  @override
  Future<List<Actor>> getActorsByMovie(String movieId){
    return datasource.getActorsByMovie(movieId);
  }

  @override
  Future<List<Actor>> getActorsBySerie(String serieId){
    return datasource.getActorsBySerie(serieId);
  }


}