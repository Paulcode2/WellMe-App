import 'package:flutter/material.dart';
import '../widgets/common_widgets.dart';
import '../utils/app_constants.dart';

class InterestsScreen extends StatefulWidget {
  const InterestsScreen({Key? key}) : super(key: key);

  @override
  State<InterestsScreen> createState() => _InterestsScreenState();
}

class _InterestsScreenState extends State<InterestsScreen> {
  final List<String> _interests = [
    'Mental Health',
    'fitness',
    'Sleep better',
    'Hygiene',
    'Improve Diet',
    'Log symptoms',
  ];

  final Set<String> _selectedInterests = {};

  void _toggleInterest(String interest) {
    setState(() {
      if (_selectedInterests.contains(interest)) {
        _selectedInterests.remove(interest);
      } else {
        _selectedInterests.add(interest);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 21),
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
                      // Navigate to main app or complete onboarding
                      _completeOnboarding();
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
                'What are you interested in?',
                style: AppTextStyles.heading.copyWith(
                  fontSize: 23,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 15),
              Text(
                'You can select more than one.',
                style: AppTextStyles.bodyText.copyWith(
                  fontSize: 16,
                  color: AppColors.black,
                ),
              ),
              const SizedBox(height: 40),
              // Interest chips grid
              Expanded(
                child: Column(
                  children: [
                    // First row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InterestChip(
                          label: _interests[0], // Mental Health
                          isSelected: _selectedInterests.contains(_interests[0]),
                          onTap: () => _toggleInterest(_interests[0]),
                        ),
                        InterestChip(
                          label: _interests[1], // fitness
                          isSelected: _selectedInterests.contains(_interests[1]),
                          onTap: () => _toggleInterest(_interests[1]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    // Second row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InterestChip(
                          label: _interests[2], // Sleep better
                          isSelected: _selectedInterests.contains(_interests[2]),
                          onTap: () => _toggleInterest(_interests[2]),
                        ),
                        InterestChip(
                          label: _interests[3], // Hygiene
                          isSelected: _selectedInterests.contains(_interests[3]),
                          onTap: () => _toggleInterest(_interests[3]),
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    // Third row
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InterestChip(
                          label: _interests[4], // Improve Diet
                          isSelected: _selectedInterests.contains(_interests[4]),
                          onTap: () => _toggleInterest(_interests[4]),
                        ),
                        InterestChip(
                          label: _interests[5], // Log symptoms
                          isSelected: _selectedInterests.contains(_interests[5]),
                          onTap: () => _toggleInterest(_interests[5]),
                        ),
                      ],
                    ),
                    const Spacer(),
                    // Continue Button
                    Center(
                      child: GradientButton(
                        text: 'Continue',
                        onPressed: () {
                          _completeOnboarding();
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

  void _completeOnboarding() {
    // Show success dialog or navigate to main app
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Welcome to WellMe!'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Your account has been set up successfully.'),
              if (_selectedInterests.isNotEmpty) ...[
                const SizedBox(height: 10),
                const Text('Selected interests:'),
                Text(_selectedInterests.join(', ')),
              ],
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                // Navigate to main app
              },
              child: const Text('Get Started'),
            ),
          ],
        );
      },
    );
  }
}
