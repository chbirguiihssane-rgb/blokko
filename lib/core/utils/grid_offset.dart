/// Immutable (row, col) coordinate or relative cell offset on the 6 x 6 grid.
class GridOffset {
  const GridOffset(this.row, this.col);

  final int row;
  final int col;

  /// Translates this offset by [other].
  GridOffset operator +(GridOffset other) {
    return GridOffset(row + other.row, col + other.col);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is GridOffset && other.row == row && other.col == col;
  }

  @override
  int get hashCode => Object.hash(row, col);

  @override
  String toString() => 'GridOffset($row, $col)';
}
