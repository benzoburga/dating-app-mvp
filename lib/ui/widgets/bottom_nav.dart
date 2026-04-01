import 'package:flutter/material.dart';
import '../../app.dart';

class BottomNav extends StatelessWidget {
  final TabItem current;
  final ValueChanged<TabItem> onChanged;

  const BottomNav({super.key, required this.current, required this.onChanged});

  BottomNavigationBarItem _item(
      IconData icon,
      IconData filled,
      String label,
      ) {
    return BottomNavigationBarItem(
      icon: Icon(icon),
      activeIcon: Icon(filled),
      label: label,
    );
  }

  // Item central personalizado (más grande y con “glow”)
  BottomNavigationBarItem _heartItem(BuildContext context) {
    final Color accent = Theme.of(context).colorScheme.primary; // usa el theme
    Widget circle(bool active) => Container(
      width: active ? 56 : 48,
      height: active ? 56 : 48,
      decoration: BoxDecoration(
        color: accent,
        shape: BoxShape.circle,
        boxShadow: active
            ? [
          BoxShadow(
            color: accent.withOpacity(0.45),
            blurRadius: 16,
            spreadRadius: 2,
          ),
        ]
            : [],
      ),
      alignment: Alignment.center,
      child: Icon(
        active ? Icons.favorite : Icons.favorite_border,
        color: Colors.white,
        size: active ? 30 : 26,
      ),
    );

    return BottomNavigationBarItem(
      icon: circle(false),
      activeIcon: circle(true),
      label: 'Conectar',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // Fondo con degradado + sombrita hacia arriba
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFFFFF), // blanco
            Color(0xFFFFE3EE), // rosado muy suave
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 12,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          // ¡Importante! Transparente para que se vea el gradient del Container
          backgroundColor: Colors.transparent,
          // Colores tomados del theme (definidos en app.dart)
          selectedItemColor: Theme.of(context).colorScheme.primary,
          unselectedItemColor: Colors.black45,
          showSelectedLabels: false,
          showUnselectedLabels: false,
          currentIndex: current.index,
          onTap: (i) => onChanged(TabItem.values[i]),
          items: [
            _item(Icons.home_outlined, Icons.home, 'Home'),
            _item(Icons.search_outlined, Icons.search, 'Search'),
            _heartItem(context), // ❤️ centro destacado
            _item(Icons.play_circle_outline, Icons.play_circle, 'Reels'),
            _item(Icons.person_outline, Icons.person, 'Profile'),
          ],
        ),
      ),
    );
  }
}
