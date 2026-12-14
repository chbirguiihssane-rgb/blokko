import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/game_constants.dart';
import '../models/grid_cell.dart';
import 'grid_cell_widget.dart';

/// Displays the centered 6 x 6 square game grid framed in royal gold.
class GameGrid extends StatelessWidget {
  const GameGrid({
    super.key,
    required this.grid,
    this.onCellTap,
  });

  final List<List<GridCell>> grid;
  final void Function(int row, int col)? onCellTap;

  @override
  Widget build(BuildContext context) {
    const gridSize = GameConstants.gridSize;

    return AspectRatio(
      aspectRatio: 1,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.gridPadding),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.marbleSurface, AppColors.marbleCard],
          ),
          borderRadius: BorderRadius.circular(AppDimensions.gridRadius),
          border: Border.all(
            color: AppColors.primaryGold,
            width: AppDimensions.goldBorderWidth,
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.goldShadow,
              blurRadius: 14,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: GridView.builder(
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: gridSize * gridSize,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: gridSize,
            crossAxisSpacing: AppDimensions.gridSpacing,
            mainAxisSpacing: AppDimensions.gridSpacing,
            childAspectRatio: 1,
          ),
          itemBuilder: (context, index) {
            final row = index ~/ gridSize;
            final col = index % gridSize;
            final cell = grid[row][col];

            return GridCellWidget(
              cell: cell,
              onTap: onCellTap == null ? null : () => onCellTap!(row, col),
            );
          },
        ),
      ),
    );
  }
}
