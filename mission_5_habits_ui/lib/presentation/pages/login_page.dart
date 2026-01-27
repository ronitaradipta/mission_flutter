import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mission_5_habits_ui/presentation/controller/login_controller.dart';
import 'package:mission_5_habits_ui/providers/auth_provider.dart';
import 'package:provider/provider.dart';
import 'package:mission_5_habits_ui/presentation/widgets/app_button.dart';
import 'package:mission_5_habits_ui/presentation/widgets/app_text_field.dart';
import 'package:mission_5_habits_ui/presentation/widgets/habitly_logo.dart';
import 'package:mission_5_habits_ui/presentation/widgets/theme_switch_button.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:mission_5_habits_ui/style/text_style.dart';
import 'package:sizer/sizer.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _loginController = LoginController();

  @override
  void initState() {
    super.initState();
    // Sync text controller with login controller
    _emailController.addListener(_onEmailChanged);
    // Listen to login controller for UI updates
    _loginController.addListener(_onValidationChanged);
  }

  @override
  void dispose() {
    _emailController.removeListener(_onEmailChanged);
    _emailController.dispose();
    _loginController.removeListener(_onValidationChanged);
    _loginController.dispose();
    super.dispose();
  }

  void _onEmailChanged() {
    _loginController.setEmail(_emailController.text);
  }

  void _onValidationChanged() {
    // Trigger rebuild when validation state changes
    setState(() {});
  }

  Future<void> _continue() async {
    // Save login state
    await context.read<AuthProvider>().login();
    // Navigate to habit selection after login
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/habit-selection');
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = AppColors.of(context);

    return Scaffold(
      backgroundColor: colors.background,
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              child: Column(
                children: [
                  // Logo section
                  SizedBox(height: 8.h),
                  HabitLyLogo(size: 24.sp),
                  SizedBox(height: 4.h),

                  // "Didn't have account?" section
                  GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(context, '/register');
                    },
                    child: Column(
                      children: [
                        Text(
                          "Didn't have account ?",
                          style: AppTextStyles.heading(
                            context,
                            FontEngine.google,
                          ).copyWith(fontSize: 20.sp),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Create one here!",
                          style: AppTextStyles.link(context, FontEngine.google),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 4.h),

                  // Email input field with validation
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: AppTextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      hintText: "email@domain.com",
                      validator: (_) => _loginController.emailError,
                    ),
                  ),
                  SizedBox(height: 16),

                  // Continue button - disabled when email is invalid
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: AppButton(
                      text: "Continue",
                      onPressed: _loginController.isValid ? _continue : null,
                      variant: AppButtonVariant.primary,
                    ),
                  ),
                  SizedBox(height: 24),

                  // "or" divider
                  Text(
                    "or",
                    style: AppTextStyles.caption(context, FontEngine.google),
                  ),
                  SizedBox(height: 24),

                  // Continue with Google button
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: AppSocialButton(
                      label: "Continue with Google",
                      icon: FontAwesomeIcons.google,
                      iconColor: Colors.red,
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(height: 12),

                  // Continue with Apple button
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: AppSocialButton(
                      label: "Continue with Apple",
                      icon: Icons.apple,
                      iconColor: colors.textPrimary,
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(height: 4.h),

                  // Terms of Service text
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 24),
                    child: Text.rich(
                      TextSpan(
                        text: "By clicking continue, you agree to our ",
                        style: AppTextStyles.caption(
                          context,
                          FontEngine.google,
                        ),
                        children: [
                          TextSpan(
                            text: "Terms of Service",
                            style: AppTextStyles.link(
                              context,
                              FontEngine.google,
                            ),
                          ),
                          TextSpan(text: "\nand "),
                          TextSpan(
                            text: "Privacy Policy",
                            style: AppTextStyles.link(
                              context,
                              FontEngine.google,
                            ),
                          ),
                        ],
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 4.h),
                ],
              ),
            ),
            const Positioned(top: 16, right: 16, child: ThemeSwitchButton()),
          ],
        ),
      ),
    );
  }
}
