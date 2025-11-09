import 'package:flutter/foundation.dart';
import '../models/category.dart' as models;
import '../../core/services/category_service.dart';

class CategoryProvider extends ChangeNotifier {
  List<models.Category> _categories = [];
  models.Category? _selectedCategory;
  bool _isLoading = false;
  String? _errorMessage;
  
  final CategoryService _categoryService = CategoryService();

  // Getters
  List<models.Category> get categories => _categories;
  models.Category? get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Fetch all categories
  Future<void> fetchCategories() async {
    _setLoading(true);
    _setError(null);

    try {
      _categories = await _categoryService.getAllCategories(isActive: true);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Get category by ID
  Future<void> getCategoryById(String categoryId) async {
    try {
      _selectedCategory = await _categoryService.getCategoryById(categoryId);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    }
  }

  // Find category by ID (from loaded categories)
  models.Category? findCategoryById(String categoryId) {
    try {
      return _categories.firstWhere((category) => category.id == categoryId);
    } catch (e) {
      return null;
    }
  }

  // Helper methods
  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  void _setError(String? error) {
    _errorMessage = error;
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  void clearSelectedCategory() {
    _selectedCategory = null;
    notifyListeners();
  }
}

