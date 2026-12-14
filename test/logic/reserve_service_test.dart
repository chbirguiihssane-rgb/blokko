import 'dart:math';

import 'package:exam_fluter_final/features/game/logic/piece_generator.dart';
import 'package:exam_fluter_final/features/game/logic/reserve_service.dart';
import 'package:exam_fluter_final/features/game/models/game_piece.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ReserveService', () {
    test('createInitialReserve creates exactly three non-null pieces', () {
      final service = ReserveService(
        pieceGenerator: PieceGenerator(random: Random(99)),
      );

      final reserve = service.createInitialReserve();

      expect(reserve.length, 3);
      expect(service.getAvailablePieces(reserve).length, 3);
      expect(service.isEmpty(reserve), isFalse);
    });

    test('removeUsedPiece removes only the specified slot and keeps order', () {
      final service = ReserveService();
      final initial = <GamePiece?>[
        GamePiece.single,
        GamePiece.duo,
        GamePiece.angle,
      ];

      final afterRemove = service.removeUsedPiece(reserve: initial, index: 1);

      expect(afterRemove[0], GamePiece.single);
      expect(afterRemove[1], isNull);
      expect(afterRemove[2], GamePiece.angle);
      expect(service.getAvailablePieces(afterRemove), [
        GamePiece.single,
        GamePiece.angle,
      ]);
    });

    test('refillIfEmpty does not refill when pieces remain', () {
      final service = ReserveService(
        pieceGenerator: PieceGenerator(random: Random(5)),
      );
      final partial = <GamePiece?>[null, GamePiece.duo, null];

      final result = service.refillIfEmpty(partial);

      expect(result, equals(partial));
      expect(service.getAvailablePieces(result), [GamePiece.duo]);
    });

    test('refillIfEmpty generates three new pieces when reserve is empty', () {
      final service = ReserveService(
        pieceGenerator: PieceGenerator(random: Random(5)),
      );
      const emptyReserve = <GamePiece?>[null, null, null];

      final refilled = service.refillIfEmpty(emptyReserve);

      expect(refilled.length, 3);
      expect(service.getAvailablePieces(refilled).length, 3);
      expect(service.isEmpty(refilled), isFalse);
    });
  });
}
