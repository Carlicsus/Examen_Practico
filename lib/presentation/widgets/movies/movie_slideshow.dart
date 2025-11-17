import 'package:card_swiper/card_swiper.dart';
import 'package:cinemapedia_220526/domain/entities/movie.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cinemapedia_220526/presentation/providers/movies/movie_certification_provider.dart';

class MovieSlideshow extends StatelessWidget {
  final List<Movie> movies;

  const MovieSlideshow({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      height: 230,
      width: double.infinity,
      child: Swiper(
        viewportFraction: 0.8,
        scale: 0.9,
        autoplay: true,
        pagination: SwiperPagination(
          margin: const EdgeInsets.only(top: 0),
          builder: DotSwiperPaginationBuilder(
            activeColor: colors.primary,
            color: colors.secondary,
          ),
        ),
        itemCount: movies.length,
        itemBuilder: (context, index) => _Slide(movie: movies[index]),
      ),
    );
  }
}

class _Slide extends ConsumerWidget {
  final Movie movie;

  const _Slide({required this.movie});

  Color ratingColor(String cert) {
    switch (cert) {
      case "G":
        return Colors.greenAccent.shade400;
      case "PG":
        return Colors.blueAccent.shade400;
      case "PG-13":
        return Colors.orangeAccent.shade400;
      case "R":
        return Colors.redAccent.shade400;
      case "NC-17":
        return Colors.deepPurpleAccent.shade400;
      default:
        return Colors.grey.shade500; // NR o vacío
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final certificationAsync = ref.watch(movieCertificationProvider(movie.id));

    final decoration = BoxDecoration(
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 10)),
      ],
    );

    final formattedDate = DateFormat(
      'dd MMM yyyy',
      'es_MX',
    ).format(movie.releaseDate);

    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: DecoratedBox(
        decoration: decoration,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.network(movie.backdropPath, fit: BoxFit.cover),

              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.transparent,
                      Colors.black.withOpacity(0.65),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),

              Positioned(
                bottom: 15,
                left: 15,
                right: 15,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// ——— CLASIFICACIÓN US CON COLOR ———
                    certificationAsync.when(
                      data: (cert) {
                        final displayCert = cert.isEmpty ? "NR" : cert;

                        return Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: ratingColor(
                              displayCert,
                            ).withOpacity(0.9), // Color dinámico
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            displayCert,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              letterSpacing: 0.5,
                            ),
                          ),
                        );
                      },
                      loading: () => Container(
                        width: 40,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                      error: (_, __) => const SizedBox(),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      movie.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        shadows: [Shadow(color: Colors.black54, blurRadius: 6)],
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      formattedDate,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
