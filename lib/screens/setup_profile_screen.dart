import 'package:flutter/material.dart';
import '../widgets/common_widgets.dart';
import '../utils/app_constants.dart';
import 'notifications_screen.dart';

class SetupProfileScreen extends StatefulWidget {
  const SetupProfileScreen({Key? key}) : super(key: key);

  @override
  State<SetupProfileScreen> createState() => _SetupProfileScreenState();
}

class _SetupProfileScreenState extends State<SetupProfileScreen> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _dobController = TextEditingController();
  final TextEditingController _genderController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              // Header with back arrow and skip
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BackArrow(
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const NotificationsScreen(),
                        ),
                      );
                    },
                    child: Text(
                      'Skip',
                      style: AppTextStyles.subheading.copyWith(
                        color: AppColors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              // Title and subtitle
              Text(
                'Setup your user profile',
                style: AppTextStyles.heading.copyWith(
                  fontFamily: 'Inter',
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                'Enter your basic user bio',
                style: AppTextStyles.subheading.copyWith(
                  fontFamily: 'Inter',
                  color: AppColors.black.withOpacity(0.67),
                ),
              ),
              const SizedBox(height: 40),
              // Form fields
              Expanded(
                child: Column(
                  children: [
                    _buildTextField(_firstNameController, 'First name'),
                    const SizedBox(height: 20),
                    _buildTextField(_lastNameController, 'Last name'),
                    const SizedBox(height: 20),
                    _buildTextField(_phoneController, 'Phone number', TextInputType.phone),
                    const SizedBox(height: 20),
                    _buildTextField(_dobController, 'Date of Birth'),
                    const SizedBox(height: 20),
                    _buildTextField(_genderController, 'Gender'),
                    const Spacer(),
                    // Submit Button
                    Center(
                      child: GradientButton(
                        text: 'Submit',
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const NotificationsScreen(),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String hintText, [TextInputType? keyboardType]) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.black.withOpacity(0.75),
          width: 1,
        ),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        style: AppTextStyles.bodyText,
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: AppTextStyles.hintText,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 21,
            vertical: 17,
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    _genderController.dispose();
    super.dispose();
  }
}
