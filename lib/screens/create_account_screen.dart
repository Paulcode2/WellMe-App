import 'package:flutter/material.dart';
import '../widgets/common_widgets.dart';
import '../utils/app_constants.dart';
import 'setup_profile_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({Key? key}) : super(key: key);

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),
              BackArrow(
                onPressed: () => Navigator.of(context).pop(),
              ),
              const SizedBox(height: 20),
              Text(
                'Create Account',
                style: AppTextStyles.heading.copyWith(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Sign Up to continue',
                style: AppTextStyles.subheading,
              ),
              const SizedBox(height: 40),
              // Email Address with Mobile Number option
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Email Address',
                    style: AppTextStyles.bodyText.copyWith(
                      color: AppColors.black.withOpacity(0.81),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Handle mobile number option
                    },
                    child: Text(
                      'Mobile Number?',
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.black.withOpacity(0.27),
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  style: AppTextStyles.bodyText,
                  decoration: InputDecoration(
                    hintText: 'Enter email address',
                    hintStyle: AppTextStyles.hintText,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 21,
                      vertical: 17,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // Password Field
              Text(
                'Password',
                style: AppTextStyles.bodyText.copyWith(
                  color: AppColors.black.withOpacity(0.81),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.black.withOpacity(0.27),
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: _passwordController,
                  obscureText: !_isPasswordVisible,
                  style: AppTextStyles.bodyText,
                  decoration: InputDecoration(
                    hintText: 'Create password',
                    hintStyle: AppTextStyles.hintText,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 21,
                      vertical: 17,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                        color: AppColors.black,
                        size: 21,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              // Confirm Password Field
              Text(
                'confirm Password',
                style: AppTextStyles.bodyText.copyWith(
                  color: AppColors.black.withOpacity(0.81),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: AppColors.black.withOpacity(0.27),
                    width: 1,
                  ),
                ),
                child: TextField(
                  controller: _confirmPasswordController,
                  obscureText: !_isConfirmPasswordVisible,
                  style: AppTextStyles.bodyText,
                  decoration: InputDecoration(
                    hintText: 'Re-enter password',
                    hintStyle: AppTextStyles.hintText,
                    border: InputBorder.none,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 21,
                      vertical: 17,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isConfirmPasswordVisible ? Icons.visibility : Icons.visibility_off,
                        color: AppColors.black,
                        size: 21,
                      ),
                      onPressed: () {
                        setState(() {
                          _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
                        });
                      },
                    ),
                  ),
                ),
              ),
              const Spacer(),
              // Sign Up Button
              Center(
                child: GradientButton(
                  text: 'Sign Up',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SetupProfileScreen(),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 30),
              // Login Link
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account? ',
                      style: AppTextStyles.bodyText.copyWith(
                        color: AppColors.black.withOpacity(0.65),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Handle login navigation
                      },
                      child: Text(
                        'Login',
                        style: AppTextStyles.bodyText.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}
