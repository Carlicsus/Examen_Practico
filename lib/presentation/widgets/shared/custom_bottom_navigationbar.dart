import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CustomBottomNavigationbar extends StatelessWidget {
  const CustomBottomNavigationbar({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _getIndexFromLocation(context),
      onTap: (index) {
        if (index == 0) context.go('/home');
        if (index == 1) context.go('/series');
        if (index == 2) context.go('/favorites'); // opcional
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_max),
          label: 'Inicio',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.live_tv),
          label: 'Series',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.favorite_outline),
          label: 'Favoritas',
        ),
      ],
    );
  }

  int _getIndexFromLocation(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/series')) return 1;
    if (location.startsWith('/favorites')) return 2;
    return 0;
  }
}
