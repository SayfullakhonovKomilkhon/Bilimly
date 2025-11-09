import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/bottom_navigation.dart';

class CourseLessonsScreen extends StatelessWidget {
  final String courseId;

  const CourseLessonsScreen({
    super.key,
    required this.courseId,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Video Player Section
                  Container(
                    width: double.infinity,
                    height: 200,
                    color: const Color(0xFFE5E7EB),
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // Simple play button
                        Container(
                          width: 70,
                          height: 70,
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
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // Course info section
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(AppDimensions.md),
                    color: AppColors.surface,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Veb dasturlash',
                          style: AppTextStyles.h4.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: AppDimensions.xs),
                        Text(
                          'HTML, CSS, JavaScript va React bilan zamonaviy veb-saytlar yaratishni o\'rganing',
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
                          context: context,
                          title: 'React',
                          duration: '3:42',
                          isCompleted: false,
                          isLocked: false,
                          lessonId: 'lesson-1',
                        ),
                        
                        const SizedBox(height: AppDimensions.sm),
                        
                        _buildLessonCard(
                          context: context,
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
          ),
        ],
      ),
      bottomNavigationBar: const BilimlyBottomNavigation(),
    );
  }

  Widget _buildLessonCard({
    required BuildContext context,
    required String title,
    String? duration,
    String? subtitle,
    bool isQuiz = false,
    required bool isCompleted,
    required bool isLocked,
    required String lessonId,
  }) {
    return InkWell(
      onTap: isLocked
          ? null
          : () {
              context.goNamed('lesson', pathParameters: {
                'courseId': courseId,
                'lessonId': lessonId,
              });
            },
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.md),
        decoration: BoxDecoration(
          color: isCompleted 
              ? const Color(0xFFD1FAE5)
              : const Color(0xFFE0F2F1),
          borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          border: Border.all(
            color: isCompleted
                ? const Color(0xFF14B8A6)
                : Colors.transparent,
            width: 1,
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
