import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/player.dart';

/// Scoreboard displaying current match counts for Player X, Draws, and Player O.
class ScoreBoard extends StatelessWidget {
  const ScoreBoard({
    super.key,
    required this.xWins,
    required this.oWins,
    required this.draws,
    required this.currentPlayer,
    required this.isGameOver,
  });

  final int xWins;
  final int oWins;
  final int draws;
  final Player currentPlayer;
  final bool isGameOver;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider),
        boxShadow: const [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _ScoreCard(
              title: 'Player X',
              score: xWins,
              color: AppColors.playerX,
              lightColor: AppColors.playerXLight,
              isActive: !isGameOver && currentPlayer == Player.x,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _ScoreCard(
              title: 'Draws',
              score: draws,
              color: AppColors.draw,
              lightColor: AppColors.drawLight,
              isActive: false,
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: _ScoreCard(
              title: 'Player O',
              score: oWins,
              color: AppColors.playerO,
              lightColor: AppColors.playerOLight,
              isActive: !isGameOver && currentPlayer == Player.o,
            ),
          ),
        ],
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  const _ScoreCard({
    required this.title,
    required this.score,
    required this.color,
    required this.lightColor,
    required this.isActive,
  });

  final String title;
  final int score;
  final Color color;
  final Color lightColor;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
      decoration: BoxDecoration(
        color: isActive ? lightColor : AppColors.cellBackground,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isActive ? color : Colors.transparent,
          width: 1.5,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.w800 : FontWeight.w600,
                    color: isActive ? color : AppColors.textSecondary,
                  ),
                ),
              ),
              if (isActive) ...[
                const SizedBox(width: 4),
                Container(
                  width: 5,
                  height: 5,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '$score',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
