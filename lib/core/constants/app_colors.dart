import 'package:material_ui/material_ui.dart';

/// Centralized color palette for BLOKOO.
///
/// Reflects the Luxury Royal Gold, white marble, and emerald gemstone identity.
abstract final class AppColors {
  // White marble background surfaces
  static const Color background = Color(0xFFF7F3E9);
  static const Color backgroundWarm = Color(0xFFEDE6D6);
  static const Color marbleSurface = Color(0xFFFFFFFF);
  static const Color marbleCard = Color(0xFFFAF7F0);

  // Luxury royal metallic gold palette
  static const Color primaryGold = Color(0xFFC5A15A);
  static const Color lightGold = Color(0xFFE5CA83);
  static const Color darkGold = Color(0xFF94702E);
  static const Color goldGlow = Color(0x55C5A15A);
  static const Color champagneTint = Color(0xFFF5ECD6);

  // Emerald green gemstone accent
  static const Color emeraldGreen = Color(0xFF087D52);
  static const Color emeraldLight = Color(0xFF1AA36F);
  static const Color emeraldDark = Color(0xFF055739);
  static const Color lightEmerald = Color(0xFFD9EEE5);

  // Grid & border tones
  static const Color emptyGrid = Color(0xFFF1EEE6);
  static const Color gridBorder = Color(0xFFD5C49C);
  static const Color subtleDivider = Color(0xFFE3D7BA);

  // Typography & feedback states
  static const Color darkText = Color(0xFF29251F);
  static const Color mutedText = Color(0xFF6A5C46);
  static const Color errorRuby = Color(0xFFB3261E);
  static const Color errorTint = Color(0xFFFCECEC);

  // Soft shadows
  static const Color goldShadow = Color(0x2694702E);
  static const Color emeraldShadow = Color(0x33055739);
}
