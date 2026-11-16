import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Enum representing the two players in the game.
enum Player {
  x(
    symbol: 'X',
    color: AppColors.playerX,
    lightColor: AppColors.playerXLight,
  ),
  o(
    symbol: 'O',
    color: AppColors.playerO,
    lightColor: AppColors.playerOLight,
  );

  const Player({
    required this.symbol,
    required this.color,
    required this.lightColor,
  });

  final String symbol;
  final Color color;
  final Color lightColor;

  /// Returns the opponent player.
  Player get opponent => this == Player.x ? Player.o : Player.x;
}
