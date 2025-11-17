import 'package:cinemapedia_220526/presentation/providers/movies/movie_slideshow_provider.dart';
import 'package:cinemapedia_220526/presentation/providers/movies/movies_providers.dart';
import 'package:cinemapedia_220526/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: _HomeView(),
    bottomNavigationBar: CustomBottomNavigationbar(),
    );
  }
}

class _HomeView extends ConsumerStatefulWidget {
  const _HomeView();

  @override
  _HomeViewState createState() => _HomeViewState();
}

class _HomeViewState extends ConsumerState<_HomeView> {
  @override
  void initState() {
    super.initState();

    ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
    ref.read(popularMoviesProvider.notifier).loadNextPage();
    ref.read(upComingMoviesProvider.notifier).loadNextPage();
    ref.read(topRatedMoviesProvider.notifier).loadNextPage();
    ref.read(mexicanMoviesProvider.notifier).loadNextPage();
  }

  @override
  Widget build(BuildContext context) {

    final nowPlaying=ref.watch(nowPlayingMoviesProvider);
    final slideShowMovies =ref.watch(movieSlideShowProvider);
    final popular= ref.watch(popularMoviesProvider);
    final upComing= ref.watch(upComingMoviesProvider);
    final currentMonth = DateTime.now().month;
    final filteredUpcoming = upComing
        .where((movie) => movie.releaseDate.month == currentMonth)
        .toList();
    final topRated= ref.watch(topRatedMoviesProvider);
    final mexicans= ref.watch(mexicanMoviesProvider);
    final sortedMexicans = [...mexicans]
      ..sort((a, b) => b.releaseDate.compareTo(a.releaseDate));

    return SingleChildScrollView(
      child: Column(
        children: [
          CustomAppbar(),
          MovieSlideshow(movies: slideShowMovies),
      
      
          MovieHorizontalListview(
          movies: nowPlaying,
          title: 'En cines',
          subTitle: DateFormat('dd-MMMM-yyyy', 'es_MX').format(DateTime.now()),
          loadNextPage: (){
            //print('Evebto lananzod por listern horizomtal');
            ref.read(nowPlayingMoviesProvider.notifier).loadNextPage();
          },
          ),
      
           MovieHorizontalListview(
          movies: filteredUpcoming,
          title: 'proximamete',
          subTitle: DateFormat('MMMM', 'es_MX').format(DateTime.now()),
          isUpcoming: true,   
          loadNextPage: (){
            //print('Evebto lananzod por listern horizomtal');
            ref.read(upComingMoviesProvider.notifier).loadNextPage();
          },
          ),
      
        
      
            MovieHorizontalListview(
          movies: popular,
          title: 'Populares',
          loadNextPage: (){
            //print('Evebto lananzod por listern horizomtal');
            ref.read(popularMoviesProvider.notifier).loadNextPage();
          },
          ),
      
            MovieHorizontalListview(
          movies: topRated,
          title: 'mejor calificadas',
          subTitle: 'la proxima semana',
          loadNextPage: (){
            //print('Evebto lananzod por listern horizomtal');
            ref.read(topRatedMoviesProvider.notifier).loadNextPage();
          },
          ),
      
            MovieHorizontalListview(
          movies: sortedMexicans,
          title: 'mexicanas',
          showReleaseDate: true, 
          loadNextPage: (){
            //print('Evebto lananzod por listern horizomtal');
            ref.read(mexicanMoviesProvider.notifier).loadNextPage();
          },
          ),

         
        ]
      ),
    );
  }
}