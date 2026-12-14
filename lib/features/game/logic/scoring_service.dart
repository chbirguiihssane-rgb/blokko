import '../../../core/constants/game_constants.dart';

/// Computes BLOKOO move and total scores according to the official rules.
class ScoringService {
  const ScoringService();

  /// Calculates points earned for a single accepted placement:
  /// `placedCells * 1 + completedRows * 5 + completedColumns * 5`.
  int calculatePoints({
    required int placedCells,
    required int completedRows,
    required int completedColumns,
  }) {
    RangeError.checkNotNegative(placedCells, 'placedCells');
    RangeError.checkNotNegative(completedRows, 'completedRows');
    RangeError.checkNotNegative(completedColumns, 'completedColumns');

    return (placedCells * GameConstants.pointsPerPlacedCell) +
        (completedRows * GameConstants.pointsPerClearedRow) +
        (completedColumns * GameConstants.pointsPerClearedColumn);
  }

  /// Calculates the updated cumulative score after earning [pointsEarned].
  int calculateUpdatedScore({
    required int currentScore,
    required int pointsEarned,
  }) {
    RangeError.checkNotNegative(currentScore, 'currentScore');
    RangeError.checkNotNegative(pointsEarned, 'pointsEarned');

    return currentScore + pointsEarned;
  }
}
