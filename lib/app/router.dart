import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/splash/screens/splash_screen.dart';
import '../features/auth/screens/login_screen.dart';
import '../features/auth/screens/register_screen.dart';
import '../features/auth/screens/instructor_registration_screen.dart';
import '../features/courses/screens/courses_screen.dart';
import '../features/courses/screens/course_detail_screen.dart';
import '../features/courses/screens/create_course_screen.dart';
import '../features/courses/screens/course_progress_screen.dart';
import '../features/courses/screens/lesson_screen.dart';
import '../features/courses/screens/course_lessons_screen.dart';
import '../features/courses/screens/my_courses_screen.dart';
import '../features/courses/screens/my_teachings_screen.dart';
import '../features/categories/screens/categories_screen.dart';
import '../features/community/screens/community_screen.dart';
import '../features/chat/screens/chat_screen.dart';
import '../features/rating/screens/rating_screen.dart';
import '../features/profile/screens/profile_screen.dart';
import '../shared/widgets/main_layout.dart';

class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static final router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/',
    routes: [
      // Splash Screen
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      
      // Auth Routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/instructor-registration',
        name: 'instructorRegistration',
        builder: (context, state) => const InstructorRegistrationScreen(),
      ),
      
      // Create Course (outside of shell to have custom layout)
      GoRoute(
        path: '/create-course',
        name: 'createCourse',
        builder: (context, state) => const CreateCourseScreen(),
      ),
      
      // My Courses (outside of shell to have custom layout)
      GoRoute(
        path: '/my-courses',
        name: 'myCourses',
        builder: (context, state) => const MyCoursesScreen(),
      ),
      
      // My Teachings (outside of shell to have custom layout)
      GoRoute(
        path: '/my-teachings',
        name: 'myTeachings',
        builder: (context, state) => const MyTeachingsScreen(),
      ),
      
      // Course Progress (outside of shell)
      GoRoute(
        path: '/course/:courseId/progress',
        name: 'courseProgress',
        builder: (context, state) {
          final courseId = state.pathParameters['courseId']!;
          return CourseProgressScreen(courseId: courseId);
        },
      ),
      
      // Lesson Screen (outside of shell)
      GoRoute(
        path: '/course/:courseId/lesson/:lessonId',
        name: 'lesson',
        builder: (context, state) {
          final courseId = state.pathParameters['courseId']!;
          final lessonId = state.pathParameters['lessonId']!;
          return LessonScreen(courseId: courseId, lessonId: lessonId);
        },
      ),
      
      // Course Lessons List (outside of shell)
      GoRoute(
        path: '/course/:courseId/lessons',
        name: 'courseLessons',
        builder: (context, state) {
          final courseId = state.pathParameters['courseId']!;
          return CourseLessonsScreen(courseId: courseId);
        },
      ),
      
      // Main App Shell
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => MainLayout(child: child),
        routes: [
          // Courses
          GoRoute(
            path: '/courses',
            name: 'courses',
            builder: (context, state) => const CoursesScreen(),
            routes: [
              GoRoute(
                path: ':courseId',
                name: 'courseDetail',
                builder: (context, state) {
                  final courseId = state.pathParameters['courseId']!;
                  return CourseDetailScreen(courseId: courseId);
                },
              ),
            ],
          ),
          
          // Categories
          GoRoute(
            path: '/categories',
            name: 'categories',
            builder: (context, state) => const CategoriesScreen(),
          ),
          
          // Community
          GoRoute(
            path: '/community',
            name: 'community',
            builder: (context, state) => const CommunityScreen(),
          ),
          
          // Chat
          GoRoute(
            path: '/chat',
            name: 'chat',
            builder: (context, state) => const ChatScreen(),
          ),
          
          // Rating
          GoRoute(
            path: '/rating',
            name: 'rating',
            builder: (context, state) => const RatingScreen(),
          ),
          
          // Profile
          GoRoute(
            path: '/profile',
            name: 'profile',
            builder: (context, state) => const ProfileScreen(),
          ),
        ],
      ),
    ],
  );
}

// Navigation helper class
class AppNavigation {
  static void goToLogin() {
    AppRouter.router.goNamed('login');
  }
  
  static void goToRegister() {
    AppRouter.router.goNamed('register');
  }
  
  static void goToCourses() {
    AppRouter.router.goNamed('courses');
  }
  
  static void goToCategories() {
    AppRouter.router.goNamed('categories');
  }
  
  static void goToCommunity() {
    AppRouter.router.goNamed('community');
  }
  
  static void goToChat() {
    AppRouter.router.goNamed('chat');
  }
  
  static void goToRating() {
    AppRouter.router.goNamed('rating');
  }
  
  static void goToProfile() {
    AppRouter.router.goNamed('profile');
  }
  
  static void goToCourseDetail(String courseId) {
    AppRouter.router.goNamed('courseDetail', pathParameters: {'courseId': courseId});
  }
  
  static void goToCreateCourse() {
    AppRouter.router.goNamed('createCourse');
  }
  
  static void goToMyCourses() {
    AppRouter.router.goNamed('myCourses');
  }
  
  static void goToMyTeachings() {
    AppRouter.router.goNamed('myTeachings');
  }
  
  static void pop() {
    AppRouter.router.pop();
  }
}

