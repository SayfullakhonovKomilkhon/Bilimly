class Course {
  final String id;
  final String title;
  final String slug;
  final String description;
  final String? longDescription;
  final String? thumbnailUrl;
  final String? previewVideoUrl;
  final String categoryId;
  final String instructorId;
  final String instructorName;
  final String level;
  final String language;
  final double price;
  final double? originalPrice;
  final String currency;
  final bool isFree;
  final bool isPublished;
  final bool isFeatured;
  final String status;
  final double rating;
  final int reviewCount;
  final int enrollmentCount;
  final double? completionRate;
  final List<String>? whatYouWillLearn;
  final List<String>? requirements;
  final List<String>? targetAudience;
  final List<String>? learningObjectives;
  final String? metaTitle;
  final String? metaDescription;
  final List<String> tags;
  final DateTime? publishedAt;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Course({
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    this.longDescription,
    this.thumbnailUrl,
    this.previewVideoUrl,
    required this.categoryId,
    required this.instructorId,
    required this.instructorName,
    this.level = 'beginner',
    this.language = 'uz',
    this.price = 0.0,
    this.originalPrice,
    this.currency = 'UZS',
    this.isFree = true,
    this.isPublished = false,
    this.isFeatured = false,
    this.status = 'draft',
    this.rating = 0.0,
    this.reviewCount = 0,
    this.enrollmentCount = 0,
    this.completionRate,
    this.whatYouWillLearn,
    this.requirements,
    this.targetAudience,
    this.learningObjectives,
    this.metaTitle,
    this.metaDescription,
    this.tags = const [],
    this.publishedAt,
    required this.createdAt,
    this.updatedAt,
  });

  factory Course.fromJson(Map<String, dynamic> json) {
    return Course(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      slug: json['slug'] ?? '',
      description: json['description'] ?? '',
      longDescription: json['long_description'],
      thumbnailUrl: json['thumbnail_url'],
      previewVideoUrl: json['preview_video_url'],
      categoryId: json['category_id'] ?? '',
      instructorId: json['instructor_id'] ?? '',
      instructorName: json['instructor_name'] ?? '',
      level: json['level'] ?? 'beginner',
      language: json['language'] ?? 'uz',
      price: (json['price'] ?? 0).toDouble(),
      originalPrice: json['original_price'] != null ? (json['original_price']).toDouble() : null,
      currency: json['currency'] ?? 'UZS',
      isFree: json['is_free'] ?? true,
      isPublished: json['is_published'] ?? false,
      isFeatured: json['is_featured'] ?? false,
      status: json['status'] ?? 'draft',
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['review_count'] ?? 0,
      enrollmentCount: json['enrollment_count'] ?? 0,
      completionRate: json['completion_rate'] != null ? (json['completion_rate']).toDouble() : null,
      whatYouWillLearn: json['what_you_will_learn'] != null 
          ? List<String>.from(json['what_you_will_learn']) 
          : null,
      requirements: json['requirements'] != null 
          ? List<String>.from(json['requirements']) 
          : null,
      targetAudience: json['target_audience'] != null 
          ? List<String>.from(json['target_audience']) 
          : null,
      learningObjectives: json['learning_objectives'] != null 
          ? List<String>.from(json['learning_objectives']) 
          : null,
      metaTitle: json['meta_title'],
      metaDescription: json['meta_description'],
      tags: json['tags'] != null ? List<String>.from(json['tags']) : [],
      publishedAt: json['published_at'] != null ? DateTime.parse(json['published_at']) : null,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      updatedAt: json['updated_at'] != null ? DateTime.parse(json['updated_at']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'slug': slug,
      'description': description,
      'long_description': longDescription,
      'thumbnail_url': thumbnailUrl,
      'preview_video_url': previewVideoUrl,
      'category_id': categoryId,
      'instructor_id': instructorId,
      'level': level,
      'language': language,
      'price': price,
      'original_price': originalPrice,
      'currency': currency,
      'is_free': isFree,
      'is_published': isPublished,
      'is_featured': isFeatured,
      'status': status,
      'rating': rating,
      'review_count': reviewCount,
      'enrollment_count': enrollmentCount,
      'completion_rate': completionRate,
      'what_you_will_learn': whatYouWillLearn,
      'requirements': requirements,
      'target_audience': targetAudience,
      'learning_objectives': learningObjectives,
      'meta_title': metaTitle,
      'meta_description': metaDescription,
      'tags': tags,
      'published_at': publishedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Course copyWith({
    String? id,
    String? title,
    String? slug,
    String? description,
    String? longDescription,
    String? thumbnailUrl,
    String? previewVideoUrl,
    String? categoryId,
    String? instructorId,
    String? instructorName,
    String? level,
    String? language,
    double? price,
    double? originalPrice,
    String? currency,
    bool? isFree,
    bool? isPublished,
    bool? isFeatured,
    String? status,
    double? rating,
    int? reviewCount,
    int? enrollmentCount,
    double? completionRate,
    List<String>? whatYouWillLearn,
    List<String>? requirements,
    List<String>? targetAudience,
    List<String>? learningObjectives,
    String? metaTitle,
    String? metaDescription,
    List<String>? tags,
    DateTime? publishedAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Course(
      id: id ?? this.id,
      title: title ?? this.title,
      slug: slug ?? this.slug,
      description: description ?? this.description,
      longDescription: longDescription ?? this.longDescription,
      thumbnailUrl: thumbnailUrl ?? this.thumbnailUrl,
      previewVideoUrl: previewVideoUrl ?? this.previewVideoUrl,
      categoryId: categoryId ?? this.categoryId,
      instructorId: instructorId ?? this.instructorId,
      instructorName: instructorName ?? this.instructorName,
      level: level ?? this.level,
      language: language ?? this.language,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      currency: currency ?? this.currency,
      isFree: isFree ?? this.isFree,
      isPublished: isPublished ?? this.isPublished,
      isFeatured: isFeatured ?? this.isFeatured,
      status: status ?? this.status,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      enrollmentCount: enrollmentCount ?? this.enrollmentCount,
      completionRate: completionRate ?? this.completionRate,
      whatYouWillLearn: whatYouWillLearn ?? this.whatYouWillLearn,
      requirements: requirements ?? this.requirements,
      targetAudience: targetAudience ?? this.targetAudience,
      learningObjectives: learningObjectives ?? this.learningObjectives,
      metaTitle: metaTitle ?? this.metaTitle,
      metaDescription: metaDescription ?? this.metaDescription,
      tags: tags ?? this.tags,
      publishedAt: publishedAt ?? this.publishedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Backward compatibility getters
  String? get imageUrl => thumbnailUrl;
  int get studentsCount => enrollmentCount;
  int get duration => 0; // This would need to be calculated from lessons
}

