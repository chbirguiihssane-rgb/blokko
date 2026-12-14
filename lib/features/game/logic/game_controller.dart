import '../../../core/constants/game_constants.dart';
import '../models/game_state.dart';
import 'game_over_checker.dart';
import 'line_clear_service.dart';
import 'piece_generator.dart';
import 'piece_placement_service.dart';
import 'piece_selection_service.dart';
import 'placement_validator.dart';
import 'reserve_service.dart';
import 'scoring_service.dart';

/// Coordinates gameplay transitions between [GameState] and domain services.
class GameController {
  GameController({
    GameState? initialState,
    PieceSelectionService? selectionService,
    PlacementValidator? placementValidator,
    PiecePlacementService? piecePlacementService,
    LineClearService? lineClearService,
    ScoringService? scoringService,
    PieceGenerator? pieceGenerator,
    ReserveService? reserveService,
    GameOverChecker? gameOverChecker,
  })  : _selectionService = selectionService ?? const PieceSelectionService(),
        _placementValidator = placementValidator ?? const PlacementValidator(),
        _piecePlacementService = piecePlacementService ??
            PiecePlacementService(
              validator: placementValidator ?? const PlacementValidator(),
            ),
        _lineClearService = lineClearService ?? const LineClearService(),
        _scoringService = scoringService ?? const ScoringService(),
        _reserveService = reserveService ??
            ReserveService(
              pieceGenerator: pieceGenerator ?? PieceGenerator(),
            ),
        _gameOverChecker = gameOverChecker ??
            GameOverChecker(
              validator: placementValidator ?? const PlacementValidator(),
            ) {
    _state = initialState ??
        GameState.initial(reserve: _reserveService.createInitialReserve());
  }

  final PieceSelectionService _selectionService;
  final PlacementValidator _placementValidator;
  final PiecePlacementService _piecePlacementService;
  final LineClearService _lineClearService;
  final ScoringService _scoringService;
  final ReserveService _reserveService;
  final GameOverChecker _gameOverChecker;

  late GameState _state;

  /// Current immutable game state rendered by the UI.
  GameState get state => _state;

  /// Starts or resets a game session with a fresh grid, score 0, and 3 pieces.
  void startNewGame() {
    _state = GameState.initial(reserve: _reserveService.createInitialReserve());
  }

  /// Selects a piece from the reserve by slot [index] (0..2).
  void selectPiece(int index) {
    if (_state.isGameOver ||
        !_selectionService.isValidSelectionIndex(
          reserve: _state.reserve,
          index: index,
        )) {
      return;
    }

    final nextIndex = _selectionService.selectPiece(
      reserve: _state.reserve,
      index: index,
      currentSelectedIndex: _state.selectedPieceIndex,
    );
    if (nextIndex == null) {
      return;
    }

    final selectedPiece = _state.reserve[nextIndex];
    if (selectedPiece == null) {
      return;
    }

    _state = _state.copyWith(
      selectedPieceIndex: nextIndex,
      message: 'Pièce « ${selectedPiece.label} » sélectionnée. '
          'Touchez la case haut-gauche.',
      isErrorMessage: false,
    );
  }

  /// Clears the currently selected piece.
  void clearSelection() {
    if (_state.isGameOver) {
      return;
    }

    _state = _state.copyWith(
      selectedPieceIndex: _selectionService.clearSelection(),
      clearSelectedPiece: true,
      message: GameConstants.defaultPromptMessage,
      isErrorMessage: false,
    );
  }

  /// Handles a tap on the 6 x 6 grid at ([row], [col]).
  void handleGridTap(int row, int col) {
    if (_state.isGameOver) {
      return;
    }

    final selectedIndex = _state.selectedPieceIndex;
    final selectedPiece = _state.selectedPiece;

    if (selectedIndex == null || selectedPiece == null) {
      _state = _state.copyWith(
        message: GameConstants.selectPieceFirstMessage,
        isErrorMessage: true,
      );
      return;
    }

    // STEP 1: Validate the placement.
    final failureReason = _placementValidator.findPlacementFailure(
      grid: _state.grid,
      piece: selectedPiece,
      anchorRow: row,
      anchorCol: col,
    );

    if (failureReason != null) {
      final failureMessage = switch (failureReason) {
        PlacementFailureReason.outOfBounds =>
          GameConstants.outOfBoundsPlacementMessage,
        PlacementFailureReason.occupied =>
          GameConstants.occupiedPlacementMessage,
        PlacementFailureReason.invalidGrid =>
          GameConstants.invalidPlacementMessage,
      };

      _state = _state.copyWith(
        selectedPieceIndex: _selectionService.preserveSelection(selectedIndex),
        message: failureMessage,
        isErrorMessage: true,
      );
      return;
    }

    // STEP 2: Place the selected piece onto the grid.
    final placedGrid = _piecePlacementService.placePiece(
      grid: _state.grid,
      piece: selectedPiece,
      anchorRow: row,
      anchorCol: col,
    );

    // STEP 3: Detect and clear all completed rows and columns simultaneously.
    final clearResult = _lineClearService.clearCompletedLines(placedGrid);

    // STEP 4: Calculate and update the score.
    final pointsEarned = _scoringService.calculatePoints(
      placedCells: selectedPiece.cellCount,
      completedRows: clearResult.completedRowCount,
      completedColumns: clearResult.completedColumnCount,
    );
    final updatedScore = _scoringService.calculateUpdatedScore(
      currentScore: _state.score,
      pointsEarned: pointsEarned,
    );

    // STEP 5: Remove only the used piece from the reserve.
    final reserveAfterRemoval = _reserveService.removeUsedPiece(
      reserve: _state.reserve,
      index: selectedIndex,
    );

    // STEP 6: Refill the reserve with three new pieces if it became empty.
    final nextReserve = _reserveService.refillIfEmpty(reserveAfterRemoval);

    // STEP 7: Check whether any remaining piece can still be placed.
    final isGameOver = _gameOverChecker.isGameOver(
      grid: clearResult.updatedGrid,
      reserve: nextReserve,
    );

    final statusMessage = isGameOver
        ? GameConstants.gameOverMessage
        : clearResult.totalClearedLines > 0
            ? '${GameConstants.piecePlacedMessage} (+$pointsEarned pts)'
            : GameConstants.piecePlacedMessage;

    // STEP 8: Update state cleanly, preserving grid/score/reserve on Game Over.
    _state = _state.copyWith(
      grid: clearResult.updatedGrid,
      score: updatedScore,
      reserve: nextReserve,
      selectedPieceIndex: _selectionService.clearSelection(),
      clearSelectedPiece: true,
      message: statusMessage,
      isErrorMessage: isGameOver,
      isGameOver: isGameOver,
    );
  }
}
