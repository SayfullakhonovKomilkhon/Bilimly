import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_constants.dart';
import '../providers/auth_provider.dart';

class BilimlyBottomNavigation extends StatelessWidget {
  const BilimlyBottomNavigation({super.key});

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).uri.path;
    final currentIndex = _getCurrentIndex(location);
    
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          top: BorderSide(
            color: AppColors.border,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        child: Container(
          height: 65,
          padding: const EdgeInsets.symmetric(horizontal: AppDimensions.sm),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context: context,
                icon: Icons.book_outlined,
                activeIcon: Icons.book,
                label: 'Darslar',
                index: 0,
                isActive: currentIndex == 0,
              ),
              _buildNavItem(
                context: context,
                icon: Icons.people_outline,
                activeIcon: Icons.people,
                label: 'Jamiyat',
                index: 1,
                isActive: currentIndex == 1,
              ),
              _buildNavItem(
                context: context,
                icon: Icons.chat_bubble_outline,
                activeIcon: Icons.chat_bubble,
                label: 'Chat',
                index: 2,
                isActive: currentIndex == 2,
              ),
              _buildNavItem(
                context: context,
                icon: Icons.emoji_events_outlined,
                activeIcon: Icons.emoji_events,
                label: 'Reyting',
                index: 3,
                isActive: currentIndex == 3,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
    required bool isActive,
  }) {
    final color = isActive ? const Color(0xFF14B8A6) : AppColors.textTertiary;
    
    return Expanded(
      child: InkWell(
        onTap: () => _onItemTapped(context, index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isActive ? activeIcon : icon,
              color: color,
              size: 26,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
                color: color,
              ),
            ),
            const SizedBox(height: 4),
            // Bottom indicator line
            Container(
              height: 3,
              width: 40,
              decoration: BoxDecoration(
                color: isActive ? const Color(0xFF14B8A6) : Colors.transparent,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  int _getCurrentIndex(String location) {
    // Check for course-related pages
    if (location.startsWith('/courses') || 
        location.startsWith('/course/') || 
        location.contains('/lesson/')) return 0;
    if (location.startsWith('/community')) return 1;
    if (location.startsWith('/chat')) return 2;
    if (location.startsWith('/rating')) return 3;
    return 0;
  }

  void _onItemTapped(BuildContext context, int index) {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final String location = GoRouterState.of(context).uri.path;
    final currentIndex = _getCurrentIndex(location);
    
    // Handle Darslar (courses) navigation
    if (index == 0) {
      // If already on Darslar section
      if (currentIndex == 0) {
        // If on main courses page, do nothing
        if (location == '/courses') {
          return;
        }
        // If on any other page in Darslar section (lesson, course detail, etc.)
        // Navigate back to main courses page
        context.goNamed('courses');
      } else {
        // Coming from another tab, go to courses
        context.goNamed('courses');
      }
      return;
    }
    
    // For other tabs, check if already on that tab
    if (currentIndex == index) {
      // Already on this tab, do nothing
      return;
    }
    
    // Check if user is authenticated for other pages
    if (!authProvider.isAuthenticated) {
      _showLoginDialog(context);
      return;
    }
    
    // Navigate to the selected page if authenticated
    switch (index) {
      case 1:
        context.goNamed('community');
        break;
      case 2:
        context.goNamed('chat');
        break;
      case 3:
        context.goNamed('rating');
        break;
    }
  }

  void _showLoginDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.lock_outline,
                  color: AppColors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppDimensions.sm),
              const Expanded(
                child: Text(
                  'Kirish talab qilinadi',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          content: const Text(
            'Bu sahifaga kirish uchun avval tizimga kirishingiz kerak.',
            style: TextStyle(
              fontSize: 14,
              color: AppColors.textSecondary,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(
                'Bekor qilish',
                style: AppTextStyles.button.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    AppColors.primary,
                    AppColors.primaryLight,
                  ],
                ),
                borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
              ),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop();
                  context.goNamed('login');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                  ),
                ),
                child: Text(
                  'Kirish',
                  style: AppTextStyles.button.copyWith(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

