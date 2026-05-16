import 'package:hive/hive.dart';

part 'user_profile.g.dart';

@HiveType(typeId: 0)
class UserProfile extends HiveObject {
  @HiveField(0)
  String name;
  
  @HiveField(1)
  int age;
  
  @HiveField(2)
  double weight;
  
  @HiveField(3)
  String goal;
  
  @HiveField(4)
  String level;
  
  @HiveField(5)
  List<String> gear;
  
  @HiveField(6)
  String? workoutProtocol;
  
  @HiveField(7)
  String? dietProtocol;

  UserProfile({
    required this.name,
    required this.age,
    required this.weight,
    required this.goal,
    required this.level,
    required this.gear,
    this.workoutProtocol,
    this.dietProtocol,
  });
}
