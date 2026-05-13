import 'package:get/get.dart';

class OnboardingController extends GetxController {
  // User selections
  var selectedGender = ''.obs;
  var selectedGoal = ''.obs;
  var selectedFocusArea = <String>[].obs;

  // Metrics
  var weightKg = 78.5.obs;
  var heightCm = 180.0.obs;
  var weightUnit = 'KG'.obs;
  var heightUnit = 'CM'.obs;

  // Weight conversion logic
  double get weightDisplay {
    double val = weightUnit.value == 'LB' ? weightKg.value * 2.20462 : weightKg.value;
    // Clamp to avoid slider assertion errors
    if (weightUnit.value == 'KG') return val.clamp(30.0, 200.0);
    return val.clamp(66.0, 440.0);
  }

  void updateWeightFromDisplay(double value) {
    if (weightUnit.value == 'LB') {
      weightKg.value = (value / 2.20462).clamp(30.0, 200.0);
    } else {
      weightKg.value = value.clamp(30.0, 200.0);
    }
  }

  // Height conversion logic
  double get heightDisplay {
    double val = heightUnit.value == 'FT' ? heightCm.value / 30.48 : heightCm.value;
    // Clamp to avoid slider assertion errors
    if (heightUnit.value == 'CM') return val.clamp(100.0, 250.0);
    return val.clamp(3.2, 8.2);
  }

  void updateHeightFromDisplay(double value) {
    if (heightUnit.value == 'FT') {
      heightCm.value = (value * 30.48).clamp(100.0, 250.0);
    } else {
      heightCm.value = value.clamp(100.0, 250.0);
    }
  }

  // Equipment & Environment
  var selectedWorkoutPlace = ''.obs;
  var selectedEquipment = <String>[].obs;

  // Experience
  var selectedExperience = ''.obs;
  var trainingDuration = ''.obs;

  // Health Goals
  var sleepGoalHours = 8.0.obs;
  var waterGoalLiters = 3.0.obs;

  // Diet & Preferences
  var selectedDiet = ''.obs;
  var foodBudget = 800.0.obs;
  var selectedInventory = <String>[].obs; // Screen ke mutabiq fix kiya
  var avoidFoods = ''.obs;

  // Page tracking
  var currentPage = 0.obs;

  // Functions to set values
  void setGender(String gender) => selectedGender.value = gender;
  void setGoal(String goal) => selectedGoal.value = goal;
  
  void toggleFocusArea(String area) {
    if (area == 'FULL BODY') {
      selectedFocusArea.clear();
      selectedFocusArea.add(area);
      return;
    }
    
    if (selectedFocusArea.contains('FULL BODY')) {
      selectedFocusArea.remove('FULL BODY');
    }

    if (selectedFocusArea.contains(area)) {
      selectedFocusArea.remove(area);
    } else {
      selectedFocusArea.add(area);
    }
  }

  void setWeight(double weight) => weightKg.value = weight;
  void setHeight(double height) => heightCm.value = height;
  void setWorkoutPlace(String place) => selectedWorkoutPlace.value = place;
  void setExperience(String exp) => selectedExperience.value = exp;
  void setDiet(String diet) => selectedDiet.value = diet;
  void setBudget(double budget) => foodBudget.value = budget;

  // Toggle functions for Lists
  void toggleEquipment(String item) {
    if (item == 'No Equipment') {
      selectedEquipment.clear();
      selectedEquipment.add(item);
      return;
    }

    if (selectedEquipment.contains('No Equipment')) {
      selectedEquipment.remove('No Equipment');
    }

    if (selectedEquipment.contains(item)) {
      selectedEquipment.remove(item);
    } else {
      selectedEquipment.add(item);
    }
  }

  void toggleInventory(String item) {
    if (selectedInventory.contains(item)) {
      selectedInventory.remove(item);
    } else {
      selectedInventory.add(item);
    }
  }

  // BMI Logic
  double get bmi {
    if (heightCm.value == 0) return 0.0;
    double heightM = heightCm.value / 100;
    return weightKg.value / (heightM * heightM);
  }

  String get bmiStatus {
    double val = bmi;
    if (val < 18.5) return 'Underweight';
    if (val < 25) return 'Optimal';
    if (val < 30) return 'Overweight';
    return 'Obese';
  }
}