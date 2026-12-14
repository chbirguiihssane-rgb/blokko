import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/game_constants.dart';
import '../models/game_piece.dart';
import '../widgets/piece_widget.dart';
import 'game_screen.dart';

/// Luxury Royal Gold home screen introducing BLOKOO and launching gameplay.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _startPlaying(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const GameScreen(),
      ),
    );
  }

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
              final emblemSize =
                  (constraints.maxHeight * 0.21).clamp(96.0, 176.0);
              final logoHeight =
                  (constraints.maxHeight * 0.13).clamp(56.0, 104.0);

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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _HomeLogoBanner(height: logoHeight),
                      const SizedBox(height: AppDimensions.smallSpacing),
                      _RoyalMedallion(size: emblemSize),
                      const SizedBox(height: AppDimensions.smallSpacing),
                      const _GameIdentityCard(),
                      const SizedBox(height: AppDimensions.smallSpacing),
                      _PlayButton(
                        onPressed: () => _startPlaying(context),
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

class _HomeLogoBanner extends StatelessWidget {
  const _HomeLogoBanner({required this.height});

  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
      child: Image.asset(
        'assets/images/blokoo_logo.png',
        height: height,
        fit: BoxFit.contain,
        semanticLabel: GameConstants.appTitle,
      ),
    );
  }
}

class _RoyalMedallion extends StatelessWidget {
  const _RoyalMedallion({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lightGold,
            AppColors.primaryGold,
            AppColors.darkGold,
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.goldShadow,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/images/blokoo_icon.png',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class _GameIdentityCard extends StatelessWidget {
  const _GameIdentityCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.marbleCard,
        borderRadius: BorderRadius.circular(AppDimensions.cardRadius),
        border: Border.all(
          color: AppColors.primaryGold,
          width: AppDimensions.goldBorderWidth,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.goldShadow,
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Puzzle Royal 6 × 6',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Posez les 5 formes, complétez lignes et colonnes pour marquer.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 13,
                  color: AppColors.darkText,
                ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 54,
            child: Row(
              children: GamePiece.allShapes
                  .map(
                    (piece) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: PieceWidget(
                          piece: piece,
                          isSelected: false,
                        ),
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '+1 pt / case posée  •  +5 pts / ligne ou colonne',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.emeraldDark,
                ),
          ),
        ],
      ),
    );
  }
}

class _PlayButton extends StatelessWidget {
  const _PlayButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        minWidth: 220,
        maxWidth: 260,
        minHeight: 52,
      ),
      child: DecoratedBox(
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
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: AppColors.darkGold,
            width: AppDimensions.goldBorderWidth,
          ),
          boxShadow: const [
            BoxShadow(
              color: AppColors.goldShadow,
              blurRadius: 12,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onPressed,
            borderRadius: BorderRadius.circular(28),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.play_arrow_rounded,
                      size: 26,
                      color: AppColors.darkText,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      'JOUER',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: AppColors.darkText,
                            letterSpacing: 2.2,
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
