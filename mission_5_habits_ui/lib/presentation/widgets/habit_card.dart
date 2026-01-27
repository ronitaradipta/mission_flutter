import 'package:flutter/material.dart';
import 'package:mission_5_habits_ui/domain/entities/habit.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:mission_5_habits_ui/style/text_style.dart';

class HabitCard extends StatelessWidget {
  final Habit habit;
  final ValueChanged<bool?>? onCheckboxChanged;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;

  const HabitCard({
    super.key,
    required this.habit,
    this.onCheckboxChanged,
    this.onDelete,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon Box
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(habit.icon, color: colors.primary, size: 24),
          ),
          const SizedBox(width: 12),

          // Habit Name
          Expanded(
            child: Text(
              habit.name,
              style: AppTextStyles.body(
                context,
                FontEngine.google,
              ).copyWith(fontWeight: FontWeight.w600),
            ),
          ),

          // Actions
          IconButton(
            icon: Icon(
              Icons.edit_outlined,
              size: 20,
              color: colors.textSecondary,
            ),
            onPressed: onEdit,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 8),
          IconButton(
            icon: Icon(Icons.delete_outline, size: 20, color: colors.error),
            onPressed: onDelete,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 8),

          // Checkbox
          Transform.scale(
            scale: 1.2,
            child: Checkbox(
              value: habit.isCompleted,
              onChanged: onCheckboxChanged,
              shape: const CircleBorder(),
              activeColor: colors.primary,
              side: BorderSide(color: colors.border, width: 2),
            ),
          ),
        ],
      ),
    );
  }
}
