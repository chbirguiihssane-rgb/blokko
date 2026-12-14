import 'package:material_ui/material_ui.dart';

import '../core/constants/game_constants.dart';
import '../features/game/screens/home_screen.dart';
import 'app_theme.dart';

/// Root widget of the BLOKOO application.
class BlokooApp extends StatelessWidget {
  const BlokooApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: GameConstants.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomeScreen(),
    );
  }
}
