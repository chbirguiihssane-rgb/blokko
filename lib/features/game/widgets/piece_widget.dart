import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/utils/grid_offset.dart';
import '../models/game_piece.dart';

/// Displays an individual piece container inside the reserve.
///
/// Highlights with a stronger royal gold border and glow when [isSelected] is true.
class PieceWidget extends StatelessWidget {
  const PieceWidget({
    super.key,
    required this.piece,
    required this.isSelected,
    this.onTap,
  });

  final GamePiece? piece;
  final bool isSelected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final activePiece = piece;

    return GestureDetector(
      onTap: activePiece == null ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          gradient: isSelected
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.champagneTint, AppColors.lightEmerald],
                )
              : const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.marbleSurface, AppColors.emptyGrid],
                ),
          borderRadius: BorderRadius.circular(AppDimensions.pieceSlotRadius),
          border: Border.all(
            color: isSelected ? AppColors.darkGold : AppColors.gridBorder,
            width: isSelected
                ? AppDimensions.selectedGoldBorderWidth
                : AppDimensions.thinBorderWidth,
          ),
          boxShadow: isSelected
              ? const [
                  BoxShadow(
                    color: AppColors.goldGlow,
                    blurRadius: 12,
                    spreadRadius: 1,
                    offset: Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Center(
          child: activePiece == null
              ? const SizedBox.shrink()
              : FittedBox(
                  fit: BoxFit.scaleDown,
                  child: _PieceShapePreview(
                    piece: activePiece,
                    showAnchorHint: isSelected,
                  ),
                ),
        ),
      ),
    );
  }
}

class _PieceShapePreview extends StatelessWidget {
  const _PieceShapePreview({
    required this.piece,
    required this.showAnchorHint,
  });

  final GamePiece piece;
  final bool showAnchorHint;

  @override
  Widget build(BuildContext context) {
    final occupied = piece.offsets.toSet();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(piece.rows, (row) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(piece.cols, (col) {
            final hasBlock = occupied.contains(GridOffset(row, col));
            final isAnchor = showAnchorHint && row == 0 && col == 0 && hasBlock;
            return Container(
              width: AppDimensions.previewCellSize,
              height: AppDimensions.previewCellSize,
              margin: const EdgeInsets.all(AppDimensions.previewCellSpacing / 2),
              decoration: hasBlock
                  ? BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          AppColors.emeraldLight,
                          AppColors.emeraldGreen,
                          AppColors.emeraldDark,
                        ],
                      ),
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(
                        color: AppColors.primaryGold,
                        width: 1.1,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: AppColors.emeraldShadow,
                          blurRadius: 2,
                          offset: Offset(0, 1),
                        ),
                      ],
                    )
                  : null,
              child: isAnchor
                  ? Center(
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.lightGold,
                        ),
                      ),
                    )
                  : null,
            );
          }),
        );
      }),
    );
  }
}
