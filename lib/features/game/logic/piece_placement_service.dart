import '../../../core/utils/grid_offset.dart';
import '../models/game_piece.dart';
import '../models/grid_cell.dart';
import 'placement_validator.dart';

/// Applies accepted piece placements onto an immutable copy of the 6 x 6 grid.
class PiecePlacementService {
  const PiecePlacementService({
    this.validator = const PlacementValidator(),
  });

  final PlacementValidator validator;

  /// Places [piece] anchored at ([anchorRow], [anchorCol]) if valid.
  ///
  /// Returns a new grid with the piece's occupied cells marked occupied, or
  /// returns an unmodified copy of [grid] if the placement is invalid.
  List<List<GridCell>> placePiece({
    required List<List<GridCell>> grid,
    required GamePiece piece,
    required int anchorRow,
    required int anchorCol,
  }) {
    if (!validator.canPlacePiece(
      grid: grid,
      piece: piece,
      anchorRow: anchorRow,
      anchorCol: anchorCol,
    )) {
      return grid;
    }

    final targetCells = piece.offsets
        .map((offset) => GridOffset(anchorRow + offset.row, anchorCol + offset.col))
        .toSet();

    return List<List<GridCell>>.unmodifiable(
      List<List<GridCell>>.generate(
        grid.length,
        (row) => List<GridCell>.unmodifiable(
          List<GridCell>.generate(
            grid[row].length,
            (col) {
              final cell = grid[row][col];
              return targetCells.contains(GridOffset(row, col))
                  ? cell.occupy()
                  : cell;
            },
          ),
        ),
      ),
    );
  }
}
