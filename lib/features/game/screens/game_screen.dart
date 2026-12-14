import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/game_constants.dart';
import '../logic/game_controller.dart';
import '../widgets/game_grid.dart';
import '../widgets/game_header.dart';
import '../widgets/game_message.dart';
import '../widgets/pieces_reserve.dart';
import 'game_over_screen.dart';

/// Single portrait gameplay screen for BLOKOO.
class GameScreen extends StatefulWidget {
  const GameScreen({
    super.key,
    this.controller,
  });

  final GameController? controller;

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  late final GameController _controller;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? GameController();
  }

  void _onRestartPressed() {
    setState(_controller.startNewGame);
  }

  void _onPieceTap(int index) {
    setState(() => _controller.selectPiece(index));
  }

  Future<void> _onGridCellTap(int row, int col) async {
    final wasGameOver = _controller.state.isGameOver;
    setState(() => _controller.handleGridTap(row, col));

    if (!wasGameOver && _controller.state.isGameOver && mounted) {
      final navigator = Navigator.of(context);
      final canReturnHome = navigator.canPop();
      final shouldRestart = await navigator.push<bool>(
        MaterialPageRoute<bool>(
          builder: (_) => GameOverScreen(
            finalScore: _controller.state.score,
            onHomePressed: canReturnHome
                ? () => navigator.popUntil((route) => route.isFirst)
                : null,
          ),
        ),
      );
      if (shouldRestart == true && mounted) {
        setState(_controller.startNewGame);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = _controller.state;
    final isPlacementSuccess = !state.isErrorMessage &&
        state.message.startsWith(GameConstants.piecePlacedMessage);

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.background,
              AppColors.backgroundWarm,
              AppColors.background,
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final reserveHeight = (constraints.maxHeight * 0.14).clamp(
                AppDimensions.minReserveHeight,
                AppDimensions.maxReserveHeight,
              );
              final isCompactHeight = constraints.maxHeight < 480;
              final availableWidth = math.max(
                0.0,
                constraints.maxWidth -
                    (AppDimensions.screenPaddingHorizontal * 2),
              );

              final grid = GameGrid(
                grid: state.grid,
                onCellTap: state.isGameOver ? null : _onGridCellTap,
              );

              final content = Column(
                children: [
                  GameHeader(
                    score: state.score,
                    onRestartPressed: _onRestartPressed,
                  ),
                  const SizedBox(height: AppDimensions.sectionSpacing),
                  if (isCompactHeight)
                    Center(
                      child: SizedBox.square(
                        dimension: math.min(availableWidth, 240.0),
                        child: grid,
                      ),
                    )
                  else
                    Expanded(
                      child: Center(child: grid),
                    ),
                  const SizedBox(height: AppDimensions.sectionSpacing),
                  PiecesReserve(
                    pieces: state.reserve,
                    selectedPieceIndex: state.selectedPieceIndex,
                    height: reserveHeight,
                    onPieceTap: state.isGameOver ? null : _onPieceTap,
                  ),
                  const SizedBox(height: AppDimensions.smallSpacing),
                  GameMessage(
                    message: state.message,
                    isError: state.isErrorMessage,
                    isSuccess: isPlacementSuccess,
                    finalScore: state.finalScore,
                  ),
                ],
              );

              const padding = EdgeInsets.symmetric(
                horizontal: AppDimensions.screenPaddingHorizontal,
                vertical: AppDimensions.screenPaddingVertical,
              );

              if (isCompactHeight) {
                return SingleChildScrollView(
                  padding: padding,
                  child: content,
                );
              }

              return Padding(
                padding: padding,
                child: content,
              );
            },
          ),
        ),
      ),
    );
  }
}
