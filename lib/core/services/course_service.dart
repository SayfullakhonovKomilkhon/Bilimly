import 'package:supabase_flutter/supabase_flutter.dart';
import '../../shared/models/course.dart';
import '../../shared/models/lesson.dart';
import '../../shared/models/enrollment.dart';
import '../config/supabase_config.dart';
import 'supabase_service.dart';

class CourseService {
  final SupabaseClient _supabase = SupabaseService.instance.client;

  /// Get all courses
  Future<List<Course>> getAllCourses({
    bool? isPublished,
    String? categoryId,
    String? search,
    int? limit,
    int? offset,
  }) async {
    try {
      dynamic query = _supabase
          .from(SupabaseConfig.tableCourses)
          .select('*');

      if (isPublished != null) {
        query = query.eq('is_published', isPublished);
      }

      if (categoryId != null) {
        query = query.eq('category_id', categoryId);
      }

      if (search != null && search.isNotEmpty) {
        query = query.or('title.ilike.%$search%,description.ilike.%$search%');
      }

      query = query.order('created_at', ascending: false);

      if (limit != null) {
        query = query.limit(limit);
      }

      if (offset != null) {
        query = query.range(offset, offset + (limit ?? 10) - 1);
      }

      final response = await query;
      return (response as List).map((json) => Course.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch courses: $e');
    }
  }

  /// Get course by ID
  Future<Course?> getCourseById(String id) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCourses)
          .select('*')
          .eq('id', id)
          .single();

      return Course.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  /// Get course by slug
  Future<Course?> getCourseBySlug(String slug) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCourses)
          .select('*')
          .eq('slug', slug)
          .single();

      return Course.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  /// Create a new course
  Future<Course> createCourse(Map<String, dynamic> courseData) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCourses)
          .insert(courseData)
          .select()
          .single();

      return Course.fromJson(response);
    } catch (e) {
      throw Exception('Failed to create course: $e');
    }
  }

  /// Update a course
  Future<Course> updateCourse(String id, Map<String, dynamic> courseData) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCourses)
          .update(courseData)
          .eq('id', id)
          .select()
          .single();

      return Course.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update course: $e');
    }
  }

  /// Delete a course
  Future<void> deleteCourse(String id) async {
    try {
      await _supabase
          .from(SupabaseConfig.tableCourses)
          .delete()
          .eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete course: $e');
    }
  }

  /// Get course lessons
  Future<List<Lesson>> getCourseLessons(String courseId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableLessons)
          .select('*')
          .eq('course_id', courseId)
          .eq('is_published', true)
          .order('sort_order', ascending: true);

      return (response as List).map((json) => Lesson.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch lessons: $e');
    }
  }

  /// Get course sections with lessons
  Future<List<CourseSection>> getCourseSections(String courseId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCourseSections)
          .select('*')
          .eq('course_id', courseId)
          .eq('is_published', true)
          .order('sort_order', ascending: true);

      return (response as List).map((json) => CourseSection.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch sections: $e');
    }
  }

  /// Enroll user in course
  Future<Enrollment> enrollInCourse({
    required String courseId,
    String? userId,
    String enrollmentType = 'free',
  }) async {
    try {
      final actualUserId = userId ?? SupabaseService.instance.currentUserId;
      if (actualUserId == null) {
        throw Exception('User not authenticated');
      }

      final enrollmentData = {
        'user_id': actualUserId,
        'course_id': courseId,
        'enrollment_type': enrollmentType,
        'payment_status': enrollmentType == 'free' ? 'completed' : 'pending',
        'enrolled_at': DateTime.now().toIso8601String(),
      };

      final response = await _supabase
          .from(SupabaseConfig.tableEnrollments)
          .insert(enrollmentData)
          .select()
          .single();

      return Enrollment.fromJson(response);
    } catch (e) {
      throw Exception('Failed to enroll in course: $e');
    }
  }

  /// Check if user is enrolled in course
  Future<bool> isEnrolled(String courseId, {String? userId}) async {
    try {
      final actualUserId = userId ?? SupabaseService.instance.currentUserId;
      if (actualUserId == null) return false;

      final response = await _supabase
          .from(SupabaseConfig.tableEnrollments)
          .select('id')
          .eq('user_id', actualUserId)
          .eq('course_id', courseId)
          .maybeSingle();

      return response != null;
    } catch (e) {
    return false;
    }
  }

  /// Get user enrollment for course
  Future<Enrollment?> getUserEnrollment(String courseId, {String? userId}) async {
    try {
      final actualUserId = userId ?? SupabaseService.instance.currentUserId;
      if (actualUserId == null) return null;

      final response = await _supabase
          .from(SupabaseConfig.tableEnrollments)
          .select('*')
          .eq('user_id', actualUserId)
          .eq('course_id', courseId)
          .maybeSingle();

      return response != null ? Enrollment.fromJson(response) : null;
    } catch (e) {
      return null;
    }
  }

  /// Get user enrollments
  Future<List<Enrollment>> getUserEnrollments({String? userId}) async {
    try {
      final actualUserId = userId ?? SupabaseService.instance.currentUserId;
      if (actualUserId == null) return [];

      final response = await _supabase
          .from(SupabaseConfig.tableEnrollments)
          .select('*')
          .eq('user_id', actualUserId)
          .order('enrolled_at', ascending: false);

      return (response as List).map((json) => Enrollment.fromJson(json)).toList();
    } catch (e) {
      return [];
    }
  }

  /// Update lesson progress
  Future<LessonProgress> updateLessonProgress({
    required String lessonId,
    required String courseId,
    required bool isCompleted,
    int progressPercentage = 100,
    String? userId,
  }) async {
    try {
      final actualUserId = userId ?? SupabaseService.instance.currentUserId;
      if (actualUserId == null) {
        throw Exception('User not authenticated');
      }

      final progressData = {
        'user_id': actualUserId,
        'lesson_id': lessonId,
        'course_id': courseId,
        'is_completed': isCompleted,
        'progress_percentage': progressPercentage,
        'completed_at': isCompleted ? DateTime.now().toIso8601String() : null,
      };

      final response = await _supabase
          .from(SupabaseConfig.tableLessonProgress)
          .upsert(progressData)
          .select()
          .single();

      return LessonProgress.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update lesson progress: $e');
    }
  }

  /// Get lesson progress
  Future<LessonProgress?> getLessonProgress(String lessonId, {String? userId}) async {
    try {
      final actualUserId = userId ?? SupabaseService.instance.currentUserId;
      if (actualUserId == null) return null;

      final response = await _supabase
          .from(SupabaseConfig.tableLessonProgress)
          .select('*')
          .eq('user_id', actualUserId)
          .eq('lesson_id', lessonId)
          .maybeSingle();

      return response != null ? LessonProgress.fromJson(response) : null;
    } catch (e) {
      return null;
    }
  }

  /// Get featured courses
  Future<List<Course>> getFeaturedCourses({int limit = 10}) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCourses)
          .select('*')
          .eq('is_published', true)
          .eq('is_featured', true)
          .limit(limit)
          .order('created_at', ascending: false);

      return (response as List).map((json) => Course.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch featured courses: $e');
    }
  }

  /// Get courses by instructor
  Future<List<Course>> getCoursesByInstructor(String instructorId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCourses)
          .select('*')
          .eq('instructor_id', instructorId)
          .order('created_at', ascending: false);

      return (response as List).map((json) => Course.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch instructor courses: $e');
    }
  }
}
