/// Supabase Configuration
/// Contains all configuration constants for Supabase connection
class SupabaseConfig {
  // Supabase credentials
  static const String supabaseUrl = 'https://ppqpoifmlukgralbvrcb.supabase.co';
  static const String supabaseAnonKey = 
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBwcXBvaWZtbHVrZ3JhbGJ2cmNiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTg4MDU4MjQsImV4cCI6MjA3NDM4MTgyNH0.yJx9BhjNywsNFs_tRQzCqpefkHgutq5JXzmeYcsBeDY';

  // Table names
  static const String tableProfiles = 'profiles';
  static const String tableCourses = 'courses';
  static const String tableCategories = 'categories';
  static const String tableLessons = 'lessons';
  static const String tableCourseSections = 'course_sections';
  static const String tableEnrollments = 'enrollments';
  static const String tableLessonProgress = 'lesson_progress';
  static const String tableCourseReviews = 'course_reviews';
  static const String tableCoursePosts = 'course_posts';
  static const String tablePostComments = 'post_comments';
  static const String tablePostLikes = 'post_likes';
  static const String tableMessages = 'messages';
  static const String tableConversations = 'conversations';
  static const String tableConversationParticipants = 'conversation_participants';
  static const String tableNotifications = 'notifications';
  static const String tableAchievements = 'achievements';
  static const String tableUserAchievements = 'user_achievements';
  static const String tableGroups = 'groups';
  static const String tableGroupMembers = 'group_members';
  static const String tablePosts = 'posts';
  static const String tableComments = 'comments';
  static const String tableTests = 'tests';
  static const String tableTestQuestions = 'test_questions';
  static const String tableTestQuestionOptions = 'test_question_options';
  static const String tableUserTestAttempts = 'user_test_attempts';
  static const String tableUserTestAnswers = 'user_test_answers';
  static const String tableLiveSessions = 'live_sessions';
  static const String tableSessionParticipants = 'session_participants';
  static const String tableUploads = 'uploads';

  // Storage buckets
  static const String bucketAvatars = 'avatars';
  static const String bucketCourseThumbnails = 'course-thumbnails';
  static const String bucketLessonVideos = 'lesson-videos';
  static const String bucketCourseMaterials = 'course-materials';
  static const String bucketPostAttachments = 'post-attachments';
}

