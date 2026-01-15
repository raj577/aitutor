import 'package:flutter/foundation.dart';
import '../models/progress_model.dart';
import '../models/quiz_model.dart';
import '../services/storage_service.dart';

class ProgressProvider with ChangeNotifier {
  UserProgress? _progress;
  final StorageService _storageService = StorageService();

  UserProgress? get progress => _progress;

  List<String> get completedModules => _progress?.completedModules ?? [];
  List<String> get completedLessons => _progress?.completedLessons ?? [];
  List<Badge> get earnedBadges => _progress?.earnedBadges ?? [];
  int get totalTimeSpent => _progress?.totalTimeSpentMinutes ?? 0;

  // Initialize with user progress
  void initializeProgress(UserProgress progress) {
    _progress = progress;
    notifyListeners();
  }

  // Complete a lesson
  Future<void> completeLesson(String userId, String lessonId) async {
    if (_progress == null) return;

    if (!_progress!.completedLessons.contains(lessonId)) {
      final updatedLessons = List<String>.from(_progress!.completedLessons)
        ..add(lessonId);

      _progress = _progress!.copyWith(
        completedLessons: updatedLessons,
        lastActiveDate: DateTime.now(),
      );

      await _saveProgress(userId);
      notifyListeners();
    }
  }

  // Complete a module
  Future<void> completeModule(String userId, String moduleId) async {
    if (_progress == null) return;

    if (!_progress!.completedModules.contains(moduleId)) {
      final updatedModules = List<String>.from(_progress!.completedModules)
        ..add(moduleId);

      _progress = _progress!.copyWith(
        completedModules: updatedModules,
        lastActiveDate: DateTime.now(),
      );

      // Award module completion badge
      await _awardBadge(
        userId,
        Badge(
          id: 'module_$moduleId',
          name: 'Module Master',
          description: 'Completed a learning module',
          iconPath: 'assets/icons/badge_module.png',
          earnedAt: DateTime.now(),
        ),
      );

      await _saveProgress(userId);
      notifyListeners();
    }
  }

  // Save quiz result
  Future<void> saveQuizResult(
    String userId,
    String quizId,
    QuizResult result,
  ) async {
    if (_progress == null) return;

    final updatedResults = Map<String, QuizResult>.from(_progress!.quizResults)
      ..[quizId] = result;

    _progress = _progress!.copyWith(
      quizResults: updatedResults,
      lastActiveDate: DateTime.now(),
    );

    // Award badge if quiz passed with high score
    if (result.passed && result.percentage >= 90) {
      await _awardBadge(
        userId,
        Badge(
          id: 'quiz_master_$quizId',
          name: 'Quiz Master',
          description: 'Scored 90% or higher!',
          iconPath: 'assets/icons/badge_quiz.png',
          earnedAt: DateTime.now(),
        ),
      );
    }

    await _saveProgress(userId);
    notifyListeners();
  }

  // Award a badge
  Future<void> _awardBadge(String userId, Badge badge) async {
    if (_progress == null) return;

    // Check if badge already earned
    if (_progress!.earnedBadges.any((b) => b.id == badge.id)) return;

    final updatedBadges = List<Badge>.from(_progress!.earnedBadges)
      ..add(badge);

    _progress = _progress!.copyWith(earnedBadges: updatedBadges);
    await _saveProgress(userId);
  }

  // Add time spent
  Future<void> addTimeSpent(String userId, int minutes) async {
    if (_progress == null) return;

    _progress = _progress!.copyWith(
      totalTimeSpentMinutes: _progress!.totalTimeSpentMinutes + minutes,
      lastActiveDate: DateTime.now(),
    );

    await _saveProgress(userId);
    notifyListeners();
  }

  // Check if module is unlocked
  bool isModuleUnlocked(String moduleId, int moduleOrder) {
    if (moduleOrder == 1) return true; // First module always unlocked
    
    // Simple unlock logic: previous modules should be completed
    if (_progress == null) return moduleOrder == 1;
    
    return _progress!.completedModules.length >= (moduleOrder - 1);
  }

  // Get module progress percentage
  double getModuleProgress(String moduleId, int totalLessons) {
    if (_progress == null || totalLessons == 0) return 0.0;

    final completedLessonsInModule = _progress!.completedLessons
        .where((lessonId) => lessonId.startsWith(moduleId))
        .length;

    return (completedLessonsInModule / totalLessons).clamp(0.0, 1.0);
  }

  // Save progress to storage
  Future<void> _saveProgress(String userId) async {
    if (_progress != null) {
      await _storageService.saveUserProgress(userId, _progress!.toJson());
    }
  }

  // Reset progress (for testing)
  Future<void> resetProgress(String userId) async {
    _progress = UserProgress(
      userId: userId,
      grade: _progress?.grade ?? 6,
      learningRoute: _progress?.learningRoute ?? '',
      lastActiveDate: DateTime.now(),
    );
    await _saveProgress(userId);
    notifyListeners();
  }
}
