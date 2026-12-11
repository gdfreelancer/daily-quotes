import 'package:flutter/material.dart';
import 'core/storage/onboarding_storage.dart';
import 'features/onboarding/screens/splash_screen.dart';
import 'features/onboarding/screens/welcome_screen.dart';
import 'features/onboarding/screens/setup_complete_screen.dart';
import 'features/dashboard/screens/home_dashboard_screen.dart';

class AppEntry extends StatelessWidget {
  const AppEntry({super.key});
  @override
  Widget build(BuildContext context) => const SplashScreen();
}

class AppRoutes {
  static Future<void> openInitialRoute(BuildContext context) async {
    final completed = await OnboardingStorage.isCompleted();
    if (!context.mounted) return;
    Navigator.of(context).pushReplacement(MaterialPageRoute<void>(
      builder: (_) => completed ? const HomeDashboardScreen() : const WelcomeScreen(),
    ));
  }
  static void finishSetup(BuildContext context) {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(builder: (_) => const SetupCompleteScreen()), (route) => false,
    );
  }
}
