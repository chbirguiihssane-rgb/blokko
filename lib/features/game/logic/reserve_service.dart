import '../../../core/constants/game_constants.dart';
import '../models/game_piece.dart';
import 'piece_generator.dart';

/// Manages the three-slot piece reserve lifecycle without Flutter dependencies.
class ReserveService {
  ReserveService({PieceGenerator? pieceGenerator})
      : _pieceGenerator = pieceGenerator ?? PieceGenerator();

  final PieceGenerator _pieceGenerator;

  /// Generates an initial reserve of three random pieces.
  List<GamePiece?> createInitialReserve() {
    return List<GamePiece?>.unmodifiable(
      _pieceGenerator.generateRandomPieces(GameConstants.reserveSize),
    );
  }

  /// Removes only the piece at [index], preserving all other slots and order.
  List<GamePiece?> removeUsedPiece({
    required List<GamePiece?> reserve,
    required int index,
  }) {
    RangeError.checkValidIndex(index, reserve, 'index');

    final updated = List<GamePiece?>.from(reserve);
    updated[index] = null;
    return List<GamePiece?>.unmodifiable(updated);
  }

  /// Returns `true` when all slots in [reserve] are empty (`null`).
  bool isEmpty(List<GamePiece?> reserve) {
    return reserve.every((piece) => piece == null);
  }

  /// Refills [reserve] with three new random pieces only if [reserve] is empty.
  List<GamePiece?> refillIfEmpty(List<GamePiece?> reserve) {
    if (!isEmpty(reserve)) {
      return reserve;
    }
    return createInitialReserve();
  }

  /// Returns all remaining non-null pieces in slot order.
  List<GamePiece> getAvailablePieces(List<GamePiece?> reserve) {
    return List<GamePiece>.unmodifiable(reserve.whereType<GamePiece>());
  }
}
