import 'package:supabase_flutter/supabase_flutter.dart';
import '../../shared/models/category.dart';
import '../config/supabase_config.dart';
import 'supabase_service.dart';

class CategoryService {
  final SupabaseClient _supabase = SupabaseService.instance.client;

  /// Get all categories
  Future<List<Category>> getAllCategories({bool? isActive}) async {
    try {
      dynamic query = _supabase
          .from(SupabaseConfig.tableCategories)
          .select('*');

      if (isActive != null) {
        query = query.eq('is_active', isActive);
      }

      query = query.order('sort_order', ascending: true);

      final response = await query;
      return (response as List).map((json) => Category.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch categories: $e');
    }
  }

  /// Get category by ID
  Future<Category?> getCategoryById(String id) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCategories)
          .select('*')
          .eq('id', id)
          .single();

      return Category.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  /// Get category by slug
  Future<Category?> getCategoryBySlug(String slug) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCategories)
          .select('*')
          .eq('slug', slug)
          .single();

      return Category.fromJson(response);
    } catch (e) {
      return null;
    }
  }

  /// Get parent categories (top-level)
  Future<List<Category>> getParentCategories() async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCategories)
          .select('*')
          .isFilter('parent_id', null)
          .eq('is_active', true)
          .order('sort_order', ascending: true);

      return (response as List).map((json) => Category.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch parent categories: $e');
    }
  }

  /// Get subcategories by parent ID
  Future<List<Category>> getSubcategories(String parentId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCategories)
          .select('*')
          .eq('parent_id', parentId)
          .eq('is_active', true)
          .order('sort_order', ascending: true);

      return (response as List).map((json) => Category.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch subcategories: $e');
    }
  }

  /// Create a new category
  Future<Category> createCategory(Map<String, dynamic> categoryData) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCategories)
          .insert(categoryData)
          .select()
          .single();

      return Category.fromJson(response);
    } catch (e) {
      throw Exception('Failed to create category: $e');
    }
  }

  /// Update a category
  Future<Category> updateCategory(String id, Map<String, dynamic> categoryData) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCategories)
          .update(categoryData)
          .eq('id', id)
          .select()
          .single();

      return Category.fromJson(response);
    } catch (e) {
      throw Exception('Failed to update category: $e');
    }
  }

  /// Delete a category
  Future<void> deleteCategory(String id) async {
    try {
      await _supabase
          .from(SupabaseConfig.tableCategories)
          .delete()
          .eq('id', id);
    } catch (e) {
      throw Exception('Failed to delete category: $e');
    }
  }

  /// Get course count for category
  Future<int> getCourseCount(String categoryId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableCourses)
          .select('id')
          .eq('category_id', categoryId)
          .eq('is_published', true);

      return (response as List).length;
    } catch (e) {
      return 0;
    }
  }
}
