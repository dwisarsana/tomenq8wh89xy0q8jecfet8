import 'package:flutter/material.dart';
import '../../data/models/user_profile.dart';
import '../../data/repositories/user_repository.dart';

class ProfileController extends ChangeNotifier {
  final UserRepository _repository;

  UserProfile _profile;

  ProfileController(this._repository) : _profile = _repository.getProfile();

  UserProfile get profile => _profile;

  void toggleProDemo(bool value) async {
    await _repository.updateProfile(isProDemo: value);
    _profile = _repository.getProfile();
    notifyListeners();
  }

  void refresh() {
    _profile = _repository.getProfile();
    notifyListeners();
  }
}
