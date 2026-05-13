import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/controllers/onboarding_controller.dart';
import 'features/onboarding/screens/splash_screen.dart';
import 'features/auth/screens/login_screen.dart';
import 'features/dashboard/screens/dashboard_screen.dart';

import 'features/onboarding/screens/calibration_screen.dart';
import 'features/onboarding/screens/health_goals_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Controller
  Get.put(OnboardingController());
  
  runApp(const VantixApp());
}

class VantixApp extends StatelessWidget {
  const VantixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Vantix Fitness',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const SplashScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/dashboard', page: () => const DashboardScreen()),
        GetPage(name: '/calibration', page: () => const CalibrationScreen()),
        GetPage(name: '/health_goals', page: () => const HealthGoalsScreen()),
      ],
    );
  }
}
