import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';

/// Displays game status, validation warnings, or game-over notices.
class GameMessage extends StatelessWidget {
  const GameMessage({
    super.key,
    required this.message,
    this.isError = false,
    this.isSuccess = false,
    this.finalScore,
  });

  final String message;
  final bool isError;
  final bool isSuccess;
  final int? finalScore;

  @override
  Widget build(BuildContext context) {
    final backgroundColor = isError
        ? AppColors.errorTint
        : isSuccess
            ? AppColors.lightEmerald
            : AppColors.marbleSurface;

    final borderColor = isError
        ? AppColors.errorRuby
        : isSuccess
            ? AppColors.emeraldGreen
            : AppColors.gridBorder;

    final textColor = isError
        ? AppColors.errorRuby
        : isSuccess
            ? AppColors.emeraldDark
            : AppColors.darkText;

    final displayText = finalScore == null
        ? message
        : '$message — Score final : $finalScore';

    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(
        minHeight: AppDimensions.messageMinHeight,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        border: Border.all(
          color: borderColor,
          width: AppDimensions.thinBorderWidth,
        ),
      ),
      child: Center(
        child: Text(
          displayText,
          textAlign: TextAlign.center,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: textColor,
                fontWeight: (isError || isSuccess)
                    ? FontWeight.w600
                    : FontWeight.w500,
              ),
        ),
      ),
    );
  }
}
