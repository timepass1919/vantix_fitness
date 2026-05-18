class UserProfile {
  String name;
  int age;
  double weight;
  String goal;
  String level;
  List<String> gear;
  String? masterProtocolJson; // Stores the 30-day AI JSON
  DateTime? startDate;

  UserProfile({
    required this.name,
    required this.age,
    required this.weight,
    required this.goal,
    required this.level,
    required this.gear,
    this.masterProtocolJson,
    this.startDate,
  });

  Map<String, dynamic> toJson() => {
    'name': name,
    'age': age,
    'weight': weight,
    'goal': goal,
    'level': level,
    'gear': gear,
    'masterProtocolJson': masterProtocolJson,
    'startDate': startDate?.toIso8601String(),
  };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    name: json['name'] ?? 'Operative',
    age: json['age'] ?? 24,
    weight: (json['weight'] ?? 0.0).toDouble(),
    goal: json['goal'] ?? '',
    level: json['level'] ?? '',
    gear: List<String>.from(json['gear'] ?? []),
    masterProtocolJson: json['masterProtocolJson'],
    startDate: json['startDate'] != null ? DateTime.parse(json['startDate']) : null,
  );
}
