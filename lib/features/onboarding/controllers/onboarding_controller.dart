import 'package:get/get.dart';

class OnboardingController extends GetxController {
  // User selections
  var selectedGender = ''.obs;
  var selectedGoal = ''.obs;
  var selectedFocusArea = ''.obs;
  var weightKg = 78.5.obs;
  var heightCm = 180.0.obs;
  var selectedWorkoutPlace = ''.obs;
  var selectedEquipment = <String>[].obs;
  var selectedExperience = ''.obs;
  var trainingDuration = ''.obs;
  var selectedDiet = ''.obs;
  var foodBudget = 800.0.obs;
  var selectedFoods = <String>[].obs;
  var weightUnit = 'KG'.obs;
  var heightUnit = 'CM'.obs;

  // Page tracking
  var currentPage = 0.obs;

  void setGender(String gender) => selectedGender.value = gender;
  void setGoal(String goal) => selectedGoal.value = goal;
  void setFocusArea(String area) => selectedFocusArea.value = area;
  void setWeight(double weight) => weightKg.value = weight;
  void setHeight(double height) => heightCm.value = height;
  void setWorkoutPlace(String place) => selectedWorkoutPlace.value = place;
  void setExperience(String exp) => selectedExperience.value = exp;
  void setDiet(String diet) => selectedDiet.value = diet;
  void setBudget(double budget) => foodBudget.value = budget;

  void toggleEquipment(String item) {
    if (selectedEquipment.contains(item)) {
      selectedEquipment.remove(item);
    } else {
      selectedEquipment.add(item);
    }
  }

  void toggleFood(String food) {
    if (selectedFoods.contains(food)) {
      selectedFoods.remove(food);
    } else {
      selectedFoods.add(food);
    }
  }

  double get bmi {
    double heightM = heightCm.value / 100;
    return weightKg.value / (heightM * heightM);
  }

  String get bmiStatus {
    if (bmi < 18.5) return 'Underweight';
    if (bmi < 25) return 'Optimal';
    if (bmi < 30) return 'Overweight';
    return 'Obese';
  }
}
