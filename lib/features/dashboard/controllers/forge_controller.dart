import 'dart:convert';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/services/ai_service.dart';
import '../../onboarding/controllers/onboarding_controller.dart';

class ForgeController extends GetxController {
  var isSyncing = false.obs;
  var masterProtocol = <String, dynamic>{}.obs;
  var currentDay = 1.obs;

  // Tracking metrics
  var waterDrank = 0.0.obs;
  var kcalConsumed = 0.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSyncStatus();
  }

  Future<void> _loadSyncStatus() async {
    final onboarding = Get.find<OnboardingController>();
    if (onboarding.profile.masterProtocolJson != null) {
      masterProtocol.value = jsonDecode(onboarding.profile.masterProtocolJson!);
      _calculateCurrentDay(onboarding.profile.startDate);
    }
  }

  void _calculateCurrentDay(DateTime? start) {
    if (start == null) return;
    final diff = DateTime.now().difference(start).inDays + 1;
    currentDay.value = diff.clamp(1, 30);
  }

  Future<void> initializeNeuralSync() async {
    isSyncing.value = true;
    final onboarding = Get.find<OnboardingController>();
    
    try {
      final jsonResponse = await AIService.generateMasterProtocol(onboarding.profile);
      if (jsonResponse != "ERROR") {
        masterProtocol.value = jsonDecode(jsonResponse);
        onboarding.profile.masterProtocolJson = jsonResponse;
        onboarding.profile.startDate = DateTime.now();
        await onboarding.saveUserData();
      }
    } catch (e) {
      Get.snackbar("Neural Sync Failed", "Connection unstable. Retry from Vault.");
    } finally {
      isSyncing.value = false;
    }
  }

  Map<String, dynamic>? get todayTraining {
    if (masterProtocol.isEmpty) return null;
    final list = masterProtocol['training'] as List;
    return list.firstWhere((day) => day['day'] == currentDay.value, orElse: () => null);
  }

  Map<String, dynamic>? get todayDiet {
    if (masterProtocol.isEmpty) return null;
    final list = masterProtocol['diet'] as List;
    return list.firstWhere((day) => day['day'] == currentDay.value, orElse: () => null);
  }

  void addWater(double amount) => waterDrank.value += amount;
  void logKcal(int kcal) => kcalConsumed.value += kcal;
}
