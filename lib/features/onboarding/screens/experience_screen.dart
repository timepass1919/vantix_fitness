import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import 'diet_screen.dart';

class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  static const List<Map<String, dynamic>> experienceLevels = [
    {
      'id': 'beginner',
      'title': 'Beginner',
      'desc': 'New to exercise or just getting started',
      'icon': Icons.fitness_center,
      'isPopular': false,
    },
    {
      'id': 'intermediate',
      'title': 'Intermediate',
      'desc': 'Some experience with regular workouts',
      'icon': Icons.bolt,
      'isPopular': true,
    },
    {
      'id': 'advanced',
      'title': 'Advanced',
      'desc': 'Experienced with consistent training',
      'icon': Icons.emoji_events,
      'isPopular': false,
    },
  ];

  static const List<String> durations = [
    'Less than 3 months',
    '3-6 months',
    '6-12 months',
    '1-2 years',
    '2+ years'
  ];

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
                      "What's your fitness\nexperience?",
                      style: GoogleFonts.bebasNeue(
                        color: AppColors.textPrimary,
                        fontSize: 36,
                        letterSpacing: 1,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'HELP US CUSTOMIZE YOUR WORKOUTS',
                      style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 32),

                    ...experienceLevels.map((level) => _buildExperienceCard(level, controller)),

                    const SizedBox(height: 32),
                    Text(
                      'How long have you been training?',
                      style: GoogleFonts.inter(
                        color: AppColors.textPrimary,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: durations.map((duration) => _buildDurationChip(duration, controller)).toList(),
                    ),

                    const SizedBox(height: 32),
                    _buildCoachInsight(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                children: [
                  Text(
                    'ENCRYPTING PROFILE DATA FOR LOCAL VAULT STORAGE',
                    style: GoogleFonts.inter(
                      color: AppColors.textSecondary.withValues(alpha: 0.5),
                      fontSize: 9,
                      letterSpacing: 1,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  _buildNextButton(controller),
                ],
              ),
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
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.arrow_back, color: AppColors.textPrimary, size: 20),
            ),
          ),
          const Spacer(),
          Text(
            'VANTIX FITNESS',
            style: GoogleFonts.bebasNeue(
              color: AppColors.primary,
              fontSize: 20,
              letterSpacing: 2,
              fontStyle: FontStyle.italic,
            ),
          ),
          const Spacer(),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildExperienceCard(Map<String, dynamic> level, OnboardingController controller) {
    return Obx(() {
      final bool isSelected = controller.selectedExperience.value == level['id'];

      return GestureDetector(
        onTap: () => controller.selectedExperience.value = level['id'],
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withValues(alpha: 0.05) : AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary.withValues(alpha: 0.15) : AppColors.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  level['icon'] as IconData,
                  color: isSelected ? AppColors.primary : AppColors.textSecondary,
                  size: 24,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          level['title'] as String,
                          style: GoogleFonts.inter(
                            color: isSelected ? AppColors.primary : AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        if (level['isPopular'] == true) ...[
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              'POPULAR',
                              style: GoogleFonts.inter(
                                color: AppColors.textDark,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      level['desc'] as String,
                      style: GoogleFonts.inter(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                        height: 1.3,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: 2,
                  ),
                  color: isSelected ? AppColors.primary : Colors.transparent,
                ),
                child: isSelected
                    ? const Icon(Icons.check, color: AppColors.textDark, size: 14)
                    : null,
              ),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildDurationChip(String duration, OnboardingController controller) {
    return Obx(() {
      final bool isSelected = controller.trainingDuration.value == duration;
      return GestureDetector(
        onTap: () => controller.trainingDuration.value = duration,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : AppColors.surface,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border,
            ),
          ),
          child: Text(
            duration,
            style: GoogleFonts.inter(
              color: isSelected ? AppColors.textDark : AppColors.textPrimary,
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      );
    });
  }

  Widget _buildCoachInsight() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              'COACH INSIGHT',
              style: GoogleFonts.inter(
                color: AppColors.primary,
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '"Intermediate users typically see the fastest strength gains when focused on progressive overload and compound movements."',
            style: GoogleFonts.inter(
              color: AppColors.textPrimary,
              fontSize: 14,
              fontStyle: FontStyle.italic,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  // YAHAN FIX KIYA HAI
  Widget _buildNextButton(OnboardingController controller) {
    return Obx(() {
      final bool isEnabled = controller.selectedExperience.value.isNotEmpty &&
          controller.trainingDuration.value.isNotEmpty;
      return GestureDetector(
        onTap: isEnabled ? () {
          // Navigation line active kar di gayi hai
          Get.to(() => const DietScreen(), transition: Transition.rightToLeft);
        } : null,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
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
                'CONTINUE',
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