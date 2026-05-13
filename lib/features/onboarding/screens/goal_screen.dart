import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import 'focus_area_screen.dart';

class GoalScreen extends StatelessWidget {
  const GoalScreen({super.key});

  static const List<Map<String, String>> goals = [
    {'title': 'LOSE WEIGHT', 'desc': 'Sustainable fat loss and body toning'},
    {'title': 'BUILD MUSCLE', 'desc': 'Hypertrophy focused training for mass'},
    {'title': 'STAY FIT', 'desc': 'Maintain health and daily energy levels'},
    {'title': 'IMPROVE ENDURANCE', 'desc': 'Cardiovascular performance and stamina'},
    {'title': 'GET STRONGER', 'desc': 'Pure power and structural strength'},
  ];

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
              const SizedBox(height: 32),
              _buildTitle(),
              const SizedBox(height: 24),
              Expanded(
                child: ListView.separated(
                  itemCount: goals.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final goal = goals[index];
                    return Obx(() {
                      final bool isSelected =
                          controller.selectedGoal.value == goal['title'];
                      return GestureDetector(
                        onTap: () => controller.setGoal(goal['title']!),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primary
                                  : AppColors.border,
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary.withValues(alpha: 0.15)
                                      : AppColors.surfaceLight,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  Icons.fitness_center,
                                  color: isSelected
                                      ? AppColors.primary
                                      : AppColors.textSecondary,
                                  size: 22,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      goal['title']!,
                                      style: GoogleFonts.bebasNeue(
                                        color: isSelected
                                            ? AppColors.primary
                                            : AppColors.textPrimary,
                                        fontSize: 18,
                                        letterSpacing: 1,
                                      ),
                                    ),
                                    Text(
                                      goal['desc']!,
                                      style: GoogleFonts.inter(
                                        color: AppColors.textSecondary,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (isSelected)
                                Container(
                                  width: 24,
                                  height: 24,
                                  decoration: const BoxDecoration(
                                    color: AppColors.primary,
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                    Icons.check,
                                    color: AppColors.textDark,
                                    size: 16,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    });
                  },
                ),
              ),
              _buildProTip(),
              const SizedBox(height: 16),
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
      children: [
        GestureDetector(
          onTap: () => Get.back(),
          child: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
        ),
        const SizedBox(width: 16),
        Text(
          'VANTIX FITNESS',
          style: GoogleFonts.bebasNeue(
            color: AppColors.primary,
            fontSize: 20,
            letterSpacing: 2,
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
          'WHAT IS YOUR\nGOAL?',
          style: GoogleFonts.bebasNeue(
            color: AppColors.textPrimary,
            fontSize: 36,
            height: 1.1,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'CHOOSE YOUR MAIN FITNESS OBJECTIVE',
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 11,
            letterSpacing: 1.5,
          ),
        ),
      ],
    );
  }

  Widget _buildProTip() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              'PRO TIP',
              style: GoogleFonts.inter(
                color: AppColors.textDark,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: RichText(
              text: TextSpan(
                text: 'Consistency is the ',
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
                children: [
                  TextSpan(
                    text: 'Key',
                    style: GoogleFonts.inter(
                      color: AppColors.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: ' to Performance.',
                    style: GoogleFonts.inter(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextButton(OnboardingController controller) {
    return Obx(() {
      final bool isEnabled = controller.selectedGoal.value.isNotEmpty;
      return GestureDetector(
        onTap: isEnabled
            ? () => Get.to(
                  () => const FocusAreaScreen(),
                  transition: Transition.rightToLeft,
                )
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
