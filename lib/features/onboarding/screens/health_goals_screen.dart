import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import 'diet_screen.dart';

class HealthGoalsScreen extends StatelessWidget {
  const HealthGoalsScreen({super.key});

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
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "What are your\nhealth targets?",
                      style: GoogleFonts.bebasNeue(
                        color: AppColors.textPrimary,
                        fontSize: 36,
                        letterSpacing: 1,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'ESTABLISH RECOVERY AND HYDRATION BASELINES',
                      style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 40),

                    _buildGoalSlider(
                      "SLEEP TARGET",
                      "HOURS / NIGHT",
                      controller.sleepGoalHours,
                      4, 12, 0.5,
                      Icons.bedtime,
                    ),

                    const SizedBox(height: 40),

                    _buildGoalSlider(
                      "HYDRATION TARGET",
                      "LITERS / DAY",
                      controller.waterGoalLiters,
                      1, 8, 0.1,
                      Icons.water_drop,
                    ),

                    const SizedBox(height: 40),
                    _buildInsightCard(),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: _buildNextButton(),
            ),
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
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.arrow_back, color: AppColors.textPrimary, size: 20),
            ),
          ),
          const Spacer(),
          Text('VANTIX FITNESS', style: GoogleFonts.bebasNeue(color: AppColors.primary, fontSize: 20, letterSpacing: 2)),
          const Spacer(),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildGoalSlider(String title, String unit, RxDouble val, double min, double max, double div, IconData icon) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 18),
            const SizedBox(width: 8),
            Text(title, style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1)),
          ],
        ),
        const SizedBox(height: 20),
        Obx(() => Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(val.value.toStringAsFixed(1), style: GoogleFonts.bebasNeue(color: AppColors.primary, fontSize: 48)),
                const SizedBox(width: 8),
                Text(unit, style: GoogleFonts.bebasNeue(color: AppColors.textSecondary, fontSize: 16)),
              ],
            ),
            Slider(
              value: val.value,
              min: min, max: max,
              divisions: ((max - min) / div).round(),
              activeColor: AppColors.primary,
              inactiveColor: AppColors.surface,
              onChanged: (v) => val.value = v,
            ),
          ],
        )),
      ],
    );
  }

  Widget _buildInsightCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.info_outline, color: AppColors.textSecondary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              "Proper recovery and hydration are essential for maintaining peak performance and metabolic health.",
              style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 13, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton() {
    return GestureDetector(
      onTap: () => Get.to(() => const DietScreen(), transition: Transition.rightToLeft),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(4)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('CONTINUE', style: GoogleFonts.bebasNeue(color: AppColors.textDark, fontSize: 20, letterSpacing: 2)),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward, color: AppColors.textDark),
          ],
        ),
      ),
    );
  }
}
