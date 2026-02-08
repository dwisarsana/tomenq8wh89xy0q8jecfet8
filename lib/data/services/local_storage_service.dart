import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';
import '../models/onboarding_answer.dart';
import '../models/generation_item.dart';

class LocalStorageService {
  static const String keyUserProfile = 'user_profile';
  static const String keyOnboardingAnswers = 'onboarding_answers_json';
  static const String keyGenerationHistory = 'generation_history_json';
  static const String keyLastSelectedStyle = 'last_selected_style';

  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  // User Profile
  Future<void> saveUserProfile(UserProfile profile) async {
    await _prefs.setString(keyUserProfile, jsonEncode(profile.toJson()));
  }

  UserProfile getUserProfile() {
    final String? jsonStr = _prefs.getString(keyUserProfile);
    if (jsonStr == null) {
      return UserProfile(name: ''); // Default empty
    }
    try {
      return UserProfile.fromJson(jsonDecode(jsonStr));
    } catch (e) {
      return UserProfile(name: '');
    }
  }

  // Onboarding
  Future<void> saveOnboardingAnswers(List<OnboardingAnswer> answers) async {
    final List<Map<String, dynamic>> jsonList =
        answers.map((e) => e.toJson()).toList();
    await _prefs.setString(keyOnboardingAnswers, jsonEncode(jsonList));
  }

  List<OnboardingAnswer> getOnboardingAnswers() {
    final String? jsonStr = _prefs.getString(keyOnboardingAnswers);
    if (jsonStr == null) return [];
    try {
      final List<dynamic> list = jsonDecode(jsonStr);
      return list.map((e) => OnboardingAnswer.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  // History
  Future<void> saveGenerationHistory(List<GenerationItem> history) async {
    final List<Map<String, dynamic>> jsonList =
        history.map((e) => e.toJson()).toList();
    await _prefs.setString(keyGenerationHistory, jsonEncode(jsonList));
  }

  List<GenerationItem> getGenerationHistory() {
    final String? jsonStr = _prefs.getString(keyGenerationHistory);
    if (jsonStr == null) return [];
    try {
      final List<dynamic> list = jsonDecode(jsonStr);
      return list.map((e) => GenerationItem.fromJson(e)).toList();
    } catch (e) {
      return [];
    }
  }

  // Misc
  Future<void> saveLastSelectedStyle(String styleId) async {
    await _prefs.setString(keyLastSelectedStyle, styleId);
  }

  String? getLastSelectedStyle() {
    return _prefs.getString(keyLastSelectedStyle);
  }

  Future<void> clearAll() async {
    await _prefs.clear();
  }
}
