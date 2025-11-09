import 'package:flutter/foundation.dart';
import '../models/course.dart';
import '../../core/services/course_service.dart';

class CourseProvider extends ChangeNotifier {
  List<Course> _courses = [];
  List<Course> _featuredCourses = [];
  List<Course> _enrolledCourses = [];
  Course? _selectedCourse;
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String? _selectedCategoryId;
  
  final CourseService _courseService = CourseService();

  // Getters
  List<Course> get courses => _courses;
  List<Course> get featuredCourses => _featuredCourses;
  List<Course> get enrolledCourses => _enrolledCourses;
  Course? get selectedCourse => _selectedCourse;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String? get selectedCategoryId => _selectedCategoryId;

  // Filtered courses based on search and category
  List<Course> get filteredCourses {
    var filtered = _courses;
    
    if (_selectedCategoryId != null) {
      filtered = filtered.where((course) => course.categoryId == _selectedCategoryId).toList();
    }
    
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((course) {
        return course.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               course.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
               course.instructorName.toLowerCase().contains(_searchQuery.toLowerCase());
      }).toList();
    }
    
    return filtered;
  }

  // Fetch all courses
  Future<void> fetchCourses() async {
    _setLoading(true);
    _setError(null);

    try {
      _courses = await _courseService.getAllCourses(
        isPublished: true,
        search: _searchQuery.isNotEmpty ? _searchQuery : null,
        categoryId: _selectedCategoryId,
      );
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Fetch featured courses
  Future<void> fetchFeaturedCourses() async {
    try {
      _featuredCourses = await _courseService.getFeaturedCourses(limit: 10);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    }
  }

  // Fetch enrolled courses
  Future<void> fetchEnrolledCourses(String userId) async {
    try {
      final enrollments = await _courseService.getUserEnrollments(userId: userId);
      
      // Fetch courses for each enrollment
      final courses = <Course>[];
      for (final enrollment in enrollments) {
        final course = await _courseService.getCourseById(enrollment.courseId);
        if (course != null) {
          courses.add(course);
        }
      }
      _enrolledCourses = courses;
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    }
  }

  // Get course by ID
  Future<void> getCourseById(String courseId) async {
    _setLoading(true);
    _setError(null);

    try {
      _selectedCourse = await _courseService.getCourseById(courseId);
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Enroll in course
  Future<bool> enrollInCourse(String courseId, String userId) async {
    try {
      await _courseService.enrollInCourse(courseId: courseId, userId: userId);
      await fetchEnrolledCourses(userId);
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    }
  }

  // Search courses
  void searchCourses(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Filter by category
  void filterByCategory(String? categoryId) {
    _selectedCategoryId = categoryId;
    notifyListeners();
  }

  // Clear filters
  void clearFilters() {
    _searchQuery = '';
    _selectedCategoryId = null;
    notifyListeners();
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

  void clearSelectedCourse() {
    _selectedCourse = null;
    notifyListeners();
  }
}

