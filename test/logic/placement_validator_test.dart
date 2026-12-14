import 'package:exam_fluter_final/core/constants/game_constants.dart';
import 'package:exam_fluter_final/features/game/logic/placement_validator.dart';
import 'package:exam_fluter_final/features/game/models/game_piece.dart';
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
  const validator = PlacementValidator();

  group('PlacementValidator', () {
    test('accepts valid placement for all five official shapes on empty grid', () {
      final emptyGrid = GridCell.createEmptyGrid();

      expect(
        validator.canPlacePiece(
          grid: emptyGrid,
          piece: GamePiece.single,
          anchorRow: 5,
          anchorCol: 5,
        ),
        isTrue,
      );
      expect(
        validator.canPlacePiece(
          grid: emptyGrid,
          piece: GamePiece.duo,
          anchorRow: 0,
          anchorCol: 4,
        ),
        isTrue,
      );
      expect(
        validator.canPlacePiece(
          grid: emptyGrid,
          piece: GamePiece.bar,
          anchorRow: 3,
          anchorCol: 0,
        ),
        isTrue,
      );
      expect(
        validator.canPlacePiece(
          grid: emptyGrid,
          piece: GamePiece.square,
          anchorRow: 2,
          anchorCol: 2,
        ),
        isTrue,
      );
      expect(
        validator.canPlacePiece(
          grid: emptyGrid,
          piece: GamePiece.angle,
          anchorRow: 4,
          anchorCol: 4,
        ),
        isTrue,
      );
    });

    test('rejects placement outside right boundary', () {
      final emptyGrid = GridCell.createEmptyGrid();

      expect(
        validator.canPlacePiece(
          grid: emptyGrid,
          piece: GamePiece.duo,
          anchorRow: 0,
          anchorCol: 5,
        ),
        isFalse,
      );
      expect(
        validator.canPlacePiece(
          grid: emptyGrid,
          piece: GamePiece.square,
          anchorRow: 2,
          anchorCol: 5,
        ),
        isFalse,
      );
    });

    test('rejects placement outside bottom boundary', () {
      final emptyGrid = GridCell.createEmptyGrid();

      expect(
        validator.canPlacePiece(
          grid: emptyGrid,
          piece: GamePiece.bar,
          anchorRow: 4,
          anchorCol: 0,
        ),
        isFalse,
      );
      expect(
        validator.canPlacePiece(
          grid: emptyGrid,
          piece: GamePiece.square,
          anchorRow: 5,
          anchorCol: 2,
        ),
        isFalse,
      );
    });

    test('rejects placement over an occupied cell', () {
      final grid = _gridWithOccupied({(2, 3)});

      expect(
        validator.canPlacePiece(
          grid: grid,
          piece: GamePiece.square,
          anchorRow: 2,
          anchorCol: 2,
        ),
        isFalse,
      );
    });

    test('accepts Angle when only its empty bounding-box corner is occupied', () {
      // Anchor at (2, 2): Angle occupies (2,2), (3,2), (3,3). (2,3) is empty in shape.
      final grid = _gridWithOccupied({(2, 3)});

      expect(
        validator.canPlacePiece(
          grid: grid,
          piece: GamePiece.angle,
          anchorRow: 2,
          anchorCol: 2,
        ),
        isTrue,
      );
    });

    test('diagnoses outOfBounds vs occupied failure reasons accurately', () {
      final grid = _gridWithOccupied({(2, 3)});

      expect(
        validator.findPlacementFailure(
          grid: grid,
          piece: GamePiece.duo,
          anchorRow: 0,
          anchorCol: 5,
        ),
        PlacementFailureReason.outOfBounds,
      );
      expect(
        validator.findPlacementFailure(
          grid: grid,
          piece: GamePiece.square,
          anchorRow: 2,
          anchorCol: 2,
        ),
        PlacementFailureReason.occupied,
      );
      expect(
        validator.findPlacementFailure(
          grid: grid,
          piece: GamePiece.single,
          anchorRow: 0,
          anchorCol: 0,
        ),
        isNull,
      );
    });
  });
}
