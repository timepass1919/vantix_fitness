import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import 'goal_screen.dart';

class GenderScreen extends StatelessWidget {
  const GenderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<OnboardingController>();
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              _buildTopBar(),
              const SizedBox(height: 40),
              _buildTitle(),
              const SizedBox(height: 40),
              _buildGenderCards(controller),
              const Spacer(),
              _buildNextButton(controller),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
        ),
        Text(
          'VANTIX FITNESS',
          style: GoogleFonts.bebasNeue(
            color: AppColors.primary,
            fontSize: 20,
            letterSpacing: 2,
          ),
        ),
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: const Icon(
            Icons.question_mark,
            color: AppColors.textPrimary,
            size: 18,
          ),
        ),
      ],
    );
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'CHOOSE YOUR',
          style: GoogleFonts.bebasNeue(
            color: AppColors.textPrimary,
            fontSize: 38,
            height: 1.1,
          ),
        ),
        Text(
          'GENDER',
          style: GoogleFonts.bebasNeue(
            color: AppColors.primary,
            fontSize: 38,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'PERSONALIZE YOUR TRAINING PROTOCOLS',
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 11,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildGenderCards(OnboardingController controller) {
    return Obx(
      () => Row(
        children: [
          Expanded(
            child: _buildCard('Male', 'PROTOCOL ALPHA', Icons.person, controller),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: _buildCard('Female', 'PROTOCOL BETA', Icons.person_2, controller),
          ),
        ],
      ),
    );
  }

  Widget _buildCard(String gender, String protocol, IconData icon, OnboardingController controller) {
    final bool isSelected = controller.selectedGender.value == gender;
    return GestureDetector(
      onTap: () => controller.setGender(gender),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        height: 280,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.primary : Colors.transparent,
            width: 2,
          ),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Container(
                width: double.infinity,
                height: double.infinity,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0xFF2A2A2A), Color(0xFF1A1A1A)],
                  ),
                ),
                child: Center(
                  child: Icon(icon, size: 100, color: Colors.white.withOpacity(0.08)),
                ),
              ),
            ),
            if (isSelected)
              Positioned(
                top: 12,
                left: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    'SELECTED',
                    style: GoogleFonts.inter(
                      color: AppColors.textDark,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Colors.black.withOpacity(0.8)],
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(10),
                    bottomRight: Radius.circular(10),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      gender.toUpperCase(),
                      style: GoogleFonts.bebasNeue(
                        color: AppColors.textPrimary,
                        fontSize: 22,
                      ),
                    ),
                    Text(
                      protocol,
                      style: GoogleFonts.inter(
                        color: AppColors.primary,
                        fontSize: 10,
                        letterSpacing: 1,
                      ),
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

  Widget _buildNextButton(OnboardingController controller) {
    return Obx(() {
      final bool isEnabled = controller.selectedGender.value.isNotEmpty;
      return GestureDetector(
        onTap: isEnabled
            ? () => Get.to(() => const GoalScreen(), transition: Transition.rightToLeft)
            : null,
        child: Container(
          width: double.infinity,
          height: 56,
          decoration: BoxDecoration(
            color: isEnabled ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(4),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'NEXT',
                style: GoogleFonts.bebasNeue(
                  color: isEnabled ? AppColors.textDark : AppColors.textSecondary,
                  fontSize: 20,
                  letterSpacing: 2,
                ),
              ),
              Icon(
                Icons.arrow_forward,
                color: isEnabled ? AppColors.textDark : AppColors.textSecondary,
              ),
            ],
          ),
        ),
      );
    });
  }
}
