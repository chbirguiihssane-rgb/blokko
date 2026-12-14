import 'dart:math';

import '../../../core/constants/game_constants.dart';
import '../models/game_piece.dart';

/// Generates random BLOKOO pieces independently from the five official shapes.
class PieceGenerator {
  PieceGenerator({Random? random}) : _random = random ?? Random();

  final Random _random;

  /// Draws a single piece uniformly at random (1/5 probability per shape).
  GamePiece generateRandomPiece() {
    final shapeIndex = _random.nextInt(PieceShape.values.length);
    return GamePiece.fromShape(PieceShape.values[shapeIndex]);
  }

  /// Generates [count] independent random pieces (repeated shapes allowed).
  List<GamePiece> generateRandomPieces([
    int count = GameConstants.reserveSize,
  ]) {
    RangeError.checkNotNegative(count, 'count');

    return List<GamePiece>.unmodifiable(
      List<GamePiece>.generate(count, (_) => generateRandomPiece()),
    );
  }
}
