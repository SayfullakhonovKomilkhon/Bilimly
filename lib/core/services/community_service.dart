import 'package:supabase_flutter/supabase_flutter.dart';
import '../../shared/models/post.dart';
import '../config/supabase_config.dart';
import 'supabase_service.dart';

class CommunityService {
  final SupabaseClient _supabase = SupabaseService.instance.client;

  /// Get course posts
  Future<List<CoursePost>> getCoursePosts(String courseId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCoursePosts)
          .select('*')
          .eq('course_id', courseId)
          .order('is_pinned', ascending: false)
          .order('created_at', ascending: false);

      return (response as List).map((json) => CoursePost.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch course posts: $e');
    }
  }

  /// Create a course post
  Future<CoursePost> createCoursePost({
    required String courseId,
    required String title,
    required String content,
    Map<String, dynamic>? attachments,
    bool isAnnouncement = false,
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final postData = {
        'course_id': courseId,
        'author_id': userId,
        'title': title,
        'content': content,
        'attachments': attachments,
        'is_announcement': isAnnouncement,
        'created_at': DateTime.now().toIso8601String(),
      };

      final response = await _supabase
          .from(SupabaseConfig.tableCoursePosts)
          .insert(postData)
          .select()
          .single();

      return CoursePost.fromJson(response);
    } catch (e) {
      throw Exception('Failed to create post: $e');
    }
  }

  /// Get post comments
  Future<List<PostComment>> getPostComments(String postId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tablePostComments)
          .select('*')
          .eq('post_id', postId)
          .order('created_at', ascending: true);

      return (response as List).map((json) => PostComment.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch comments: $e');
    }
  }

  /// Create a comment
  Future<PostComment> createComment({
    required String postId,
    required String content,
    String? parentCommentId,
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final commentData = {
        'post_id': postId,
        'user_id': userId,
        'content': content,
        'parent_comment_id': parentCommentId,
        'created_at': DateTime.now().toIso8601String(),
      };

      final response = await _supabase
          .from(SupabaseConfig.tablePostComments)
          .insert(commentData)
          .select()
          .single();

      // Increment comment count on post
      await _supabase.rpc('increment_post_comment_count', params: {
        'post_id': postId,
      });

      return PostComment.fromJson(response);
    } catch (e) {
      throw Exception('Failed to create comment: $e');
    }
  }

  /// Like a post
  Future<void> likePost(String postId) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      await _supabase.from(SupabaseConfig.tablePostLikes).insert({
        'post_id': postId,
        'user_id': userId,
        'created_at': DateTime.now().toIso8601String(),
      });

      // Increment like count
      await _supabase.rpc('increment_post_like_count', params: {
        'post_id': postId,
      });
    } catch (e) {
      throw Exception('Failed to like post: $e');
    }
  }

  /// Unlike a post
  Future<void> unlikePost(String postId) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      await _supabase
          .from(SupabaseConfig.tablePostLikes)
          .delete()
          .eq('post_id', postId)
          .eq('user_id', userId);

      // Decrement like count
      await _supabase.rpc('decrement_post_like_count', params: {
        'post_id': postId,
      });
    } catch (e) {
      throw Exception('Failed to unlike post: $e');
    }
  }

  /// Check if user liked a post
  Future<bool> hasLikedPost(String postId) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) return false;

      final response = await _supabase
          .from(SupabaseConfig.tablePostLikes)
          .select('id')
          .eq('post_id', postId)
          .eq('user_id', userId)
          .maybeSingle();

      return response != null;
    } catch (e) {
      return false;
    }
  }

  /// Get group posts
  Future<List<GroupPost>> getGroupPosts(String groupId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tablePosts)
          .select('*')
          .eq('group_id', groupId)
          .order('is_pinned', ascending: false)
          .order('created_at', ascending: false);

      return (response as List).map((json) => GroupPost.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch group posts: $e');
    }
  }

  /// Create a group post
  Future<GroupPost> createGroupPost({
    required String groupId,
    String? title,
    required String content,
    String type = 'discussion',
    Map<String, dynamic>? attachments,
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final postData = {
        'group_id': groupId,
        'author_id': userId,
        'title': title,
        'content': content,
        'type': type,
        'attachments': attachments,
        'created_at': DateTime.now().toIso8601String(),
        'published_at': DateTime.now().toIso8601String(),
      };

      final response = await _supabase
          .from(SupabaseConfig.tablePosts)
          .insert(postData)
          .select()
          .single();

      return GroupPost.fromJson(response);
    } catch (e) {
      throw Exception('Failed to create group post: $e');
    }
  }

  /// Get student of the month for a course
  Future<Map<String, dynamic>?> getStudentOfMonth(String courseId) async {
    try {
      // Get the student with highest completion rate in current month
      final now = DateTime.now();
      final firstDayOfMonth = DateTime(now.year, now.month, 1);
      
      final response = await _supabase
          .from(SupabaseConfig.tableEnrollments)
          .select('''
            *,
            profiles(
              id,
              first_name,
              last_name,
              email,
              avatar_url
            )
          ''')
          .eq('course_id', courseId)
          .gte('updated_at', firstDayOfMonth.toIso8601String())
          .order('progress_percentage', ascending: false)
          .limit(1)
          .maybeSingle();

      return response;
    } catch (e) {
      print('Failed to fetch student of month: $e');
      return null;
    }
  }

  /// Get top students (leaderboard) for a course
  Future<List<Map<String, dynamic>>> getTopStudents(String courseId, {int limit = 5}) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableEnrollments)
          .select('''
            id,
            progress_percentage,
            completed_lessons_count,
            profiles(
              id,
              first_name,
              last_name,
              email,
              avatar_url
            )
          ''')
          .eq('course_id', courseId)
          .order('progress_percentage', ascending: false)
          .order('completed_lessons_count', ascending: false)
          .limit(limit);

      return List<Map<String, dynamic>>.from(response as List);
    } catch (e) {
      print('Failed to fetch top students: $e');
      return [];
    }
  }

  /// Get user's enrolled courses with community access
  Future<List<Map<String, dynamic>>> getUserEnrolledCoursesForCommunity() async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final response = await _supabase
          .from(SupabaseConfig.tableEnrollments)
          .select('''
            id,
            course_id,
            progress_percentage,
            course:${SupabaseConfig.tableCourses}(
              id,
              title,
              thumbnail_url,
              description
            )
          ''')
          .eq('user_id', userId)
          .order('enrolled_at', ascending: false);

      return List<Map<String, dynamic>>.from(response as List);
    } catch (e) {
      print('Failed to fetch enrolled courses: $e');
      return [];
    }
  }
}

