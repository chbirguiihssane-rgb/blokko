import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../models/grid_cell.dart';

/// Renders a single square cell on the 6 x 6 BLOKOO board.
class GridCellWidget extends StatelessWidget {
  const GridCellWidget({
    super.key,
    required this.cell,
    this.onTap,
  });

  final GridCell cell;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isOccupied = cell.isOccupied;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        decoration: BoxDecoration(
          gradient: isOccupied
              ? const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    AppColors.emeraldLight,
                    AppColors.emeraldGreen,
                    AppColors.emeraldDark,
                  ],
                )
              : null,
          color: isOccupied ? null : AppColors.emptyGrid,
          borderRadius: BorderRadius.circular(AppDimensions.cellRadius),
          border: Border.all(
            color: isOccupied ? AppColors.primaryGold : AppColors.gridBorder,
            width: isOccupied
                ? AppDimensions.goldBorderWidth
                : AppDimensions.thinBorderWidth,
          ),
          boxShadow: isOccupied
              ? const [
                  BoxShadow(
                    color: AppColors.emeraldShadow,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: isOccupied
            ? Align(
                alignment: Alignment.topLeft,
                child: Container(
                  margin: const EdgeInsets.all(3),
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    color: AppColors.lightEmerald.withAlpha(110),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              )
            : null,
      ),
    );
  }
}
