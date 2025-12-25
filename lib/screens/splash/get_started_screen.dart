import 'package:flutter/material.dart';
import '../../constants/colors.dart';

class GetStartedScreen extends StatefulWidget {
  const GetStartedScreen({super.key});

  @override
  State<GetStartedScreen> createState() => _GetStartedScreenState();
}

class _GetStartedScreenState extends State<GetStartedScreen> {
  String selectedGender = 'Women'; // Default selection

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFB4A0FA), // Light purple
              Color(0xFF9775FA), // Medium purple
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Hero Image
              Expanded(
                flex: 8,
                child: Container(
                  alignment: Alignment.center,
                  child: Transform.scale(
                    scale: 2.0,
                    child: Image.asset(
                      'assets/images/onboarding_hero.png',
                      fit: BoxFit.contain,
                      alignment: Alignment.center,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          padding: const EdgeInsets.all(40),
                          child: Icon(
                            Icons.store,
                            size: 180,
                            color: Colors.white.withOpacity(0.8),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),

              // Bottom Card
              Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Title
                      RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          style: TextStyle(
                            fontSize: 28,
                            color: AppColors.textMain,
                            fontWeight: FontWeight.w600,
                          ),
                          children: [
                            TextSpan(
                              text: 'Look Good,',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            TextSpan(text: ' Feel Good'),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Subtitle
                      const Text(
                        'Create your individual & unique style and look amazing everyday.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 15,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 30),

                      // Gender Selection Row
                      Row(
                        children: [
                          Expanded(
                            child: _buildGenderButton(
                              label: 'Men',
                              isSelected: selectedGender == 'Men',
                              onTap: () {
                                setState(() {
                                  selectedGender = 'Men';
                                });
                                // Navigate to next screen
                                Future.delayed(
                                  const Duration(milliseconds: 300),
                                  () {
                                    Navigator.pushNamed(
                                      context,
                                      '/social_auth',
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 15),
                          Expanded(
                            child: _buildGenderButton(
                              label: 'Women',
                              isSelected: selectedGender == 'Women',
                              onTap: () {
                                setState(() {
                                  selectedGender = 'Women';
                                });
                                // Navigate to next screen
                                Future.delayed(
                                  const Duration(milliseconds: 300),
                                  () {
                                    Navigator.pushNamed(
                                      context,
                                      '/social_auth',
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Skip Button
                      TextButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/social_auth');
                        },
                        child: const Text(
                          'Skip',
                          style: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGenderButton({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 65,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : AppColors.textSecondary,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
