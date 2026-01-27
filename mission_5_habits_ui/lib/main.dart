import 'package:flutter/material.dart';
import 'package:mission_5_habits_ui/presentation/pages/habit_selection_page.dart';
import 'package:mission_5_habits_ui/presentation/pages/home_page.dart';
import 'package:mission_5_habits_ui/presentation/pages/launch_page.dart';
import 'package:mission_5_habits_ui/presentation/pages/login_page.dart';
import 'package:mission_5_habits_ui/presentation/pages/onboarding_complete_page.dart';
import 'package:mission_5_habits_ui/presentation/pages/register_page.dart';
import 'package:mission_5_habits_ui/presentation/pages/reminder_time_page.dart';
import 'package:mission_5_habits_ui/presentation/pages/add_habit_page.dart';
import 'package:mission_5_habits_ui/presentation/pages/edit_habit_page.dart';
import 'package:mission_5_habits_ui/providers/auth_provider.dart';
import 'package:mission_5_habits_ui/providers/theme_provider.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:sizer/sizer.dart';

void main() {
  runApp(const Root());
}

class Root extends StatelessWidget {
  const Root({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: Sizer(
        builder: (context, orientation, screenType) {
          return const MyApp();
        },
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<ThemeProvider, AuthProvider>(
      builder: (context, themeProvider, authProvider, child) {
        return MaterialApp(
          title: 'HabitLy',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            brightness: Brightness.light,
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.light.background,
            primaryColor: AppColors.light.primary,
            colorScheme: ColorScheme.light(
              primary: AppColors.light.primary,
              surface: AppColors.light.surface,
              surfaceContainerLowest: AppColors.light.background,
            ),
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.dark.background,
            primaryColor: AppColors.dark.primary,
            colorScheme: ColorScheme.dark(
              primary: AppColors.dark.primary,
              surface: AppColors.dark.surface,
              surfaceContainerLowest: AppColors.dark.background,
            ),
          ),
          themeMode: themeProvider.themeMode,
          // Determine initial route based on auth state
          home: authProvider.isLoading
              ? const _SplashScreen()
              : authProvider.isLoggedIn
              ? const HomePage()
              : const LaunchPage(),
          routes: {
            '/launch': (context) => const LaunchPage(),
            '/login': (context) => const LoginPage(),
            '/register': (context) => const RegisterPage(),
            '/habit-selection': (context) => const HabitSelectionPage(),
            '/reminder-time': (context) => const ReminderTimePage(),
            '/onboarding-complete': (context) => const OnboardingCompletePage(),
            '/home': (context) => const HomePage(),
            '/add-habit': (context) => const AddHabitPage(),
            '/edit-habit': (context) => const EditHabitPage(),
          },
        );
      },
    );
  }
}

// Simple splash screen shown while loading auth state
class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);
    return Scaffold(
      backgroundColor: colors.background,
      body: const Center(child: CircularProgressIndicator()),
    );
  }
}
