import 'dart:async';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user_progress.dart';
import '../models/achievement.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('brainbuddy.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'TEXT PRIMARY KEY';
    const textType = 'TEXT NOT NULL';
    const integerType = 'INTEGER NOT NULL';

    // User Profile Table
    await db.execute('''
      CREATE TABLE user_profile (
        id $idType,
        name $textType,
        avatarAsset TEXT,
        totalStars $integerType,
        currentLevel $integerType,
        createdAt $textType,
        preferredLanguage $textType
      )
    ''');

    // User Progress Table
    await db.execute('''
      CREATE TABLE user_progress (
        userId $textType,
        lessonId $textType,
        score $integerType,
        starsEarned $integerType,
        completed $integerType,
        lastAttempt $textType,
        attempts $integerType,
        PRIMARY KEY (userId, lessonId)
      )
    ''');

    // Achievements Table
    await db.execute('''
      CREATE TABLE achievements (
        id $idType,
        type $textType,
        title $textType,
        description $textType,
        iconAsset $textType,
        requiredValue $integerType,
        unlocked $integerType,
        unlockedAt TEXT
      )
    ''');
  }

  // User Profile Operations
  Future<UserProfile?> getUserProfile(String id) async {
    final db = await database;
    final maps = await db.query(
      'user_profile',
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return UserProfile.fromJson(maps.first);
    }
    return null;
  }

  Future<void> createUserProfile(UserProfile profile) async {
    final db = await database;
    await db.insert(
      'user_profile',
      profile.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateUserProfile(UserProfile profile) async {
    final db = await database;
    await db.update(
      'user_profile',
      profile.toJson(),
      where: 'id = ?',
      whereArgs: [profile.id],
    );
  }

  // Progress Operations
  Future<List<UserProgress>> getUserProgressList(String userId) async {
    final db = await database;
    final maps = await db.query(
      'user_progress',
      where: 'userId = ?',
      whereArgs: [userId],
    );

    return maps.map((map) => UserProgress.fromJson(map)).toList();
  }

  Future<UserProgress?> getLessonProgress(
      String userId, String lessonId) async {
    final db = await database;
    final maps = await db.query(
      'user_progress',
      where: 'userId = ? AND lessonId = ?',
      whereArgs: [userId, lessonId],
    );

    if (maps.isNotEmpty) {
      return UserProgress.fromJson(maps.first);
    }
    return null;
  }

  Future<void> saveProgress(UserProgress progress) async {
    final db = await database;
    await db.insert(
      'user_progress',
      progress.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<int> getTotalStarsForUser(String userId) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT SUM(starsEarned) as total FROM user_progress WHERE userId = ?',
      [userId],
    );
    return result.first['total'] as int? ?? 0;
  }

  Future<int> getCompletedLessonsCount(String userId) async {
    final db = await database;
    final result = await db.rawQuery(
      'SELECT COUNT(*) as count FROM user_progress WHERE userId = ? AND completed = 1',
      [userId],
    );
    return result.first['count'] as int? ?? 0;
  }

  // Achievement Operations
  Future<List<Achievement>> getAllAchievements() async {
    final db = await database;
    final maps = await db.query('achievements');
    return maps.map((map) => Achievement.fromJson(map)).toList();
  }

  Future<void> saveAchievement(Achievement achievement) async {
    final db = await database;
    await db.insert(
      'achievements',
      achievement.toJson(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> unlockAchievement(String achievementId) async {
    final db = await database;
    await db.update(
      'achievements',
      {
        'unlocked': 1,
        'unlockedAt': DateTime.now().toIso8601String(),
      },
      where: 'id = ?',
      whereArgs: [achievementId],
    );
  }

  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

