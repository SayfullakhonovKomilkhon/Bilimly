class Enrollment {
  final String id;
  final String userId;
  final String courseId;
  final String enrollmentType;
  final String paymentStatus;
  final String? paymentId;
  final double? amountPaid;
  final double progressPercentage;
  final String? currentLessonId;
  final DateTime? lastAccessedAt;
  final bool isCompleted;
  final DateTime? completedAt;
  final DateTime? certificateIssuedAt;
  final DateTime enrolledAt;
  final String? completedLessons;

  Enrollment({
    required this.id,
    required this.userId,
    required this.courseId,
    this.enrollmentType = 'free',
    this.paymentStatus = 'completed',
    this.paymentId,
    this.amountPaid,
    this.progressPercentage = 0.0,
    this.currentLessonId,
    this.lastAccessedAt,
    this.isCompleted = false,
    this.completedAt,
    this.certificateIssuedAt,
    required this.enrolledAt,
    this.completedLessons,
  });

  factory Enrollment.fromJson(Map<String, dynamic> json) {
    return Enrollment(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      courseId: json['course_id'] ?? '',
      enrollmentType: json['enrollment_type'] ?? 'free',
      paymentStatus: json['payment_status'] ?? 'completed',
      paymentId: json['payment_id'],
      amountPaid: json['amount_paid'] != null 
          ? (json['amount_paid']).toDouble() 
          : null,
      progressPercentage: json['progress_percentage'] != null 
          ? (json['progress_percentage']).toDouble() 
          : 0.0,
      currentLessonId: json['current_lesson_id'],
      lastAccessedAt: json['last_accessed_at'] != null 
          ? DateTime.parse(json['last_accessed_at']) 
          : null,
      isCompleted: json['is_completed'] ?? false,
      completedAt: json['completed_at'] != null 
          ? DateTime.parse(json['completed_at']) 
          : null,
      certificateIssuedAt: json['certificate_issued_at'] != null 
          ? DateTime.parse(json['certificate_issued_at']) 
          : null,
      enrolledAt: json['enrolled_at'] != null 
          ? DateTime.parse(json['enrolled_at']) 
          : DateTime.now(),
      completedLessons: json['completed_lessons'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'course_id': courseId,
      'enrollment_type': enrollmentType,
      'payment_status': paymentStatus,
      'payment_id': paymentId,
      'amount_paid': amountPaid,
      'progress_percentage': progressPercentage,
      'current_lesson_id': currentLessonId,
      'last_accessed_at': lastAccessedAt?.toIso8601String(),
      'is_completed': isCompleted,
      'completed_at': completedAt?.toIso8601String(),
      'certificate_issued_at': certificateIssuedAt?.toIso8601String(),
      'enrolled_at': enrolledAt.toIso8601String(),
      'completed_lessons': completedLessons,
    };
  }

  Enrollment copyWith({
    String? id,
    String? userId,
    String? courseId,
    String? enrollmentType,
    String? paymentStatus,
    String? paymentId,
    double? amountPaid,
    double? progressPercentage,
    String? currentLessonId,
    DateTime? lastAccessedAt,
    bool? isCompleted,
    DateTime? completedAt,
    DateTime? certificateIssuedAt,
    DateTime? enrolledAt,
    String? completedLessons,
  }) {
    return Enrollment(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      courseId: courseId ?? this.courseId,
      enrollmentType: enrollmentType ?? this.enrollmentType,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      paymentId: paymentId ?? this.paymentId,
      amountPaid: amountPaid ?? this.amountPaid,
      progressPercentage: progressPercentage ?? this.progressPercentage,
      currentLessonId: currentLessonId ?? this.currentLessonId,
      lastAccessedAt: lastAccessedAt ?? this.lastAccessedAt,
      isCompleted: isCompleted ?? this.isCompleted,
      completedAt: completedAt ?? this.completedAt,
      certificateIssuedAt: certificateIssuedAt ?? this.certificateIssuedAt,
      enrolledAt: enrolledAt ?? this.enrolledAt,
      completedLessons: completedLessons ?? this.completedLessons,
    );
  }
}

class LessonProgress {
  final String id;
  final String userId;
  final String lessonId;
  final String courseId;
  final bool isCompleted;
  final int progressPercentage;
  final int timeSpent;
  final DateTime? completedAt;
  final DateTime? startedAt;
  final DateTime createdAt;
  final DateTime? updatedAt;

  LessonProgress({
    required this.id,
    required this.userId,
    required this.lessonId,
    required this.courseId,
    this.isCompleted = false,
    this.progressPercentage = 0,
    this.timeSpent = 0,
    this.completedAt,
    this.startedAt,
    required this.createdAt,
    this.updatedAt,
  });

  factory LessonProgress.fromJson(Map<String, dynamic> json) {
    return LessonProgress(
      id: json['id'] ?? '',
      userId: json['user_id'] ?? '',
      lessonId: json['lesson_id'] ?? '',
      courseId: json['course_id'] ?? '',
      isCompleted: json['is_completed'] ?? false,
      progressPercentage: json['progress_percentage'] ?? 0,
      timeSpent: json['time_spent'] ?? 0,
      completedAt: json['completed_at'] != null 
          ? DateTime.parse(json['completed_at']) 
          : null,
      startedAt: json['started_at'] != null 
          ? DateTime.parse(json['started_at']) 
          : null,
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
      'user_id': userId,
      'lesson_id': lessonId,
      'course_id': courseId,
      'is_completed': isCompleted,
      'progress_percentage': progressPercentage,
      'time_spent': timeSpent,
      'completed_at': completedAt?.toIso8601String(),
      'started_at': startedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

