import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import 'gender_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Controller register karo
    Get.put(OnboardingController());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Stack(
        children: [
          // Background image
          Positioned.fill(
            child: Image.asset(
              'assets/images/splash_bg.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF1A1A1A), AppColors.background],
                  ),
                ),
              ),
            ),
          ),

          // Dark overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.3),
                    Colors.black.withOpacity(0.85),
                  ],
                ),
              ),
            ),
          ),

          // Content
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  // Logo
                  Row(
                    children: [
                      Text(
                        'VANTIX ',
                        style: GoogleFonts.bebasNeue(
                          color: AppColors.primary,
                          fontSize: 26,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        'FITNESS',
                        style: GoogleFonts.bebasNeue(
                          color: AppColors.textPrimary,
                          fontSize: 26,
                          letterSpacing: 2,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 30,
                        height: 2,
                        color: AppColors.textPrimary,
                      ),
                    ],
                  ),

                  const Spacer(),

                  // Main headline
                  Text(
                    'BUILD YOUR',
                    style: GoogleFonts.bebasNeue(
                      color: AppColors.textPrimary,
                      fontSize: 52,
                      height: 1.1,
                    ),
                  ),
                  Text(
                    'BEST BODY,',
                    style: GoogleFonts.bebasNeue(
                      color: AppColors.primary,
                      fontSize: 52,
                      fontStyle: FontStyle.italic,
                      height: 1.1,
                    ),
                  ),
                  Text(
                    'ONE DAY AT\nA TIME.',
                    style: GoogleFonts.bebasNeue(
                      color: AppColors.textPrimary,
                      fontSize: 52,
                      height: 1.1,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Subtitle
                  Row(
                    children: [
                      Container(
                        width: 30,
                        height: 2,
                        color: AppColors.textSecondary,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'PROFESSIONAL GRADE\nPERFORMANCE',
                        style: GoogleFonts.inter(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Get Started Button
                  ElevatedButton(
                    onPressed: () => Get.to(
                      () => GenderScreen(),
                      transition: Transition.rightToLeft,
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      minimumSize: const Size(double.infinity, 56),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'GET STARTED',
                          style: GoogleFonts.bebasNeue(
                            color: AppColors.textDark,
                            fontSize: 20,
                            letterSpacing: 2,
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward,
                          color: AppColors.textDark,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Sign In
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: 'ALREADY A MEMBER? ',
                        style: GoogleFonts.inter(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                          letterSpacing: 1,
                        ),
                        children: [
                          TextSpan(
                            text: 'SIGN IN',
                            style: GoogleFonts.inter(
                              color: AppColors.primary,
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Page indicators
                  Row(
                    children: List.generate(3, (index) => Container(
                      margin: const EdgeInsets.only(right: 6),
                      width: index == 0 ? 30 : 12,
                      height: 3,
                      decoration: BoxDecoration(
                        color: index == 0
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    )),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
