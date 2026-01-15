import 'package:flutter/foundation.dart';
import '../models/module_model.dart';
import '../models/lesson_model.dart';
import '../models/quiz_model.dart';
import '../data/syllabus_content.dart';

class ContentProvider with ChangeNotifier {
  final List<LearningModule> _modules = SyllabusContent.modules;
  final Map<String, List<Lesson>> _moduleLessons = SyllabusContent.moduleLessons;
  final Map<String, Quiz> _quizzes = SyllabusContent.quizzes;

  // Get all modules
  List<LearningModule> getAllModules() => _modules;

  // Get modules for a specific learning route
  List<LearningModule> getModulesForRoute(String route) {
    return _modules
        .where((module) => module.targetRoutes.contains(route))
        .toList()
      ..sort((a, b) => a.order.compareTo(b.order));
  }

  // Get a specific module
  LearningModule? getModule(String moduleId) {
    try {
      return _modules.firstWhere((m) => m.id == moduleId);
    } catch (e) {
      return null;
    }
  }

  // Get lessons for a module
  List<Lesson> getLessons(String moduleId) {
    return _moduleLessons[moduleId] ?? [];
  }

  // Get a specific lesson
  Lesson? getLesson(String moduleId, String lessonId) {
    final lessons = getLessons(moduleId);
    try {
      return lessons.firstWhere((l) => l.id == lessonId);
    } catch (e) {
      return null;
    }
  }

  // Get quiz for a module
  Quiz? getQuiz(String quizId) {
    return _quizzes[quizId];
  }

  // Get total number of lessons in a module
  int getTotalLessons(String moduleId) {
    return getLessons(moduleId).length;
  }

  // Search modules and lessons
  List<dynamic> search(String query) {
    final results = <dynamic>[];
    final lowerQuery = query.toLowerCase();

    // Search modules
    for (final module in _modules) {
      if (module.title.toLowerCase().contains(lowerQuery) ||
          module.description.toLowerCase().contains(lowerQuery)) {
        results.add(module);
      }
    }

    // Search lessons
    for (final lessons in _moduleLessons.values) {
      for (final lesson in lessons) {
        if (lesson.title.toLowerCase().contains(lowerQuery) ||
            lesson.content.toLowerCase().contains(lowerQuery)) {
          results.add(lesson);
        }
      }
    }

    return results;
  }
}
