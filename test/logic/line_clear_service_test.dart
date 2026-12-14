import 'package:exam_fluter_final/core/constants/game_constants.dart';
import 'package:exam_fluter_final/features/game/logic/line_clear_service.dart';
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
  const service = LineClearService();

  group('LineClearService', () {
    test('returns no completed lines when no row or column is full', () {
      final grid = _gridWithOccupied({(0, 0), (1, 1), (3, 4)});

      final result = service.clearCompletedLines(grid);

      expect(result.completedRows, isEmpty);
      expect(result.completedColumns, isEmpty);
      expect(result.totalClearedLines, 0);
      expect(result.updatedGrid[0][0].isOccupied, isTrue);
      expect(result.updatedGrid[1][1].isOccupied, isTrue);
      expect(result.updatedGrid[3][4].isOccupied, isTrue);
    });

    test('detects and clears a complete row while preserving other blocks', () {
      final occupied = <(int, int)>{
        for (var c = 0; c < GameConstants.gridColumns; c++) (3, c),
        (1, 2),
        (5, 0),
      };
      final grid = _gridWithOccupied(occupied);

      final result = service.clearCompletedLines(grid);

      expect(result.completedRows, [3]);
      expect(result.completedColumns, isEmpty);
      expect(result.completedRowCount, 1);
      expect(result.completedColumnCount, 0);
      expect(result.totalClearedLines, 1);

      for (var c = 0; c < GameConstants.gridColumns; c++) {
        expect(result.updatedGrid[3][c].isOccupied, isFalse);
      }
      // Remaining blocks must stay at their exact original coordinates.
      expect(result.updatedGrid[1][2].isOccupied, isTrue);
      expect(result.updatedGrid[5][0].isOccupied, isTrue);
    });

    test('detects and clears a complete column while preserving other blocks', () {
      final occupied = <(int, int)>{
        for (var r = 0; r < GameConstants.gridRows; r++) (r, 4),
        (0, 1),
        (4, 2),
      };
      final grid = _gridWithOccupied(occupied);

      final result = service.clearCompletedLines(grid);

      expect(result.completedRows, isEmpty);
      expect(result.completedColumns, [4]);
      expect(result.totalClearedLines, 1);

      for (var r = 0; r < GameConstants.gridRows; r++) {
        expect(result.updatedGrid[r][4].isOccupied, isFalse);
      }
      expect(result.updatedGrid[0][1].isOccupied, isTrue);
      expect(result.updatedGrid[4][2].isOccupied, isTrue);
    });

    test('detects intersecting row and column simultaneously before clearing', () {
      final occupied = <(int, int)>{
        for (var c = 0; c < GameConstants.gridColumns; c++) (2, c),
        for (var r = 0; r < GameConstants.gridRows; r++) (r, 3),
        (5, 5),
      };
      final grid = _gridWithOccupied(occupied);

      final result = service.clearCompletedLines(grid);

      expect(result.completedRows, [2]);
      expect(result.completedColumns, [3]);
      expect(result.completedRowCount, 1);
      expect(result.completedColumnCount, 1);
      expect(result.totalClearedLines, 2);

      for (var c = 0; c < GameConstants.gridColumns; c++) {
        expect(result.updatedGrid[2][c].isOccupied, isFalse);
      }
      for (var r = 0; r < GameConstants.gridRows; r++) {
        expect(result.updatedGrid[r][3].isOccupied, isFalse);
      }
      expect(result.updatedGrid[5][5].isOccupied, isTrue);
    });

    test('clears multiple rows and columns simultaneously', () {
      final occupied = <(int, int)>{
        for (var c = 0; c < GameConstants.gridColumns; c++) (0, c),
        for (var c = 0; c < GameConstants.gridColumns; c++) (5, c),
        for (var r = 0; r < GameConstants.gridRows; r++) (r, 1),
        for (var r = 0; r < GameConstants.gridRows; r++) (r, 4),
        (3, 3),
      };
      final grid = _gridWithOccupied(occupied);

      final result = service.clearCompletedLines(grid);

      expect(result.completedRows, [0, 5]);
      expect(result.completedColumns, [1, 4]);
      expect(result.totalClearedLines, 4);
      expect(result.updatedGrid[3][3].isOccupied, isTrue);
    });
  });
}
