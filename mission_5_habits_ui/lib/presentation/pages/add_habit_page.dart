import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:mission_5_habits_ui/data/repositories/habit_repository_impl.dart';
import 'package:mission_5_habits_ui/domain/entities/habit.dart';

import 'package:mission_5_habits_ui/presentation/controller/add_habit_controller.dart';
import 'package:mission_5_habits_ui/presentation/widgets/app_button.dart';
import 'package:mission_5_habits_ui/presentation/widgets/theme_switch_button.dart';
import 'package:mission_5_habits_ui/presentation/widgets/time_period_button.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:mission_5_habits_ui/style/text_style.dart';
import 'package:sizer/sizer.dart';

class AddHabitPage extends StatefulWidget {
  const AddHabitPage({super.key});

  @override
  State<AddHabitPage> createState() => _AddHabitPageState();
}

class _AddHabitPageState extends State<AddHabitPage> {
  late final AddHabitController _controller;
  final TextEditingController _nameController = TextEditingController();
  DateTime? _selectedDate;
  ReminderPeriod? _selectedPeriod;

  @override
  void initState() {
    super.initState();
    _controller = AddHabitController(HabitRepositoryImpl());
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _onAccountTap() {
    Navigator.pushReplacementNamed(context, '/login');
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveHabit() async {
    final error = _controller.validate(
      name: _nameController.text,
      date: _selectedDate,
      period: _selectedPeriod,
    );

    if (error != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(error)));
      return;
    }

    await _controller.saveHabit(
      name: _nameController.text,
      date: _selectedDate!,
      period: _selectedPeriod!,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Habit added successfully!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    final dateFormat = DateFormat('MM/dd/yyyy');

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Row(
                children: [
                  // Back button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Icon(
                      Icons.arrow_back_ios,
                      size: 24,
                      color: colors.textPrimary,
                    ),
                  ),

                  // Title
                  Expanded(
                    child: Text(
                      'Add New Habbit',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.heading(
                        context,
                        FontEngine.google,
                      ).copyWith(fontSize: 16.sp),
                    ),
                  ),

                  // Account icon and theme switch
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

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // Habit Name Field
                    TextField(
                      controller: _nameController,
                      style: AppTextStyles.body(context, FontEngine.google),
                      decoration: InputDecoration(
                        hintText: 'Habbit Name',
                        hintStyle: AppTextStyles.inputHint(
                          context,
                          FontEngine.google,
                        ),
                        border: UnderlineInputBorder(
                          borderSide: BorderSide(color: colors.textSecondary),
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: colors.textSecondary),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: colors.primary),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Date Picker Field
                    TextField(
                      controller: TextEditingController(
                        text: _selectedDate != null
                            ? dateFormat.format(_selectedDate!)
                            : '',
                      ),
                      readOnly: true,
                      onTap: _selectDate,
                      style: AppTextStyles.body(context, FontEngine.google),
                      decoration: InputDecoration(
                        hintText: 'Select Date',
                        hintStyle: AppTextStyles.inputHint(
                          context,
                          FontEngine.google,
                        ),
                        suffixIcon: Icon(
                          Icons.calendar_today_outlined,
                          color: colors.textSecondary,
                        ),
                        border: UnderlineInputBorder(
                          borderSide: BorderSide(color: colors.textSecondary),
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: colors.textSecondary),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: colors.primary),
                        ),
                      ),
                    ),

                    const SizedBox(height: 32),

                    // Reminder Time Section
                    Text(
                      'When we should remind you ?',
                      style: AppTextStyles.heading(
                        context,
                        FontEngine.google,
                      ).copyWith(fontSize: 14.sp),
                    ),

                    const SizedBox(height: 24),

                    // Time Period Buttons
                    Wrap(
                      spacing: 16,
                      runSpacing: 16,
                      children: ReminderPeriod.values.map((period) {
                        return TimePeriodButton(
                          label: period.label, // Use centralized label
                          isSelected: _selectedPeriod == period,
                          onTap: () {
                            setState(() {
                              _selectedPeriod = period;
                            });
                          },
                        );
                      }).toList(),
                    ),

                    const SizedBox(height: 48),

                    // Save Button
                    AppButton(
                      text: 'Save Habit',
                      onPressed: _saveHabit,
                      variant: AppButtonVariant.primary,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
