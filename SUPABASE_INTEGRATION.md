# Supabase Integration - Complete Documentation

## Overview
This document describes the complete Supabase integration for the Bilimly Flutter educational platform app.

## Credentials
- **Supabase URL**: `https://ppqpoifmlukgralbvrcb.supabase.co`
- **Anon Key**: `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBwcXBvaWZtbHVrZ3JhbGJ2cmNiIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTg4MDU4MjQsImV4cCI6MjA3NDM4MTgyNH0.yJx9BhjNywsNFs_tRQzCqpefkHgutq5JXzmeYcsBeDY`

## Database Schema Integrated

### Core Tables
- **profiles** - User profiles (username, full_name, bio, avatar, badges, points, level, etc.)
- **courses** - Course information (title, description, thumbnail, pricing, ratings, etc.)
- **categories** - Course categories (name, slug, icon, color, hierarchy)
- **lessons** - Course lessons (video, content, attachments, type)
- **course_sections** - Course sections to organize lessons
- **enrollments** - User course enrollments with progress tracking
- **lesson_progress** - Individual lesson completion tracking

### Community & Social
- **course_posts** - Posts within course communities
- **post_comments** - Comments on course posts
- **post_likes** - Likes on posts
- **posts** - General community/group posts
- **groups** - Community groups
- **group_members** - Group membership
- **comments** - Comments on posts

### Messaging
- **messages** - Chat messages
- **conversations** - Chat conversations
- **conversation_participants** - Conversation participants with read status

### Additional Features
- **course_reviews** - Course ratings and reviews
- **notifications** - User notifications
- **achievements** - Gamification achievements
- **user_achievements** - User achievement progress
- **tests** - Course tests/quizzes
- **test_questions** - Test questions
- **test_question_options** - Multiple choice options
- **user_test_attempts** - User test submissions
- **live_sessions** - Live video sessions (Jitsi integration)
- **uploads** - File upload tracking

## Files Created/Modified

### Configuration
- ✅ `lib/core/config/supabase_config.dart` - Supabase credentials and table names

### Services
- ✅ `lib/core/services/supabase_service.dart` - Main Supabase initialization and utilities
- ✅ `lib/core/services/auth_service.dart` - Authentication (sign up, sign in, profile management)
- ✅ `lib/core/services/course_service.dart` - Course CRUD, enrollments, lesson progress
- ✅ `lib/core/services/category_service.dart` - Category management
- ✅ `lib/core/services/message_service.dart` - Messaging and conversations
- ✅ `lib/core/services/community_service.dart` - Posts, comments, likes

### Models (Updated)
- ✅ `lib/shared/models/user.dart` - Updated to match profiles table schema
- ✅ `lib/shared/models/course.dart` - Updated with all course fields from database
- ✅ `lib/shared/models/category.dart` - Updated with category schema
- ✅ `lib/shared/models/lesson.dart` - NEW: Lesson and CourseSection models
- ✅ `lib/shared/models/enrollment.dart` - NEW: Enrollment and LessonProgress models
- ✅ `lib/shared/models/post.dart` - NEW: CoursePost, PostComment, GroupPost models
- ✅ `lib/shared/models/message.dart` - NEW: Message and Conversation models

### Providers (Updated)
- ✅ `lib/shared/providers/auth_provider.dart` - Updated to use Supabase Auth
- ✅ `lib/shared/providers/course_provider.dart` - Updated to use Supabase course service
- ✅ `lib/shared/providers/category_provider.dart` - Updated to use Supabase category service

### Core Files
- ✅ `lib/main.dart` - Added Supabase initialization
- ✅ `pubspec.yaml` - Added supabase_flutter: ^2.6.0 dependency

## Key Features Implemented

### 1. Authentication
```dart
// Sign Up
await AuthService().signUp(
  email: 'user@example.com',
  password: 'password123',
  fullName: 'John Doe',
  isInstructor: false,
);

// Sign In
await AuthService().signIn(
  email: 'user@example.com',
  password: 'password123',
);

// Get Current User
final user = await AuthService().getCurrentUser();

// Sign Out
await AuthService().signOut();
```

### 2. Courses
```dart
// Get all courses
final courses = await CourseService().getAllCourses(
  isPublished: true,
  categoryId: 'category-id',
  search: 'Flutter',
);

// Get course details
final course = await CourseService().getCourseById('course-id');

// Enroll in course
await CourseService().enrollInCourse(
  courseId: 'course-id',
  userId: 'user-id',
);

// Get course lessons
final lessons = await CourseService().getCourseLessons('course-id');

// Update lesson progress
await CourseService().updateLessonProgress(
  lessonId: 'lesson-id',
  courseId: 'course-id',
  isCompleted: true,
);
```

### 3. Categories
```dart
// Get all categories
final categories = await CategoryService().getAllCategories(isActive: true);

// Get parent categories
final parents = await CategoryService().getParentCategories();

// Get subcategories
final subs = await CategoryService().getSubcategories('parent-id');
```

### 4. Messaging
```dart
// Get user conversations
final conversations = await MessageService().getUserConversations();

// Get messages
final messages = await MessageService().getConversationMessages('conversation-id');

// Send message
await MessageService().sendMessage(
  conversationId: 'conversation-id',
  content: 'Hello!',
);

// Real-time message subscription
MessageService().subscribeToMessages(
  'conversation-id',
  (message) {
    print('New message: ${message.content}');
  },
);
```

### 5. Community
```dart
// Get course posts
final posts = await CommunityService().getCoursePosts('course-id');

// Create post
await CommunityService().createCoursePost(
  courseId: 'course-id',
  title: 'Question about lesson 5',
  content: 'How do I...',
);

// Like post
await CommunityService().likePost('post-id');

// Add comment
await CommunityService().createComment(
  postId: 'post-id',
  content: 'Great question!',
);
```

## Data Models Structure

### User (Profile)
```dart
User(
  id: String,
  username: String?,
  fullName: String,
  bio: String?,
  avatarUrl: String?,
  points: int,
  level: int,
  badges: List?,
  isInstructor: bool,
  isVerified: bool,
  isPremium: bool,
  // ... more fields
)
```

### Course
```dart
Course(
  id: String,
  title: String,
  slug: String,
  description: String,
  thumbnailUrl: String?,
  categoryId: String,
  instructorId: String,
  level: String,
  language: String,
  price: double,
  isFree: bool,
  isPublished: bool,
  rating: double,
  enrollmentCount: int,
  // ... more fields
)
```

### Lesson
```dart
Lesson(
  id: String,
  courseId: String,
  sectionId: String?,
  title: String,
  videoUrl: String?,
  type: String, // 'video', 'quiz', 'assignment'
  isPreview: bool,
  sortOrder: int,
  // ... more fields
)
```

## Backward Compatibility

The updated models include backward compatibility getters for existing code:

```dart
// Course model
String? get imageUrl => thumbnailUrl;
int get studentsCount => enrollmentCount;

// User model
String get firstName => fullName.split(' ').first;
String get lastName => fullName.split(' ').skip(1).join(' ');
String? get profileImageUrl => avatarUrl;
```

## Environment Setup

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Run the App
```bash
flutter run
```

### 3. Supabase Initialization
The app automatically initializes Supabase on startup in `main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseService.initialize();
  runApp(const BilimlyApp());
}
```

## Storage Buckets

The following storage buckets should be created in Supabase:
- `avatars` - User profile pictures
- `course-thumbnails` - Course thumbnail images
- `lesson-videos` - Lesson video files
- `course-materials` - Course downloadable materials
- `post-attachments` - Post attachments

## Database Functions (RPC)

For optimal performance, create these database functions:
- `increment_post_like_count(post_id)` - Increment post likes
- `decrement_post_like_count(post_id)` - Decrement post likes
- `increment_post_comment_count(post_id)` - Increment comment count

## Real-time Subscriptions

The integration supports real-time features:
- Live chat messages
- Typing indicators
- Online presence
- Post updates

## Security

### Row Level Security (RLS)
Ensure RLS policies are enabled for all tables. Example policies:

```sql
-- Profiles: Users can read all, update own
CREATE POLICY "Public profiles viewable by everyone"
  ON profiles FOR SELECT
  USING (true);

CREATE POLICY "Users can update own profile"
  ON profiles FOR UPDATE
  USING (auth.uid() = id);

-- Courses: Published courses viewable by all
CREATE POLICY "Published courses viewable by everyone"
  ON courses FOR SELECT
  USING (is_published = true);

-- Enrollments: Users can view/manage own enrollments
CREATE POLICY "Users can view own enrollments"
  ON enrollments FOR SELECT
  USING (auth.uid() = user_id);
```

## Next Steps

### Features Ready to Implement
1. ✅ User Authentication
2. ✅ Course Browsing & Enrollment
3. ✅ Lesson Progress Tracking
4. ✅ Community Posts & Comments
5. ✅ Direct Messaging
6. ⏳ Course Reviews (service ready, needs UI)
7. ⏳ Achievements System (service needs creation)
8. ⏳ Live Sessions (service needs creation)
9. ⏳ Tests/Quizzes (service needs creation)
10. ⏳ Notifications (service needs creation)

### Additional Services Needed
- `review_service.dart` - Course reviews
- `notification_service.dart` - User notifications
- `achievement_service.dart` - Gamification
- `test_service.dart` - Quizzes and tests
- `live_session_service.dart` - Live video sessions

## Troubleshooting

### Common Issues

1. **Supabase not initialized**
   - Ensure `SupabaseService.initialize()` is called in `main.dart` before `runApp()`

2. **Authentication errors**
   - Check if email confirmation is required in Supabase settings
   - Verify RLS policies allow the operation

3. **Missing data**
   - Verify tables exist in Supabase
   - Check RLS policies
   - Ensure data is properly seeded

4. **Connection errors**
   - Verify Supabase URL and anon key are correct
   - Check internet connection
   - Ensure Supabase project is active

## Testing

### Sample Data Creation
Create sample data in Supabase dashboard:

1. Categories
2. Courses
3. Lessons
4. Course Sections

### Test User
Create a test user through the app's registration or Supabase dashboard.

## Support
For issues or questions:
1. Check Supabase documentation: https://supabase.com/docs
2. Review Flutter Supabase package: https://pub.dev/packages/supabase_flutter
3. Check the memory bank documentation in `memory-bank/` directory

---

**Integration Completed**: October 14, 2025
**Supabase Flutter SDK Version**: 2.10.3
**Status**: ✅ Ready for Development & Testing

