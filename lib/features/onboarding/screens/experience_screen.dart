import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/constants/app_colors.dart';

class ExperienceScreen extends StatelessWidget {
  const ExperienceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Text(
          'Experience\nComing Soon',
          style: GoogleFonts.bebasNeue(color: AppColors.primary, fontSize: 32),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
