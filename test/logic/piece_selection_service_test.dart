import 'package:exam_fluter_final/features/game/logic/piece_selection_service.dart';
import 'package:exam_fluter_final/features/game/models/game_piece.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const service = PieceSelectionService();

  group('PieceSelectionService', () {
    final reserve = <GamePiece?>[
      GamePiece.single,
      GamePiece.duo,
      GamePiece.square,
    ];

    test('selects the first piece and does not remove it from reserve', () {
      final selected = service.selectPiece(reserve: reserve, index: 0);

      expect(selected, 0);
      expect(reserve[0], GamePiece.single);
      expect(reserve.whereType<GamePiece>().length, 3);
    });

    test('selects the second piece', () {
      final selected = service.selectPiece(reserve: reserve, index: 1);

      expect(selected, 1);
    });

    test('changes selection when another piece is tapped', () {
      final first = service.selectPiece(reserve: reserve, index: 0);
      final second = service.selectPiece(
        reserve: reserve,
        index: 2,
        currentSelectedIndex: first,
      );

      expect(second, 2);
    });

    test('clears selection', () {
      expect(service.clearSelection(), isNull);
    });

    test('preserves existing selection on invalid or empty slot index', () {
      final reserveWithGap = <GamePiece?>[GamePiece.single, null, GamePiece.bar];

      expect(
        service.selectPiece(
          reserve: reserveWithGap,
          index: -1,
          currentSelectedIndex: 0,
        ),
        0,
      );
      expect(
        service.selectPiece(
          reserve: reserveWithGap,
          index: 3,
          currentSelectedIndex: 0,
        ),
        0,
      );
      expect(
        service.selectPiece(
          reserve: reserveWithGap,
          index: 1,
          currentSelectedIndex: 2,
        ),
        2,
      );
    });
  });
}
