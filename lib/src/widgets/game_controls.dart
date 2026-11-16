import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// Bottom action controls for restarting the round or clearing scores.
class GameControls extends StatelessWidget {
  const GameControls({
    super.key,
    required this.isGameOver,
    required this.hasScores,
    required this.onRestartRound,
    required this.onResetScores,
  });

  final bool isGameOver;
  final bool hasScores;
  final VoidCallback onRestartRound;
  final VoidCallback onResetScores;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: FilledButton.icon(
            onPressed: onRestartRound,
            icon: Icon(
              isGameOver ? Icons.play_arrow_rounded : Icons.replay_rounded,
            ),
            label: Text(
              isGameOver ? 'Play Again' : 'Restart Round',
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: isGameOver ? AppColors.playerX : AppColors.textPrimary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: isGameOver ? 2 : 0,
            ),
          ),
        ),
        const SizedBox(width: 12),
        OutlinedButton(
          onPressed: hasScores ? onResetScores : null,
          style: OutlinedButton.styleFrom(
            foregroundColor: AppColors.textPrimary,
            side: const BorderSide(color: AppColors.divider, width: 1.5),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          child: const Text(
            'Reset Scores',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }
}
