import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'home page/home_screen.dart';
import 'home page/wallpaper_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Wallpaper App',
      initialRoute: '/home',
      routes: {
        '/home': (context) => const HomeScreen(),
        '/wallpaper': (context) => const WallpaperPage(),
      },
    );
  }
}