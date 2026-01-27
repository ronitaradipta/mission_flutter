import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mission_5_habits_ui/data/repositories/habit_repository_impl.dart';
import 'package:mission_5_habits_ui/domain/entities/habit.dart';
import 'package:mission_5_habits_ui/domain/repositories/habit_repository.dart';
import 'package:mission_5_habits_ui/presentation/widgets/bottom_nav_bar.dart';
import 'package:mission_5_habits_ui/presentation/widgets/home_habit_tile.dart';
import 'package:mission_5_habits_ui/presentation/widgets/theme_switch_button.dart';
import 'package:mission_5_habits_ui/presentation/widgets/week_day_selector.dart';
import 'package:mission_5_habits_ui/providers/auth_provider.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:mission_5_habits_ui/style/text_style.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final HabitRepository _repository = HabitRepositoryImpl();
  List<Habit> _habits = [];
  DateTime _selectedDate = DateTime.now();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadHabits();
  }

  // Load habits filtered by the selected date
  Future<void> _loadHabits() async {
    setState(() => _isLoading = true);
    final habits = await _repository.getHabitsByDate(_selectedDate);
    setState(() {
      _habits = habits;
      _isLoading = false;
    });
  }

  Future<void> _onBottomNavTap(BottomNavItem item) async {
    switch (item) {
      case BottomNavItem.home:
        // Already on home
        break;
      case BottomNavItem.add:
        await Navigator.pushNamed(context, '/add-habit');
        _loadHabits();
        break;
      case BottomNavItem.profile:
        // Navigate to profile, for now just placeholder
        break;
    }
  }

  Future<void> _onAccountTap() async {
    // Logout and navigate to login
    await context.read<AuthProvider>().logout();
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  // Navigate to edit habit page
  Future<void> _editHabit(Habit habit) async {
    await Navigator.pushNamed(context, '/edit-habit', arguments: habit.id);
    _loadHabits();
  }

  // Delete habit with confirmation dialog
  Future<void> _deleteHabit(Habit habit) async {
    final colors = AppColors.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: colors.surface,
        title: Text(
          'Delete Habit',
          style: TextStyle(color: colors.textPrimary),
        ),
        content: Text(
          'Are you sure you want to delete "${habit.name}"?',
          style: TextStyle(color: colors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(
              'Cancel',
              style: TextStyle(color: colors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _repository.deleteHabit(habit.id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Habit "${habit.name}" deleted')),
        );
      }
      _loadHabits();
    }
  }

  // Toggle habit completion status
  Future<void> _toggleHabitCompletion(Habit habit) async {
    final updatedHabit = habit.copyWith(isCompleted: !habit.isCompleted);
    await _repository.updateHabit(updatedHabit);
    _loadHabits();
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final now = DateTime.now();
    final dateFormat = DateFormat('MMMM d');

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Date display
                  Row(
                    children: [
                      Text(
                        'Today,',
                        style: AppTextStyles.heading(
                          context,
                          FontEngine.google,
                        ).copyWith(fontSize: 18.sp),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        dateFormat.format(now),
                        style: AppTextStyles.heading(
                          context,
                          FontEngine.google,
                        ).copyWith(fontSize: 18.sp),
                      ),
                    ],
                  ),
                  // Account icon
                  Row(
                    children: [
                      const ThemeSwitchButton(),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _onAccountTap,
                        child: Icon(
                          Icons.person_outline,
                          size: 28,
                          color: colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Week Day Selector
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: WeekDaySelector(
                selectedDate: _selectedDate,
                onDateSelected: (date) {
                  setState(() {
                    _selectedDate = date;
                  });
                  _loadHabits(); // Reload habits for the selected date
                },
              ),
            ),

            const SizedBox(height: 24),

            // My Habit Section Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'My Habbit',
                style: AppTextStyles.heading(
                  context,
                  FontEngine.google,
                ).copyWith(fontSize: 16.sp),
              ),
            ),

            const SizedBox(height: 8),

            // Habit List
            Expanded(
              child: _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _habits.isEmpty
                  ? Center(
                      child: Text(
                        'No habits for this day',
                        style: AppTextStyles.caption(
                          context,
                          FontEngine.google,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      itemCount: _habits.length,
                      itemBuilder: (context, index) {
                        final habit = _habits[index];
                        return HomeHabitTile(
                          habit: habit,
                          onTap: () => _toggleHabitCompletion(habit),
                          onEdit: () => _editHabit(habit),
                          onDelete: () => _deleteHabit(habit),
                        );
                      },
                    ),
            ),

            // Bottom Navigation Bar
            BottomNavBar(
              currentItem: BottomNavItem.home,
              onItemTapped: _onBottomNavTap,
            ),
          ],
        ),
      ),
    );
  }
}
