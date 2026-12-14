import '../../../core/constants/game_constants.dart';
import '../models/game_piece.dart';
import '../models/grid_cell.dart';

/// Reason why a piece cannot be placed at a given anchor cell.
enum PlacementFailureReason {
  invalidGrid,
  outOfBounds,
  occupied,
}

/// Validates whether a [GamePiece] can be placed at a given anchor cell.
class PlacementValidator {
  const PlacementValidator();

  /// Returns `null` when [piece] can be placed at ([anchorRow], [anchorCol]),
  /// or returns the specific [PlacementFailureReason] when placement fails.
  PlacementFailureReason? findPlacementFailure({
    required List<List<GridCell>> grid,
    required GamePiece piece,
    required int anchorRow,
    required int anchorCol,
  }) {
    if (grid.length != GameConstants.gridRows) {
      return PlacementFailureReason.invalidGrid;
    }

    for (final offset in piece.offsets) {
      final targetRow = anchorRow + offset.row;
      final targetCol = anchorCol + offset.col;

      if (targetRow < 0 ||
          targetRow >= GameConstants.gridRows ||
          targetCol < 0 ||
          targetCol >= GameConstants.gridColumns) {
        return PlacementFailureReason.outOfBounds;
      }

      if (grid[targetRow].length != GameConstants.gridColumns) {
        return PlacementFailureReason.invalidGrid;
      }

      if (grid[targetRow][targetCol].isOccupied) {
        return PlacementFailureReason.occupied;
      }
    }

    return null;
  }

  /// Returns `true` if every occupied cell of [piece] anchored at
  /// ([anchorRow], [anchorCol]) lies within the 6 x 6 [grid] and is empty.
  bool canPlacePiece({
    required List<List<GridCell>> grid,
    required GamePiece piece,
    required int anchorRow,
    required int anchorCol,
  }) {
    return findPlacementFailure(
          grid: grid,
          piece: piece,
          anchorRow: anchorRow,
          anchorCol: anchorCol,
        ) ==
        null;
  }
}
