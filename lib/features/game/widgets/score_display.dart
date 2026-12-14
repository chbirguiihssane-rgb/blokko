import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/game_constants.dart';

/// Displays the current player score in a luxury marble-and-gold badge.
class ScoreDisplay extends StatelessWidget {
  const ScoreDisplay({
    super.key,
    required this.score,
  });

  final int score;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.marbleSurface, AppColors.marbleCard],
        ),
        borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
        border: Border.all(
          color: AppColors.primaryGold,
          width: AppDimensions.goldBorderWidth,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.goldShadow,
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform.rotate(
            angle: 0.785398,
            child: Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.emeraldLight, AppColors.emeraldGreen],
                ),
                border: Border.all(color: AppColors.darkGold, width: 0.9),
              ),
            ),
          ),
          const SizedBox(width: 9),
          Text(
            '${GameConstants.scoreLabel} : ',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.darkText,
                  fontWeight: FontWeight.w600,
                ),
          ),
          Text(
            '$score',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: AppColors.darkGold,
                ),
          ),
        ],
      ),
    );
  }
}
