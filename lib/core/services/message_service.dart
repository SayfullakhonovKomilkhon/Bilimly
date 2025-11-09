import 'package:supabase_flutter/supabase_flutter.dart';
import '../../shared/models/message.dart';
import '../config/supabase_config.dart';
import 'supabase_service.dart';

class MessageService {
  final SupabaseClient _supabase = SupabaseService.instance.client;

  /// Get conversations for current user
  Future<List<Conversation>> getUserConversations() async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      // Get conversations through participants
      final response = await _supabase
          .from(SupabaseConfig.tableConversationParticipants)
          .select('conversation_id')
          .eq('user_id', userId);

      final conversationIds = (response as List)
          .map((r) => r['conversation_id'] as String)
          .toList();

      if (conversationIds.isEmpty) return [];

      final conversationsResponse = await _supabase
          .from(SupabaseConfig.tableConversations)
          .select('*')
          .inFilter('id', conversationIds)
          .order('last_message_at', ascending: false);

      return (conversationsResponse as List)
          .map((json) => Conversation.fromJson(json))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch conversations: $e');
    }
  }

  /// Get messages for a conversation
  Future<List<Map<String, dynamic>>> getConversationMessages(String conversationId) async {
    try {
      final response = await _supabase
          .from(SupabaseConfig.tableMessages)
          .select('''
            *,
            sender:profiles(
              id,
              first_name,
              last_name,
              avatar_url
            )
          ''')
          .eq('conversation_id', conversationId)
          .order('created_at', ascending: true);

      return List<Map<String, dynamic>>.from(response as List);
    } catch (e) {
      throw Exception('Failed to fetch messages: $e');
    }
  }

  /// Send a message
  Future<Map<String, dynamic>> sendMessage({
    required String conversationId,
    required String content,
    String type = 'text',
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final messageData = {
        'conversation_id': conversationId,
        'sender_id': userId,
        'content': content,
        'message_type': type,
      };

      final response = await _supabase
          .from(SupabaseConfig.tableMessages)
          .insert(messageData)
          .select('''
            *,
            sender:profiles(
              id,
              first_name,
              last_name,
              avatar_url
            )
          ''')
          .single();

      return response;
    } catch (e) {
      throw Exception('Failed to send message: $e');
    }
  }

  /// Create a conversation
  Future<Conversation> createConversation({
    required List<String> participantIds,
    String type = 'direct',
    String? title,
    bool isGroup = false,
  }) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      final conversationData = {
        'type': type,
        'title': title,
        'is_group': isGroup,
        'participant_count': participantIds.length,
        'created_at': DateTime.now().toIso8601String(),
      };

      final response = await _supabase
          .from(SupabaseConfig.tableConversations)
          .insert(conversationData)
          .select()
          .single();

      final conversation = Conversation.fromJson(response);

      // Add participants
      final participants = participantIds.map((participantId) => {
            'conversation_id': conversation.id,
            'user_id': participantId,
            'role': participantId == userId ? 'admin' : 'member',
            'status': 'active',
            'joined_at': DateTime.now().toIso8601String(),
          });

      await _supabase
          .from(SupabaseConfig.tableConversationParticipants)
          .insert(participants.toList());

      return conversation;
    } catch (e) {
      throw Exception('Failed to create conversation: $e');
    }
  }

  /// Mark message as read
  Future<void> markMessageAsRead(String messageId) async {
    try {
      final userId = SupabaseService.instance.currentUserId;
      if (userId == null) return;

      final message = await _supabase
          .from(SupabaseConfig.tableMessages)
          .select('read_by')
          .eq('id', messageId)
          .single();

      final readBy = message['read_by'] as Map<String, dynamic>? ?? {};
      readBy[userId] = DateTime.now().toIso8601String();

      await _supabase
          .from(SupabaseConfig.tableMessages)
          .update({'read_by': readBy}).eq('id', messageId);
    } catch (e) {
      // Silently fail
    }
  }

  /// Subscribe to new messages in a conversation
  RealtimeChannel subscribeToMessages(
    String conversationId,
    void Function(Map<String, dynamic>) onMessage,
  ) {
    return _supabase
        .channel('messages:$conversationId')
        .onPostgresChanges(
          event: PostgresChangeEvent.insert,
          schema: 'public',
          table: SupabaseConfig.tableMessages,
          filter: PostgresChangeFilter(
            type: PostgresChangeFilterType.eq,
            column: 'conversation_id',
            value: conversationId,
          ),
          callback: (payload) {
            onMessage(payload.newRecord);
          },
        )
        .subscribe();
  }
}

