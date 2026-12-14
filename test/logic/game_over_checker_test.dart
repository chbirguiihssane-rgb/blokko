import 'package:exam_fluter_final/core/constants/game_constants.dart';
import 'package:exam_fluter_final/features/game/logic/game_over_checker.dart';
import 'package:exam_fluter_final/features/game/models/game_piece.dart';
import 'package:exam_fluter_final/features/game/models/grid_cell.dart';
import 'package:flutter_test/flutter_test.dart';

List<List<GridCell>> _checkerboardGrid() {
  return List<List<GridCell>>.generate(
    GameConstants.gridRows,
    (r) => List<GridCell>.generate(
      GameConstants.gridColumns,
      (c) => GridCell(
        row: r,
        col: c,
        isOccupied: (r + c).isEven,
      ),
    ),
  );
}

void main() {
  const checker = GameOverChecker();

  group('GameOverChecker', () {
    test('returns false on empty grid for any piece', () {
      final grid = GridCell.createEmptyGrid();
      const reserve = <GamePiece?>[
        GamePiece.square,
        GamePiece.bar,
        GamePiece.angle,
      ];

      expect(checker.hasAnyValidMove(grid: grid, reserve: reserve), isTrue);
      expect(checker.isGameOver(grid: grid, reserve: reserve), isFalse);
    });

    test('official checkerboard test: Square alone ends the game', () {
      final grid = _checkerboardGrid();
      const reserve = <GamePiece?>[GamePiece.square, null, null];

      expect(checker.hasAnyValidMove(grid: grid, reserve: reserve), isFalse);
      expect(checker.isGameOver(grid: grid, reserve: reserve), isTrue);
    });

    test('official checkerboard test: Square + Single continues the game', () {
      final grid = _checkerboardGrid();
      const reserve = <GamePiece?>[GamePiece.square, GamePiece.single, null];

      expect(checker.hasAnyValidMove(grid: grid, reserve: reserve), isTrue);
      expect(checker.isGameOver(grid: grid, reserve: reserve), isFalse);
    });

    test('continues when first piece cannot fit but another piece fits', () {
      // Only a single cell (5, 5) is free on the board.
      final grid = List<List<GridCell>>.generate(
        GameConstants.gridRows,
        (r) => List<GridCell>.generate(
          GameConstants.gridColumns,
          (c) => GridCell(
            row: r,
            col: c,
            isOccupied: !(r == 5 && c == 5),
          ),
        ),
      );
      const reserve = <GamePiece?>[
        GamePiece.bar,
        GamePiece.angle,
        GamePiece.single,
      ];

      expect(checker.hasAnyValidMove(grid: grid, reserve: reserve), isTrue);
      expect(checker.isGameOver(grid: grid, reserve: reserve), isFalse);
    });

    test('returns game over when grid is completely full', () {
      final fullGrid = List<List<GridCell>>.generate(
        GameConstants.gridRows,
        (r) => List<GridCell>.generate(
          GameConstants.gridColumns,
          (c) => GridCell(row: r, col: c, isOccupied: true),
        ),
      );
      const reserve = <GamePiece?>[
        GamePiece.single,
        GamePiece.duo,
        GamePiece.square,
      ];

      expect(checker.hasAnyValidMove(grid: fullGrid, reserve: reserve), isFalse);
      expect(checker.isGameOver(grid: fullGrid, reserve: reserve), isTrue);
    });
  });
}
