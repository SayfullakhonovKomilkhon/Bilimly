import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/providers/auth_provider.dart';
import '../../../core/services/community_service.dart';

class CommunityScreen extends StatefulWidget {
  const CommunityScreen({super.key});

  @override
  State<CommunityScreen> createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  final CommunityService _communityService = CommunityService();
  
  String? _selectedCourseId;
  List<Map<String, dynamic>> _enrolledCourses = [];
  Map<String, dynamic>? _studentOfMonth;
  List<Map<String, dynamic>> _topStudents = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    
    try {
      // Load enrolled courses
      final courses = await _communityService.getUserEnrolledCoursesForCommunity();
      setState(() {
        _enrolledCourses = courses;
        if (courses.isNotEmpty && _selectedCourseId == null) {
          _selectedCourseId = courses[0]['course']['id'];
        }
      });

      // Load student of month and top students for selected course
      if (_selectedCourseId != null) {
        await _loadCourseData(_selectedCourseId!);
      }
    } catch (e) {
      print('Error loading community data: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _loadCourseData(String courseId) async {
    try {
      final studentOfMonth = await _communityService.getStudentOfMonth(courseId);
      final topStudents = await _communityService.getTopStudents(courseId, limit: 5);
      
      setState(() {
        _studentOfMonth = studentOfMonth;
        _topStudents = topStudents;
      });
    } catch (e) {
      print('Error loading course data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    // If user is not authenticated, show login prompt
    if (!authProvider.isAuthenticated) {
      return _buildLoginPrompt(context);
    }

    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: Color(0xFF14B8A6))),
      );
    }

    // If user has no enrolled courses, show empty state
    if (_enrolledCourses.isEmpty) {
      return _buildEmptyState(context);
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        children: [
          // Header
          _buildHeader(),
          
          // Course selector chips
          _buildCourseSelector(),
          
          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Student of the month
                  if (_studentOfMonth != null) _buildStudentOfMonth(),
                  
                  const SizedBox(height: AppDimensions.xl),
                  
                  // Top 5 Leaderboard
                  if (_topStudents.isNotEmpty) _buildTopStudents(),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showCreatePostDialog(context),
        backgroundColor: const Color(0xFF14B8A6),
        icon: const Icon(Icons.add),
        label: const Text('Yangi post'),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppDimensions.lg),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF14B8A6),
            Color(0xFF0D9488),
          ],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Icon
            Container(
              padding: const EdgeInsets.all(AppDimensions.md),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.forum,
                color: Colors.white,
                size: 32,
              ),
            ),
            
            const SizedBox(height: AppDimensions.md),
            
            // Title
            const Text(
              'Jamiyat',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: AppDimensions.sm),
            
            // Description
            const Text(
              'O\'quvchilar bilan muloqot qiling va tajriba almashing',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCourseSelector() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.md),
      color: Colors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Sizning kurslaringiz',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: AppDimensions.sm),
          SizedBox(
            height: 100,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _enrolledCourses.length,
              separatorBuilder: (context, index) => const SizedBox(width: AppDimensions.sm),
              itemBuilder: (context, index) {
                final enrollment = _enrolledCourses[index];
                final course = enrollment['course'];
                final courseId = course['id'];
                final isSelected = _selectedCourseId == courseId;
                
                return _buildCourseCard(course, isSelected, courseId);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCourseCard(Map<String, dynamic> course, bool isSelected, String courseId) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCourseId = courseId;
        });
        _loadCourseData(courseId);
      },
      child: Container(
        width: 140,
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF14B8A6).withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFF14B8A6) : Colors.grey[300]!,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Course image
            Container(
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
              ),
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: course['thumbnail_url'] != null
                    ? Image.network(
                        course['thumbnail_url'] as String,
                        width: double.infinity,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return _buildPlaceholderImage();
                        },
                      )
                    : _buildPlaceholderImage(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    course['title'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                      color: Colors.black87,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.people,
                        size: 12,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      const Text(
                        'Kurs jamiyati',
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey,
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
    );
  }

  Widget _buildPlaceholderImage() {
    return Container(
      color: const Color(0xFF14B8A6).withOpacity(0.3),
      child: const Center(
        child: Icon(
          Icons.book,
          color: Color(0xFF14B8A6),
          size: 24,
        ),
      ),
    );
  }

  Widget _buildStudentOfMonth() {
    final user = _studentOfMonth!['profiles'];
    final progressPercentage = _studentOfMonth!['progress_percentage'] ?? 0;
    
    return Container(
      padding: const EdgeInsets.all(AppDimensions.lg),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8E1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFFFB300), width: 2),
      ),
      child: Column(
        children: [
          // Crown icon
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                '👑',
                style: TextStyle(fontSize: 32),
              ),
            ],
          ),
          
          const SizedBox(height: AppDimensions.sm),
          
          // Title
          const Text(
            'Oyning eng yaxshi talabasi',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE65100),
            ),
          ),
          
          const SizedBox(height: AppDimensions.md),
          
          // Student avatar
          CircleAvatar(
            radius: 40,
            backgroundColor: const Color(0xFF14B8A6),
            backgroundImage: user['avatar_url'] != null
                ? NetworkImage(user['avatar_url'] as String)
                : null,
            child: user['avatar_url'] == null
                ? const Icon(Icons.person, size: 40, color: Colors.white)
                : null,
          ),
          
          const SizedBox(height: AppDimensions.sm),
          
          // Student name
          Text(
            '${user['first_name']} ${user['last_name']}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          
          const SizedBox(height: 4),
          
          // Role
          const Text(
            'Instructor',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
          
          const SizedBox(height: AppDimensions.sm),
          
          // Progress
          Text(
            '1 dars tugallangan • ${progressPercentage.round()}%',
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFFE65100),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopStudents() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        const Row(
          children: [
            Icon(Icons.emoji_events, color: Color(0xFFFFB300), size: 24),
            SizedBox(width: AppDimensions.xs),
            Text(
              'Oylik reyting (Top 5)',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ],
        ),
        
        const SizedBox(height: AppDimensions.md),
        
        // Top students list
        ..._topStudents.asMap().entries.map((entry) {
          final index = entry.key;
          final studentData = entry.value;
          final profile = studentData['profiles'];
          final progressPercentage = studentData['progress_percentage'] ?? 0;
          
          return _buildTopStudentCard(
            index + 1,
            profile,
            progressPercentage,
          );
        }),
      ],
    );
  }

  Widget _buildTopStudentCard(int rank, Map<String, dynamic> profile, int progressPercentage) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.sm),
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: BoxDecoration(
        color: rank <= 3 ? const Color(0xFFFFF8E1) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: rank <= 3 ? const Color(0xFFFFB300) : Colors.grey[300]!,
          width: rank <= 3 ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          // Rank badge
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: rank == 1
                  ? const Color(0xFFFFD700)
                  : rank == 2
                      ? const Color(0xFFC0C0C0)
                      : rank == 3
                          ? const Color(0xFFCD7F32)
                          : const Color(0xFF14B8A6),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                rank.toString(),
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          
          const SizedBox(width: AppDimensions.sm),
          
          // Student avatar
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.grey[300],
            backgroundImage: profile['avatar_url'] != null
                ? NetworkImage(profile['avatar_url'] as String)
                : null,
            child: profile['avatar_url'] == null
                ? const Icon(Icons.person, size: 20)
                : null,
          ),
          
          const SizedBox(width: AppDimensions.sm),
          
          // Student info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${profile['first_name']} ${profile['last_name']}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                Text(
                  '1 dars tugallangan',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
          
          // Progress percentage
          Text(
            '${progressPercentage.round()}%',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: rank <= 3 ? const Color(0xFFE65100) : const Color(0xFF14B8A6),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.school_outlined,
                size: 100,
                color: Colors.grey[400],
              ),
              const SizedBox(height: AppDimensions.lg),
              const Text(
                'Kurslarga yozilmadingiz',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: AppDimensions.sm),
              Text(
                'Jamiyat bo\'limida muhokama qilish uchun avval biror kursga yoziling',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.xl),
              ElevatedButton.icon(
                onPressed: () => context.goNamed('courses'),
                icon: const Icon(Icons.explore),
                label: const Text('Kurslarni ko\'rish'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF14B8A6),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.xl,
                    vertical: AppDimensions.md,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginPrompt(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.lock_outline,
                size: 100,
                color: Colors.grey[400],
              ),
              const SizedBox(height: AppDimensions.lg),
              const Text(
                'Kirish talab qilinadi',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: AppDimensions.sm),
              Text(
                'Jamiyat bo\'limiga kirish uchun avval tizimga kirishingiz kerak',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimensions.xl),
              ElevatedButton.icon(
                onPressed: () => context.goNamed('login'),
                icon: const Icon(Icons.login),
                label: const Text('Kirish'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF14B8A6),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppDimensions.xl,
                    vertical: AppDimensions.md,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showCreatePostDialog(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Yangi post yaratish funksiyasi ishlab chiqilmoqda'),
        backgroundColor: Color(0xFF14B8A6),
      ),
    );
  }
}
