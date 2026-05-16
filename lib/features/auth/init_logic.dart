import 'package:hive/hive.dart';
import '../../core/models/user_profile.dart';
import '../../core/services/ai_service.dart';

class ProtocolInitializer {
  static Future<void> initializeNewUser(UserProfile profile) async {
    var box = Hive.box<UserProfile>('userVault');
    
    // Generate initial Training & Fuel protocols in parallel
    final results = await Future.wait([
      AIService.generateInitialWorkoutProtocol(profile),
      AIService.generateInitialDietProtocol(profile),
    ]);

    profile.workoutProtocol = results[0];
    profile.dietProtocol = results[1];

    await box.put('current_user', profile);
  }
}
