class UserProgress {
  final String userId;
  final String lessonId;
  final int score;
  final int starsEarned;
  final bool completed;
  final DateTime lastAttempt;
  final int attempts;

  UserProgress({
    required this.userId,
    required this.lessonId,
    required this.score,
    required this.starsEarned,
    required this.completed,
    required this.lastAttempt,
    this.attempts = 1,
  });

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'lessonId': lessonId,
        'score': score,
        'starsEarned': starsEarned,
        'completed': completed ? 1 : 0,
        'lastAttempt': lastAttempt.toIso8601String(),
        'attempts': attempts,
      };

  factory UserProgress.fromJson(Map<String, dynamic> json) => UserProgress(
        userId: json['userId'],
        lessonId: json['lessonId'],
        score: json['score'],
        starsEarned: json['starsEarned'],
        completed: json['completed'] == 1,
        lastAttempt: DateTime.parse(json['lastAttempt']),
        attempts: json['attempts'] ?? 1,
      );

  UserProgress copyWith({
    String? userId,
    String? lessonId,
    int? score,
    int? starsEarned,
    bool? completed,
    DateTime? lastAttempt,
    int? attempts,
  }) {
    return UserProgress(
      userId: userId ?? this.userId,
      lessonId: lessonId ?? this.lessonId,
      score: score ?? this.score,
      starsEarned: starsEarned ?? this.starsEarned,
      completed: completed ?? this.completed,
      lastAttempt: lastAttempt ?? this.lastAttempt,
      attempts: attempts ?? this.attempts,
    );
  }
}

class UserProfile {
  final String id;
  final String name;
  final String? avatarAsset;
  final int totalStars;
  final int currentLevel;
  final DateTime createdAt;
  final String preferredLanguage;

  UserProfile({
    required this.id,
    required this.name,
    this.avatarAsset,
    this.totalStars = 0,
    this.currentLevel = 1,
    required this.createdAt,
    this.preferredLanguage = 'en',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'avatarAsset': avatarAsset,
        'totalStars': totalStars,
        'currentLevel': currentLevel,
        'createdAt': createdAt.toIso8601String(),
        'preferredLanguage': preferredLanguage,
      };

  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
        id: json['id'],
        name: json['name'],
        avatarAsset: json['avatarAsset'],
        totalStars: json['totalStars'] ?? 0,
        currentLevel: json['currentLevel'] ?? 1,
        createdAt: DateTime.parse(json['createdAt']),
        preferredLanguage: json['preferredLanguage'] ?? 'en',
      );

  UserProfile copyWith({
    String? id,
    String? name,
    String? avatarAsset,
    int? totalStars,
    int? currentLevel,
    DateTime? createdAt,
    String? preferredLanguage,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarAsset: avatarAsset ?? this.avatarAsset,
      totalStars: totalStars ?? this.totalStars,
      currentLevel: currentLevel ?? this.currentLevel,
      createdAt: createdAt ?? this.createdAt,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
    );
  }
}

