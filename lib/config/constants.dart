class AppConstants {
  // App Info
  static const String appName = 'AI Explorer';
  static const String appTagline = 'Learn AI the Smart Way';
  static const String appVersion = '1.0.0';
  
  // Routes
  static const String splashRoute = '/';
  static const String gradeSelectionRoute = '/grade-selection';
  static const String routeSelectionRoute = '/route-selection';
  static const String homeRoute = '/home';
  static const String moduleListRoute = '/modules';
  static const String lessonRoute = '/lesson';
  static const String simulationRoute = '/simulation';
  static const String quizRoute = '/quiz';
  static const String playgroundRoute = '/playground';
  static const String progressRoute = '/progress';
  static const String teacherDashboardRoute = '/teacher-dashboard';
  
  // Grade Levels
  static const List<int> grades = [6, 7, 8, 9, 10, 11, 12];
  
  // Learning Routes
  static const String routeBeginner = 'Curious Beginner';
  static const String routeExplorer = 'AI Explorer';
  static const String routeBuilder = 'AI Builder';
  
  // Learning Route Descriptions
  static const Map<String, String> routeDescriptions = {
    routeBeginner: 'For Classes 6-7: Build awareness & curiosity about AI',
    routeExplorer: 'For Classes 8-9: Understand how AI works',
    routeBuilder: 'For Classes 10-12: Learn how AI systems are built',
  };
  
  // Module IDs
  static const String moduleIntro = 'intro-to-ai';
  static const String moduleDailyLife = 'ai-daily-life';
  static const String moduleData = 'data-fuel';
  static const String moduleModel = 'what-is-model';
  static const String moduleML = 'machine-learning';
  static const String moduleNeuralNet = 'neural-networks';
  static const String moduleLLM = 'how-llms-work';
  static const String moduleEthics = 'ai-ethics';
  static const String moduleCareers = 'ai-careers';
  
  // Badge Types
  static const String badgeModuleComplete = 'module_complete';
  static const String badgeQuizMaster = 'quiz_master';
  static const String badgeSimulationExpert = 'simulation_expert';
  static const String badgeAIChampion = 'ai_champion';
  static const String badgeModelBuilder = 'model_builder';
  
  // Quiz Settings
  static const int passingScore = 70;
  static const int questionsPerQuiz = 5;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 300);
  static const Duration mediumAnimation = Duration(milliseconds: 500);
  static const Duration longAnimation = Duration(milliseconds: 800);
  
  // Spacing
  static const double spacingXS = 4.0;
  static const double spacingS = 8.0;
  static const double spacingM = 16.0;
  static const double spacingL = 24.0;
  static const double spacingXL = 32.0;
  
  // Border Radius
  static const double radiusS = 8.0;
  static const double radiusM = 12.0;
  static const double radiusL = 16.0;
  static const double radiusXL = 24.0;
}
