import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../models/player.dart';
import '../widgets/board_grid.dart';
import '../widgets/game_controls.dart';
import '../widgets/game_header.dart';
import '../widgets/score_board.dart';
import '../widgets/turn_indicator.dart';

/// Single screen for playing the XO Game.
class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  // 3x3 board representation (indices 0 to 8)
  List<Player?> _board = List<Player?>.filled(9, null);

  Player _currentPlayer = Player.x;
  Player? _winner;
  List<int>? _winningCombo;
  bool _isDraw = false;

  // Persistent match scores
  int _xWins = 0;
  int _oWins = 0;
  int _draws = 0;

  // Winning indices for rows, columns, and diagonals
  static const List<List<int>> _winningPatterns = [
    // Rows
    [0, 1, 2],
    [3, 4, 5],
    [6, 7, 8],
    // Columns
    [0, 3, 6],
    [1, 4, 7],
    [2, 5, 8],
    // Diagonals
    [0, 4, 8],
    [2, 4, 6],
  ];

  bool get _isGameOver => _winner != null || _isDraw;
  bool get _hasScores => _xWins > 0 || _oWins > 0 || _draws > 0;

  void _handleCellTap(int index) {
    if (_board[index] != null || _isGameOver) {
      return;
    }

    setState(() {
      _board[index] = _currentPlayer;

      // Check win condition
      for (final pattern in _winningPatterns) {
        final a = pattern[0];
        final b = pattern[1];
        final c = pattern[2];

        if (_board[a] != null &&
            _board[a] == _board[b] &&
            _board[a] == _board[c]) {
          _winner = _currentPlayer;
          _winningCombo = pattern;

          if (_winner == Player.x) {
            _xWins++;
          } else {
            _oWins++;
          }
          return;
        }
      }

      // Check draw condition
      if (!_board.contains(null)) {
        _isDraw = true;
        _draws++;
        return;
      }

      // Switch turn to opponent
      _currentPlayer = _currentPlayer.opponent;
    });
  }

  void _resetRound() {
    setState(() {
      _board = List<Player?>.filled(9, null);
      _winner = null;
      _winningCombo = null;
      _isDraw = false;
      _currentPlayer = Player.x;
    });
  }

  void _resetScores() {
    setState(() {
      _resetRound();
      _xWins = 0;
      _oWins = 0;
      _draws = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GameHeader(onReset: _resetRound),
                    const SizedBox(height: 16),
                    ScoreBoard(
                      xWins: _xWins,
                      oWins: _oWins,
                      draws: _draws,
                      currentPlayer: _currentPlayer,
                      isGameOver: _isGameOver,
                    ),
                    const SizedBox(height: 16),
                    TurnIndicator(
                      currentPlayer: _currentPlayer,
                      winner: _winner,
                      isDraw: _isDraw,
                    ),
                    const SizedBox(height: 20),
                    BoardGrid(
                      board: _board,
                      winningCombo: _winningCombo,
                      onCellTap: _handleCellTap,
                    ),
                    const SizedBox(height: 20),
                    GameControls(
                      isGameOver: _isGameOver,
                      hasScores: _hasScores,
                      onRestartRound: _resetRound,
                      onResetScores: _resetScores,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
