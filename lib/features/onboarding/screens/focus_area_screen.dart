import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import 'body_metrics_screen.dart';

class FocusAreaScreen extends StatelessWidget {
  const FocusAreaScreen({super.key});

  static const List<Map<String, dynamic>> areas = [
    {'title': 'FULL BODY', 'icon': Icons.accessibility_new},
    {'title': 'CHEST', 'icon': Icons.shield},
    {'title': 'ARMS', 'icon': Icons.fitness_center},
    {'title': 'LEGS', 'icon': Icons.directions_run},
    {'title': 'ABS', 'icon': Icons.grid_view},
    {'title': 'BACK', 'icon': Icons.format_align_justify},
    {'title': 'SHOULDERS', 'icon': Icons.straighten},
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
              Expanded(child: _buildGrid(controller)),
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
          'PHASE ONE',
          style: GoogleFonts.inter(
            color: AppColors.primary,
            fontSize: 11,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Select Your\nFocus Areas',
          style: GoogleFonts.bebasNeue(
            color: AppColors.textPrimary,
            fontSize: 36,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'YOU CAN SELECT MULTIPLE AREAS',
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 10,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _buildGrid(OnboardingController controller) {
    return GridView.builder(
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1.2,
      ),
      itemCount: areas.length,
      itemBuilder: (context, index) {
        final area = areas[index];
        return _buildAreaTile(area, controller);
      },
    );
  }

  Widget _buildAreaTile(Map<String, dynamic> area, OnboardingController controller) {
    return Obx(() {
      final bool isSelected = controller.selectedFocusArea.contains(area['title']);
      return GestureDetector(
        onTap: () => controller.toggleFocusArea(area['title'] as String),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withValues(alpha: 0.05) : AppColors.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? AppColors.primary : AppColors.border,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Stack(
            children: [
              Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      area['icon'] as IconData,
                      color: isSelected ? AppColors.primary : AppColors.textSecondary,
                      size: 36,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      area['title'] as String,
                      style: GoogleFonts.bebasNeue(
                        color: isSelected ? AppColors.primary : AppColors.textPrimary,
                        fontSize: 16,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
              ),
              if (isSelected)
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                    child: const Icon(Icons.check, color: AppColors.textDark, size: 12),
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
      final bool isEnabled = controller.selectedFocusArea.isNotEmpty;
      return GestureDetector(
        onTap: isEnabled
            ? () => Get.to(
                  () => const BodyMetricsScreen(),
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
