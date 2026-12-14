import '../models/game_piece.dart';

/// Handles piece selection state transitions for the three-slot reserve.
class PieceSelectionService {
  const PieceSelectionService();

  /// Returns `true` when [index] points to an existing non-null piece in [reserve].
  bool isValidSelectionIndex({
    required List<GamePiece?> reserve,
    required int index,
  }) {
    return index >= 0 && index < reserve.length && reserve[index] != null;
  }

  /// Selects the piece at [index] if valid; otherwise preserves [currentSelectedIndex].
  int? selectPiece({
    required List<GamePiece?> reserve,
    required int index,
    int? currentSelectedIndex,
  }) {
    if (!isValidSelectionIndex(reserve: reserve, index: index)) {
      return currentSelectedIndex;
    }
    return index;
  }

  /// Clears the active selection.
  int? clearSelection() => null;

  /// Preserves the current selection after a rejected action.
  int? preserveSelection(int? currentSelectedIndex) => currentSelectedIndex;
}
