import 'package:flutter/material.dart';
import 'package:mission_5_habits_ui/presentation/controller/habit_selection_controller.dart';
import 'package:mission_5_habits_ui/presentation/widgets/app_button.dart';
import 'package:mission_5_habits_ui/presentation/widgets/theme_switch_button.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:mission_5_habits_ui/style/text_style.dart';
import 'package:mission_5_habits_ui/data/repositories/habit_repository_impl.dart';
import 'package:mission_5_habits_ui/domain/entities/habit.dart';
import 'package:sizer/sizer.dart';

class HabitSelectionPage extends StatefulWidget {
  const HabitSelectionPage({super.key});

  @override
  State<HabitSelectionPage> createState() => _HabitSelectionPageState();
}

class _HabitSelectionPageState extends State<HabitSelectionPage> {
  final _controller = HabitSelectionController();

  final List<Map<String, dynamic>> _habits = [
    {
      'id': 'take_picture',
      'name': 'Take Picture',
      'icon': Icons.camera_alt_outlined,
    },
    {'id': 'workout', 'name': 'Workout', 'icon': Icons.fitness_center},
    {'id': 'journaling', 'name': 'Journaling', 'icon': Icons.edit_outlined},
    {
      'id': 'planning',
      'name': 'Planning',
      'icon': Icons.calendar_month_outlined,
    },
    {
      'id': 'game_tracking',
      'name': 'Game Tracking',
      'icon': Icons.sports_esports_outlined,
    },
    {'id': 'reading', 'name': 'Reading', 'icon': Icons.menu_book_outlined},
    {
      'id': 'music_time',
      'name': 'Music time',
      'icon': Icons.music_note_outlined,
    },
    {'id': 'sleep_early', 'name': 'Sleep Early', 'icon': Icons.bed_outlined},
  ];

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
    final repository = HabitRepositoryImpl();
    // Load existing habits and clear them to start fresh with current selection
    final existingHabits = await repository.getHabits();
    for (var habit in existingHabits) {
      await repository.deleteHabit(habit.id);
    }

    for (var habitId in _controller.selectedHabits) {
      final habitData = _habits.firstWhere(
        (element) => element['id'] == habitId,
      );
      await repository.addHabit(
        Habit(
          id: habitData['id'],
          name: habitData['name'],
          icon: habitData['icon'],
          isCompleted: false,
          // Default to morning reminder with today's date
          reminderPeriod: ReminderPeriod.morning,
          completionTime: ReminderPeriod.morning.time,
          targetDate: DateTime.now(), // Set today's date for onboarding habits
        ),
      );
    }
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/reminder-time');
    }
  }

  void _skip() {
    Navigator.pushReplacementNamed(context, '/reminder-time');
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
                      // Progress bar
                      Expanded(
                        child: LinearProgressIndicator(
                          value: 0.5,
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "What habbit you want to do?",
                        style: AppTextStyles.heading(
                          context,
                          FontEngine.google,
                        ).copyWith(fontSize: 18.sp),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Select One or More",
                        style: AppTextStyles.caption(
                          context,
                          FontEngine.google,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16),

                // Habit grid
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 1.1,
                      ),
                      itemCount: _habits.length,
                      itemBuilder: (context, index) {
                        final habit = _habits[index];
                        final isSelected = _controller.isSelected(habit['id']);
                        return _buildHabitCard(
                          context: context,
                          id: habit['id'],
                          name: habit['name'],
                          icon: habit['icon'],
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
                      // Skip button
                      Expanded(
                        child: AppButton(
                          text: "Skip",
                          onPressed: _skip,
                          variant: AppButtonVariant.outline,
                        ),
                      ),
                      SizedBox(width: 16),
                      // Proceed button - disabled when no habit selected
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

  Widget _buildHabitCard({
    required BuildContext context,
    required String id,
    required String name,
    required IconData icon,
    required bool isSelected,
    required AppColors colors,
  }) {
    return GestureDetector(
      onTap: () => _controller.toggleHabit(id),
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
            Icon(
              icon,
              size: 48,
              color: isSelected ? colors.primary : colors.textPrimary,
            ),
            SizedBox(height: 8),
            Text(
              name,
              style: AppTextStyles.body(context, FontEngine.google).copyWith(
                fontWeight: FontWeight.w500,
                color: isSelected ? colors.primary : colors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
