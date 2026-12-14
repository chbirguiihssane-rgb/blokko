import '../../../core/constants/game_constants.dart';
import '../models/grid_cell.dart';
import '../models/line_clear_result.dart';

/// Detects and clears all complete rows and columns simultaneously on the 6 x 6 grid.
class LineClearService {
  const LineClearService();

  /// Returns the indices of all rows where every cell is occupied.
  List<int> findCompletedRows(List<List<GridCell>> grid) {
    final completed = <int>[];

    for (var row = 0; row < grid.length; row++) {
      final isFull = grid[row].length == GameConstants.gridColumns &&
          grid[row].every((cell) => cell.isOccupied);
      if (isFull) {
        completed.add(row);
      }
    }

    return List<int>.unmodifiable(completed);
  }

  /// Returns the indices of all columns where every cell is occupied.
  List<int> findCompletedColumns(List<List<GridCell>> grid) {
    if (grid.length != GameConstants.gridRows) {
      return const [];
    }

    final completed = <int>[];

    for (var col = 0; col < GameConstants.gridColumns; col++) {
      var isFull = true;
      for (var row = 0; row < GameConstants.gridRows; row++) {
        if (!grid[row][col].isOccupied) {
          isFull = false;
          break;
        }
      }
      if (isFull) {
        completed.add(col);
      }
    }

    return List<int>.unmodifiable(completed);
  }

  /// Detects all full rows and columns on the same post-placement [grid],
  /// then clears them simultaneously without shifting other blocks.
  LineClearResult clearCompletedLines(List<List<GridCell>> grid) {
    final completedRows = findCompletedRows(grid);
    final completedColumns = findCompletedColumns(grid);

    if (completedRows.isEmpty && completedColumns.isEmpty) {
      return LineClearResult(
        updatedGrid: grid,
        completedRows: const [],
        completedColumns: const [],
      );
    }

    final rowSet = completedRows.toSet();
    final colSet = completedColumns.toSet();

    final updatedGrid = List<List<GridCell>>.generate(
      grid.length,
      (row) => List<GridCell>.generate(
        grid[row].length,
        (col) {
          final cell = grid[row][col];
          final shouldClear = rowSet.contains(row) || colSet.contains(col);
          return shouldClear ? cell.clear() : cell;
        },
      ),
    );

    return LineClearResult(
      updatedGrid: updatedGrid,
      completedRows: completedRows,
      completedColumns: completedColumns,
    );
  }
}
