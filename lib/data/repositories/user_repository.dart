import '../services/local_storage_service.dart';
import '../models/user_profile.dart';
import '../models/onboarding_answer.dart';

class UserRepository {
  final LocalStorageService _storage;

  UserRepository(this._storage);

  UserProfile getProfile() {
    return _storage.getUserProfile();
  }

  Future<void> updateProfile({
    String? name,
    bool? isProDemo,
    bool? onboardingDone,
  }) async {
    final current = getProfile();
    final updated = current.copyWith(
      name: name,
      isProDemo: isProDemo,
      onboardingDone: onboardingDone,
    );
    await _storage.saveUserProfile(updated);
  }

  Future<void> saveOnboardingAnswers(List<OnboardingAnswer> answers) async {
    await _storage.saveOnboardingAnswers(answers);
  }
}
