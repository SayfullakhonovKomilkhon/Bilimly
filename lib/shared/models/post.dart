class CoursePost {
  final String id;
  final String courseId;
  final String authorId;
  final String title;
  final String content;
  final Map<String, dynamic>? attachments;
  final bool isPinned;
  final bool isAnnouncement;
  final int likeCount;
  final int commentCount;
  final DateTime createdAt;
  final DateTime? updatedAt;

  CoursePost({
    required this.id,
    required this.courseId,
    required this.authorId,
    required this.title,
    required this.content,
    this.attachments,
    this.isPinned = false,
    this.isAnnouncement = false,
    this.likeCount = 0,
    this.commentCount = 0,
    required this.createdAt,
    this.updatedAt,
  });

  factory CoursePost.fromJson(Map<String, dynamic> json) {
    return CoursePost(
      id: json['id'] ?? '',
      courseId: json['course_id'] ?? '',
      authorId: json['author_id'] ?? '',
      title: json['title'] ?? '',
      content: json['content'] ?? '',
      attachments: json['attachments'] != null 
          ? Map<String, dynamic>.from(json['attachments'])
          : null,
      isPinned: json['is_pinned'] ?? false,
      isAnnouncement: json['is_announcement'] ?? false,
      likeCount: json['like_count'] ?? 0,
      commentCount: json['comment_count'] ?? 0,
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
      'author_id': authorId,
      'title': title,
      'content': content,
      'attachments': attachments,
      'is_pinned': isPinned,
      'is_announcement': isAnnouncement,
      'like_count': likeCount,
      'comment_count': commentCount,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

class PostComment {
  final String id;
  final String postId;
  final String userId;
  final String content;
  final String? parentCommentId;
  final int likeCount;
  final DateTime createdAt;
  final DateTime? updatedAt;

  PostComment({
    required this.id,
    required this.postId,
    required this.userId,
    required this.content,
    this.parentCommentId,
    this.likeCount = 0,
    required this.createdAt,
    this.updatedAt,
  });

  factory PostComment.fromJson(Map<String, dynamic> json) {
    return PostComment(
      id: json['id'] ?? '',
      postId: json['post_id'] ?? '',
      userId: json['user_id'] ?? '',
      content: json['content'] ?? '',
      parentCommentId: json['parent_comment_id'],
      likeCount: json['like_count'] ?? 0,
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
      'post_id': postId,
      'user_id': userId,
      'content': content,
      'parent_comment_id': parentCommentId,
      'like_count': likeCount,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

class GroupPost {
  final String id;
  final String groupId;
  final String authorId;
  final String? title;
  final String content;
  final String type;
  final Map<String, dynamic>? attachments;
  final bool isPinned;
  final bool isAnnouncement;
  final bool isLocked;
  final int upvotes;
  final int downvotes;
  final int commentCount;
  final int viewCount;
  final bool allowComments;
  final bool notifyAuthor;
  final DateTime? publishedAt;
  final DateTime? editedAt;
  final DateTime createdAt;

  GroupPost({
    required this.id,
    required this.groupId,
    required this.authorId,
    this.title,
    required this.content,
    this.type = 'discussion',
    this.attachments,
    this.isPinned = false,
    this.isAnnouncement = false,
    this.isLocked = false,
    this.upvotes = 0,
    this.downvotes = 0,
    this.commentCount = 0,
    this.viewCount = 0,
    this.allowComments = true,
    this.notifyAuthor = true,
    this.publishedAt,
    this.editedAt,
    required this.createdAt,
  });

  factory GroupPost.fromJson(Map<String, dynamic> json) {
    return GroupPost(
      id: json['id'] ?? '',
      groupId: json['group_id'] ?? '',
      authorId: json['author_id'] ?? '',
      title: json['title'],
      content: json['content'] ?? '',
      type: json['type'] ?? 'discussion',
      attachments: json['attachments'] != null 
          ? Map<String, dynamic>.from(json['attachments'])
          : null,
      isPinned: json['is_pinned'] ?? false,
      isAnnouncement: json['is_announcement'] ?? false,
      isLocked: json['is_locked'] ?? false,
      upvotes: json['upvotes'] ?? 0,
      downvotes: json['downvotes'] ?? 0,
      commentCount: json['comment_count'] ?? 0,
      viewCount: json['view_count'] ?? 0,
      allowComments: json['allow_comments'] ?? true,
      notifyAuthor: json['notify_author'] ?? true,
      publishedAt: json['published_at'] != null 
          ? DateTime.parse(json['published_at']) 
          : null,
      editedAt: json['edited_at'] != null 
          ? DateTime.parse(json['edited_at']) 
          : null,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'group_id': groupId,
      'author_id': authorId,
      'title': title,
      'content': content,
      'type': type,
      'attachments': attachments,
      'is_pinned': isPinned,
      'is_announcement': isAnnouncement,
      'is_locked': isLocked,
      'upvotes': upvotes,
      'downvotes': downvotes,
      'comment_count': commentCount,
      'view_count': viewCount,
      'allow_comments': allowComments,
      'notify_author': notifyAuthor,
      'published_at': publishedAt?.toIso8601String(),
      'edited_at': editedAt?.toIso8601String(),
      'created_at': createdAt.toIso8601String(),
    };
  }
}

