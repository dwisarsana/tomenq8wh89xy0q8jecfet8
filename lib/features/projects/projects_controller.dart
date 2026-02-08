import 'package:flutter/material.dart';
import '../../data/models/generation_item.dart';
import '../../data/repositories/generation_repository.dart';

class ProjectsController extends ChangeNotifier {
  final GenerationRepository _repository;

  List<GenerationItem> _items = [];

  ProjectsController(this._repository) {
    _loadItems();
  }

  List<GenerationItem> get items => _items;

  void _loadItems() {
    _items = _repository.getHistory();
    notifyListeners();
  }

  Future<void> deleteItem(String id) async {
    await _repository.deleteGeneration(id);
    _loadItems();
  }

  void refresh() {
    _loadItems();
  }
}
