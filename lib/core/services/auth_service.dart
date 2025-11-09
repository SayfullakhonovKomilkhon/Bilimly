import 'package:supabase_flutter/supabase_flutter.dart';
import '../../shared/models/user.dart' as app_user;
import '../config/supabase_config.dart';
import 'supabase_service.dart';

class AuthService {
  final SupabaseClient _supabase = SupabaseService.instance.client;

  /// Sign up with email and password
  Future<app_user.User> signUp({
    required String email,
    required String password,
    required String fullName,
    bool isInstructor = false,
  }) async {
    try {
      // Create auth user
      final authResponse = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {
          'full_name': fullName,
          'is_instructor': isInstructor,
        },
      );

      if (authResponse.user == null) {
        throw Exception('Failed to create user');
      }

      // Create profile
      final profileData = {
        'id': authResponse.user!.id,
        'full_name': fullName,
        'is_instructor': isInstructor,
        'language': 'uz',
        'email_notifications': true,
        'push_notifications': true,
      };

      final profileResponse = await _supabase
          .from(SupabaseConfig.tableProfiles)
          .insert(profileData)
          .select()
          .single();

      return app_user.User.fromJson(profileResponse);
    } catch (e) {
      throw Exception('Failed to sign up: $e');
    }
  }

  /// Sign in with email and password
  Future<app_user.User> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final authResponse = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (authResponse.user == null) {
        throw Exception('Failed to sign in');
      }

      // Get user profile
      final profile = await getProfile(authResponse.user!.id);
      if (profile == null) {
        throw Exception('Profile not found');
      }

      return profile;
    } catch (e) {
      throw Exception('Failed to sign in: $e');
    }
  }

  /// Sign out
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      throw Exception('Failed to sign out: $e');
    }
  }

  /// Get current user profile
  Future<app_user.User?> getCurrentUser() async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) return null;

      return await getProfile(userId);
    } catch (e) {
      return null;
    }
  }

  /// Get user profile by ID
  Future<app_user.User?> getProfile(String userId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableProfiles)
          .select('*')
          .eq('id', userId)
          .single();

      return app_user.User.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  /// Update user profile
  Future<app_user.User> updateProfile({
    required String userId,
    required Map<String, dynamic> updates,
  }) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableProfiles)
          .update(updates)
          .eq('id', userId)
          .select()
          .single();

      return app_user.User.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }

  /// Reset password
  Future<void> resetPassword(String email) async {
    try {
      await _supabase.auth.resetPasswordForEmail(email);
    } catch (e) {
      throw Exception('Failed to reset password: $e');
    }
  }

  /// Update password
  Future<void> updatePassword(String newPassword) async {
    try {
      await _supabase.auth.updateUser(
        UserAttributes(password: newPassword),
      );
    } catch (e) {
      throw Exception('Failed to update password: $e');
    }
  }

  /// Check if user is authenticated
  bool get isAuthenticated => _supabase.auth.currentUser != null;

  /// Get current user ID
  String? get currentUserId => _supabase.auth.currentUser?.id;

  /// Get auth state stream
  Stream<AuthState> get authStateChanges => _supabase.auth.onAuthStateChange;

  /// Upload avatar
  Future<String> uploadAvatar(String userId, dynamic fileBytes, String fileName) async {
    try {
      final path = '$userId/$fileName';
      await _supabase.storage
          .from(SupabaseConfig.bucketAvatars)
          .uploadBinary(path, fileBytes, fileOptions: const FileOptions(upsert: true));

      final url = _supabase.storage
          .from(SupabaseConfig.bucketAvatars)
          .getPublicUrl(path);

      // Update profile with avatar URL
      await updateProfile(
        userId: userId,
        updates: {'avatar_url': url},
      );

      return url;
    } catch (e) {
      throw Exception('Failed to upload avatar: $e');
    }
  }

  /// Delete avatar
  Future<void> deleteAvatar(String userId, String avatarUrl) async {
    try {
      final path = avatarUrl.split('/').last;
      await _supabase.storage
          .from(SupabaseConfig.bucketAvatars)
          .remove(['$userId/$path']);

      // Update profile to remove avatar URL
      await updateProfile(
        userId: userId,
        updates: {'avatar_url': null},
      );
    } catch (e) {
      throw Exception('Failed to delete avatar: $e');
    }
  }
}
