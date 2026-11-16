import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/player.dart';

/// Single cell in the XO game board.
class BoardCell extends StatelessWidget {
  const BoardCell({
    super.key,
    required this.index,
    required this.player,
    required this.isWinningCell,
    required this.onTap,
  });

  final int index;
  final Player? player;
  final bool isWinningCell;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    Color backgroundColor = AppColors.cellBackground;
    Border border = Border.all(color: AppColors.cellBorder, width: 1.5);

    if (isWinningCell && player != null) {
      backgroundColor = player!.lightColor;
      border = Border.all(color: player!.color, width: 3.0);
    }

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        key: ValueKey('cell_$index'),
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        splashColor: (player?.color ?? AppColors.playerX).withOpacity(0.15),
        highlightColor: (player?.color ?? AppColors.playerX).withOpacity(0.08),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: border,
          ),
          alignment: Alignment.center,
          child: player == null
              ? const SizedBox.shrink()
              : TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0.0, end: 1.0),
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutBack,
                  builder: (context, scale, child) {
                    return Transform.scale(
                      scale: scale,
                      child: Text(
                        player!.symbol,
                        style: TextStyle(
                          fontSize: 52,
                          fontWeight: FontWeight.w900,
                          color: player!.color,
                          height: 1.0,
                        ),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }
}
