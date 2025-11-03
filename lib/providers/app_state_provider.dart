import 'package:flutter/material.dart';
import '../models/user_progress.dart';
import '../models/achievement.dart';
import '../services/database_service.dart';
import '../services/lesson_service.dart';

class AppStateProvider extends ChangeNotifier {
  UserProfile? _userProfile;
  List<UserProgress> _progressList = [];
  List<Achievement> _achievements = [];
  bool _isLoading = false;

  UserProfile? get userProfile => _userProfile;
  List<UserProgress> get progressList => _progressList;
  List<Achievement> get achievements => _achievements;
  bool get isLoading => _isLoading;

  final DatabaseService _dbService = DatabaseService.instance;
  final LessonService _lessonService = LessonService.instance;

  Future<void> initializeApp() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Check if user exists, create default if not
      _userProfile = await _dbService.getUserProfile('default_user');
      
      if (_userProfile == null) {
        _userProfile = UserProfile(
          id: 'default_user',
          name: 'Learner',
          createdAt: DateTime.now(),
          preferredLanguage: 'en',
        );
        await _dbService.createUserProfile(_userProfile!);
        await _initializeAchievements();
      }

      // Load progress
      _progressList = await _dbService.getUserProgressList(_userProfile!.id);
      
      // Load achievements
      _achievements = await _dbService.getAllAchievements();
      
      // Preload lessons
      await _lessonService.getAllLessons();
    } catch (e) {
      print('Error initializing app: $e');
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> _initializeAchievements() async {
    final defaultAchievements = [
      Achievement(
        id: 'first_lesson',
        type: AchievementType.firstLesson,
        title: 'First Steps',
        description: 'Complete your first lesson',
        iconAsset: '🎯',
        requiredValue: 1,
      ),
      Achievement(
        id: 'ten_lessons',
        type: AchievementType.tenLessons,
        title: 'Learning Streak',
        description: 'Complete 10 lessons',
        iconAsset: '🔥',
        requiredValue: 10,
      ),
      Achievement(
        id: 'perfect_score',
        type: AchievementType.perfectScore,
        title: 'Perfect!',
        description: 'Get 100% on a lesson',
        iconAsset: '⭐',
        requiredValue: 100,
      ),
      Achievement(
        id: 'star_collector',
        type: AchievementType.starCollector,
        title: 'Star Collector',
        description: 'Collect 50 stars',
        iconAsset: '✨',
        requiredValue: 50,
      ),
      Achievement(
        id: 'master_english',
        type: AchievementType.masterEnglish,
        title: 'English Master',
        description: 'Complete all English lessons',
        iconAsset: '📚',
        requiredValue: 10,
      ),
      Achievement(
        id: 'master_math',
        type: AchievementType.masterMath,
        title: 'Math Master',
        description: 'Complete all Math lessons',
        iconAsset: '🔢',
        requiredValue: 10,
      ),
    ];

    for (var achievement in defaultAchievements) {
      await _dbService.saveAchievement(achievement);
    }
  }

  Future<void> updateLanguage(String languageCode) async {
    if (_userProfile != null) {
      _userProfile = _userProfile!.copyWith(preferredLanguage: languageCode);
      await _dbService.updateUserProfile(_userProfile!);
      notifyListeners();
    }
  }

  Future<void> saveProgress(UserProgress progress) async {
    await _dbService.saveProgress(progress);
    
    // Update progress list
    _progressList = await _dbService.getUserProgressList(_userProfile!.id);
    
    // Update user profile with new total stars
    final totalStars = await _dbService.getTotalStarsForUser(_userProfile!.id);
    _userProfile = _userProfile!.copyWith(totalStars: totalStars);
    await _dbService.updateUserProfile(_userProfile!);
    
    // Check and unlock achievements
    await _checkAchievements();
    
    notifyListeners();
  }

  Future<void> _checkAchievements() async {
    final completedCount = await _dbService.getCompletedLessonsCount(_userProfile!.id);
    final totalStars = _userProfile!.totalStars;
    
    // Check first lesson
    if (completedCount >= 1) {
      await _unlockAchievement('first_lesson');
    }
    
    // Check 10 lessons
    if (completedCount >= 10) {
      await _unlockAchievement('ten_lessons');
    }
    
    // Check star collector
    if (totalStars >= 50) {
      await _unlockAchievement('star_collector');
    }
    
    // Check perfect score
    for (var progress in _progressList) {
      if (progress.score == 100) {
        await _unlockAchievement('perfect_score');
        break;
      }
    }
    
    // Reload achievements
    _achievements = await _dbService.getAllAchievements();
  }

  Future<void> _unlockAchievement(String achievementId) async {
    final achievement = _achievements.firstWhere(
      (a) => a.id == achievementId,
      orElse: () => _achievements.first,
    );
    
    if (!achievement.unlocked) {
      await _dbService.unlockAchievement(achievementId);
    }
  }

  UserProgress? getLessonProgress(String lessonId) {
    try {
      return _progressList.firstWhere((p) => p.lessonId == lessonId);
    } catch (e) {
      return null;
    }
  }

  bool isLessonUnlocked(int level) {
    if (level == 1) return true;
    
    // Check if previous level is completed
    final previousLevelProgress = _progressList.where(
      (p) => p.completed,
    ).length;
    
    return previousLevelProgress >= (level - 1);
  }
}

