import 'package:exam_fluter_final/features/game/logic/scoring_service.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const service = ScoringService();

  group('ScoringService', () {
    test('awards 1 point per placed cell when no lines are cleared', () {
      expect(
        service.calculatePoints(
          placedCells: 1,
          completedRows: 0,
          completedColumns: 0,
        ),
        1,
      );
      expect(
        service.calculatePoints(
          placedCells: 4,
          completedRows: 0,
          completedColumns: 0,
        ),
        4,
      );
    });

    test('Example A: Duo (2 cells) + 1 completed row awards 7 points', () {
      final points = service.calculatePoints(
        placedCells: 2,
        completedRows: 1,
        completedColumns: 0,
      );
      expect(points, 7);
    });

    test('Example B: Single (1 cell) + 1 row + 1 column awards 11 points', () {
      final points = service.calculatePoints(
        placedCells: 1,
        completedRows: 1,
        completedColumns: 1,
      );
      expect(points, 11);
    });

    test('accumulates updated score without resetting', () {
      final firstTotal = service.calculateUpdatedScore(
        currentScore: 0,
        pointsEarned: 4,
      );
      final secondTotal = service.calculateUpdatedScore(
        currentScore: firstTotal,
        pointsEarned: 11,
      );

      expect(firstTotal, 4);
      expect(secondTotal, 15);
    });

    test('rejects negative arguments', () {
      expect(
        () => service.calculatePoints(
          placedCells: -1,
          completedRows: 0,
          completedColumns: 0,
        ),
        throwsRangeError,
      );
      expect(
        () => service.calculateUpdatedScore(
          currentScore: -1,
          pointsEarned: 5,
        ),
        throwsRangeError,
      );
    });
  });
}
