class LearningModule {
  final String id;
  final String title;
  final String description;
  final String icon;
  final List<String> lessonIds;
  final String quizId;
  final int order;
  final List<String> targetRoutes; // Which learning routes this module is for
  final String difficulty; // beginner, intermediate, advanced

  LearningModule({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.lessonIds,
    required this.quizId,
    required this.order,
    required this.targetRoutes,
    required this.difficulty,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'description': description,
        'icon': icon,
        'lessonIds': lessonIds,
        'quizId': quizId,
        'order': order,
        'targetRoutes': targetRoutes,
        'difficulty': difficulty,
      };

  factory LearningModule.fromJson(Map<String, dynamic> json) => LearningModule(
        id: json['id'],
        title: json['title'],
        description: json['description'],
        icon: json['icon'],
        lessonIds: List<String>.from(json['lessonIds']),
        quizId: json['quizId'],
        order: json['order'],
        targetRoutes: List<String>.from(json['targetRoutes']),
        difficulty: json['difficulty'],
      );
}
