import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/player.dart';

/// Pill banner indicating the current turn or game outcome.
class TurnIndicator extends StatelessWidget {
  const TurnIndicator({
    super.key,
    required this.currentPlayer,
    required this.winner,
    required this.isDraw,
  });

  final Player currentPlayer;
  final Player? winner;
  final bool isDraw;

  @override
  Widget build(BuildContext context) {
    final String message;
    final Color color;
    final Color lightColor;
    final IconData icon;

    if (winner != null) {
      message = 'Player ${winner!.symbol} Wins!';
      color = winner!.color;
      lightColor = winner!.lightColor;
      icon = Icons.emoji_events_rounded;
    } else if (isDraw) {
      message = "It's a Draw!";
      color = AppColors.draw;
      lightColor = AppColors.drawLight;
      icon = Icons.handshake_rounded;
    } else {
      message = "Player ${currentPlayer.symbol}'s Turn";
      color = currentPlayer.color;
      lightColor = currentPlayer.lightColor;
      icon = Icons.touch_app_rounded;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      decoration: BoxDecoration(
        color: lightColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.35), width: 1.5),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              message,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: color,
                letterSpacing: 0.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
