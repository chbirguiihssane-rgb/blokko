import '../../../core/constants/game_constants.dart';

/// Immutable representation of a single cell on the 6 x 6 game grid.
///
/// `isOccupied == false` means empty; `isOccupied == true` means occupied.
class GridCell {
  const GridCell({
    required this.row,
    required this.col,
    this.isOccupied = false,
  })  : assert(row >= 0 && row < GameConstants.gridRows),
        assert(col >= 0 && col < GameConstants.gridColumns);

  /// Creates an empty cell at ([row], [col]).
  const GridCell.empty({
    required this.row,
    required this.col,
  })  : isOccupied = false,
        assert(row >= 0 && row < GameConstants.gridRows),
        assert(col >= 0 && col < GameConstants.gridColumns);

  final int row;
  final int col;
  final bool isOccupied;

  /// Creates an empty 6 x 6 grid (36 cells) with all cells unoccupied.
  static List<List<GridCell>> createEmptyGrid() {
    return List<List<GridCell>>.unmodifiable(
      List<List<GridCell>>.generate(
        GameConstants.gridRows,
        (row) => List<GridCell>.unmodifiable(
          List<GridCell>.generate(
            GameConstants.gridColumns,
            (col) => GridCell.empty(row: row, col: col),
          ),
        ),
      ),
    );
  }

  /// Converts a [GridCell] matrix into a 6 x 6 Boolean matrix (`false` = empty, `true` = occupied).
  static List<List<bool>> toBooleanGrid(List<List<GridCell>> grid) {
    return grid
        .map((row) => row.map((cell) => cell.isOccupied).toList(growable: false))
        .toList(growable: false);
  }

  /// Returns an occupied copy of this cell.
  GridCell occupy() => copyWith(isOccupied: true);

  /// Returns an empty copy of this cell.
  GridCell clear() => copyWith(isOccupied: false);

  /// Returns a copy of this cell with updated occupancy.
  GridCell copyWith({bool? isOccupied}) {
    return GridCell(
      row: row,
      col: col,
      isOccupied: isOccupied ?? this.isOccupied,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GridCell &&
        other.row == row &&
        other.col == col &&
        other.isOccupied == isOccupied;
  }

  @override
  int get hashCode => Object.hash(row, col, isOccupied);

  @override
  String toString() => 'GridCell(row: $row, col: $col, occupied: $isOccupied)';
}
