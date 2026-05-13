import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import 'experience_screen.dart';

class EquipmentScreen extends StatelessWidget {
  const EquipmentScreen({super.key});

  static const List<Map<String, dynamic>> workoutPlaces = [
    {'title': 'Gym', 'desc': 'Full commercial equipment access', 'icon': Icons.fitness_center},
    {'title': 'Home', 'desc': 'Limited or basic gear available', 'icon': Icons.home_outlined},
    {'title': 'Outdoor', 'desc': 'Open spaces and park equipment', 'icon': Icons.park_outlined},
  ];

  static const List<Map<String, dynamic>> equipmentList = [
    {'title': 'Dumbbells', 'icon': Icons.fitness_center},
    {'title': 'Barbell', 'icon': Icons.sports_gymnastics},
    {'title': 'Resistance Bands', 'icon': Icons.loop},
    {'title': 'Treadmill', 'icon': Icons.directions_run},
    {'title': 'Bench', 'icon': Icons.airline_seat_flat},
    {'title': 'Pull-up Bar', 'icon': Icons.straighten},
    {'title': 'No Equipment', 'icon': Icons.remove_circle_outline},
    {'title': 'Other', 'icon': Icons.more_horiz},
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
                    Text('ONBOARDING', style: GoogleFonts.inter(color: AppColors.primary, fontSize: 11, letterSpacing: 2, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 4),
                    Text('EQUIPMENT &\nENVIRONMENT', style: GoogleFonts.bebasNeue(color: AppColors.textPrimary, fontSize: 36, letterSpacing: 1, height: 1.1)),
                    const SizedBox(height: 28),
                    Row(children: [
                      Text('Where do you usually work out?', style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 15, fontWeight: FontWeight.w600)),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(color: AppColors.primary.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(4), border: Border.all(color: AppColors.primary.withValues(alpha: 0.4))),
                        child: Text('REQUIRED', style: GoogleFonts.inter(color: AppColors.primary, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      ),
                    ]),
                    const SizedBox(height: 12),
                    ...workoutPlaces.map((place) => Obx(() {
                      final bool isSelected = controller.selectedWorkoutPlace.value == place['title'];
                      return GestureDetector(
                        onTap: () => controller.selectedWorkoutPlace.value = place['title'] as String,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary.withValues(alpha: 0.07) : AppColors.surface,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: isSelected ? AppColors.primary : AppColors.border, width: isSelected ? 2 : 1),
                          ),
                          child: Row(children: [
                            Container(
                              width: 42, height: 42,
                              decoration: BoxDecoration(color: isSelected ? AppColors.primary.withValues(alpha: 0.15) : AppColors.background, borderRadius: BorderRadius.circular(10)),
                              child: Icon(place['icon'] as IconData, color: isSelected ? AppColors.primary : AppColors.textSecondary, size: 22),
                            ),
                            const SizedBox(width: 14),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                              Text(place['title'] as String, style: GoogleFonts.inter(color: isSelected ? AppColors.primary : AppColors.textPrimary, fontSize: 15, fontWeight: FontWeight.w600)),
                              Text(place['desc'] as String, style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 12)),
                            ])),
                            Container(
                              width: 24, height: 24,
                              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: isSelected ? AppColors.primary : AppColors.border, width: 2), color: isSelected ? AppColors.primary : Colors.transparent),
                              child: isSelected ? const Icon(Icons.check, color: AppColors.textDark, size: 14) : null,
                            ),
                          ]),
                        ),
                      );
                    })),
                    const SizedBox(height: 28),
                    Text('What equipment do you have?', style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 15, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 2.4),
                      itemCount: equipmentList.length,
                      itemBuilder: (context, index) {
                        final eq = equipmentList[index];
                        return Obx(() {
                          final bool isSelected = controller.selectedEquipment.contains(eq['title']);
                          return GestureDetector(
                            onTap: () => controller.toggleEquipment(eq['title'] as String),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              decoration: BoxDecoration(
                                color: isSelected ? AppColors.primary.withValues(alpha: 0.1) : AppColors.surface,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: isSelected ? AppColors.primary : AppColors.border, width: isSelected ? 2 : 1),
                              ),
                              padding: const EdgeInsets.symmetric(horizontal: 14),
                              child: Row(children: [
                                Icon(eq['icon'] as IconData, color: isSelected ? AppColors.primary : AppColors.textSecondary, size: 18),
                                const SizedBox(width: 8),
                                Expanded(child: Text(eq['title'] as String, style: GoogleFonts.inter(color: isSelected ? AppColors.primary : AppColors.textPrimary, fontSize: 12, fontWeight: FontWeight.w500), overflow: TextOverflow.ellipsis)),
                              ]),
                            ),
                          );
                        });
                      },
                    ),
                    const SizedBox(height: 24),
                    Container(
                      height: 100,
                      decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
                      clipBehavior: Clip.antiAlias,
                      child: Stack(fit: StackFit.expand, children: [
                        Container(decoration: BoxDecoration(gradient: LinearGradient(colors: [AppColors.surface, AppColors.surface.withValues(alpha: 0.6)]))),
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
                            Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(4)), child: Text('PRO TIP', style: GoogleFonts.inter(color: AppColors.textDark, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1))),
                            const SizedBox(height: 8),
                            Text('Tailoring exercises to your available gear maximizes efficiency.', style: GoogleFonts.inter(color: AppColors.textPrimary, fontSize: 13, fontWeight: FontWeight.w600, height: 1.3)),
                          ]),
                        ),
                      ]),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Obx(() {
                final bool isEnabled = controller.selectedWorkoutPlace.value.isNotEmpty;
                return GestureDetector(
                  onTap: isEnabled ? () => Get.to(() => const ExperienceScreen(), transition: Transition.rightToLeft) : null,
                  child: Container(
                    width: double.infinity, height: 56,
                    decoration: BoxDecoration(color: isEnabled ? AppColors.primary : AppColors.surface, borderRadius: BorderRadius.circular(4)),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      Text('NEXT', style: GoogleFonts.bebasNeue(color: isEnabled ? AppColors.textDark : AppColors.textSecondary, fontSize: 20, letterSpacing: 2)),
                      Icon(Icons.arrow_forward, color: isEnabled ? AppColors.textDark : AppColors.textSecondary),
                    ]),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(children: [
        GestureDetector(onTap: () => Get.back(), child: Container(width: 40, height: 40, decoration: BoxDecoration(color: AppColors.surface, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.arrow_back, color: AppColors.textPrimary, size: 20))),
        const Spacer(),
        Text('VANTIX FITNESS', style: GoogleFonts.bebasNeue(color: AppColors.primary, fontSize: 20, letterSpacing: 2)),
        const Spacer(),
        const SizedBox(width: 40),
      ]),
    );
  }
}
