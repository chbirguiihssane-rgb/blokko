import 'grid_cell.dart';

/// Immutable outcome of detecting and clearing completed rows and columns.
class LineClearResult {
  LineClearResult({
    required List<List<GridCell>> updatedGrid,
    required List<int> completedRows,
    required List<int> completedColumns,
  })  : updatedGrid = List<List<GridCell>>.unmodifiable(
          updatedGrid.map((row) => List<GridCell>.unmodifiable(row)),
        ),
        completedRows = List<int>.unmodifiable(completedRows),
        completedColumns = List<int>.unmodifiable(completedColumns);

  final List<List<GridCell>> updatedGrid;
  final List<int> completedRows;
  final List<int> completedColumns;

  /// Number of completed rows cleared.
  int get completedRowCount => completedRows.length;

  /// Number of completed columns cleared.
  int get completedColumnCount => completedColumns.length;

  /// Total number of cleared lines (rows + columns).
  int get totalClearedLines => completedRowCount + completedColumnCount;
}
