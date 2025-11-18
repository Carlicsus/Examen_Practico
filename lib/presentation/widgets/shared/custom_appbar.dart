import 'package:cinemapedia_220526/presentation/delegates/search_movie_delegate.dart';
import 'package:cinemapedia_220526/presentation/providers/movies/movies_repository_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomAppbar extends ConsumerWidget {
  const CustomAppbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = Theme.of(context).colorScheme;
    final titleStyle = Theme.of(context).textTheme.titleMedium;

    return SafeArea(
      bottom: false,

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: SizedBox(
          width: double.infinity,
          child: Row(
            children: [
              Icon(Icons.movie_outlined, color: colors.primary),
              const SizedBox(width: 5),
              Text('Cinemepedia-220526', style: titleStyle),
              const Spacer(),
              IconButton(onPressed: () {

                final movieRepository = ref.read(movieRepositoryProvider);
                showSearch(
                  context: context,
                  delegate: SearchMovieDelegate(
                    searchMovies: movieRepository.searchMovies 
                  )
                );
              }, icon: const Icon(Icons.search)),
            ],
          ),
        ),
      ),
    );
  }
}
