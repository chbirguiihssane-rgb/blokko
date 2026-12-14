import 'package:exam_fluter_final/core/constants/game_constants.dart';
import 'package:exam_fluter_final/core/utils/grid_offset.dart';
import 'package:exam_fluter_final/features/game/models/game_piece.dart';
import 'package:exam_fluter_final/features/game/models/game_state.dart';
import 'package:exam_fluter_final/features/game/models/grid_cell.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('GameConstants', () {
    test('defines official dimensions, reserve, shapes, and scoring values', () {
      expect(GameConstants.gridRows, 6);
      expect(GameConstants.gridColumns, 6);
      expect(GameConstants.totalGridCells, 36);
      expect(GameConstants.initialScore, 0);
      expect(GameConstants.initialReserveSize, 3);
      expect(GameConstants.pointsPerPlacedCell, 1);
      expect(GameConstants.pointsPerClearedRow, 5);
      expect(GameConstants.pointsPerClearedColumn, 5);
      expect(GameConstants.totalOfficialPieceTypes, 5);
    });
  });

  group('GridCell', () {
    test('empty cell starts unoccupied and updates immutably', () {
      const empty = GridCell.empty(row: 2, col: 3);
      expect(empty.row, 2);
      expect(empty.col, 3);
      expect(empty.isOccupied, isFalse);

      final occupied = empty.occupy();
      expect(occupied.isOccupied, isTrue);
      expect(empty.isOccupied, isFalse);

      final cleared = occupied.clear();
      expect(cleared.isOccupied, isFalse);
      expect(cleared, equals(empty));
    });

    test('createEmptyGrid builds a 6x6 matrix of 36 unoccupied cells', () {
      final grid = GridCell.createEmptyGrid();

      expect(grid.length, GameConstants.gridRows);
      var totalCells = 0;
      for (var r = 0; r < GameConstants.gridRows; r++) {
        expect(grid[r].length, GameConstants.gridColumns);
        for (var c = 0; c < GameConstants.gridColumns; c++) {
          totalCells++;
          expect(grid[r][c].row, r);
          expect(grid[r][c].col, c);
          expect(grid[r][c].isOccupied, isFalse);
        }
      }
      expect(totalCells, 36);

      final boolMatrix = GridCell.toBooleanGrid(grid);
      expect(boolMatrix.every((row) => row.every((v) => v == false)), isTrue);
    });
  });

  group('GamePiece', () {
    test('defines exactly five official piece shapes', () {
      expect(GamePiece.allShapes.length, GameConstants.totalOfficialPieceTypes);
      expect(PieceShape.values.length, GameConstants.totalOfficialPieceTypes);
    });

    test('matches exact official coordinates and cell counts', () {
      expect(GamePiece.single.offsets, const [GridOffset(0, 0)]);
      expect(GamePiece.single.cellCount, 1);

      expect(GamePiece.duo.offsets, const [GridOffset(0, 0), GridOffset(0, 1)]);
      expect(GamePiece.duo.cellCount, 2);

      expect(
        GamePiece.bar.offsets,
        const [GridOffset(0, 0), GridOffset(1, 0), GridOffset(2, 0)],
      );
      expect(GamePiece.bar.cellCount, 3);

      expect(
        GamePiece.square.offsets,
        const [
          GridOffset(0, 0),
          GridOffset(0, 1),
          GridOffset(1, 0),
          GridOffset(1, 1),
        ],
      );
      expect(GamePiece.square.cellCount, 4);

      expect(
        GamePiece.angle.offsets,
        const [GridOffset(0, 0), GridOffset(1, 0), GridOffset(1, 1)],
      );
      expect(GamePiece.angle.cellCount, 3);
      expect(
        GamePiece.angle.offsets.contains(const GridOffset(0, 1)),
        isFalse,
      );
    });

    test('supports custom unique identifiers via fromShape and withId', () {
      final pieceA = GamePiece.fromShape(PieceShape.angle, id: 'slot_0');
      final pieceB = GamePiece.angle.withId('slot_1');

      expect(pieceA.shape, PieceShape.angle);
      expect(pieceA.id, 'slot_0');
      expect(pieceB.id, 'slot_1');
      expect(pieceA, isNot(equals(pieceB)));
    });
  });

  group('GameState', () {
    test('initial state has empty 6x6 grid, score 0, 3 pieces, no selection', () {
      final state = GameState.initial();

      expect(state.grid.length, 6);
      expect(
        state.grid.expand((row) => row).every((cell) => !cell.isOccupied),
        isTrue,
      );
      expect(state.score, 0);
      expect(state.reserve.length, 3);
      expect(state.availablePieceCount, 3);
      expect(state.isReserveEmpty, isFalse);
      expect(state.selectedPieceIndex, isNull);
      expect(state.selectedPiece, isNull);
      expect(state.isGameOver, isFalse);
      expect(state.isErrorMessage, isFalse);
    });

    test('copyWith updates selectedPieceIndex and clears selection safely', () {
      final state = GameState.initial();
      final selected = state.copyWith(selectedPieceIndex: 1);

      expect(selected.selectedPieceIndex, 1);
      expect(selected.selectedPiece, equals(state.reserve[1]));

      final cleared = selected.copyWith(clearSelectedPiece: true);
      expect(cleared.selectedPieceIndex, isNull);
      expect(cleared.selectedPiece, isNull);
    });

    test('rejects invalid reserve lengths in GameState.initial', () {
      expect(
        () => GameState.initial(reserve: const [GamePiece.single]),
        throwsArgumentError,
      );
    });
  });
}
