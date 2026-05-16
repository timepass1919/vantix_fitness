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
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildTopBar(),
            const SizedBox(height: 32),
            _buildTitle(),
            const SizedBox(height: 32),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    Expanded(
                      child: _buildGenderCard(
                        'male', 
                        'MALE', 
                        'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?q=80&w=1000', // Professional athlete
                        controller
                      )
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: _buildGenderCard(
                        'female', 
                        'FEMALE', 
                        'https://images.unsplash.com/photo-1518310383802-640c2de311b2?q=80&w=1000', // Modest, professional athlete
                        controller
                      )
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            _buildNextButton(controller),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          GestureDetector(onTap: () => Get.back(), child: const Icon(Icons.arrow_back, color: AppColors.textPrimary)),
          const SizedBox(width: 16),
          Text('VANTIX FITNESS', style: GoogleFonts.bebasNeue(color: AppColors.primary, fontSize: 20, letterSpacing: 2)),
        ],
      ),
    );
  }

  Widget _buildTitle() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('SELECT YOUR', style: GoogleFonts.bebasNeue(color: AppColors.textPrimary, fontSize: 36, height: 1.1)),
          Text('PROTOCOL ALPHA', style: GoogleFonts.bebasNeue(color: AppColors.primary, fontSize: 36, height: 1.1, fontStyle: FontStyle.italic)),
        ],
      ),
    );
  }

  Widget _buildGenderCard(String id, String label, String imageUrl, OnboardingController controller) {
    return Obx(() {
      final bool isSelected = controller.selectedGender.value == id;
      return GestureDetector(
        onTap: () => controller.setGender(id),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isSelected ? AppColors.primary : AppColors.border, width: isSelected ? 3 : 1),
            image: DecorationImage(
              image: NetworkImage(imageUrl),
              fit: BoxFit.cover,
              alignment: const Alignment(0, -0.2), // Center focus more towards the athlete
              colorFilter: ColorFilter.mode(
                isSelected ? AppColors.primary.withValues(alpha: 0.2) : Colors.black.withValues(alpha: 0.6),
                BlendMode.darken,
              ),
            ),
          ),
          child: Stack(
            children: [
              if (isSelected)
                Positioned(
                  top: 16, right: 16,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                    child: const Icon(Icons.check, color: AppColors.textDark, size: 18),
                  ),
                ),
              Positioned(
                bottom: 20,
                left: 20,
                child: Text(
                  label, 
                  style: GoogleFonts.bebasNeue(
                    color: isSelected ? AppColors.primary : Colors.white, 
                    fontSize: 32, 
                    letterSpacing: 2
                  )
                ),
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildNextButton(OnboardingController controller) {
    return Obx(() {
      final bool active = controller.selectedGender.value.isNotEmpty;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: GestureDetector(
          onTap: active ? () => Get.to(() => const GoalScreen()) : null,
          child: Container(
            width: double.infinity, height: 56,
            decoration: BoxDecoration(color: active ? AppColors.primary : AppColors.surface, borderRadius: BorderRadius.circular(4)),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('CONTINUE', style: GoogleFonts.bebasNeue(color: active ? AppColors.textDark : AppColors.textSecondary, fontSize: 20, letterSpacing: 2)),
                const SizedBox(width: 8),
                Icon(Icons.arrow_forward, color: active ? AppColors.textDark : AppColors.textSecondary),
              ],
            ),
          ),
        ),
      );
    });
  }
}
