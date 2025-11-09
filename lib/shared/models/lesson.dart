class Lesson {
  final String id;
  final String courseId;
  final String? sectionId;
  final String title;
  final String? description;
  final String? content;
  final String? videoUrl;
  final int? videoDuration;
  final String type;
  final Map<String, dynamic>? contentData;
  final List<dynamic>? attachments;
  final bool isPreview;
  final bool isPublished;
  final int sortOrder;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Lesson({
    required this.id,
    required this.courseId,
    this.sectionId,
    required this.title,
    this.description,
    this.content,
    this.videoUrl,
    this.videoDuration,
    this.type = 'video',
    this.contentData,
    this.attachments,
    this.isPreview = false,
    this.isPublished = true,
    this.sortOrder = 0,
    required this.createdAt,
    this.updatedAt,
  });

  factory Lesson.fromJson(Map<String, dynamic> json) {
    return Lesson(
      id: json['id'] ?? '',
      courseId: json['course_id'] ?? '',
      sectionId: json['section_id'],
      title: json['title'] ?? '',
      description: json['description'],
      content: json['content'],
      videoUrl: json['video_url'],
      videoDuration: json['video_duration'],
      type: json['type'] ?? 'video',
      contentData: json['content_data'] != null 
          ? Map<String, dynamic>.from(json['content_data'])
          : null,
      attachments: json['attachments'],
      isPreview: json['is_preview'] ?? false,
      isPublished: json['is_published'] ?? true,
      sortOrder: json['sort_order'] ?? 0,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      updatedAt: json['updated_at'] != null 
          ? DateTime.parse(json['updated_at']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'course_id': courseId,
      'section_id': sectionId,
      'title': title,
      'description': description,
      'content': content,
      'video_url': videoUrl,
      'video_duration': videoDuration,
      'type': type,
      'content_data': contentData,
      'attachments': attachments,
      'is_preview': isPreview,
      'is_published': isPublished,
      'sort_order': sortOrder,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  Lesson copyWith({
    String? id,
    String? courseId,
    String? sectionId,
    String? title,
    String? description,
    String? content,
    String? videoUrl,
    int? videoDuration,
    String? type,
    Map<String, dynamic>? contentData,
    List<dynamic>? attachments,
    bool? isPreview,
    bool? isPublished,
    int? sortOrder,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Lesson(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      sectionId: sectionId ?? this.sectionId,
      title: title ?? this.title,
      description: description ?? this.description,
      content: content ?? this.content,
      videoUrl: videoUrl ?? this.videoUrl,
      videoDuration: videoDuration ?? this.videoDuration,
      type: type ?? this.type,
      contentData: contentData ?? this.contentData,
      attachments: attachments ?? this.attachments,
      isPreview: isPreview ?? this.isPreview,
      isPublished: isPublished ?? this.isPublished,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class CourseSection {
  final String id;
  final String courseId;
  final String title;
  final String? description;
  final int sortOrder;
  final bool isPublished;
  final DateTime createdAt;

  CourseSection({
    required this.id,
    required this.courseId,
    required this.title,
    this.description,
    this.sortOrder = 0,
    this.isPublished = true,
    required this.createdAt,
  });

  factory CourseSection.fromJson(Map<String, dynamic> json) {
    return CourseSection(
      id: json['id'] ?? '',
      courseId: json['course_id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'],
      sortOrder: json['sort_order'] ?? 0,
      isPublished: json['is_published'] ?? true,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'course_id': courseId,
      'title': title,
      'description': description,
      'sort_order': sortOrder,
      'is_published': isPublished,
      'created_at': createdAt.toIso8601String(),
    };
  }
}

