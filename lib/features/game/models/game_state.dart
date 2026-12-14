import '../../../core/constants/game_constants.dart';
import 'game_piece.dart';
import 'grid_cell.dart';

/// Immutable snapshot of the complete BLOKOO game state.
class GameState {
  GameState({
    required List<List<GridCell>> grid,
    required this.score,
    required List<GamePiece?> reserve,
    required this.selectedPieceIndex,
    required this.message,
    required this.isErrorMessage,
    required this.isGameOver,
  })  : assert(grid.length == GameConstants.gridRows),
        assert(
          grid.every((row) => row.length == GameConstants.gridColumns),
        ),
        assert(score >= 0),
        assert(reserve.length == GameConstants.reserveSize),
        assert(
          selectedPieceIndex == null ||
              (selectedPieceIndex >= 0 && selectedPieceIndex < reserve.length),
        ),
        grid = List<List<GridCell>>.unmodifiable(
          grid.map((row) => List<GridCell>.unmodifiable(row)),
        ),
        reserve = List<GamePiece?>.unmodifiable(reserve);

  final List<List<GridCell>> grid;
  final int score;
  final List<GamePiece?> reserve;
  final int? selectedPieceIndex;
  final String message;
  final bool isErrorMessage;
  final bool isGameOver;

  /// Currently selected piece in [reserve], or `null` if none is selected.
  GamePiece? get selectedPiece {
    final index = selectedPieceIndex;
    if (index == null || index < 0 || index >= reserve.length) {
      return null;
    }
    return reserve[index];
  }

  /// Number of non-null pieces remaining in [reserve].
  int get availablePieceCount => reserve.whereType<GamePiece>().length;

  /// Returns `true` when all three reserve slots are empty.
  bool get isReserveEmpty => availablePieceCount == 0;

  /// Exposes the final score once the game is over, or `null` while active.
  int? get finalScore => isGameOver ? score : null;

  /// Creates a fresh initial game state: empty 6 x 6 grid, score 0,
  /// three available pieces, no selection, and game over disabled.
  factory GameState.initial({List<GamePiece?>? reserve}) {
    final initialReserve = reserve ??
        const <GamePiece?>[
          GamePiece.single,
          GamePiece.duo,
          GamePiece.bar,
        ];

    if (initialReserve.length != GameConstants.reserveSize) {
      throw ArgumentError.value(
        initialReserve.length,
        'reserve',
        'Reserve must contain exactly ${GameConstants.reserveSize} slots.',
      );
    }

    return GameState(
      grid: GridCell.createEmptyGrid(),
      score: GameConstants.initialScore,
      reserve: initialReserve,
      selectedPieceIndex: null,
      message: GameConstants.defaultPromptMessage,
      isErrorMessage: false,
      isGameOver: false,
    );
  }

  /// Returns a copy of this state with only the provided fields updated.
  GameState copyWith({
    List<List<GridCell>>? grid,
    int? score,
    List<GamePiece?>? reserve,
    int? selectedPieceIndex,
    bool clearSelectedPiece = false,
    String? message,
    bool? isErrorMessage,
    bool? isGameOver,
  }) {
    return GameState(
      grid: grid ?? this.grid,
      score: score ?? this.score,
      reserve: reserve ?? this.reserve,
      selectedPieceIndex: clearSelectedPiece
          ? null
          : (selectedPieceIndex ?? this.selectedPieceIndex),
      message: message ?? this.message,
      isErrorMessage: isErrorMessage ?? this.isErrorMessage,
      isGameOver: isGameOver ?? this.isGameOver,
    );
  }
}
