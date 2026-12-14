import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/game_constants.dart';

/// Luxury metallic gold rounded button that triggers a new game.
class RestartButton extends StatelessWidget {
  const RestartButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppColors.lightGold,
            AppColors.primaryGold,
            AppColors.darkGold,
          ],
        ),
        borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
        border: Border.all(
          color: AppColors.darkGold,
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
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.refresh_rounded,
                  size: 18,
                  color: AppColors.darkText,
                ),
                const SizedBox(width: 6),
                Text(
                  GameConstants.newGameLabel,
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.darkText,
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
