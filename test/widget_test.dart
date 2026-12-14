import 'package:exam_fluter_final/app/app.dart';
import 'package:exam_fluter_final/core/constants/game_constants.dart';
import 'package:exam_fluter_final/features/game/logic/game_controller.dart';
import 'package:exam_fluter_final/features/game/models/game_piece.dart';
import 'package:exam_fluter_final/features/game/models/game_state.dart';
import 'package:exam_fluter_final/features/game/models/grid_cell.dart';
import 'package:exam_fluter_final/features/game/screens/game_over_screen.dart';
import 'package:exam_fluter_final/features/game/screens/game_screen.dart';
import 'package:exam_fluter_final/features/game/widgets/grid_cell_widget.dart';
import 'package:exam_fluter_final/features/game/widgets/piece_widget.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('HomeScreen displays BLOKOO identity and navigates to GameScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BlokooApp());

    expect(find.text('Puzzle Royal 6 × 6'), findsOneWidget);
    expect(find.text('JOUER'), findsOneWidget);
    expect(find.byType(PieceWidget), findsNWidgets(5));

    await tester.tap(find.text('JOUER'));
    await tester.pumpAndSettle();

    expect(find.text(GameConstants.appTitle), findsOneWidget);
    expect(find.text(GameConstants.newGameLabel), findsOneWidget);
    expect(find.text(GameConstants.reserveTitle), findsOneWidget);
    expect(find.text('0'), findsOneWidget);
    expect(find.byType(GridCellWidget), findsNWidgets(36));
    expect(find.byType(PieceWidget), findsNWidgets(3));
  });

  testWidgets('HomeScreen fits small portrait Android screen without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const BlokooApp());
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('JOUER'), findsOneWidget);
  });

  testWidgets('Player can select a piece and place it on the grid', (
    WidgetTester tester,
  ) async {
    final controller = GameController(
      initialState: GameState.initial(
        reserve: const [GamePiece.single, GamePiece.duo, GamePiece.bar],
      ),
    );

    await tester.pumpWidget(
      MaterialApp(home: GameScreen(controller: controller)),
    );

    // Tap grid without selection -> error message shown.
    await tester.tap(find.byType(GridCellWidget).first);
    await tester.pump();
    expect(find.text(GameConstants.selectPieceFirstMessage), findsOneWidget);

    // Select first piece (Single) and place it at (0, 0).
    await tester.tap(find.byType(PieceWidget).first);
    await tester.pump();
    await tester.tap(find.byType(GridCellWidget).first);
    await tester.pump();

    expect(find.text(GameConstants.piecePlacedMessage), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('GameScreen fits small portrait Android screen without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: GameScreen()),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(GridCellWidget), findsNWidgets(36));
    expect(find.byType(PieceWidget), findsNWidgets(3));
  });

  testWidgets('Game Over opens score page and Nouvelle partie restarts game', (
    WidgetTester tester,
  ) async {
    final checkerboard = List<List<GridCell>>.generate(
      GameConstants.gridRows,
      (r) => List<GridCell>.generate(
        GameConstants.gridColumns,
        (c) => GridCell(row: r, col: c, isOccupied: (r + c).isEven),
      ),
    );

    final controller = GameController(
      initialState: GameState.initial(
        reserve: const [GamePiece.single, GamePiece.square, null],
      ).copyWith(grid: checkerboard, score: 20),
    );

    await tester.pumpWidget(
      MaterialApp(home: GameScreen(controller: controller)),
    );

    // Place Single at (0, 1) -> triggers Game Over page with final score 21.
    await tester.tap(find.byType(PieceWidget).first);
    await tester.pump();
    await tester.tap(find.byType(GridCellWidget).at(1));
    await tester.pumpAndSettle();

    expect(find.byType(GameOverScreen), findsOneWidget);
    expect(find.text('PARTIE TERMINÉE'), findsOneWidget);
    expect(find.text('SCORE FINAL'), findsOneWidget);
    expect(find.text('21'), findsOneWidget);

    // Tap "Voir la grille" to verify the blocked board message is preserved.
    await tester.tap(find.text('Voir la grille'));
    await tester.pumpAndSettle();
    expect(
      find.text('${GameConstants.gameOverMessage} — Score final : 21'),
      findsOneWidget,
    );

    // Restart via Nouvelle partie button on GameScreen.
    await tester.tap(find.text(GameConstants.newGameLabel));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
    expect(find.text(GameConstants.defaultPromptMessage), findsOneWidget);
  });

  testWidgets('GameOverScreen fits small portrait Android screen without overflow', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        home: GameOverScreen(
          finalScore: 42,
          onHomePressed: () {},
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('42'), findsOneWidget);
    expect(find.text('Accueil'), findsOneWidget);
  });

  testWidgets('Screens render without overflow under compact height, high score, and 1.5x text scale', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(320, 420);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final highScoreController = GameController(
      initialState: GameState.initial(
        reserve: const [GamePiece.single, GamePiece.duo, GamePiece.bar],
      ).copyWith(score: 99999),
    );

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
        child: MaterialApp(home: GameScreen(controller: highScoreController)),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.text('99999'), findsOneWidget);

    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(textScaler: TextScaler.linear(1.5)),
        child: const BlokooApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
