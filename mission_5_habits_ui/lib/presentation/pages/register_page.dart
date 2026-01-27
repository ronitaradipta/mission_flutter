import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:mission_5_habits_ui/presentation/controller/register_controller.dart';
import 'package:mission_5_habits_ui/presentation/widgets/app_button.dart';
import 'package:mission_5_habits_ui/presentation/widgets/app_text_field.dart';
import 'package:mission_5_habits_ui/presentation/widgets/habitly_logo.dart';
import 'package:mission_5_habits_ui/presentation/widgets/theme_switch_button.dart';
import 'package:mission_5_habits_ui/style/app_colors.dart';
import 'package:mission_5_habits_ui/style/text_style.dart';
import 'package:sizer/sizer.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _registerController = RegisterController();

  String _selectedGender = 'Female';

  @override
  void initState() {
    super.initState();
    // Connect text controllers to register controller
    _fullNameController.addListener(
      () => _registerController.setFullName(_fullNameController.text),
    );
    _emailController.addListener(
      () => _registerController.setEmail(_emailController.text),
    );
    _mobileController.addListener(
      () => _registerController.setMobile(_mobileController.text),
    );
    _passwordController.addListener(
      () => _registerController.setPassword(_passwordController.text),
    );
    _confirmPasswordController.addListener(
      () => _registerController.setConfirmPassword(
        _confirmPasswordController.text,
      ),
    );
    // Listen for validation changes
    _registerController.addListener(_onValidationChanged);
  }

  void _onValidationChanged() {
    setState(() {});
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _registerController.removeListener(_onValidationChanged);
    _registerController.dispose();
    super.dispose();
  }

  void _register() {
    if (_formKey.currentState!.validate()) {
      // Navigate to habit selection after registration
      Navigator.pushReplacementNamed(context, '/habit-selection');
    }
  }

  void _goToLogin() {
    Navigator.pushNamed(context, '/login');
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
                  SizedBox(height: 4.h),
                  HabitLyLogo(size: 20.sp),
                  SizedBox(height: 3.h),

                  // White form card
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: 16),
                    padding: EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: colors.surface,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Account Register heading
                          Center(
                            child: Text(
                              "Account Register",
                              style: AppTextStyles.heading(
                                context,
                                FontEngine.google,
                              ).copyWith(fontSize: 18.sp),
                            ),
                          ),
                          SizedBox(height: 24),

                          // Full Name field
                          _buildLabelWithAsterisk("Full Name"),
                          SizedBox(height: 8),
                          _buildTextField(
                            controller: _fullNameController,
                            hintText: "",
                            validator: (_) => _registerController.fullNameError,
                          ),
                          SizedBox(height: 16),

                          // Email field
                          _buildLabelWithAsterisk("Email"),
                          SizedBox(height: 8),
                          _buildTextField(
                            controller: _emailController,
                            hintText: "",
                            keyboardType: TextInputType.emailAddress,
                            validator: (_) => _registerController.emailError,
                          ),
                          SizedBox(height: 16),

                          // Gender field
                          _buildLabelWithAsterisk("Jenis Kelamin"),
                          SizedBox(height: 8),
                          _buildDropdown(colors),
                          SizedBox(height: 16),

                          // Mobile field
                          _buildLabelWithAsterisk("Mobile"),
                          SizedBox(height: 8),
                          _buildMobileField(colors),
                          SizedBox(height: 16),

                          // Password field
                          _buildLabelWithAsterisk("Password"),
                          SizedBox(height: 8),
                          AppPasswordField(
                            controller: _passwordController,
                            validator: (_) => _registerController.passwordError,
                          ),
                          SizedBox(height: 16),

                          // Confirm Password field
                          _buildLabelWithAsterisk("Confirm Password"),
                          SizedBox(height: 8),
                          AppPasswordField(
                            controller: _confirmPasswordController,
                            validator: (_) =>
                                _registerController.confirmPasswordError,
                          ),

                          // Forgot Password link
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () {},
                              child: Text(
                                "Forgot Password?",
                                style: AppTextStyles.caption(
                                  context,
                                  FontEngine.google,
                                ).copyWith(fontSize: 12),
                              ),
                            ),
                          ),
                          SizedBox(height: 8),

                          // Register button - disabled when form is invalid
                          AppButton(
                            text: "Register",
                            onPressed: _registerController.isValid
                                ? _register
                                : null,
                            variant: AppButtonVariant.primary,
                          ),
                          SizedBox(height: 12),

                          // Login button
                          AppButton(
                            text: "Login",
                            onPressed: _goToLogin,
                            variant: AppButtonVariant.secondary,
                          ),
                          SizedBox(height: 16),

                          // Or divider
                          Row(
                            children: [
                              Expanded(child: Divider(color: colors.border)),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
                                child: Text(
                                  "Or",
                                  style: AppTextStyles.caption(
                                    context,
                                    FontEngine.google,
                                  ),
                                ),
                              ),
                              Expanded(child: Divider(color: colors.border)),
                            ],
                          ),
                          SizedBox(height: 16),

                          // Sign in with Google
                          AppSocialButton(
                            label: "Sign in with Google",
                            icon: FontAwesomeIcons.google,
                            iconColor: Colors.red,
                            onPressed: () {},
                          ),
                          SizedBox(height: 16),

                          // Sign in with Apple
                          AppSocialButton(
                            label: "Sign in with Apple",
                            icon: Icons.apple,
                            iconColor: colors.textPrimary,
                            onPressed: () {},
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),
            const Positioned(top: 16, right: 16, child: ThemeSwitchButton()),
          ],
        ),
      ),
    );
  }

  Widget _buildLabelWithAsterisk(String label) {
    final colors = AppColors.of(context);
    return Text.rich(
      TextSpan(
        text: label,
        style: AppTextStyles.inputLabel(context, FontEngine.google),
        children: [
          TextSpan(
            text: " *",
            style: TextStyle(color: colors.error),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return AppTextField(
      controller: controller,
      keyboardType: keyboardType,
      hintText: hintText,
      validator: validator,
    );
  }

  Widget _buildDropdown(AppColors colors) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border.all(color: colors.border),
        borderRadius: BorderRadius.circular(30),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: _selectedGender,
          isExpanded: true,
          dropdownColor: colors.surface,
          style: AppTextStyles.inputText(context, FontEngine.google),
          items: ['Male', 'Female'].map((String value) {
            return DropdownMenuItem<String>(value: value, child: Text(value));
          }).toList(),
          onChanged: (String? newValue) {
            if (newValue != null) {
              setState(() {
                _selectedGender = newValue;
              });
            }
          },
        ),
      ),
    );
  }

  Widget _buildMobileField(AppColors colors) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Country code selector
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
          decoration: BoxDecoration(
            color: colors.surface,
            border: Border.all(color: colors.border),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              // Indonesia flag placeholder
              Container(
                width: 24,
                height: 16,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2),
                ),
                child: Column(
                  children: [
                    Expanded(child: Container(color: Colors.red)),
                    Expanded(child: Container(color: Colors.white)),
                  ],
                ),
              ),
              SizedBox(width: 8),
              Text(
                "+62",
                style: AppTextStyles.body(context, FontEngine.google),
              ),
            ],
          ),
        ),
        SizedBox(width: 12),
        // Phone number field
        Expanded(
          child: AppTextField(
            controller: _mobileController,
            keyboardType: TextInputType.phone,
            validator: (_) => _registerController.mobileError,
          ),
        ),
      ],
    );
  }
}
