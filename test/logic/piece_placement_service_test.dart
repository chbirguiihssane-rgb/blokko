import 'package:exam_fluter_final/core/constants/game_constants.dart';
import 'package:exam_fluter_final/features/game/logic/piece_placement_service.dart';
import 'package:exam_fluter_final/features/game/models/game_piece.dart';
import 'package:exam_fluter_final/features/game/models/grid_cell.dart';
import 'package:flutter_test/flutter_test.dart';

int _countOccupied(List<List<GridCell>> grid) {
  return grid.expand((row) => row).where((cell) => cell.isOccupied).length;
}

void main() {
  const service = PiecePlacementService();

  group('PiecePlacementService', () {
    test('places Single correctly', () {
      final updated = service.placePiece(
        grid: GridCell.createEmptyGrid(),
        piece: GamePiece.single,
        anchorRow: 1,
        anchorCol: 4,
      );

      expect(updated[1][4].isOccupied, isTrue);
      expect(_countOccupied(updated), 1);
    });

    test('places Duo correctly', () {
      final updated = service.placePiece(
        grid: GridCell.createEmptyGrid(),
        piece: GamePiece.duo,
        anchorRow: 0,
        anchorCol: 2,
      );

      expect(updated[0][2].isOccupied, isTrue);
      expect(updated[0][3].isOccupied, isTrue);
      expect(_countOccupied(updated), 2);
    });

    test('places Bar correctly', () {
      final updated = service.placePiece(
        grid: GridCell.createEmptyGrid(),
        piece: GamePiece.bar,
        anchorRow: 2,
        anchorCol: 1,
      );

      expect(updated[2][1].isOccupied, isTrue);
      expect(updated[3][1].isOccupied, isTrue);
      expect(updated[4][1].isOccupied, isTrue);
      expect(_countOccupied(updated), 3);
    });

    test('places Square correctly at (2, 2)', () {
      final updated = service.placePiece(
        grid: GridCell.createEmptyGrid(),
        piece: GamePiece.square,
        anchorRow: 2,
        anchorCol: 2,
      );

      expect(updated[2][2].isOccupied, isTrue);
      expect(updated[2][3].isOccupied, isTrue);
      expect(updated[3][2].isOccupied, isTrue);
      expect(updated[3][3].isOccupied, isTrue);
      expect(_countOccupied(updated), 4);
    });

    test('places Angle correctly without occupying empty bounding-box cell', () {
      final updated = service.placePiece(
        grid: GridCell.createEmptyGrid(),
        piece: GamePiece.angle,
        anchorRow: 1,
        anchorCol: 1,
      );

      expect(updated[1][1].isOccupied, isTrue);
      expect(updated[2][1].isOccupied, isTrue);
      expect(updated[2][2].isOccupied, isTrue);
      expect(updated[1][2].isOccupied, isFalse);
      expect(_countOccupied(updated), 3);
    });

    test('does not modify grid or existing blocks on invalid placement', () {
      final initial = service.placePiece(
        grid: GridCell.createEmptyGrid(),
        piece: GamePiece.single,
        anchorRow: 2,
        anchorCol: 2,
      );

      final afterInvalid = service.placePiece(
        grid: initial,
        piece: GamePiece.square,
        anchorRow: 2,
        anchorCol: 2,
      );

      expect(afterInvalid[2][2].isOccupied, isTrue);
      expect(_countOccupied(afterInvalid), 1);
      for (var r = 0; r < GameConstants.gridRows; r++) {
        for (var c = 0; c < GameConstants.gridColumns; c++) {
          expect(afterInvalid[r][c], equals(initial[r][c]));
        }
      }
    });
  });
}
