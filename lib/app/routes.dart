import 'package:flutter/material.dart';
import '../features/splash/splash_screen.dart';
import '../features/onboarding/onboarding_flow_screen.dart';
import '../features/create/create_hub_screen.dart';
import '../features/create/composer_screen.dart';
import '../features/create/preview_screen.dart';
import '../features/create/result_studio_screen.dart';
import '../features/projects/projects_screen.dart';
import '../features/explore/explore_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/home/main_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String create = '/create';
  static const String composer = '/composer';
  static const String preview = '/preview';
  static const String result = '/result';
  static const String projects = '/projects';
  static const String explore = '/explore';
  static const String profile = '/profile';
  static const String main = '/main';

  static Map<String, WidgetBuilder> get routes => {
    splash: (_) => const SplashScreen(),
    onboarding: (_) => const OnboardingFlowScreen(),
    create: (_) => const CreateHubScreen(),
    composer: (_) => const ComposerScreen(),
    preview: (_) => const PreviewScreen(),
    result: (_) => const ResultStudioScreen(),
    projects: (_) => const ProjectsScreen(),
    explore: (_) => const ExploreScreen(),
    profile: (_) => const SettingsScreen(),
    main: (_) => const MainScreen(),
  };
}
