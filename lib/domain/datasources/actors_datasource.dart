import 'package:cinemapedia_220526/domain/entities/actor.dart';



abstract class ActorsDatasource {

  Future<List<Actor>> getActorsByMovie( String movieId );
  Future<List<Actor>> getActorsBySerie( String serieId );

}