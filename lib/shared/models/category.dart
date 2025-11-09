class Category {
  final String id;
  final String name;
  final String slug;
  final String description;
  final String? icon;
  final String? color;
  final String? parentId;
  final int sortOrder;
  final bool isActive;
  final String? key;
  final DateTime createdAt;

  Category({
    required this.id,
    required this.name,
    required this.slug,
    required this.description,
    this.icon,
    this.color,
    this.parentId,
    this.sortOrder = 0,
    this.isActive = true,
    this.key,
    required this.createdAt,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'] ?? '',
      icon: json['icon'],
      color: json['color'],
      parentId: json['parent_id'],
      sortOrder: json['sort_order'] ?? 0,
      isActive: json['is_active'] ?? true,
      key: json['key'],
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'slug': slug,
      'description': description,
      'icon': icon,
      'color': color,
      'parent_id': parentId,
      'sort_order': sortOrder,
      'is_active': isActive,
      'key': key,
      'created_at': createdAt.toIso8601String(),
    };
  }

  Category copyWith({
    String? id,
    String? name,
    String? slug,
    String? description,
    String? icon,
    String? color,
    String? parentId,
    int? sortOrder,
    bool? isActive,
    String? key,
    DateTime? createdAt,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      parentId: parentId ?? this.parentId,
      sortOrder: sortOrder ?? this.sortOrder,
      isActive: isActive ?? this.isActive,
      key: key ?? this.key,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // Backward compatibility getters
  String? get iconUrl => icon;
  String? get imageUrl => icon;
  int get coursesCount => 0; // This would need to be fetched separately
}

