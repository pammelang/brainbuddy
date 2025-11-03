import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/lesson.dart';
import '../data/english_lessons.dart';
import '../data/math_lessons.dart';

class LessonService {
  static final LessonService instance = LessonService._init();
  List<Lesson>? _cachedLessons;

  LessonService._init();

  Future<List<Lesson>> getAllLessons() async {
    if (_cachedLessons != null) {
      return _cachedLessons!;
    }

    final prefs = await SharedPreferences.getInstance();
    final cachedData = prefs.getString('lessons_cache');

    if (cachedData != null) {
      final List<dynamic> jsonData = json.decode(cachedData);
      _cachedLessons = jsonData.map((j) => Lesson.fromJson(j)).toList();
      return _cachedLessons!;
    }

    // If no cache, load from data source
    _cachedLessons = _getHardcodedLessons();
    
    // Cache for offline use
    await prefs.setString(
      'lessons_cache',
      json.encode(_cachedLessons!.map((l) => l.toJson()).toList()),
    );

    return _cachedLessons!;
  }

  Future<List<Lesson>> getLessonsBySubject(SubjectType subject) async {
    final allLessons = await getAllLessons();
    return allLessons.where((l) => l.subject == subject).toList();
  }

  Future<List<Lesson>> getLessonsByLevel(int level) async {
    final allLessons = await getAllLessons();
    return allLessons.where((l) => l.level == level).toList();
  }

  Future<Lesson?> getLessonById(String id) async {
    final allLessons = await getAllLessons();
    try {
      return allLessons.firstWhere((l) => l.id == id);
    } catch (e) {
      return null;
    }
  }

  // Load lessons from data files
  List<Lesson> _getHardcodedLessons() {
    return [...getEnglishLessons(), ...getMathLessons()];
  }

  void clearCache() {
    _cachedLessons = null;
  }
}

