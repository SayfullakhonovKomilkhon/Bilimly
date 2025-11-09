import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../../core/services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;
  final AuthService _authService = AuthService();

  // Getters
  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;

  // Login
  Future<bool> login(String email, String password) async {
    _setLoading(true);
    _setError(null);

    try {
      final user = await _authService.signIn(
        email: email,
        password: password,
      );
      _currentUser = user;
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Register
  Future<bool> register({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    UserRole role = UserRole.student,
  }) async {
    _setLoading(true);
    _setError(null);

    try {
      final fullName = '$firstName $lastName';
      final user = await _authService.signUp(
        email: email,
        password: password,
        fullName: fullName,
        isInstructor: role == UserRole.teacher,
      );
      _currentUser = user;
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
    }
  }

  // Logout
  Future<void> logout() async {
    _setLoading(true);
    
    try {
      await _authService.signOut();
      _currentUser = null;
      notifyListeners();
    } catch (e) {
      _setError(e.toString());
    } finally {
      _setLoading(false);
    }
  }

  // Check authentication status
  Future<void> checkAuthStatus() async {
    _setLoading(true);
    
    try {
      final user = await _authService.getCurrentUser();
      _currentUser = user;
      notifyListeners();
    } catch (e) {
      _currentUser = null;
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  // Update profile
  Future<bool> updateProfile(User updatedUser) async {
    _setLoading(true);
    _setError(null);

    try {
      final user = await _authService.updateProfile(
        userId: updatedUser.id,
        updates: updatedUser.toJson(),
      );
      _currentUser = user;
      notifyListeners();
      return true;
    } catch (e) {
      _setError(e.toString());
      return false;
    } finally {
      _setLoading(false);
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
}

