import 'package:flutter/material.dart';
import 'package:movies_app/pages/landing_page.dart';
import 'package:movies_app/theme/app_theme.dart';

void main() {
  runApp(const MoviesApp());
}

class MoviesApp extends StatelessWidget {
  const MoviesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MovieMix',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkRedTheme,
      home: const LandingPage(),
    );
  }
}