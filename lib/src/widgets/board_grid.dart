import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/player.dart';
import 'board_cell.dart';

/// 3x3 game board grid container.
class BoardGrid extends StatelessWidget {
  const BoardGrid({
    super.key,
    required this.board,
    required this.winningCombo,
    required this.onCellTap,
  });

  final List<Player?> board;
  final List<int>? winningCombo;
  final ValueChanged<int> onCellTap;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.0,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColors.divider),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0C000000),
              blurRadius: 18,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: GridView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemCount: 9,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemBuilder: (context, index) {
            final player = board[index];
            final isWinningCell = winningCombo?.contains(index) ?? false;

            return BoardCell(
              index: index,
              player: player,
              isWinningCell: isWinningCell,
              onTap: () => onCellTap(index),
            );
          },
        ),
      ),
    );
  }
}
