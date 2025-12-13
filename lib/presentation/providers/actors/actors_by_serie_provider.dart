import 'package:cinemapedia_220526/domain/entities/actor.dart';
import 'package:cinemapedia_220526/presentation/providers/actors/actors_repository_provider.dart';
import 'package:riverpod/legacy.dart';

final actorsBySerieProvider = StateNotifierProvider<ActorsBySerieNotifier, Map<String, List<Actor>>>((ref) {
  final actorsRepository = ref.watch( actorsRepositoryProvider );
  
  return ActorsBySerieNotifier( getActors: actorsRepository.getActorsBySerie);
});


/*
  {
    '505642': <Actor>[],
    '505643': <Actor>[],
    '505645': <Actor>[],
    '501231': <Actor>[],
  }
*/

typedef GetActorsSeriesCallback = Future<List<Actor>>Function(String serieId);

class ActorsBySerieNotifier extends StateNotifier<Map<String,List<Actor>>> {

  final GetActorsSeriesCallback getActors;

  ActorsBySerieNotifier({
    required this.getActors,
  }): super({});


  Future<void> loadActors( String serieId ) async {
    if ( state[serieId] != null ) return;

    final List<Actor> actors = await getActors( serieId );
    state = { ...state, serieId: actors };
  }

}