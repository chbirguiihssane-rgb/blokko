import 'dart:math';

import 'package:exam_fluter_final/features/game/logic/piece_generator.dart';
import 'package:exam_fluter_final/features/game/models/game_piece.dart';
import 'package:flutter_test/flutter_test.dart';

class _SequenceRandom implements Random {
  _SequenceRandom(this.values);

  final List<int> values;
  int _index = 0;

  @override
  int nextInt(int max) {
    final value = values[_index % values.length];
    _index++;
    return value % max;
  }

  @override
  bool nextBool() => false;

  @override
  double nextDouble() => 0.0;
}

void main() {
  group('PieceGenerator', () {
    test('generates only the five official piece shapes', () {
      final generator = PieceGenerator(random: Random(42));
      final pieces = generator.generateRandomPieces(100);

      expect(pieces.length, 100);
      for (final piece in pieces) {
        expect(PieceShape.values.contains(piece.shape), isTrue);
        expect(piece.offsets, equals(GamePiece.fromShape(piece.shape).offsets));
      }
    });

    test('produces reproducible results with injected Random seed', () {
      final first = PieceGenerator(random: Random(1234)).generateRandomPieces(3);
      final second =
          PieceGenerator(random: Random(1234)).generateRandomPieces(3);

      expect(first, equals(second));
    });

    test('allows repeated shapes in the same batch (independent draws)', () {
      final generator = PieceGenerator(random: _SequenceRandom([0, 0, 0]));
      final batch = generator.generateRandomPieces(3);

      expect(
        batch,
        equals([GamePiece.single, GamePiece.single, GamePiece.single]),
      );
    });

    test('covers all five shapes roughly uniformly over many draws', () {
      final generator = PieceGenerator(random: Random(7));
      final counts = <PieceShape, int>{
        for (final shape in PieceShape.values) shape: 0,
      };

      for (var i = 0; i < 5000; i++) {
        final piece = generator.generateRandomPiece();
        counts[piece.shape] = counts[piece.shape]! + 1;
      }

      for (final shape in PieceShape.values) {
        // Expected 1000 out of 5000 (20%); check comfortable statistical bounds.
        expect(counts[shape]!, greaterThan(850));
        expect(counts[shape]!, lessThan(1150));
      }
    });
  });
}
