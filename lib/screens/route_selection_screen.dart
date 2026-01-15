import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/theme.dart';
import '../config/constants.dart';
import '../providers/user_provider.dart';
import '../providers/progress_provider.dart';

class RouteSelectionScreen extends StatefulWidget {
  const RouteSelectionScreen({super.key});

  @override
  State<RouteSelectionScreen> createState() => _RouteSelectionScreenState();
}

class _RouteSelectionScreenState extends State<RouteSelectionScreen> {
  String? _selectedRoute;
  int? _grade;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _grade = ModalRoute.of(context)?.settings.arguments as int?;
  }

  Future<void> _completeSetup() async {
    if (_selectedRoute == null || _grade == null) return;

    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final progressProvider = Provider.of<ProgressProvider>(context, listen: false);

    await userProvider.setUser(
      name: 'Student', // Can be customized later
      grade: _grade!,
      learningRoute: _selectedRoute!,
    );

    // Initialize progress
    if (userProvider.userProgress != null) {
      progressProvider.initializeProgress(userProvider.userProgress!);
    }

    if (mounted) {
      Navigator.pushReplacementNamed(context, AppConstants.homeRoute);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 32),
              
              // Header
              Text(
                'Choose Your Learning Path 🚀',
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 16),
              Text(
                'Select the path that matches your learning goals',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.textSecondary,
                    ),
              ),
              
              const SizedBox(height: 48),
              
              // Learning Routes
              Expanded(
                child: ListView(
                  children: [
                    _buildRouteCard(
                      title: AppConstants.routeBeginner,
                      icon: '🔹',
                      description: AppConstants.routeDescriptions[
                          AppConstants.routeBeginner]!,
                      gradient: AppTheme.primaryGradient,
                      isSelected: _selectedRoute == AppConstants.routeBeginner,
                      onTap: () => setState(
                          () => _selectedRoute = AppConstants.routeBeginner),
                    ),
                    const SizedBox(height: 16),
                    _buildRouteCard(
                      title: AppConstants.routeExplorer,
                      icon: '🔹',
                      description: AppConstants.routeDescriptions[
                          AppConstants.routeExplorer]!,
                      gradient: AppTheme.accentGradient,
                      isSelected: _selectedRoute == AppConstants.routeExplorer,
                      onTap: () => setState(
                          () => _selectedRoute = AppConstants.routeExplorer),
                    ),
                    const SizedBox(height: 16),
                    _buildRouteCard(
                      title: AppConstants.routeBuilder,
                      icon: '🔹',
                      description: AppConstants.routeDescriptions[
                          AppConstants.routeBuilder]!,
                      gradient: AppTheme.warmGradient,
                      isSelected: _selectedRoute == AppConstants.routeBuilder,
                      onTap: () => setState(
                          () => _selectedRoute = AppConstants.routeBuilder),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // Start Learning Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedRoute == null ? null : _completeSetup,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: _selectedRoute == null ? 0 : 4,
                  ),
                  child: const Text(
                    'Start Learning',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRouteCard({
    required String title,
    required String icon,
    required String description,
    required LinearGradient gradient,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.mediumAnimation,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: isSelected ? gradient : null,
          color: isSelected ? null : AppTheme.backgroundWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? Colors.transparent
                : AppTheme.textLight.withOpacity(0.2),
            width: 2,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: AppTheme.primaryPurple.withOpacity(0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  icon,
                  style: const TextStyle(fontSize: 32),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: isSelected
                              ? Colors.white
                              : AppTheme.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ),
                if (isSelected)
                  const Icon(
                    Icons.check_circle,
                    color: Colors.white,
                    size: 28,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isSelected
                        ? Colors.white.withOpacity(0.9)
                        : AppTheme.textSecondary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
