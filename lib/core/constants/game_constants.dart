/// Official BLOKOO gameplay constants aligned with the specification.
abstract final class GameConstants {
  /// Application display title.
  static const String appTitle = 'BLOKOO';

  /// Grid dimensions (6 rows x 6 columns = 36 cells).
  static const int gridRows = 6;
  static const int gridColumns = 6;
  static const int gridSize = gridRows;
  static const int totalGridCells = gridRows * gridColumns;

  /// Initial player score at the start of a game.
  static const int initialScore = 0;

  /// Number of pieces available simultaneously in the reserve.
  static const int reserveSize = 3;
  static const int initialReserveSize = reserveSize;

  /// Number of distinct official piece shapes.
  static const int pieceShapeCount = 5;
  static const int totalOfficialPieceTypes = pieceShapeCount;

  /// Scoring rules from the official specification.
  static const int pointsPerPlacedCell = 1;
  static const int pointsPerClearedRow = 5;
  static const int pointsPerClearedColumn = 5;
  static const int pointsPerClearedLine = pointsPerClearedRow;

  /// Standard UI labels (in French per official specification).
  static const String scoreLabel = 'Score';
  static const String newGameLabel = 'Nouvelle partie';
  static const String reserveTitle = 'Pièces disponibles';
  static const String gameOverMessage = 'Partie terminée';
  static const String defaultPromptMessage =
      'Sélectionnez une pièce puis touchez une case.';
  static const String selectPieceFirstMessage =
      'Veuillez d’abord sélectionner une pièce.';
  static const String invalidPlacementMessage =
      'Pose impossible à cet endroit.';
  static const String outOfBoundsPlacementMessage =
      'Pose impossible : dépasse la grille (touchez le coin haut-gauche).';
  static const String occupiedPlacementMessage =
      'Pose impossible : une case est déjà occupée (ancre haut-gauche).';
  static const String piecePlacedMessage = 'Pièce posée avec succès.';
}
