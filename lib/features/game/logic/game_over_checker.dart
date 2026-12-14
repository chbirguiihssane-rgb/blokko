import '../../../core/constants/game_constants.dart';
import '../models/game_piece.dart';
import '../models/grid_cell.dart';
import 'placement_validator.dart';

/// Determines whether at least one available reserve piece can still be placed.
class GameOverChecker {
  const GameOverChecker({
    this.validator = const PlacementValidator(),
  });

  final PlacementValidator validator;

  /// Returns `true` if at least one non-null piece in [reserve] has at least
  /// one valid anchor placement anywhere on [grid].
  bool hasAnyValidMove({
    required List<List<GridCell>> grid,
    required List<GamePiece?> reserve,
  }) {
    for (final piece in reserve) {
      if (piece == null) {
        continue;
      }

      for (var row = 0; row < GameConstants.gridRows; row++) {
        for (var col = 0; col < GameConstants.gridColumns; col++) {
          if (validator.canPlacePiece(
            grid: grid,
            piece: piece,
            anchorRow: row,
            anchorCol: col,
          )) {
            return true;
          }
        }
      }
    }

    return false;
  }

  /// Returns `true` when no remaining piece in [reserve] can be placed on [grid].
  bool isGameOver({
    required List<List<GridCell>> grid,
    required List<GamePiece?> reserve,
  }) {
    return !hasAnyValidMove(grid: grid, reserve: reserve);
  }
}
