import 'quiz_model.dart';

class UserProgress {
  final String userId;
  final int grade;
  final String learningRoute;
  final List<String> completedModules;
  final List<String> completedLessons;
  final Map<String, QuizResult> quizResults;
  final List<Badge> earnedBadges;
  final DateTime lastActiveDate;
  final int totalTimeSpentMinutes;

  UserProgress({
    required this.userId,
    required this.grade,
    required this.learningRoute,
    this.completedModules = const [],
    this.completedLessons = const [],
    this.quizResults = const {},
    this.earnedBadges = const [],
    required this.lastActiveDate,
    this.totalTimeSpentMinutes = 0,
  });

  bool isModuleCompleted(String moduleId) => completedModules.contains(moduleId);
  bool isLessonCompleted(String lessonId) => completedLessons.contains(lessonId);
  
  QuizResult? getQuizResult(String quizId) => quizResults[quizId];
  
  int get totalCompletedModules => completedModules.length;
  int get totalCompletedLessons => completedLessons.length;
  int get totalBadges => earnedBadges.length;

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'grade': grade,
        'learningRoute': learningRoute,
        'completedModules': completedModules,
        'completedLessons': completedLessons,
        'quizResults': quizResults.map((key, value) => MapEntry(key, value.toJson())),
        'earnedBadges': earnedBadges.map((b) => b.toJson()).toList(),
        'lastActiveDate': lastActiveDate.toIso8601String(),
        'totalTimeSpentMinutes': totalTimeSpentMinutes,
      };

  factory UserProgress.fromJson(Map<String, dynamic> json) => UserProgress(
        userId: json['userId'],
        grade: json['grade'],
        learningRoute: json['learningRoute'],
        completedModules: List<String>.from(json['completedModules'] ?? []),
        completedLessons: List<String>.from(json['completedLessons'] ?? []),
        quizResults: (json['quizResults'] as Map<String, dynamic>?)?.map(
              (key, value) => MapEntry(key, QuizResult.fromJson(value)),
            ) ?? {},
        earnedBadges: (json['earnedBadges'] as List?)
                ?.map((b) => Badge.fromJson(b))
                .toList() ?? [],
        lastActiveDate: DateTime.parse(json['lastActiveDate']),
        totalTimeSpentMinutes: json['totalTimeSpentMinutes'] ?? 0,
      );

  UserProgress copyWith({
    String? userId,
    int? grade,
    String? learningRoute,
    List<String>? completedModules,
    List<String>? completedLessons,
    Map<String, QuizResult>? quizResults,
    List<Badge>? earnedBadges,
    DateTime? lastActiveDate,
    int? totalTimeSpentMinutes,
  }) {
    return UserProgress(
      userId: userId ?? this.userId,
      grade: grade ?? this.grade,
      learningRoute: learningRoute ?? this.learningRoute,
      completedModules: completedModules ?? this.completedModules,
      completedLessons: completedLessons ?? this.completedLessons,
      quizResults: quizResults ?? this.quizResults,
      earnedBadges: earnedBadges ?? this.earnedBadges,
      lastActiveDate: lastActiveDate ?? this.lastActiveDate,
      totalTimeSpentMinutes: totalTimeSpentMinutes ?? this.totalTimeSpentMinutes,
    );
  }
}

class Badge {
  final String id;
  final String name;
  final String description;
  final String iconPath;
  final DateTime earnedAt;

  Badge({
    required this.id,
    required this.name,
    required this.description,
    required this.iconPath,
    required this.earnedAt,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'description': description,
        'iconPath': iconPath,
        'earnedAt': earnedAt.toIso8601String(),
      };

  factory Badge.fromJson(Map<String, dynamic> json) => Badge(
        id: json['id'],
        name: json['name'],
        description: json['description'],
        iconPath: json['iconPath'],
        earnedAt: DateTime.parse(json['earnedAt']),
      );
}
