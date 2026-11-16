import 'package:flutter/material.dart';
import 'constants/app_colors.dart';
import 'screens/game_screen.dart';

/// Root application widget for XO Game.
class XOGameApp extends StatelessWidget {
  const XOGameApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'XO Game - Make Your Move',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.playerX,
          brightness: Brightness.light,
        ),
      ),
      home: const GameScreen(),
    );
  }
}
