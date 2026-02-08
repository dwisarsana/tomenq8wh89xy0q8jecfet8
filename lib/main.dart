import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app/app.dart';
import 'data/services/local_storage_service.dart';
import 'data/services/mock_generation_service.dart';
import 'data/repositories/user_repository.dart';
import 'data/repositories/generation_repository.dart';
import 'data/repositories/preset_repository.dart';
import 'features/splash/splash_controller.dart';
import 'features/onboarding/onboarding_controller.dart';
import 'features/create/create_controller.dart';
import 'features/projects/projects_controller.dart';
import 'features/profile/profile_controller.dart';
import 'features/explore/explore_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Initialize Services
  final prefs = await SharedPreferences.getInstance();
  final storageService = LocalStorageService(prefs);
  final mockGenService = MockGenerationService();

  // 2. Initialize Repositories
  final userRepo = UserRepository(storageService);
  final genRepo = GenerationRepository(storageService, mockGenService);
  final presetRepo = PresetRepository();

  // 3. Run App with Providers
  runApp(
    MultiProvider(
      providers: [
        // Repositories (for direct access if needed, though usually via Controllers)
        Provider.value(value: userRepo),
        Provider.value(value: genRepo),
        Provider.value(value: presetRepo),

        // Controllers (State Management)
        ChangeNotifierProvider(create: (_) => SplashController(userRepo)),
        ChangeNotifierProvider(create: (_) => OnboardingController(userRepo)),
        ChangeNotifierProvider(create: (_) => CreateController(genRepo, presetRepo)),
        ChangeNotifierProvider(create: (_) => ProjectsController(genRepo)),
        ChangeNotifierProvider(create: (_) => ExploreController()),
        ChangeNotifierProvider(create: (_) => ProfileController(userRepo)),
      ],
      child: const TomeApp(),
    ),
  );
}
