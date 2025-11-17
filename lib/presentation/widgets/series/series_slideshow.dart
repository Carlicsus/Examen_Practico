import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:cinemapedia_220526/domain/entities/series.dart';

class SeriesSlideshow extends StatelessWidget {
  final List<Serie> series;

  const SeriesSlideshow({super.key, required this.series});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 230,
      child: Swiper(
        autoplay: true,
        viewportFraction: 0.8,
        scale: 0.9,
        itemCount: series.length,
        itemBuilder: (_, i) => _Slide(serie: series[i]),
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final Serie serie;

  const _Slide({required this.serie});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(serie.backdropPath, fit: BoxFit.cover),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Colors.black87],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
          Positioned(
            bottom: 10,
            left: 10,
            child: Text(
              serie.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                shadows: [Shadow(color: Colors.black, blurRadius: 8)],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
