import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';
import '../controllers/onboarding_controller.dart';
import 'equipment_screen.dart';

class BodyMetricsScreen extends StatelessWidget {
  const BodyMetricsScreen({super.key});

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
            const SizedBox(height: 32),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    _buildWeightSection(controller),
                    const SizedBox(height: 24),
                    _buildHeightSection(controller),
                    const SizedBox(height: 24),
                    _buildAgeSection(controller),
                    const SizedBox(height: 24),
                    _buildBMICard(controller),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildNextButton(controller),
            ),
            const SizedBox(height: 12),
            Text(
              'CONFIRMING YOUR KINETIC PROFILE FOR OPTIMIZATION',
              style: GoogleFonts.inter(
                color: AppColors.textSecondary,
                fontSize: 9,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 20),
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
            ),
          ),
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
          Text(
            'BODY METRICS',
            style: GoogleFonts.bebasNeue(
              color: AppColors.textPrimary,
              fontSize: 38,
              letterSpacing: 2,
              fontStyle: FontStyle.italic,
            ),
          ),
          Text(
            'PRECISION PROFILING FOR YOUR KINETIC VAULT',
            style: GoogleFonts.inter(
              color: AppColors.textSecondary,
              fontSize: 10,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeightSection(OnboardingController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'CURRENT WEIGHT',
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  letterSpacing: 1.5,
                ),
              ),
              Obx(() => Row(
                children: [
                  _unitToggle('KG', controller.weightUnit.value == 'KG', () {
                    controller.weightUnit.value = 'KG';
                  }),
                  const SizedBox(width: 8),
                  _unitToggle('LB', controller.weightUnit.value == 'LB', () {
                    controller.weightUnit.value = 'LB';
                  }),
                ],
              )),
            ],
          ),
          const SizedBox(height: 20),
          Obx(() => Text(
            controller.weightDisplay.toStringAsFixed(1),
            style: GoogleFonts.bebasNeue(
              color: AppColors.textPrimary,
              fontSize: 72,
              height: 1,
            ),
          )),
          const SizedBox(height: 16),
          Obx(() {
            final double min = controller.weightUnit.value == 'KG' ? 30.0 : 66.0;
            final double max = controller.weightUnit.value == 'KG' ? 200.0 : 440.0;
            return SliderTheme(
              data: SliderThemeData(
                activeTrackColor: AppColors.primary,
                inactiveTrackColor: AppColors.border,
                thumbColor: AppColors.primary,
                overlayColor: AppColors.primary.withValues(alpha: 0.2),
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                trackHeight: 4,
              ),
              child: Slider(
                value: controller.weightDisplay.clamp(min, max),
                min: min,
                max: max,
                onChanged: (val) => controller.updateWeightFromDisplay(val),
              ),
            );
          }),
          Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                controller.weightUnit.value == 'KG' ? '30 KG' : '66 LB', 
                style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 11)
              ),
              Text(
                controller.weightUnit.value == 'KG' ? '200 KG' : '440 LB', 
                style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 11)
              ),
            ],
          )),
        ],
      ),
    );
  }

  Widget _buildHeightSection(OnboardingController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'CURRENT HEIGHT',
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  letterSpacing: 1.5,
                ),
              ),
              Obx(() => Row(
                children: [
                  _unitToggle('CM', controller.heightUnit.value == 'CM', () {
                    controller.heightUnit.value = 'CM';
                  }),
                  const SizedBox(width: 8),
                  _unitToggle('FT', controller.heightUnit.value == 'FT', () {
                    controller.heightUnit.value = 'FT';
                  }),
                ],
              )),
            ],
          ),
          const SizedBox(height: 20),
          Obx(() => Text(
            controller.heightUnit.value == 'FT' 
              ? controller.heightDisplay.toStringAsFixed(1)
              : controller.heightDisplay.toStringAsFixed(0),
            style: GoogleFonts.bebasNeue(
              color: AppColors.textPrimary,
              fontSize: 72,
              height: 1,
            ),
          )),
          const SizedBox(height: 16),
          Obx(() {
            final double min = controller.heightUnit.value == 'CM' ? 100.0 : 3.2;
            final double max = controller.heightUnit.value == 'CM' ? 250.0 : 8.2;
            return SliderTheme(
              data: SliderThemeData(
                activeTrackColor: AppColors.primary,
                inactiveTrackColor: AppColors.border,
                thumbColor: AppColors.primary,
                overlayColor: AppColors.primary.withValues(alpha: 0.2),
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                trackHeight: 4,
              ),
              child: Slider(
                value: controller.heightDisplay.clamp(min, max),
                min: min,
                max: max,
                onChanged: (val) => controller.updateHeightFromDisplay(val),
              ),
            );
          }),
          Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                controller.heightUnit.value == 'CM' ? '100 CM' : '3.2 FT', 
                style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 11)
              ),
              Text(
                controller.heightUnit.value == 'CM' ? '250 CM' : '8.2 FT', 
                style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 11)
              ),
            ],
          )),
        ],
      ),
    );
  }

  Widget _buildAgeSection(OnboardingController controller) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                'YOUR AGE',
                style: GoogleFonts.inter(
                  color: AppColors.textSecondary,
                  fontSize: 11,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Obx(() => Text(
            '${controller.age.value}',
            style: GoogleFonts.bebasNeue(
              color: AppColors.textPrimary,
              fontSize: 72,
              height: 1,
            ),
          )),
          const SizedBox(height: 16),
          Obx(() {
            return SliderTheme(
              data: SliderThemeData(
                activeTrackColor: AppColors.primary,
                inactiveTrackColor: AppColors.border,
                thumbColor: AppColors.primary,
                overlayColor: AppColors.primary.withValues(alpha: 0.2),
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
                trackHeight: 4,
              ),
              child: Slider(
                value: controller.age.value.toDouble(),
                min: 12,
                max: 100,
                divisions: 88,
                onChanged: (val) => controller.age.value = val.toInt(),
              ),
            );
          }),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('12 YRS', style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 11)),
              Text('100 YRS', style: GoogleFonts.inter(color: AppColors.textSecondary, fontSize: 11)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBMICard(OnboardingController controller) {
    return Obx(() {
      final bmi = controller.bmi;
      final status = controller.bmiStatus;
      Color statusColor = AppColors.primary;
      if (status == 'Underweight') statusColor = Colors.blue;
      if (status == 'Overweight') statusColor = Colors.orange;
      if (status == 'Obese') statusColor = Colors.red;

      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(Icons.show_chart, color: statusColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'BMI PREVIEW',
                    style: GoogleFonts.inter(
                      color: AppColors.textSecondary,
                      fontSize: 11,
                      letterSpacing: 1.5,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        bmi.toStringAsFixed(1),
                        style: GoogleFonts.bebasNeue(
                          color: AppColors.textPrimary,
                          fontSize: 32,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          status.toUpperCase(),
                          style: GoogleFonts.inter(
                            color: statusColor,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    'Based on your height and weight',
                    style: GoogleFonts.inter(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _unitToggle(String label, bool isActive, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? AppColors.primary : AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            color: isActive ? AppColors.textDark : AppColors.textSecondary,
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildNextButton(OnboardingController controller) {
    return GestureDetector(
      onTap: () => Get.to(
        () => const EquipmentScreen(),
        transition: Transition.rightToLeft,
      ),
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(4),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'NEXT',
              style: GoogleFonts.bebasNeue(
                color: AppColors.textDark,
                fontSize: 20,
                letterSpacing: 2,
              ),
            ),
            const Icon(Icons.arrow_forward, color: AppColors.textDark),
          ],
        ),
      ),
    );
  }
}
