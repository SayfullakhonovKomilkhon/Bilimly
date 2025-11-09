import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../shared/providers/auth_provider.dart';
import '../../../shared/models/user.dart';
import '../../../core/constants/app_constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthProvider>(
      builder: (context, authProvider, child) {
        if (!authProvider.isAuthenticated) {
          return _buildGuestView(context);
        }

        return _buildUserProfile(context, authProvider);
      },
    );
  }

  Widget _buildGuestView(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimensions.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppDimensions.radiusXl),
              ),
              child: const Icon(
                Icons.person_outline,
                size: AppDimensions.iconXl * 2,
                color: AppColors.primary,
              ),
            ),
            
            const SizedBox(height: AppDimensions.lg),
            
            Text(
              'Profilingizni ko\'rish uchun tizimga kiring',
              style: AppTextStyles.h6.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: AppDimensions.sm),
            
            Text(
              'Kurslaringizni kuzating va o\'qish jarayonini boshqaring',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textTertiary,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: AppDimensions.xl),
            
            ElevatedButton(
              onPressed: () => context.goNamed('login'),
              child: const Text('Tizimga kirish'),
            ),
            
            const SizedBox(height: AppDimensions.md),
            
            OutlinedButton(
              onPressed: () => context.goNamed('register'),
              child: const Text('Ro\'yxatdan o\'tish'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserProfile(BuildContext context, AuthProvider authProvider) {
    final user = authProvider.currentUser!;
    final dateFormat = DateFormat('MMMM dd, yyyy');
    
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.black.withOpacity(0.05),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () {
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.goNamed('courses');
            }
          },
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Mening profilim',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const Text(
              'Profil ma\'lumotlari va sozlamalaringizni boshqaring',
              style: TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
      body: Container(
        color: const Color(0xFFF5F5F5),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Main profile card with shadow
              Container(
                margin: const EdgeInsets.all(AppDimensions.md),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(AppDimensions.lg),
                      child: Column(
                        children: [
                          // Edit button
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: const Color(0xFF14B8A6),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.white,
                                  size: 20,
                                ),
                                padding: EdgeInsets.zero,
                                onPressed: () => _showEditProfile(context),
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: AppDimensions.lg),
                          
                          // Profile Avatar - striped sphere
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ClipOval(
                              child: CustomPaint(
                                painter: _StripedSpherePainter(),
                                child: const Center(
                                  child: Icon(
                                    Icons.language,
                                    size: 50,
                                    color: Colors.transparent,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: AppDimensions.md),
                          
                          // User Name
                          Text(
                            user.fullName,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          
                          const SizedBox(height: 6),
                          
                          // Username
                          Text(
                            '@${user.username ?? user.email?.split('@')[0] ?? 'user'}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black54,
                            ),
                          ),
                          
                          const SizedBox(height: AppDimensions.md),
                          
                          // User Role Badge
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF14B8A6),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              _getRoleText(user.role),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          
                          const SizedBox(height: 24),
                          
                          // Statistics
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                children: [
                                  Text(
                                    '${user.enrolledCourses.length}',
                                    style: const TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF14B8A6),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Bailar',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(width: 80),
                              Column(
                                children: [
                                  const Text(
                                    '1',
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF14B8A6),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Daraja',
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          
                          const SizedBox(height: 20),
                          
                          // Join date
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.calendar_today_outlined,
                                size: 16,
                                color: Colors.black54,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                'Qo\'shilgan ${dateFormat.format(user.createdAt)}',
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppDimensions.md),
              
              // Combined card with all information
              Container(
                margin: const EdgeInsets.symmetric(horizontal: AppDimensions.md),
                padding: const EdgeInsets.all(AppDimensions.lg),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Personal Information
                    const Text(
                      'Shaxsiy ma\'lumotlar',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.md),
                    Row(
                      children: [
                        const Icon(
                          Icons.email_outlined,
                          size: 20,
                          color: Colors.black54,
                        ),
                        const SizedBox(width: AppDimensions.sm),
                        Text(
                          user.email ?? 'Email mavjud emas',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: AppDimensions.xl),
                    
                    // About
                    const Text(
                      'Haqida',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.sm),
                    const Text(
                      'new student',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                      ),
                    ),
                    
                    const SizedBox(height: AppDimensions.xl),
                    
                    // Account Details
                    const Text(
                      'Hisob tafsilotlari',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: AppDimensions.md),
                    
                    // Hisob turi with gray background
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppDimensions.md),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Hisob turi',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            _getRoleText(user.role),
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    
                    const SizedBox(height: AppDimensions.sm),
                    
                    // A'zo bo'lgan sana with gray background
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(AppDimensions.md),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF5F5F5),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'A\'zo bo\'lgan sana',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black54,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            dateFormat.format(user.createdAt),
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppDimensions.xl),
            ],
          ),
        ),
      ),
    );
  }
  
  String _getRoleText(UserRole role) {
    if (role == UserRole.teacher) {
      return 'O\'qituvchi';
    } else if (role == UserRole.admin) {
      return 'Administrator';
    } else {
      return 'O\'quvchi';
    }
  }

  void _showEditProfile(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profil tahrirlash funksiyasi ishlab chiqilmoqda'),
        backgroundColor: Color(0xFF14B8A6),
      ),
    );
  }
}

// Custom painter for striped sphere avatar
class _StripedSpherePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;
    
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    
    // Draw white background
    paint.color = Colors.white;
    canvas.drawCircle(center, radius, Paint()..color = Colors.white);
    
    // Draw blue stripes
    paint.color = const Color(0xFF0EA5E9);
    
    final stripeCount = 5;
    final stripeHeight = size.height / (stripeCount * 2 - 1);
    
    for (int i = 0; i < stripeCount; i++) {
      final y = stripeHeight * i * 2;
      
      // Create path for curved stripe to match sphere curvature
      final path = Path();
      
      // Calculate stripe width based on distance from center
      final distanceFromCenter = (y + stripeHeight / 2 - center.dy).abs();
      final widthFactor = 1 - (distanceFromCenter / radius);
      final actualWidth = size.width * widthFactor.clamp(0.0, 1.0);
      final xOffset = (size.width - actualWidth) / 2;
      
      path.addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(xOffset, y, actualWidth, stripeHeight),
          const Radius.circular(0),
        ),
      );
      
      canvas.drawPath(path, paint);
    }
    
    // Draw circle border
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..color = const Color(0xFF0EA5E9).withOpacity(0.3)
        ..strokeWidth = 1,
    );
  }
  
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

