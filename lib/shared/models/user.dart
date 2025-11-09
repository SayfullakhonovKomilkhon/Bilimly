class User {
  final String id;
  final String? username;
  final String fullName;
  final String? bio;
  final String? avatarUrl;
  final String? coverImageUrl;
  final String? websiteUrl;
  final Map<String, dynamic>? socialLinks;
  final int points;
  final int level;
  final List<dynamic>? badges;
  final String language;
  final String? timezone;
  final bool emailNotifications;
  final bool pushNotifications;
  final bool isInstructor;
  final bool isVerified;
  final bool isPremium;
  final DateTime? premiumExpiresAt;
  final DateTime? lastActiveAt;
  final DateTime createdAt;
  final DateTime? updatedAt;

  User({
    required this.id,
    this.username,
    required this.fullName,
    this.bio,
    this.avatarUrl,
    this.coverImageUrl,
    this.websiteUrl,
    this.socialLinks,
    this.points = 0,
    this.level = 1,
    this.badges,
    this.language = 'uz',
    this.timezone,
    this.emailNotifications = true,
    this.pushNotifications = true,
    this.isInstructor = false,
    this.isVerified = false,
    this.isPremium = false,
    this.premiumExpiresAt,
    this.lastActiveAt,
    required this.createdAt,
    this.updatedAt,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] ?? '',
      username: json['username'],
      fullName: json['full_name'] ?? '',
      bio: json['bio'],
      avatarUrl: json['avatar_url'],
      coverImageUrl: json['cover_image_url'],
      websiteUrl: json['website_url'],
      socialLinks: json['social_links'] != null 
          ? Map<String, dynamic>.from(json['social_links'])
          : null,
      points: json['points'] ?? 0,
      level: json['level'] ?? 1,
      badges: json['badges'],
      language: json['language'] ?? 'uz',
      timezone: json['timezone'],
      emailNotifications: json['email_notifications'] ?? true,
      pushNotifications: json['push_notifications'] ?? true,
      isInstructor: json['is_instructor'] ?? false,
      isVerified: json['is_verified'] ?? false,
      isPremium: json['is_premium'] ?? false,
      premiumExpiresAt: json['premium_expires_at'] != null 
          ? DateTime.parse(json['premium_expires_at']) 
          : null,
      lastActiveAt: json['last_active_at'] != null 
          ? DateTime.parse(json['last_active_at']) 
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
      'username': username,
      'full_name': fullName,
      'bio': bio,
      'avatar_url': avatarUrl,
      'cover_image_url': coverImageUrl,
      'website_url': websiteUrl,
      'social_links': socialLinks,
      'points': points,
      'level': level,
      'badges': badges,
      'language': language,
      'timezone': timezone,
      'email_notifications': emailNotifications,
      'push_notifications': pushNotifications,
      'is_instructor': isInstructor,
      'is_verified': isVerified,
      'is_premium': isPremium,
      'premium_expires_at': premiumExpiresAt?.toIso8601String(),
      'last_active_at': lastActiveAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  User copyWith({
    String? id,
    String? username,
    String? fullName,
    String? bio,
    String? avatarUrl,
    String? coverImageUrl,
    String? websiteUrl,
    Map<String, dynamic>? socialLinks,
    int? points,
    int? level,
    List<dynamic>? badges,
    String? language,
    String? timezone,
    bool? emailNotifications,
    bool? pushNotifications,
    bool? isInstructor,
    bool? isVerified,
    bool? isPremium,
    DateTime? premiumExpiresAt,
    DateTime? lastActiveAt,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      username: username ?? this.username,
      fullName: fullName ?? this.fullName,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      websiteUrl: websiteUrl ?? this.websiteUrl,
      socialLinks: socialLinks ?? this.socialLinks,
      points: points ?? this.points,
      level: level ?? this.level,
      badges: badges ?? this.badges,
      language: language ?? this.language,
      timezone: timezone ?? this.timezone,
      emailNotifications: emailNotifications ?? this.emailNotifications,
      pushNotifications: pushNotifications ?? this.pushNotifications,
      isInstructor: isInstructor ?? this.isInstructor,
      isVerified: isVerified ?? this.isVerified,
      isPremium: isPremium ?? this.isPremium,
      premiumExpiresAt: premiumExpiresAt ?? this.premiumExpiresAt,
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  // Backward compatibility getters
  String get firstName => fullName.split(' ').first;
  String get lastName => fullName.split(' ').length > 1 
      ? fullName.split(' ').sublist(1).join(' ') 
      : '';
  String? get profileImageUrl => avatarUrl;
  String? get email => null; // Email is in auth.users, not profiles
  String? get phoneNumber => null;
  UserRole get role => isInstructor ? UserRole.teacher : UserRole.student;
  List<String> get enrolledCourses => []; // Would need separate query
  List<String> get completedCourses => []; // Would need separate query
}

enum UserRole {
  student,
  teacher,
  admin,
}

