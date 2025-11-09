import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_constants.dart';

class CreateCourseScreen extends StatefulWidget {
  const CreateCourseScreen({super.key});

  @override
  State<CreateCourseScreen> createState() => _CreateCourseScreenState();
}

class _CreateCourseScreenState extends State<CreateCourseScreen> {
  final _formKey = GlobalKey<FormState>();
  final _courseNameController = TextEditingController();
  final _urlKeyController = TextEditingController();
  final _shortDescriptionController = TextEditingController();
  final _detailedDescriptionController = TextEditingController();
  final _priceController = TextEditingController(text: '0');
  final _originalPriceController = TextEditingController(text: '0');
  final _learningPointsController = TextEditingController();
  
  String? _selectedCategory;
  String _selectedLevel = 'Boshlang\'ich';
  bool _isLoading = false;
  
  final List<String> _categories = [
    'Web dasturlash',
    'Mobil dasturlash',
    'Ma\'lumotlar bazasi',
    'Dizayn',
    'Marketing',
    'Biznes',
  ];
  
  final List<String> _levels = [
    'Boshlang\'ich',
    'O\'rta',
    'Yuqori',
    'Professional',
  ];

  @override
  void dispose() {
    _courseNameController.dispose();
    _urlKeyController.dispose();
    _shortDescriptionController.dispose();
    _detailedDescriptionController.dispose();
    _priceController.dispose();
    _originalPriceController.dispose();
    _learningPointsController.dispose();
    super.dispose();
  }

  void _generateUrlKey() {
    final courseName = _courseNameController.text.trim();
    if (courseName.isNotEmpty) {
      // Simple URL key generation
      final urlKey = courseName
          .toLowerCase()
          .replaceAll(' ', '-')
          .replaceAll(RegExp(r'[^a-z0-9\-]'), '');
      _urlKeyController.text = urlKey;
    }
  }

  Future<void> _handleCreateCourse() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedCategory == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Iltimos, kurs kategoriyasini tanlang'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    // Simulate API call
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isLoading = false;
      });

      // Show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 8),
              Text('✅ Kurs Yaratish Tayyor!'),
            ],
          ),
          backgroundColor: AppColors.success,
        ),
      );

      // Navigate back after a short delay
      Future.delayed(const Duration(seconds: 1), () {
        if (mounted) {
          context.goNamed('courses');
        }
      });
    }
  }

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
            // Try to pop if possible, otherwise go to courses page
            if (Navigator.of(context).canPop()) {
              Navigator.of(context).pop();
            } else {
              context.goNamed('courses');
            }
          },
        ),
        title: Text(
          'Orqaga',
          style: AppTextStyles.h6.copyWith(
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.md),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Text(
                  'Yangi Kurs Yaratish',
                  style: AppTextStyles.h3.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppDimensions.xs),
                Text(
                  'Xush kelibsiz AIAgencycy! Quyida yangi kursingizni yarating.',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                
                const SizedBox(height: AppDimensions.lg),
                
                // Course Information Section
                Container(
                  padding: const EdgeInsets.all(AppDimensions.md),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kurs Ma\'lumotlari',
                        style: AppTextStyles.h5.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      
                      const SizedBox(height: AppDimensions.md),
                      
                      // Course Name
                      Text(
                        'Kurs Nomi *',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      TextFormField(
                        controller: _courseNameController,
                        decoration: InputDecoration(
                          hintText: 'Kurs nomini kiriting',
                          filled: true,
                          fillColor: AppColors.surfaceVariant,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(AppDimensions.md),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Kurs nomi majburiy';
                          }
                          return null;
                        },
                        onChanged: (_) => _generateUrlKey(),
                      ),
                      
                      const SizedBox(height: AppDimensions.md),
                      
                      // Course URL Key
                      Text(
                        'Kurs URL Kaliti',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      TextFormField(
                        controller: _urlKeyController,
                        decoration: InputDecoration(
                          hintText: 'kurs-url-kaliti',
                          filled: true,
                          fillColor: AppColors.surfaceVariant,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(AppDimensions.md),
                        ),
                      ),
                      Text(
                        'Nomdan avtomatik yaratiladi, yoki o\'zingiz o\'zgartrishingiz mumkin',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                          fontSize: 11,
                        ),
                      ),
                      
                      const SizedBox(height: AppDimensions.md),
                      
                      // Short Description
                      Text(
                        'Qisqa Tavsif *',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      TextFormField(
                        controller: _shortDescriptionController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: 'Kursingiz haqida qisqa ma\'lumot (2-3 ta jumla)',
                          filled: true,
                          fillColor: AppColors.surfaceVariant,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(AppDimensions.md),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) {
                            return 'Qisqa tavsif majburiy';
                          }
                          return null;
                        },
                      ),
                      
                      const SizedBox(height: AppDimensions.md),
                      
                      // Detailed Description
                      Text(
                        'Batafsil Tavsif',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      TextFormField(
                        controller: _detailedDescriptionController,
                        maxLines: 5,
                        decoration: InputDecoration(
                          hintText: 'Kurs mazmuni va maqsadlari haqida batafsil ma\'lumot',
                          filled: true,
                          fillColor: AppColors.surfaceVariant,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(AppDimensions.md),
                        ),
                      ),
                      
                      const SizedBox(height: AppDimensions.md),
                      
                      // Course Category
                      Text(
                        'Kurs Kategoriyasi',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      DropdownButtonFormField<String>(
                        value: _selectedCategory,
                        decoration: InputDecoration(
                          hintText: 'Kategoriya tanlang',
                          filled: true,
                          fillColor: AppColors.surfaceVariant,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(AppDimensions.md),
                        ),
                        items: _categories.map((category) {
                          return DropdownMenuItem(
                            value: category,
                            child: Text(category),
                          );
                        }).toList(),
                        onChanged: (value) {
                          setState(() {
                            _selectedCategory = value;
                          });
                        },
                      ),
                      
                      const SizedBox(height: AppDimensions.md),
                      
                      // Course Image Upload
                      Text(
                        'Kurs Rasmi',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      Container(
                        height: 150,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceVariant,
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                          border: Border.all(
                            color: AppColors.border,
                            style: BorderStyle.solid,
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.image_outlined,
                                size: 48,
                                color: AppColors.textSecondary.withOpacity(0.5),
                              ),
                              const SizedBox(height: AppDimensions.xs),
                              Text(
                                'Rasmni shu yerga torting yoki bosing',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textSecondary,
                                ),
                              ),
                              const SizedBox(height: AppDimensions.xs / 2),
                              Text(
                                'PNG, JPG, GIF (maks. 5MB)',
                                style: AppTextStyles.bodySmall.copyWith(
                                  color: AppColors.textTertiary,
                                  fontSize: 10,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Text(
                        'Kursingiz uchun rasm yuklang (maksimal 5MB)',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                          fontSize: 11,
                        ),
                      ),
                      
                      const SizedBox(height: AppDimensions.md),
                      
                      // Pricing Section
                      Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Narxi (USD)',
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: AppDimensions.xs),
                                TextFormField(
                                  controller: _priceController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: '0',
                                    filled: true,
                                    fillColor: AppColors.surfaceVariant,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: const EdgeInsets.all(AppDimensions.md),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppDimensions.md),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Asl Narxi (Ixtiyoriy)',
                                  style: AppTextStyles.bodyMedium.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const SizedBox(height: AppDimensions.xs),
                                TextFormField(
                                  controller: _originalPriceController,
                                  keyboardType: TextInputType.number,
                                  decoration: InputDecoration(
                                    hintText: '0',
                                    filled: true,
                                    fillColor: AppColors.surfaceVariant,
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                                      borderSide: BorderSide.none,
                                    ),
                                    contentPadding: const EdgeInsets.all(AppDimensions.md),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Text(
                        'Chegirma ko\'rsatish uchun',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.textTertiary,
                          fontSize: 11,
                        ),
                      ),
                      
                      const SizedBox(height: AppDimensions.md),
                      
                      // Level Selection
                      Text(
                        'Daraja',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      DropdownButtonFormField<String>(
                        value: _selectedLevel,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: AppColors.surfaceVariant,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(AppDimensions.md),
                        ),
                        items: _levels.map((level) {
                          return DropdownMenuItem(
                            value: level,
                            child: Text(level),
                          );
                        }).toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() {
                              _selectedLevel = value;
                            });
                          }
                        },
                      ),
                      
                      const SizedBox(height: AppDimensions.md),
                      
                      // What Students Will Learn
                      Text(
                        'Talabalar Nima O\'rganadi',
                        style: AppTextStyles.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      TextFormField(
                        controller: _learningPointsController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: 'O\'qish natijasi',
                          filled: true,
                          fillColor: AppColors.surfaceVariant,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                            borderSide: BorderSide.none,
                          ),
                          contentPadding: const EdgeInsets.all(AppDimensions.md),
                        ),
                      ),
                      const SizedBox(height: AppDimensions.xs),
                      Text(
                        'O\'qish Natijasini Qo\'shish',
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.primary,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: AppDimensions.lg),
                
                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => context.pop(),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(0, AppDimensions.buttonHeight),
                          side: const BorderSide(
                            color: AppColors.border,
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                          ),
                        ),
                        child: Text(
                          'Bekor qilish',
                          style: AppTextStyles.button.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: AppDimensions.md),
                    Expanded(
                      flex: 2,
                      child: Container(
                        height: AppDimensions.buttonHeight,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              AppColors.primary,
                              AppColors.primaryLight,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: ElevatedButton(
                          onPressed: _isLoading ? null : _handleCreateCourse,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                            ),
                          ),
                          child: _isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.add_circle_outline,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                    const SizedBox(width: AppDimensions.xs),
                                    Text(
                                      'Kurs Yaratish',
                                      style: AppTextStyles.button.copyWith(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                    ),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.lg),
              ],
            ),
          ),
        ),
      ),
    );
  }
}



