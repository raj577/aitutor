import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'config/theme.dart';
import 'config/constants.dart';
import 'providers/user_provider.dart';
import 'providers/progress_provider.dart';
import 'providers/content_provider.dart';
import 'screens/splash_screen.dart';
import 'screens/grade_selection_screen.dart';
import 'screens/route_selection_screen.dart';
import 'screens/home_screen.dart';
import 'screens/module_detail_screen.dart';
import 'screens/lesson_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/progress_screen.dart';
import 'models/module_model.dart';
import 'models/lesson_model.dart';

void main() {
  runApp(const AITutorApp());
}

class AITutorApp extends StatelessWidget {
  const AITutorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => ProgressProvider()),
        ChangeNotifierProvider(create: (_) => ContentProvider()),
      ],
      child: MaterialApp(
        title: AppConstants.appName,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.light,
        home: const SplashScreen(),
        onGenerateRoute: (settings) {
          switch (settings.name) {
            case AppConstants.gradeSelectionRoute:
              return MaterialPageRoute(
                builder: (_) => const GradeSelectionScreen(),
              );
            case AppConstants.routeSelectionRoute:
              return MaterialPageRoute(
                builder: (_) => const RouteSelectionScreen(),
                settings: settings,
              );
            case AppConstants.homeRoute:
              return MaterialPageRoute(
                builder: (_) => const HomeScreen(),
              );
            case AppConstants.moduleListRoute:
              final module = settings.arguments as LearningModule;
              return MaterialPageRoute(
                builder: (_) => ModuleDetailScreen(module: module),
              );
            case AppConstants.lessonRoute:
              final args = settings.arguments as Map<String, dynamic>;
              return MaterialPageRoute(
                builder: (_) => LessonScreen(
                  module: args['module'] as LearningModule,
                  lesson: args['lesson'] as Lesson,
                ),
              );
            case AppConstants.quizRoute:
              final quizId = settings.arguments as String;
              return MaterialPageRoute(
                builder: (_) => QuizScreen(quizId: quizId),
              );
            case AppConstants.progressRoute:
              return MaterialPageRoute(
                builder: (_) => const ProgressScreen(),
              );
            default:
              return null;
          }
        },
      ),
    );
  }
}
