import 'package:flutter/material.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:mission_5_habits_ui/style/text_style.dart';
import 'package:sizer/sizer.dart';

class HabitLyLogo extends StatelessWidget {
  final bool isWhite;
  final double? size;

  const HabitLyLogo({super.key, this.isWhite = false, this.size});

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    // Determine logo color based on isWhite property
    // If not white, use primary color (defaults to green in light mode)
    final color = isWhite ? Colors.white : colors.primary;
    // Default size is based on typical header usage
    final fontSize = size ?? 24.sp;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.energy_savings_leaf, color: color, size: fontSize * 1.2),
        SizedBox(width: 8),
        Text(
          'HabitLy',
          style: AppTextStyles.heading(
            context,
            FontEngine.google,
          ).copyWith(fontSize: fontSize, color: color),
        ),
      ],
    );
  }
}
