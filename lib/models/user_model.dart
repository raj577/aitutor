class UserModel {
  final String id;
  final String name;
  final int grade;
  final String learningRoute;
  final DateTime createdAt;
  final bool isTeacher;

  UserModel({
    required this.id,
    required this.name,
    required this.grade,
    required this.learningRoute,
    required this.createdAt,
    this.isTeacher = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'grade': grade,
        'learningRoute': learningRoute,
        'createdAt': createdAt.toIso8601String(),
        'isTeacher': isTeacher,
      };

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json['id'],
        name: json['name'],
        grade: json['grade'],
        learningRoute: json['learningRoute'],
        createdAt: DateTime.parse(json['createdAt']),
        isTeacher: json['isTeacher'] ?? false,
      );

  UserModel copyWith({
    String? id,
    String? name,
    int? grade,
    String? learningRoute,
    DateTime? createdAt,
    bool? isTeacher,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      grade: grade ?? this.grade,
      learningRoute: learningRoute ?? this.learningRoute,
      createdAt: createdAt ?? this.createdAt,
      isTeacher: isTeacher ?? this.isTeacher,
    );
  }
}
