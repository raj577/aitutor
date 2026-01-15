class Lesson {
  final String id;
  final String moduleId;
  final String title;
  final String content;
  final List<String> keyPoints;
  final String? imagePath;
  final String? animationPath;
  final LessonActivity? activity;
  final int order;

  Lesson({
    required this.id,
    required this.moduleId,
    required this.title,
    required this.content,
    required this.keyPoints,
    this.imagePath,
    this.animationPath,
    this.activity,
    required this.order,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'moduleId': moduleId,
        'title': title,
        'content': content,
        'keyPoints': keyPoints,
        'imagePath': imagePath,
        'animationPath': animationPath,
        'activity': activity?.toJson(),
        'order': order,
      };

  factory Lesson.fromJson(Map<String, dynamic> json) => Lesson(
        id: json['id'],
        moduleId: json['moduleId'],
        title: json['title'],
        content: json['content'],
        keyPoints: List<String>.from(json['keyPoints']),
        imagePath: json['imagePath'],
        animationPath: json['animationPath'],
        activity: json['activity'] != null
            ? LessonActivity.fromJson(json['activity'])
            : null,
        order: json['order'],
      );
}

class LessonActivity {
  final String type; // 'simulation', 'game', 'interactive'
  final String title;
  final String description;
  final Map<String, dynamic>? config;

  LessonActivity({
    required this.type,
    required this.title,
    required this.description,
    this.config,
  });

  Map<String, dynamic> toJson() => {
        'type': type,
        'title': title,
        'description': description,
        'config': config,
      };

  factory LessonActivity.fromJson(Map<String, dynamic> json) =>
      LessonActivity(
        type: json['type'],
        title: json['title'],
        description: json['description'],
        config: json['config'],
      );
}
