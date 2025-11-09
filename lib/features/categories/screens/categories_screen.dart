import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../shared/providers/category_provider.dart';
import '../../../shared/models/category.dart';
import '../../../core/constants/app_constants.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CategoryProvider>(context, listen: false).fetchCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<CategoryProvider>(
      builder: (context, categoryProvider, child) {
        return CustomScrollView(
          slivers: [
            // Header
            SliverToBoxAdapter(
              child: _buildHeader(),
            ),
            
            // Categories Grid
            if (categoryProvider.isLoading)
              const SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.all(AppDimensions.xl),
                    child: CircularProgressIndicator(),
                  ),
                ),
              )
            else if (categoryProvider.categories.isEmpty)
              SliverToBoxAdapter(
                child: _buildEmptyState(),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.all(AppDimensions.md),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.1,
                    crossAxisSpacing: AppDimensions.md,
                    mainAxisSpacing: AppDimensions.md,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final category = categoryProvider.categories[index];
                      return _buildCategoryCard(category);
                    },
                    childCount: categoryProvider.categories.length,
                  ),
                ),
              ),
            
            // Popular Categories Section
            if (categoryProvider.categories.isNotEmpty)
              SliverToBoxAdapter(
                child: _buildPopularCategoriesSection(categoryProvider),
              ),
            
            // Bottom spacing
            const SliverToBoxAdapter(
              child: SizedBox(height: AppDimensions.xl),
            ),
          ],
        );
      },
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.lg),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(
          bottom: BorderSide(color: AppColors.border),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kategoriyalar',
            style: AppTextStyles.h3.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppDimensions.sm),
          Text(
            'O\'zingizga mos kategoriyani tanlang va o\'rganishni boshlang',
            style: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(Category category) {
    return Card(
      elevation: 2,
      shadowColor: AppColors.shadow,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
      child: InkWell(
        onTap: () {
          // Navigate to courses filtered by this category
          // For now, just show a message
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${category.name} kategoriyasi tanlandi'),
            ),
          );
        },
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
        child: Padding(
          padding: const EdgeInsets.all(AppDimensions.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Category Icon
              Container(
                width: AppDimensions.iconXl,
                height: AppDimensions.iconXl,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
                ),
                child: Icon(
                  _getCategoryIcon(category.name),
                  color: AppColors.primary,
                  size: AppDimensions.iconMd,
                ),
              ),
              
              const SizedBox(height: AppDimensions.md),
              
              // Category Name
              Text(
                category.name,
                style: AppTextStyles.h6.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: AppDimensions.xs),
              
              // Course Count
              Text(
                '${category.coursesCount} kurs',
                style: AppTextStyles.labelSmall.copyWith(
                  color: AppColors.textTertiary,
                ),
              ),
              
              const Spacer(),
              
              // Arrow Icon
              const Align(
                alignment: Alignment.centerRight,
                child: Icon(
                  Icons.arrow_forward_ios,
                  size: AppDimensions.iconSm,
                  color: AppColors.textTertiary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPopularCategoriesSection(CategoryProvider categoryProvider) {
    final popularCategories = categoryProvider.categories
        .where((category) => category.coursesCount > 0)
        .toList();

    if (popularCategories.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(top: AppDimensions.lg),
      padding: const EdgeInsets.all(AppDimensions.md),
      decoration: const BoxDecoration(
        color: AppColors.surface,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Mashhur kategoriyalar',
            style: AppTextStyles.h6.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: AppDimensions.md),
          Wrap(
            spacing: AppDimensions.sm,
            runSpacing: AppDimensions.sm,
            children: popularCategories.map<Widget>((category) {
              return Chip(
                avatar: Icon(
                  _getCategoryIcon(category.name),
                  size: AppDimensions.iconSm,
                  color: AppColors.primary,
                ),
                label: Text(
                  '${category.name} (${category.coursesCount})',
                  style: AppTextStyles.labelSmall,
                ),
                backgroundColor: AppColors.primary.withOpacity(0.1),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(AppDimensions.xl),
      child: Column(
        children: [
          const Icon(
            Icons.category_outlined,
            size: AppDimensions.iconXl * 2,
            color: AppColors.textTertiary,
          ),
          const SizedBox(height: AppDimensions.md),
          Text(
            'Kategoriyalar yuklanmoqda...',
            style: AppTextStyles.h6.copyWith(
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'veb dasturlash':
        return Icons.web;
      case 'mobil dasturlash':
        return Icons.phone_android;
      case 'java boshlang\'ich':
        return Icons.code;
      case 'grafik dizayn':
        return Icons.design_services;
      case 'logo dizayni':
        return Icons.brush;
      case 'yozuv kursi':
        return Icons.edit;
      case 'fotografiya':
        return Icons.camera_alt;
      case 'video yaratish':
        return Icons.videocam;
      default:
        return Icons.category;
    }
  }
}

