import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:cinemapedia_220526/domain/entities/series.dart';

class SeriesHorizontalListview extends StatefulWidget {
  final List<Serie> series;
  final String? title;
  final String? subTitle;
  final VoidCallback? loadNextPage;
  final bool showReleaseDate;
  final bool showSeason;

  const SeriesHorizontalListview({
    super.key,
    required this.series,
    this.title,
    this.subTitle,
    this.loadNextPage,
    this.showReleaseDate = false,
    this.showSeason = false,
  });

  @override
  State<SeriesHorizontalListview> createState() =>
      _SeriesHorizontalListviewState();
}

class _SeriesHorizontalListviewState extends State<SeriesHorizontalListview> {
  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (widget.loadNextPage == null) return;

      if (scrollController.position.pixels + 200 >=
          scrollController.position.maxScrollExtent) {
        widget.loadNextPage!();
      }
    });
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 387,
      child: Column(
        children: [
          if (widget.title != null || widget.subTitle != null)
            _Header(title: widget.title, subtitle: widget.subTitle),

          Expanded(
            child: ListView.builder(
              controller: scrollController,
              itemCount: widget.series.length,
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemBuilder: (_, index) {
                return _Slide(
                  serie: widget.series[index],
                  showReleaseDate: widget.showReleaseDate,
                  showSeason: widget.showSeason,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Serie serie;
  final bool showReleaseDate;
  final bool showSeason;

  const _Slide({
    required this.serie,
    required this.showReleaseDate,
    required this.showSeason,
  });

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // POSTER
          SizedBox(
            width: 150,
            height: 220,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                serie.posterPath,
                fit: BoxFit.cover,
                loadingBuilder: (_, child, loadingProgress) {
                  if (loadingProgress != null) {
                    return const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  }
                  return GestureDetector(
                    onTap: () => context.push('/series/info/${ serie.id }'),
                    child: FadeIn(child: child),
                  );
                },
              ),
            ),
          ),

          const SizedBox(height: 5),

          // TITULO
          SizedBox(
            width: 150,
            child: Text(
              serie.name,
              maxLines: 2,
              style: textStyles.titleSmall,
            ),
          ),

          // TEMPORADA
          if (showSeason)
            Text(
              "Temporada ${serie.numberOfSeasons}",
              style: textStyles.bodySmall?.copyWith(
                color: Colors.blueAccent,
                fontWeight: FontWeight.bold,
              ),
            ),

          // FECHA
          if (showReleaseDate)
            Text(
              DateFormat("dd MMM yyyy", "es_MX")
                  .format(serie.firstAirDate),
              style: textStyles.bodySmall
                  ?.copyWith(color: Colors.grey.shade400),
            ),

          // RATING ⭐
          SizedBox(
            width: 150,
            child: Row(
              children: [
                Icon(Icons.star_rate_rounded,
                    color: Colors.yellow.shade800),
                const SizedBox(width: 3),
                Text(
                  serie.voteAverage.toStringAsFixed(1),
                  style: textStyles.bodyMedium?.copyWith(
                    color: Colors.yellow.shade800,
                  ),
                ),
                const Spacer(),
                Text(
                  serie.popularity.toStringAsFixed(0),
                  style: textStyles.bodySmall,
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String? title;
  final String? subtitle;

  const _Header({this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleLarge;

    return Container(
      padding: const EdgeInsets.only(top: 10),
      margin: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          if (title != null) Text(title!, style: style),
          const Spacer(),
          if (subtitle != null)
            FilledButton.tonal(
              onPressed: () {},
              child: Text(subtitle!),
            ),
        ],
      ),
    );
  }
}
