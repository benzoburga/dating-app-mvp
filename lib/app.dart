import 'package:flutter/material.dart';
import 'ui/widgets/bottom_nav.dart';
import 'ui/pages/home_page.dart';
import 'ui/pages/search_page.dart';
import 'ui/pages/create_page.dart';
import 'ui/pages/reels_page.dart';
import 'ui/pages/profile_page.dart';

enum TabItem { home, search, create, reels, profile }

class DatingApp extends StatelessWidget {
  const DatingApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light, // 👈 tema claro
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.pinkAccent,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: const Color(0xFFFFF6F9), // 👈 fondo rosado muy claro
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black87,
        elevation: 0,
        centerTitle: true,
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: Colors.black87),
        titleLarge: TextStyle(
          fontWeight: FontWeight.w700,
          color: Colors.black87,
        ),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.transparent, // lo pintamos con gradient en el widget
        selectedItemColor: Colors.pinkAccent,
        unselectedItemColor: Colors.black45,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        type: BottomNavigationBarType.fixed,
      ),
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dating MVP',
      theme: theme,
      home: const _RootShell(),
    );
  }
}

class _RootShell extends StatefulWidget {
  const _RootShell();

  @override
  State<_RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<_RootShell> {
  TabItem _current = TabItem.home;

  final _pages = const {
    TabItem.home: HomePage(),
    TabItem.search: SearchPage(),
    TabItem.create: CreatePage(),
    TabItem.reels: ReelsPage(),
    TabItem.profile: ProfilePage(),
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _current.index,
        children: TabItem.values.map((t) => _pages[t]!).toList(),
      ),
      bottomNavigationBar: BottomNav(
        current: _current,
        onChanged: (t) => setState(() => _current = t),
      ),
    );
  }
}
