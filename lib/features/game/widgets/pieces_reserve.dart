import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_dimensions.dart';
import '../../../core/constants/game_constants.dart';
import '../models/game_piece.dart';
import 'piece_widget.dart';

/// Displays the three available piece containers below the 6 x 6 grid.
class PiecesReserve extends StatelessWidget {
  const PiecesReserve({
    super.key,
    required this.pieces,
    required this.selectedPieceIndex,
    this.onPieceTap,
    this.height = AppDimensions.maxReserveHeight,
  });

  final List<GamePiece?> pieces;
  final int? selectedPieceIndex;
  final void Function(int index)? onPieceTap;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 6),
          child: Text(
            GameConstants.reserveTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ),
        Container(
          height: height,
          padding: const EdgeInsets.all(10),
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
                blurRadius: 10,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: List.generate(GameConstants.reserveSize, (index) {
              final piece = index < pieces.length ? pieces[index] : null;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    right: index < GameConstants.reserveSize - 1 ? 10 : 0,
                  ),
                  child: PieceWidget(
                    piece: piece,
                    isSelected: selectedPieceIndex == index,
                    onTap: onPieceTap == null ? null : () => onPieceTap!(index),
                  ),
                ),
              );
            }),
          ),
        ),
      ],
    );
  }
}
