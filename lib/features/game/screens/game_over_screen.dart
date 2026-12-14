import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/game_constants.dart';
import '../widgets/restart_button.dart';

/// Luxury Royal Gold summary page displayed when no valid moves remain.
///
/// Returns `true` when the player chooses to start a new game, or `false`
/// when returning to inspect the final grid.
class GameOverScreen extends StatelessWidget {
  const GameOverScreen({
    super.key,
    required this.finalScore,
    this.onHomePressed,
  });

  final int finalScore;
  final VoidCallback? onHomePressed;

  @override
  Widget build(BuildContext context) {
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
              final trophySize =
                  (constraints.maxHeight * 0.22).clamp(96.0, 160.0);

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.screenPaddingHorizontal,
                  vertical: AppDimensions.screenPaddingVertical,
                ),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: (constraints.maxHeight -
                            AppDimensions.screenPaddingVertical * 2)
                        .clamp(0.0, double.infinity),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _RoyalTrophyEmblem(size: trophySize),
                      const SizedBox(height: AppDimensions.sectionSpacing),
                      _GameOverTitle(),
                      const SizedBox(height: AppDimensions.sectionSpacing),
                      _FinalScoreCard(finalScore: finalScore),
                      const SizedBox(height: AppDimensions.sectionSpacing),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          RestartButton(
                            onPressed: () => Navigator.of(context).pop(true),
                          ),
                          const SizedBox(height: AppDimensions.smallSpacing + 4),
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 12,
                            runSpacing: 8,
                            children: [
                              _SecondaryGoldButton(
                                icon: Icons.grid_on_rounded,
                                label: 'Voir la grille',
                                onPressed: () =>
                                    Navigator.of(context).pop(false),
                              ),
                              if (onHomePressed != null)
                                _SecondaryGoldButton(
                                  icon: Icons.home_rounded,
                                  label: 'Accueil',
                                  onPressed: onHomePressed!,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _RoyalTrophyEmblem extends StatelessWidget {
  const _RoyalTrophyEmblem({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [
            AppColors.champagneTint,
            AppColors.marbleSurface,
            AppColors.background,
          ],
        ),
        border: Border.all(
          color: AppColors.primaryGold,
          width: AppDimensions.goldBorderWidth,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.goldGlow,
            blurRadius: 20,
            spreadRadius: 2,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.emoji_events_rounded,
            size: size * 0.56,
            color: AppColors.primaryGold,
          ),
          Positioned(
            top: size * 0.31,
            child: Transform.rotate(
              angle: 0.785398,
              child: Container(
                width: size * 0.14,
                height: size * 0.14,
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
                    color: AppColors.lightGold,
                    width: 1.2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GameOverTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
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
            GameConstants.gameOverMessage.toUpperCase(),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 26,
                  letterSpacing: 2.2,
                  color: AppColors.marbleSurface,
                ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Aucune pièce restante ne peut être posée.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _FinalScoreCard extends StatelessWidget {
  const _FinalScoreCard({required this.finalScore});

  final int finalScore;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.marbleSurface, AppColors.marbleCard],
        ),
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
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
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Transform.rotate(
                angle: 0.785398,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(
                    color: AppColors.emeraldGreen,
                    border: Border.all(color: AppColors.darkGold, width: 0.9),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'SCORE FINAL',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        letterSpacing: 1.6,
                        color: AppColors.mutedText,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '$finalScore',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 44,
                  letterSpacing: 1.0,
                  color: AppColors.emeraldGreen,
                ),
          ),
        ],
      ),
    );
  }
}

class _SecondaryGoldButton extends StatelessWidget {
  const _SecondaryGoldButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.darkGold,
        side: const BorderSide(
          color: AppColors.primaryGold,
          width: AppDimensions.goldBorderWidth,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.buttonRadius),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      ),
      icon: Icon(icon, size: 18),
      label: Text(label),
    );
  }
}
