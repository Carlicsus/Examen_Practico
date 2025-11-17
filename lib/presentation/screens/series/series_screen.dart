import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:cinemapedia_220526/presentation/providers/series/series_providers.dart';
import 'package:cinemapedia_220526/presentation/widgets/series/series_horizontal_listview.dart';
import 'package:cinemapedia_220526/presentation/widgets/series/series_slideshow.dart';
import 'package:cinemapedia_220526/presentation/widgets/shared/custom_appbar.dart';
import 'package:cinemapedia_220526/presentation/widgets/shared/custom_bottom_navigationbar.dart';

class SeriesScreen extends ConsumerStatefulWidget {
  const SeriesScreen({super.key});

  @override
  ConsumerState<SeriesScreen> createState() => _SeriesScreenState();
}

class _SeriesScreenState extends ConsumerState<SeriesScreen> {
  @override
  void initState() {
    super.initState();

    ref.read(airingTodaySeriesProvider.notifier).loadNextPage();
    ref.read(popularSeriesProvider.notifier).loadNextPage();
    ref.read(topSeriesProvider.notifier).loadNextPage();
    ref.read(upcomingSeriesProvider.notifier).loadNextPage();
    ref.read(mexicanSeriesProvider.notifier).loadNextPage();
  }

  @override
  Widget build(BuildContext context) {

    final airingToday = ref.watch(airingTodaySeriesProvider);
    final popular = ref.watch(popularSeriesProvider);
    final topRated = ref.watch(topSeriesProvider);
    final upcoming = ref.watch(upcomingSeriesProvider);
    final mexican = ref.watch(mexicanSeriesProvider);

    final sortedMexican = [...mexican]
      ..sort((a, b) => b.firstAirDate.compareTo(a.firstAirDate));

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const CustomAppbar(),

            SeriesSlideshow(series: topRated.take(10).toList()),

            SeriesHorizontalListview(
              series: airingToday,
              title: "Hoy en TV",
              loadNextPage: () =>
                  ref.read(airingTodaySeriesProvider.notifier).loadNextPage(),
            ),

            SeriesHorizontalListview(
              series: upcoming,
              title: "Por estrenar",
              subTitle: DateFormat("MMMM", "es_MX").format(DateTime.now()),
              showSeason: true,
              showReleaseDate: true,
              loadNextPage: () =>
                  ref.read(upcomingSeriesProvider.notifier).loadNextPage(),
            ),

            SeriesHorizontalListview(
              series: popular,
              title: "Populares",
              loadNextPage: () =>
                  ref.read(popularSeriesProvider.notifier).loadNextPage(),
            ),

            SeriesHorizontalListview(
              series: topRated,
              title: "Mejor calificadas",
              loadNextPage: () =>
                  ref.read(topSeriesProvider.notifier).loadNextPage(),
            ),

            SeriesHorizontalListview(
              series: sortedMexican,
              title: "Mexicanas",
              showReleaseDate: true,
              loadNextPage: () =>
                  ref.read(mexicanSeriesProvider.notifier).loadNextPage(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNavigationbar(),
    );
  }
}
