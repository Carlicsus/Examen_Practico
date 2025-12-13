import 'package:cinemapedia_220526/domain/entities/actor.dart';
import 'package:cinemapedia_220526/presentation/providers/actors/actors_repository_provider.dart';
import 'package:riverpod/legacy.dart';

final actorsByMovieProvider = StateNotifierProvider<ActorsByMovieNotifier, Map<String, List<Actor>>>((ref) {
  final actorsRepository = ref.watch( actorsRepositoryProvider );
  
  return ActorsByMovieNotifier( getActors: actorsRepository.getActorsBySerie );
});


/*
  {
    '505642': <Actor>[],
    '505643': <Actor>[],
    '505645': <Actor>[],
    '501231': <Actor>[],
  }
*/

typedef GetActorsCallback = Future<List<Actor>>Function(String serieId);

class ActorsByMovieNotifier extends StateNotifier<Map<String,List<Actor>>> {

  final GetActorsCallback getActors;

  ActorsByMovieNotifier({
    required this.getActors,
  }): super({});


  Future<void> loadActors( String serieId ) async {
    if ( state[serieId] != null ) return;

    final List<Actor> actors = await getActors( serieId );
    state = { ...state, serieId: actors };
  }

}