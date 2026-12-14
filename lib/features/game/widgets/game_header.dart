import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/game_constants.dart';
import 'restart_button.dart';
import 'score_display.dart';

/// Premium Royal Gold header displaying the BLOKOO title, current score,
/// and the "Nouvelle partie" button.
class GameHeader extends StatelessWidget {
  const GameHeader({
    super.key,
    required this.score,
    this.onRestartPressed,
  });

  final int score;
  final VoidCallback? onRestartPressed;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _BrandCrest(),
        const SizedBox(height: AppDimensions.smallSpacing + 2),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: ScoreDisplay(score: score),
              ),
            ),
            const SizedBox(width: AppDimensions.smallSpacing),
            Flexible(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerRight,
                child: RestartButton(onPressed: onRestartPressed),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BrandCrest extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _GoldFiligreeLine(reversed: false),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: _FacetedEmeraldGem(size: 12),
            ),
            _GoldFiligreeLine(reversed: true),
          ],
        ),
        const SizedBox(height: 4),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.lightGold,
              AppColors.primaryGold,
              AppColors.darkGold,
            ],
          ).createShader(bounds),
          child: Text(
            GameConstants.appTitle,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppColors.marbleSurface,
                  shadows: const [
                    Shadow(
                      color: AppColors.goldShadow,
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _GoldFiligreeLine(reversed: false),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: _FacetedEmeraldGem(size: 8),
            ),
            _GoldFiligreeLine(reversed: true),
          ],
        ),
      ],
    );
  }
}

class _GoldFiligreeLine extends StatelessWidget {
  const _GoldFiligreeLine({required this.reversed});

  final bool reversed;

  @override
  Widget build(BuildContext context) {
    final colors = reversed
        ? const [
            AppColors.darkGold,
            AppColors.primaryGold,
            Colors.transparent,
          ]
        : const [
            Colors.transparent,
            AppColors.primaryGold,
            AppColors.darkGold,
          ];

    return Container(
      width: 64,
      height: 1.5,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
      ),
    );
  }
}

class _FacetedEmeraldGem extends StatelessWidget {
  const _FacetedEmeraldGem({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: 0.785398,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.emeraldLight,
              AppColors.emeraldGreen,
              AppColors.emeraldDark,
            ],
          ),
          border: Border.all(
            color: AppColors.primaryGold,
            width: AppDimensions.thinBorderWidth,
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.emeraldShadow,
              blurRadius: 4,
              offset: Offset(0, 1),
            ),
          ],
        ),
      ),
    );
  }
}
