import 'package:flutter/material.dart';
import '../../data/models/generation_item.dart';
import '../../data/repositories/generation_repository.dart';

class ProjectsController extends ChangeNotifier {
  final GenerationRepository _repository;

  List<GenerationItem> _items = [];
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  ProjectsController(this._repository) {
    _loadItems();
  }

  List<GenerationItem> get items => _items;

  Future<void> _loadItems() async {
    _isLoading = true;
    notifyListeners();
    
    // Simulate network delay for skeleton effect
    await Future.delayed(const Duration(milliseconds: 1500));

    _items = _repository.getHistory();
    _isLoading = false;
    notifyListeners();
  }

  Future<void> deleteItem(String id) async {
    await _repository.deleteGeneration(id);
    _loadItems();
  }

  Future<void> refresh() async {
    await _loadItems();
  }
}
