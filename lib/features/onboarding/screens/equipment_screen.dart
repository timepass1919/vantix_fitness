import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import 'experience_screen.dart';

class EquipmentScreen extends StatelessWidget {
  const EquipmentScreen({super.key});

  static const List<Map<String, dynamic>> workoutPlaces = [
    {'title': 'GYM', 'desc': 'Full equipment access', 'icon': Icons.fitness_center},
    {'title': 'HOME', 'desc': 'Minimal setup', 'icon': Icons.home},
    {'title': 'OUTDOOR', 'desc': 'Parks & open space', 'icon': Icons.park},
  ];

  static const List<Map<String, dynamic>> equipmentList = [
    {'title': 'Dumbbells', 'icon': Icons.fitness_center},
    {'title': 'Barbell', 'icon': Icons.sports_gymnastics},
    {'title': 'Pull-up Bar', 'icon': Icons.straighten},
    {'title': 'Resistance Bands', 'icon': Icons.loop},
    {'title': 'Kettlebell', 'icon': Icons.circle_outlined},
    {'title': 'Bench', 'icon': Icons.airline_seat_flat},
    {'title': 'Cables', 'icon': Icons.cable},
    {'title': 'None', 'icon': Icons.block},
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
            _buildHeader(),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('WHERE DO YOU TRAIN?',
                        style: GoogleFonts.inter(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                            letterSpacing: 1.5)),
                    const SizedBox(height: 12),
                    // Place selector — each card has its own Obx
                    Row(
                      children: workoutPlaces.map((place) {
                        return Expanded(
                          child: Obx(() {
                            final bool isSelected =
                                controller.selectedWorkoutPlace.value ==
                                    place['title'];
                            return GestureDetector(
                              onTap: () => controller.selectedWorkoutPlace
                                  .value = place['title'] as String,
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 200),
                                margin: const EdgeInsets.only(right: 10),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 16),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? AppColors.primary.withOpacity(0.1)
                                      : AppColors.surface,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.border,
                                      width: isSelected ? 2 : 1),
                                ),
                                child: Column(
                                  children: [
                                    Icon(place['icon'] as IconData,
                                        color: isSelected
                                            ? AppColors.primary
                                            : AppColors.textSecondary,
                                        size: 28),
                                    const SizedBox(height: 8),
                                    Text(place['title'] as String,
                                        style: GoogleFonts.bebasNeue(
                                            color: isSelected
                                                ? AppColors.primary
                                                : AppColors.textPrimary,
                                            fontSize: 14,
                                            letterSpacing: 1)),
                                    Text(place['desc'] as String,
                                        style: GoogleFonts.inter(
                                            color: AppColors.textSecondary,
                                            fontSize: 10),
                                        textAlign: TextAlign.center),
                                  ],
                                ),
                              ),
                            );
                          }),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 28),
                    Text('AVAILABLE EQUIPMENT',
                        style: GoogleFonts.inter(
                            color: AppColors.textSecondary,
                            fontSize: 11,
                            letterSpacing: 1.5)),
                    const SizedBox(height: 12),
                    // Equipment grid — each tile has its own Obx
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 12,
                              mainAxisSpacing: 12,
                              childAspectRatio: 2.8),
                      itemCount: equipmentList.length,
                      itemBuilder: (context, index) {
                        final eq = equipmentList[index];
                        return Obx(() {
                          final bool isSelected = controller.selectedEquipment
                              .contains(eq['title']);
                          return GestureDetector(
                            onTap: () => controller
                                .toggleEquipment(eq['title'] as String),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? AppColors.primary.withOpacity(0.1)
                                    : AppColors.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: isSelected
                                        ? AppColors.primary
                                        : AppColors.border,
                                    width: isSelected ? 2 : 1),
                              ),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14),
                              child: Row(
                                children: [
                                  Icon(eq['icon'] as IconData,
                                      color: isSelected
                                          ? AppColors.primary
                                          : AppColors.textSecondary,
                                      size: 18),
                                  const SizedBox(width: 10),
                                  Text(eq['title'] as String,
                                      style: GoogleFonts.inter(
                                          color: isSelected
                                              ? AppColors.primary
                                              : AppColors.textPrimary,
                                          fontSize: 13,
                                          fontWeight: FontWeight.w500)),
                                  const Spacer(),
                                  if (isSelected)
                                    const Icon(Icons.check_circle,
                                        color: AppColors.primary, size: 16),
                                ],
                              ),
                            ),
                          );
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Obx(() {
                final bool isEnabled =
                    controller.selectedWorkoutPlace.value.isNotEmpty;
                return GestureDetector(
                  onTap: isEnabled
                      ? () => Get.to(() => const ExperienceScreen(),
                          transition: Transition.rightToLeft)
                      : null,
                  child: Container(
                    width: double.infinity,
                    height: 56,
                    decoration: BoxDecoration(
                        color: isEnabled
                            ? AppColors.primary
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(4)),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('NEXT',
                            style: GoogleFonts.bebasNeue(
                                color: isEnabled
                                    ? AppColors.textDark
                                    : AppColors.textSecondary,
                                fontSize: 20,
                                letterSpacing: 2)),
                        Icon(Icons.arrow_forward,
                            color: isEnabled
                                ? AppColors.textDark
                                : AppColors.textSecondary),
                      ],
                    ),
                  ),
                );
              }),
            ),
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
          GestureDetector(
            onTap: () => Get.back(),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(10)),
              child: const Icon(Icons.arrow_back,
                  color: AppColors.textPrimary, size: 20),
            ),
          ),
          const Spacer(),
          Text('VANTIX FITNESS',
              style: GoogleFonts.bebasNeue(
                  color: AppColors.primary,
                  fontSize: 20,
                  letterSpacing: 2)),
          const Spacer(),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('YOUR SETUP',
              style: GoogleFonts.bebasNeue(
                  color: AppColors.textPrimary,
                  fontSize: 38,
                  letterSpacing: 2,
                  fontStyle: FontStyle.italic)),
          Text('CONFIGURE YOUR TRAINING ENVIRONMENT',
              style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 10,
                  letterSpacing: 1.5)),
        ],
      ),
    );
  }
}
