enum AchievementType {
  firstLesson,
  tenLessons,
  perfectScore,
  weekStreak,
  masterEnglish,
  masterMath,
  starCollector,
}

class Achievement {
  final String id;
  final AchievementType type;
  final String title;
  final String description;
  final String iconAsset;
  final int requiredValue;
  final bool unlocked;
  final DateTime? unlockedAt;

  Achievement({
    required this.id,
    required this.type,
    required this.title,
    required this.description,
    required this.iconAsset,
    required this.requiredValue,
    this.unlocked = false,
    this.unlockedAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type.name,
        'title': title,
        'description': description,
        'iconAsset': iconAsset,
        'requiredValue': requiredValue,
        'unlocked': unlocked ? 1 : 0,
        'unlockedAt': unlockedAt?.toIso8601String(),
      };

  factory Achievement.fromJson(Map<String, dynamic> json) => Achievement(
        id: json['id'],
        type: AchievementType.values.firstWhere((e) => e.name == json['type']),
        title: json['title'],
        description: json['description'],
        iconAsset: json['iconAsset'],
        requiredValue: json['requiredValue'],
        unlocked: json['unlocked'] == 1,
        unlockedAt: json['unlockedAt'] != null
            ? DateTime.parse(json['unlockedAt'])
            : null,
      );

  Achievement copyWith({
    String? id,
    AchievementType? type,
    String? title,
    String? description,
    String? iconAsset,
    int? requiredValue,
    bool? unlocked,
    DateTime? unlockedAt,
  }) {
    return Achievement(
      id: id ?? this.id,
      type: type ?? this.type,
      title: title ?? this.title,
      description: description ?? this.description,
      iconAsset: iconAsset ?? this.iconAsset,
      requiredValue: requiredValue ?? this.requiredValue,
      unlocked: unlocked ?? this.unlocked,
      unlockedAt: unlockedAt ?? this.unlockedAt,
    );
  }
}

