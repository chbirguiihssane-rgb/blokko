import 'dart:math';

import 'package:exam_fluter_final/core/constants/game_constants.dart';
import 'package:exam_fluter_final/features/game/logic/game_controller.dart';
import 'package:exam_fluter_final/features/game/logic/piece_generator.dart';
import 'package:exam_fluter_final/features/game/models/game_piece.dart';
import 'package:exam_fluter_final/features/game/models/game_state.dart';
import 'package:exam_fluter_final/features/game/models/grid_cell.dart';
import 'package:flutter_test/flutter_test.dart';

List<List<GridCell>> _gridWithOccupied(Set<(int, int)> occupied) {
  return List<List<GridCell>>.generate(
    GameConstants.gridRows,
    (r) => List<GridCell>.generate(
      GameConstants.gridColumns,
      (c) => GridCell(
        row: r,
        col: c,
        isOccupied: occupied.contains((r, c)),
      ),
    ),
  );
}

void main() {
  group('GameController - selection & placement', () {
    test('tapping a piece selects it and tapping another changes selection', () {
      final controller = GameController();

      controller.selectPiece(0);
      expect(controller.state.selectedPieceIndex, 0);

      controller.selectPiece(2);
      expect(controller.state.selectedPieceIndex, 2);
      expect(controller.state.availablePieceCount, 3);
      expect(controller.state.score, 0);
    });

    test('TEST 1: Select Square and place at (2, 2)', () {
      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.square,
            GamePiece.single,
            GamePiece.duo,
          ],
        ),
      );

      controller.selectPiece(0);
      controller.handleGridTap(2, 2);

      final state = controller.state;
      expect(state.grid[2][2].isOccupied, isTrue);
      expect(state.grid[2][3].isOccupied, isTrue);
      expect(state.grid[3][2].isOccupied, isTrue);
      expect(state.grid[3][3].isOccupied, isTrue);
      expect(state.reserve[0], isNull);
      expect(state.reserve[1], GamePiece.single);
      expect(state.reserve[2], GamePiece.duo);
      expect(state.selectedPieceIndex, isNull);
      expect(state.isErrorMessage, isFalse);
    });

    test('TEST 2: Tap grid without selecting piece shows message and leaves state unchanged', () {
      final controller = GameController();
      final before = controller.state;

      controller.handleGridTap(1, 1);

      final after = controller.state;
      expect(after.isErrorMessage, isTrue);
      expect(after.message, GameConstants.selectPieceFirstMessage);
      expect(after.score, before.score);
      expect(after.reserve, equals(before.reserve));
      expect(after.selectedPieceIndex, isNull);
      expect(
        after.grid.expand((r) => r).every((cell) => !cell.isOccupied),
        isTrue,
      );
    });

    test('TEST 3: Select Square and place outside grid is refused and keeps selection', () {
      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.square,
            GamePiece.duo,
            GamePiece.angle,
          ],
        ),
      );

      controller.selectPiece(0);
      controller.handleGridTap(5, 5);

      final state = controller.state;
      expect(state.isErrorMessage, isTrue);
      expect(state.selectedPieceIndex, 0);
      expect(state.reserve[0], GamePiece.square);
      expect(state.score, 0);
      expect(
        state.grid.expand((r) => r).every((cell) => !cell.isOccupied),
        isTrue,
      );
    });

    test('TEST 4: Placing over occupied cell is refused and preserves blocks and selection', () {
      final occupiedGrid = _gridWithOccupied({(2, 2)});
      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.square,
            GamePiece.duo,
            GamePiece.single,
          ],
        ).copyWith(grid: occupiedGrid),
      );

      controller.selectPiece(0);
      controller.handleGridTap(2, 2);

      final state = controller.state;
      expect(state.isErrorMessage, isTrue);
      expect(state.selectedPieceIndex, 0);
      expect(state.reserve[0], GamePiece.square);
      expect(state.grid[2][2].isOccupied, isTrue);
      expect(state.grid[2][3].isOccupied, isFalse);
      expect(state.grid[3][2].isOccupied, isFalse);
      expect(state.grid[3][3].isOccupied, isFalse);
      expect(state.score, 0);
    });

    test('TEST 5: Place Angle when empty bounding-box position is occupied', () {
      // Anchor (1, 1): Angle uses (1,1), (2,1), (2,2). Bounding box empty cell (1,2) is occupied.
      final occupiedGrid = _gridWithOccupied({(1, 2)});
      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.angle,
            GamePiece.single,
            GamePiece.duo,
          ],
        ).copyWith(grid: occupiedGrid),
      );

      controller.selectPiece(0);
      controller.handleGridTap(1, 1);

      final state = controller.state;
      expect(state.isErrorMessage, isFalse);
      expect(state.grid[1][1].isOccupied, isTrue);
      expect(state.grid[2][1].isOccupied, isTrue);
      expect(state.grid[2][2].isOccupied, isTrue);
      expect(state.grid[1][2].isOccupied, isTrue);
      expect(state.reserve[0], isNull);
      expect(state.selectedPieceIndex, isNull);
    });

    test('awards +4 points when placing Square on empty grid', () {
      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.square,
            GamePiece.single,
            GamePiece.duo,
          ],
        ),
      );

      controller.selectPiece(0);
      controller.handleGridTap(2, 2);

      expect(controller.state.score, 4);
    });

    test('Figure 2 scenario: Duo completes fourth row -> row cleared, +7 points', () {
      final occupied = <(int, int)>{
        (0, 1),
        (1, 1),
        (2, 4),
        (3, 0),
        (3, 1),
        (3, 2),
        (3, 3),
        (5, 0),
        (5, 4),
      };
      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.duo,
            GamePiece.single,
            GamePiece.bar,
          ],
        ).copyWith(grid: _gridWithOccupied(occupied)),
      );

      controller.selectPiece(0);
      controller.handleGridTap(3, 4);

      final state = controller.state;
      expect(state.score, 7);
      for (var c = 0; c < GameConstants.gridColumns; c++) {
        expect(state.grid[3][c].isOccupied, isFalse);
      }
      expect(state.grid[0][1].isOccupied, isTrue);
      expect(state.grid[2][4].isOccupied, isTrue);
      expect(state.grid[5][0].isOccupied, isTrue);
      expect(state.grid[5][4].isOccupied, isTrue);
    });

    test('Intersection scenario: Single completes row and column -> both cleared, +11 points', () {
      final occupied = <(int, int)>{
        for (var c = 0; c < GameConstants.gridColumns; c++)
          if (c != 2) (2, c),
        for (var r = 0; r < GameConstants.gridRows; r++)
          if (r != 2) (r, 2),
        (5, 5),
      };
      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.single,
            GamePiece.duo,
            GamePiece.square,
          ],
        ).copyWith(grid: _gridWithOccupied(occupied)),
      );

      controller.selectPiece(0);
      controller.handleGridTap(2, 2);

      final state = controller.state;
      expect(state.score, 11);
      for (var c = 0; c < GameConstants.gridColumns; c++) {
        expect(state.grid[2][c].isOccupied, isFalse);
      }
      for (var r = 0; r < GameConstants.gridRows; r++) {
        expect(state.grid[r][2].isOccupied, isFalse);
      }
      expect(state.grid[5][5].isOccupied, isTrue);
    });

    test('startNewGame resets score to zero', () {
      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.square,
            GamePiece.single,
            GamePiece.duo,
          ],
        ),
      );

      controller.selectPiece(0);
      controller.handleGridTap(0, 0);
      expect(controller.state.score, 4);

      controller.startNewGame();
      expect(controller.state.score, 0);
      expect(controller.state.selectedPieceIndex, isNull);
      expect(controller.state.availablePieceCount, 3);
    });

    test('placing the last remaining piece refills reserve with 3 new pieces', () {
      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.single,
            GamePiece.duo,
            GamePiece.single,
          ],
        ),
        pieceGenerator: PieceGenerator(random: Random(77)),
      );

      // Place 1st piece -> 2 remain.
      controller.selectPiece(0);
      controller.handleGridTap(0, 0);
      expect(controller.state.availablePieceCount, 2);

      // Place 2nd piece -> 1 remains.
      controller.selectPiece(1);
      controller.handleGridTap(0, 1);
      expect(controller.state.availablePieceCount, 1);

      // Place 3rd (last) piece -> reserve becomes empty and refills to 3.
      controller.selectPiece(2);
      controller.handleGridTap(1, 0);
      expect(controller.state.availablePieceCount, 3);
      expect(controller.state.reserve.length, 3);
      expect(controller.state.selectedPieceIndex, isNull);
    });

    test('clearSelection clears selection and restores default prompt', () {
      final controller = GameController();

      controller.selectPiece(1);
      expect(controller.state.selectedPieceIndex, 1);

      controller.clearSelection();
      expect(controller.state.selectedPieceIndex, isNull);
      expect(controller.state.selectedPiece, isNull);
      expect(controller.state.isErrorMessage, isFalse);
      expect(controller.state.message, GameConstants.defaultPromptMessage);
    });

    test('enters Game Over when remaining pieces have no valid moves and blocks input until restart', () {
      // Checkerboard with (0, 1) left open so Single fits there, leaving Square impossible.
      final grid = List<List<GridCell>>.generate(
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

      final controller = GameController(
        initialState: GameState.initial(
          reserve: const [
            GamePiece.single,
            GamePiece.square,
            null,
          ],
        ).copyWith(grid: grid, score: 15),
      );

      controller.selectPiece(0);
      controller.handleGridTap(0, 1);

      final overState = controller.state;
      expect(overState.isGameOver, isTrue);
      expect(overState.message, GameConstants.gameOverMessage);
      expect(overState.score, 16);
      expect(overState.finalScore, 16);
      expect(overState.selectedPieceIndex, isNull);
      expect(overState.grid[0][1].isOccupied, isTrue);
      expect(overState.reserve[1], GamePiece.square);

      // Taps during Game Over must be ignored.
      controller.selectPiece(1);
      expect(controller.state.selectedPieceIndex, isNull);
      controller.handleGridTap(0, 3);
      expect(controller.state.score, 16);

      // Restart restores a fresh game.
      controller.startNewGame();
      final restarted = controller.state;
      expect(restarted.isGameOver, isFalse);
      expect(restarted.score, 0);
      expect(restarted.finalScore, isNull);
      expect(restarted.selectedPieceIndex, isNull);
      expect(restarted.availablePieceCount, 3);
      expect(
        restarted.grid.expand((r) => r).every((cell) => !cell.isOccupied),
        isTrue,
      );
    });
  });
}
