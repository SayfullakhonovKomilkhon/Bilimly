import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/bottom_navigation.dart';

class LessonScreen extends StatefulWidget {
  final String courseId;
  final String lessonId;

  const LessonScreen({
    super.key,
    required this.courseId,
    required this.lessonId,
  });

  @override
  State<LessonScreen> createState() => _LessonScreenState();
}

class _LessonScreenState extends State<LessonScreen> {
  bool _isCompleted = false;
  
  // Mock lesson data - in real app would come from API
  final Map<String, Map<String, dynamic>> _lessons = {
    'lesson-1': {
      'title': 'React',
      'description': 'sdfasf',
      'type': 'video', // video or quiz
      'duration': '3:42',
    },
    'lesson-2': {
      'title': 'React 2 Quiz',
      'description': 'Bu test sizning bilimingizni tekshirish uchun mo\'ljallangan.',
      'type': 'quiz',
      'duration': 'Test',
    },
  };
  
  String? get _nextLessonId {
    if (widget.lessonId == 'lesson-1') return 'lesson-2';
    return null; // No more lessons
  }
  
  Map<String, dynamic> get _currentLesson {
    return _lessons[widget.lessonId] ?? _lessons['lesson-1']!;
  }
  
  bool get _isQuiz => _currentLesson['type'] == 'quiz';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.goNamed('courses');
            }
          },
        ),
        title: Row(
          children: [
            // Logo - Bilimly icon only
            Container(
              width: 32,
              height: 32,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: Image.asset(
                  'assets/images/logo2.png',
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    // Fallback to icon if image not found
                    return const Icon(
                      Icons.school,
                      color: AppColors.primary,
                      size: 20,
                    );
                  },
                ),
              ),
            ),
          ],
        ),
        actions: [
          // Progress indicator with progress bar inside
          Container(
            margin: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: AppDimensions.sm,
            ),
            width: 120,
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFF14B8A6),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Progress bar
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: 0.0,
                      minHeight: 6,
                      backgroundColor: Colors.white.withOpacity(0.3),
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                // Percentage text
                Text(
                  '0%',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
          // Notification icon
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            color: AppColors.textPrimary,
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Video Player or Quiz Card Section
            _isQuiz ? _buildQuizCard() : _buildVideoPlayer(),
            
            // Lesson title section below video/quiz (only for video)
            if (!_isQuiz)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppDimensions.md),
                color: AppColors.surface,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Lesson title
                    Text(
                      _currentLesson['title'],
                      style: AppTextStyles.h4.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    
                    const SizedBox(height: AppDimensions.sm),
                    
                    // Lesson description
                    Text(
                      _currentLesson['description'],
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            
            Padding(
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  
                  // Mark as completed button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          _isCompleted = true;
                        });
                        
                        // Navigate to next lesson if available
                        if (_nextLessonId != null) {
                          Future.delayed(const Duration(milliseconds: 300), () {
                            if (mounted) {
                              context.goNamed('lesson', pathParameters: {
                                'courseId': widget.courseId,
                                'lessonId': _nextLessonId!,
                              });
                            }
                          });
                        } else {
                          // Show completion message if no more lessons
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Barcha darslar tugallandi!'),
                              backgroundColor: AppColors.success,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF14B8A6),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _isCompleted ? Icons.check_circle : Icons.check_circle_outline,
                            color: Colors.white,
                            size: 20,
                          ),
                          const SizedBox(width: AppDimensions.sm),
                          Text(
                            'Tugallangan deb belgilash',
                            style: AppTextStyles.button.copyWith(
                              color: Colors.white,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.sm),
                  
                  // Next lesson button
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton(
                      onPressed: _nextLessonId != null
                          ? () {
                              // Navigate to next lesson
                              context.goNamed('lesson', pathParameters: {
                                'courseId': widget.courseId,
                                'lessonId': _nextLessonId!,
                              });
                            }
                          : null, // Disable if no next lesson
                      style: OutlinedButton.styleFrom(
                        side: BorderSide(
                          color: _nextLessonId != null
                              ? AppColors.border
                              : AppColors.border.withOpacity(0.3),
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.play_arrow,
                            color: _nextLessonId != null
                                ? AppColors.textPrimary
                                : AppColors.textTertiary,
                            size: 20,
                          ),
                          const SizedBox(width: AppDimensions.sm),
                          Text(
                            'Keyingi dars',
                            style: AppTextStyles.button.copyWith(
                              color: _nextLessonId != null
                                  ? AppColors.textPrimary
                                  : AppColors.textTertiary,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.xl),
                  
                  // Additional materials section
                  Row(
                    children: [
                      const Icon(
                        Icons.download_outlined,
                        color: AppColors.textPrimary,
                        size: 20,
                      ),
                      const SizedBox(width: AppDimensions.xs),
                      Text(
                        'Qo\'shimcha materiallar',
                        style: AppTextStyles.h6.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppDimensions.md),
                  
                  // File card
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.md),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        // File icon
                        Container(
                          width: 48,
                          height: 48,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3F4F6),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.insert_drive_file_outlined,
                            color: AppColors.textSecondary,
                            size: 24,
                          ),
                        ),
                        
                        const SizedBox(width: AppDimensions.md),
                        
                        // File info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Receipt-2226-1395.pdf',
                                style: AppTextStyles.bodyMedium.copyWith(
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '0 Bytes • 2025-10-03',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textTertiary,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        // Download button
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF14B8A6),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.download,
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                'Yuklab olish',
                                style: AppTextStyles.labelSmall.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.md),
                  
                  // File upload note
                  Text(
                    'Fayllarni yuklab olish uchun ustiga bosing',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.textTertiary,
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.xxl),
                  
                  // Kurs jarayoni section
                  Text(
                    'Kurs jarayoni',
                    style: AppTextStyles.h5.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.sm),
                  
                  // Progress section
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Umumiy jarayon',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                      Text(
                        '0%',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: const Color(0xFF14B8A6),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: AppDimensions.sm),
                  
                  // Progress bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: 0.0,
                      minHeight: 8,
                      backgroundColor: const Color(0xFFE5E7EB),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF14B8A6),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.xl),
                  
                  // Darslar ro'yxati section
                  Text(
                    'Darslar ro\'yxati',
                    style: AppTextStyles.h5.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  
                  const SizedBox(height: AppDimensions.md),
                  
                  // Lesson list
                  _buildLessonCard(
                    title: 'React',
                    duration: '3:42',
                    isCompleted: false,
                    isLocked: false,
                    lessonId: 'lesson-1',
                  ),
                  
                  const SizedBox(height: AppDimensions.sm),
                  
                  _buildLessonCard(
                    title: 'React 2 Quiz',
                    subtitle: 'Test',
                    isQuiz: true,
                    isCompleted: false,
                    isLocked: false,
                    lessonId: 'lesson-2',
                  ),
                  
                  const SizedBox(height: AppDimensions.xxl),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BilimlyBottomNavigation(),
    );
  }

  Widget _buildVideoPlayer() {
    return Container(
      width: double.infinity,
      height: 220,
      color: const Color(0xFFE5E7EB),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Video placeholder with icons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Orange chat icon
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.orange[600],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.chat_bubble,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              // White play button
              Container(
                width: 80,
                height: 80,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black26,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.play_arrow,
                  color: Colors.black87,
                  size: 48,
                ),
              ),
              // Red-orange FA block
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: Colors.deepOrange[700],
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Text(
                    'ФА',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
            ],
          ),
          // Powered by Loom - bottom left
          Positioned(
            bottom: 16,
            left: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Powered by ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                    ),
                  ),
                  Icon(
                    Icons.widgets,
                    color: Colors.purple[300],
                    size: 12,
                  ),
                  Text(
                    ' loom',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Duration - bottom right
          Positioned(
            bottom: 16,
            right: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '2 min 4 sec',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 11,
                      decoration: TextDecoration.lineThrough,
                    ),
                  ),
                  const SizedBox(width: 4),
                  const Icon(
                    Icons.bolt,
                    color: Colors.yellow,
                    size: 12,
                  ),
                  const SizedBox(width: 2),
                  const Text(
                    '1 min 43 sec',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizCard() {
    return Container(
      margin: const EdgeInsets.all(AppDimensions.md),
      padding: const EdgeInsets.all(AppDimensions.xl),
      decoration: BoxDecoration(
        color: const Color(0xFF14B8A6),
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Quiz icon
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
            ),
            child: const Icon(
              Icons.edit_document,
              size: 48,
              color: Colors.white,
            ),
          ),
          
          const SizedBox(height: AppDimensions.lg),
          
          // Quiz title
          Text(
            'Test: ${_currentLesson['title']}',
            style: AppTextStyles.h4.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppDimensions.md),
          
          // Quiz description
          Text(
            _currentLesson['description'],
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.white.withOpacity(0.9),
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: AppDimensions.xl),
          
          // Start test button
          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: () {
                // Start quiz logic here
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Test boshlanmoqda...'),
                    backgroundColor: AppColors.primary,
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: const Color(0xFF14B8A6),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                ),
              ),
              child: Text(
                'Testni boshlash',
                style: AppTextStyles.button.copyWith(
                  color: const Color(0xFF14B8A6),
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLessonCard({
    required String title,
    String? duration,
    String? subtitle,
    bool isQuiz = false,
    required bool isCompleted,
    required bool isLocked,
    String? lessonId,
  }) {
    final isCurrentLesson = lessonId == widget.lessonId;
    
    return InkWell(
      onTap: isLocked ? null : () {
        // Navigate to selected lesson
        if (lessonId != null && !isCurrentLesson) {
          context.goNamed('lesson', pathParameters: {
            'courseId': widget.courseId,
            'lessonId': lessonId,
          });
        }
      },
      borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: BoxDecoration(
          color: isCurrentLesson
              ? const Color(0xFF14B8A6).withOpacity(0.15)
              : isCompleted 
                  ? const Color(0xFFD1FAE5)
                  : const Color(0xFFE0F2F1),
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(
            color: isCurrentLesson
                ? const Color(0xFF14B8A6)
                : isCompleted
                    ? const Color(0xFF14B8A6)
                    : const Color(0xFF14B8A6).withOpacity(0.3),
            width: isCurrentLesson ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            // Icon
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                isQuiz ? Icons.quiz_outlined : Icons.play_circle_outline,
                color: const Color(0xFF14B8A6),
                size: 24,
              ),
            ),
            
            const SizedBox(width: AppDimensions.md),
            
            // Content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  if (duration != null || subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle ?? duration ?? '',
                      style: AppTextStyles.bodySmall.copyWith(
                        color: AppColors.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            
            // Status
            if (isLocked)
              const Icon(
                Icons.lock_outline,
                color: AppColors.textTertiary,
                size: 20,
              )
            else if (isCompleted)
              const Icon(
                Icons.check_circle,
                color: Color(0xFF14B8A6),
                size: 24,
              ),
          ],
        ),
      ),
    );
  }

}

