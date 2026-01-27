import 'package:flutter/material.dart';
import 'package:mission_5_habits_ui/providers/theme_provider.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:provider/provider.dart';

class ThemeSwitchButton extends StatelessWidget {
  const ThemeSwitchButton({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final colors = AppColors.of(context);

    return IconButton(
      onPressed: () => themeProvider.toggleTheme(),
      icon: Icon(
        themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
        color: colors.textPrimary,
      ),
      tooltip: themeProvider.isDarkMode
          ? 'Switch to Light Mode'
          : 'Switch to Dark Mode',
    );
  }
}
