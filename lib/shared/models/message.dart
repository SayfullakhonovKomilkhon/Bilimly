class Message {
  final String id;
  final String conversationId;
  final String senderId;
  final String? replyToId;
  final String content;
  final String type;
  final Map<String, dynamic>? attachments;
  final bool isEdited;
  final bool isDeleted;
  final bool isSystemMessage;
  final Map<String, dynamic>? reactions;
  final Map<String, dynamic>? readBy;
  final DateTime? deliveredAt;
  final DateTime sentAt;
  final DateTime? editedAt;
  final List<String>? mentionedUsers;

  Message({
    required this.id,
    required this.conversationId,
    required this.senderId,
    this.replyToId,
    required this.content,
    this.type = 'text',
    this.attachments,
    this.isEdited = false,
    this.isDeleted = false,
    this.isSystemMessage = false,
    this.reactions,
    this.readBy,
    this.deliveredAt,
    required this.sentAt,
    this.editedAt,
    this.mentionedUsers,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] ?? '',
      conversationId: json['conversation_id'] ?? '',
      senderId: json['sender_id'] ?? '',
      replyToId: json['reply_to_id'],
      content: json['content'] ?? '',
      type: json['type'] ?? 'text',
      attachments: json['attachments'] != null 
          ? Map<String, dynamic>.from(json['attachments'])
          : null,
      isEdited: json['is_edited'] ?? false,
      isDeleted: json['is_deleted'] ?? false,
      isSystemMessage: json['is_system_message'] ?? false,
      reactions: json['reactions'] != null 
          ? Map<String, dynamic>.from(json['reactions'])
          : null,
      readBy: json['read_by'] != null 
          ? Map<String, dynamic>.from(json['read_by'])
          : null,
      deliveredAt: json['delivered_at'] != null 
          ? DateTime.parse(json['delivered_at']) 
          : null,
      sentAt: json['sent_at'] != null 
          ? DateTime.parse(json['sent_at']) 
          : DateTime.now(),
      editedAt: json['edited_at'] != null 
          ? DateTime.parse(json['edited_at']) 
          : null,
      mentionedUsers: json['mentioned_users'] != null
          ? List<String>.from(json['mentioned_users'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'sender_id': senderId,
      'reply_to_id': replyToId,
      'content': content,
      'type': type,
      'attachments': attachments,
      'is_edited': isEdited,
      'is_deleted': isDeleted,
      'is_system_message': isSystemMessage,
      'reactions': reactions,
      'read_by': readBy,
      'delivered_at': deliveredAt?.toIso8601String(),
      'sent_at': sentAt.toIso8601String(),
      'edited_at': editedAt?.toIso8601String(),
      'mentioned_users': mentionedUsers,
    };
  }
}

class Conversation {
  final String id;
  final String type;
  final String? title;
  final bool isGroup;
  final String? groupId;
  final String? lastMessageId;
  final DateTime? lastMessageAt;
  final int participantCount;
  final int messageCount;
  final bool isArchived;
  final Map<String, dynamic>? settings;
  final DateTime createdAt;
  final DateTime? updatedAt;

  Conversation({
    required this.id,
    this.type = 'direct',
    this.title,
    this.isGroup = false,
    this.groupId,
    this.lastMessageId,
    this.lastMessageAt,
    this.participantCount = 2,
    this.messageCount = 0,
    this.isArchived = false,
    this.settings,
    required this.createdAt,
    this.updatedAt,
  });

  factory Conversation.fromJson(Map<String, dynamic> json) {
    return Conversation(
      id: json['id'] ?? '',
      type: json['type'] ?? 'direct',
      title: json['title'],
      isGroup: json['is_group'] ?? false,
      groupId: json['group_id'],
      lastMessageId: json['last_message_id'],
      lastMessageAt: json['last_message_at'] != null 
          ? DateTime.parse(json['last_message_at']) 
          : null,
      participantCount: json['participant_count'] ?? 2,
      messageCount: json['message_count'] ?? 0,
      isArchived: json['is_archived'] ?? false,
      settings: json['settings'] != null 
          ? Map<String, dynamic>.from(json['settings'])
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
      'type': type,
      'title': title,
      'is_group': isGroup,
      'group_id': groupId,
      'last_message_id': lastMessageId,
      'last_message_at': lastMessageAt?.toIso8601String(),
      'participant_count': participantCount,
      'message_count': messageCount,
      'is_archived': isArchived,
      'settings': settings,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}

