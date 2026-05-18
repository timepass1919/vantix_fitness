import '../onboarding/controllers/onboarding_controller.dart';
import '../../core/services/ai_service.dart';
import 'package:get/get.dart';

class ProtocolInitializer {
  static Future<void> initializeNewUser() async {
    final controller = Get.find<OnboardingController>();
    
    // Generate initial Training & Fuel protocols
    try {
      final results = await Future.wait([
        AIService.generateInitialWorkoutProtocol(controller.profile),
        AIService.generateInitialDietProtocol(controller.profile),
      ]);

      controller.workoutProtocol.value = results[0];
      controller.dietProtocol.value = results[1];
      
      // Save everything permanently
      await controller.saveUserData();
    } catch (e) {
      // Handle fail silently or log
    }
  }
}
