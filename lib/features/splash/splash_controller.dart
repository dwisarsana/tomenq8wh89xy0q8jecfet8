import 'package:flutter/material.dart';
import '../../data/repositories/user_repository.dart';

class SplashController extends ChangeNotifier {
  final UserRepository _userRepository;

  SplashController(this._userRepository);

  Future<String> initialize() async {
    // Artificial delay for animation
    await Future.delayed(const Duration(seconds: 3));

    final profile = _userRepository.getProfile();
    if (profile.onboardingDone) {
      return '/create';
    } else {
      return '/onboarding';
    }
  }
}
