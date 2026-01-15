import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../models/progress_model.dart';
import '../services/storage_service.dart';

class UserProvider with ChangeNotifier {
  UserModel? _currentUser;
  UserProgress? _userProgress;
  final StorageService _storageService = StorageService();

  UserModel? get currentUser => _currentUser;
  UserProgress? get userProgress => _userProgress;

  bool get isLoggedIn => _currentUser != null;

  // Initialize user
  Future<void> initializeUser() async {
    await _loadUserData();
  }

  // Load user from storage
  Future<void> _loadUserData() async {
    final userData = await _storageService.getUserData();
    if (userData != null) {
      _currentUser = UserModel.fromJson(userData);
      await _loadUserProgress();
    }
    notifyListeners();
  }

  // Load user progress
  Future<void> _loadUserProgress() async {
    if (_currentUser != null) {
      final progressData = await _storageService.getUserProgress(_currentUser!.id);
      if (progressData != null) {
        _userProgress = UserProgress.fromJson(progressData);
      } else {
        // Create new progress
        _userProgress = UserProgress(
          userId: _currentUser!.id,
          grade: _currentUser!.grade,
          learningRoute: _currentUser!.learningRoute,
          lastActiveDate: DateTime.now(),
        );
      }
      notifyListeners();
    }
  }

  // Set user (on grade/route selection)
  Future<void> setUser({
    required String name,
    required int grade,
    required String learningRoute,
  }) async {
    _currentUser = UserModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      grade: grade,
      learningRoute: learningRoute,
      createdAt: DateTime.now(),
    );

    await _storageService.saveUserData(_currentUser!.toJson());

    _userProgress = UserProgress(
      userId: _currentUser!.id,
      grade: grade,
      learningRoute: learningRoute,
      lastActiveDate: DateTime.now(),
    );

    await _storageService.saveUserProgress(
      _currentUser!.id,
      _userProgress!.toJson(),
    );

    notifyListeners();
  }

  // Update user grade or route
  Future<void> updateUserProfile({int? grade, String? learningRoute}) async {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        grade: grade,
        learningRoute: learningRoute,
      );
      await _storageService.saveUserData(_currentUser!.toJson());
      
      if (_userProgress != null) {
        _userProgress = _userProgress!.copyWith(
          grade: grade,
          learningRoute: learningRoute,
        );
        await _storageService.saveUserProgress(
          _currentUser!.id,
          _userProgress!.toJson(),
        );
      }
      notifyListeners();
    }
  }

  // Logout
  Future<void> logout() async {
    _currentUser = null;
    _userProgress = null;
    await _storageService.clearUserData();
    notifyListeners();
  }
}
