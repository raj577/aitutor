class Quiz {
  final String id;
  final String moduleId;
  final String title;
  final List<QuizQuestion> questions;
  final int passingScore;

  Quiz({
    required this.id,
    required this.moduleId,
    required this.title,
    required this.questions,
    this.passingScore = 70,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'moduleId': moduleId,
        'title': title,
        'questions': questions.map((q) => q.toJson()).toList(),
        'passingScore': passingScore,
      };

  factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
        id: json['id'],
        moduleId: json['moduleId'],
        title: json['title'],
        questions: (json['questions'] as List)
            .map((q) => QuizQuestion.fromJson(q))
            .toList(),
        passingScore: json['passingScore'] ?? 70,
      );
}

class QuizQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String explanation;

  QuizQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'question': question,
        'options': options,
        'correctAnswerIndex': correctAnswerIndex,
        'explanation': explanation,
      };

  factory QuizQuestion.fromJson(Map<String, dynamic> json) => QuizQuestion(
        id: json['id'],
        question: json['question'],
        options: List<String>.from(json['options']),
        correctAnswerIndex: json['correctAnswerIndex'],
        explanation: json['explanation'],
      );
}

class QuizResult {
  final String quizId;
  final int score;
  final int totalQuestions;
  final List<int> userAnswers;
  final DateTime completedAt;
  final bool passed;

  QuizResult({
    required this.quizId,
    required this.score,
    required this.totalQuestions,
    required this.userAnswers,
    required this.completedAt,
    required this.passed,
  });

  double get percentage => (score / totalQuestions) * 100;

  Map<String, dynamic> toJson() => {
        'quizId': quizId,
        'score': score,
        'totalQuestions': totalQuestions,
        'userAnswers': userAnswers,
        'completedAt': completedAt.toIso8601String(),
        'passed': passed,
      };

  factory QuizResult.fromJson(Map<String, dynamic> json) => QuizResult(
        quizId: json['quizId'],
        score: json['score'],
        totalQuestions: json['totalQuestions'],
        userAnswers: List<int>.from(json['userAnswers']),
        completedAt: DateTime.parse(json['completedAt']),
        passed: json['passed'],
      );
}
