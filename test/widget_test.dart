import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xo_game/src/app.dart';

void main() {
  testWidgets('XO Game smoke test, win detection, and score increment', (WidgetTester tester) async {
    await tester.pumpWidget(const XOGameApp());

    // Verifies the new branding "XO Game" and "Make your move"
    expect(find.text('Game'), findsOneWidget);
    expect(find.text('Make your move'), findsOneWidget);
    expect(find.text("Player X's Turn"), findsOneWidget);

    // Row 0 win for X:
    // Moves: X at 0, O at 3, X at 1, O at 4, X at 2
    for (final move in [0, 3, 1, 4, 2]) {
      final cellFinder = find.byKey(ValueKey('cell_$move'));
      await tester.ensureVisible(cellFinder);
      await tester.tap(cellFinder);
      await tester.pumpAndSettle();
    }

    expect(find.text('Player X Wins!'), findsOneWidget);

    // Ensure Play Again resets board and increments X wins to 1
    final playAgainFinder = find.text('Play Again');
    await tester.ensureVisible(playAgainFinder);
    await tester.tap(playAgainFinder);
    await tester.pumpAndSettle();

    expect(find.text("Player X's Turn"), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('XO Game draw detection', (WidgetTester tester) async {
    await tester.pumpWidget(const XOGameApp());

    // Non-winning full board sequence:
    // 0 1 2
    // 4 3 5
    // 7 6 8
    final moves = [0, 1, 2, 4, 3, 5, 7, 6, 8];
    for (final index in moves) {
      final cellFinder = find.byKey(ValueKey('cell_$index'));
      await tester.ensureVisible(cellFinder);
      await tester.tap(cellFinder);
      await tester.pumpAndSettle();
    }

    expect(find.text("It's a Draw!"), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });
}
