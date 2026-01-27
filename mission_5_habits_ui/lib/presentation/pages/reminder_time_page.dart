import 'package:flutter/material.dart';
import 'package:mission_5_habits_ui/presentation/controller/reminder_time_controller.dart';
import 'package:mission_5_habits_ui/presentation/widgets/app_button.dart';
import 'package:mission_5_habits_ui/presentation/widgets/theme_switch_button.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:mission_5_habits_ui/style/text_style.dart';
import 'package:mission_5_habits_ui/data/repositories/habit_repository_impl.dart';
import 'package:mission_5_habits_ui/domain/entities/habit.dart';
import 'package:sizer/sizer.dart';

class ReminderTimePage extends StatefulWidget {
  const ReminderTimePage({super.key});

  @override
  State<ReminderTimePage> createState() => _ReminderTimePageState();
}

class _ReminderTimePageState extends State<ReminderTimePage> {
  final _controller = ReminderTimeController();

  // Use centralized ReminderPeriod values
  final List<ReminderPeriod> _timeOptions = ReminderPeriod.values;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_onSelectionChanged);
  }

  void _onSelectionChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onSelectionChanged);
    _controller.dispose();
    super.dispose();
  }

  Future<void> _proceed() async {
    if (_controller.selectedTime != null) {
      final repository = HabitRepositoryImpl();
      final habits = await repository.getHabits();
      final period = ReminderPeriodExtension.fromId(_controller.selectedTime);

      if (period == null) return;

      // Update all habits with selected time and ensure today's date is set
      for (var habit in habits) {
        final newHabit = Habit(
          id: habit.id,
          name: habit.name,
          icon: habit.icon,
          isCompleted: habit.isCompleted,
          completionTime: period.time, // Use centralized time from extension
          reminderPeriod: period,
          targetDate: habit.targetDate ?? DateTime.now(), // Ensure date is set
        );
        await repository.updateHabit(newHabit);
      }
    }
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/onboarding-complete');
    }
  }

  void _skip() {
    Navigator.pushReplacementNamed(context, '/onboarding-complete');
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Progress indicator
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                  child: Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: colors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: LinearProgressIndicator(
                          value: 1.0,
                          backgroundColor: colors.border,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            colors.primary,
                          ),
                          minHeight: 4,
                        ),
                      ),
                    ],
                  ),
                ),

                // Heading
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    "When you wanna us remind you ?",
                    style: AppTextStyles.heading(
                      context,
                      FontEngine.google,
                    ).copyWith(fontSize: 18.sp),
                  ),
                ),
                SizedBox(height: 24),

                // Time options grid
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.2,
                      ),
                      itemCount: _timeOptions.length,
                      itemBuilder: (context, index) {
                        final period = _timeOptions[index];
                        final isSelected =
                            _controller.selectedTime == period.id;
                        return _buildTimeCard(
                          context: context,
                          id: period.id,
                          time: period.time,
                          label: period.label,
                          isSelected: isSelected,
                          colors: colors,
                        );
                      },
                    ),
                  ),
                ),

                // Bottom buttons
                Padding(
                  padding: EdgeInsets.all(24),
                  child: Row(
                    children: [
                      // Skip button - always enabled
                      Expanded(
                        child: AppButton(
                          text: "Skip",
                          onPressed: _skip,
                          variant: AppButtonVariant.outline,
                        ),
                      ),
                      SizedBox(width: 16),
                      // Proceed button - disabled when no time selected
                      Expanded(
                        child: AppButton(
                          text: "Proceed",
                          onPressed: _controller.canProceed ? _proceed : null,
                          variant: AppButtonVariant.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const Positioned(top: 16, right: 16, child: ThemeSwitchButton()),
          ],
        ),
      ),
    );
  }

  Widget _buildTimeCard({
    required BuildContext context,
    required String id,
    required String time,
    required String label,
    required bool isSelected,
    required AppColors colors,
  }) {
    return GestureDetector(
      onTap: () => _controller.selectTime(id),
      child: Container(
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? Border.all(color: colors.primary, width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              time,
              style: AppTextStyles.heading(context, FontEngine.google).copyWith(
                fontSize: 22.sp,
                fontWeight: FontWeight.bold,
                color: isSelected ? colors.primary : colors.textPrimary,
              ),
            ),
            SizedBox(height: 4),
            Text(
              label,
              style: AppTextStyles.body(context, FontEngine.google).copyWith(
                color: isSelected ? colors.primary : colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
