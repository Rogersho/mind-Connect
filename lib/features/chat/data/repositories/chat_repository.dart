import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:counsellor_anna/core/supabase_config.dart';

part 'chat_repository.g.dart';

class Message {
  final String id;
  final String senderId;
  final String receiverId;
  final String content;
  final bool isRead;
  final DateTime createdAt;

  Message({
    required this.id,
    required this.senderId,
    required this.receiverId,
    required this.content,
    required this.isRead,
    required this.createdAt,
  });

  factory Message.fromJson(Map<String, dynamic> json) {
    return Message(
      id: json['id'] as String,
      senderId: json['sender_id'] as String,
      receiverId: json['receiver_id'] as String,
      content: json['content'] as String,
      isRead: json['is_read'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}

class ChatRepository {
  final SupabaseClient _client;

  ChatRepository(this._client);

  Stream<List<Message>> getChatStream(String otherUserId) {
    final myId = _client.auth.currentUser!.id;
    // Supabase streams are live updates. We filter in memory for complex conditions
    // to ensure we get both directions in real-time.
    return _client
        .from('messages')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: true)
        .map((data) {
          return data
              .where(
                (json) =>
                    (json['sender_id'] == myId &&
                        json['receiver_id'] == otherUserId) ||
                    (json['sender_id'] == otherUserId &&
                        json['receiver_id'] == myId),
              )
              .map((json) => Message.fromJson(json))
              .toList();
        });
  }

  Future<void> sendMessage({
    required String receiverId,
    required String content,
    String? appointmentId,
  }) async {
    final myId = _client.auth.currentUser!.id;
    await _client.from('messages').insert({
      'sender_id': myId,
      'receiver_id': receiverId,
      'content': content,
      'appointment_id': appointmentId,
    });
  }

  Future<List<Map<String, dynamic>>> getConversations() async {
    final myId = _client.auth.currentUser!.id;

    // Fetch messages where I am involved
    final response = await _client
        .from('messages')
        .select('*')
        .or('sender_id.eq.$myId,receiver_id.eq.$myId')
        .order('created_at', ascending: false);

    final messages = List<Map<String, dynamic>>.from(response as List);
    if (messages.isEmpty) return [];

    // Extract unique other user IDs (counsellees)
    final otherUserIds = messages
        .map((m) => m['sender_id'] == myId ? m['receiver_id'] : m['sender_id'])
        .toSet()
        .toList();

    // Fetch counsellee profiles
    final profilesResponse = await _client
        .from('counsellees')
        .select('id, name, profile_photo_url')
        .inFilter('id', otherUserIds);

    final profiles = {for (var p in profilesResponse as List) p['id']: p};

    // Merge profiles back into messages (as 'counsellees' key to keep UI working)
    return messages.map((m) {
      final otherId = m['sender_id'] == myId
          ? m['receiver_id']
          : m['sender_id'];
      return {...m, 'counsellees': profiles[otherId]};
    }).toList();
  }

  Future<List<Map<String, dynamic>>> getCounselleeConversations() async {
    final myId = _client.auth.currentUser!.id;

    // Fetch messages where I am involved
    final response = await _client
        .from('messages')
        .select('*')
        .or('sender_id.eq.$myId,receiver_id.eq.$myId')
        .order('created_at', ascending: false);

    final messages = List<Map<String, dynamic>>.from(response as List);
    if (messages.isEmpty) return [];

    // Extract unique other user IDs (counsellors)
    final otherUserIds = messages
        .map((m) => m['sender_id'] == myId ? m['receiver_id'] : m['sender_id'])
        .toSet()
        .toList();

    // Fetch counsellor profiles
    final profilesResponse = await _client
        .from('counsellors')
        .select('id, name, profile_photo_url')
        .inFilter('id', otherUserIds);

    final profiles = {for (var p in profilesResponse as List) p['id']: p};

    // Merge profiles back into messages (as 'counsellor' key to keep UI working)
    return messages.map((m) {
      final otherId = m['sender_id'] == myId
          ? m['receiver_id']
          : m['sender_id'];
      return {...m, 'counsellor': profiles[otherId]};
    }).toList();
  }
}

@riverpod
ChatRepository chatRepository(ChatRepositoryRef ref) {
  return ChatRepository(SupabaseConfig.client);
}

@riverpod
Future<List<Map<String, dynamic>>> counselleeConversations(
  CounselleeConversationsRef ref,
) async {
  return ref.watch(chatRepositoryProvider).getCounselleeConversations();
}

@riverpod
Stream<List<Map<String, dynamic>>> counselleeConversationsStream(
  CounselleeConversationsStreamRef ref,
) {
  final repo = ref.watch(chatRepositoryProvider);
  final myId = SupabaseConfig.client.auth.currentUser!.id;

  // Watch for any changes in the messages table where user is involved
  return SupabaseConfig.client
      .from('messages')
      .stream(primaryKey: ['id'])
      .order('created_at', ascending: false)
      .asyncMap((data) async {
        // This repeats the logic of getCounselleeConversations but on every stream update
        final messages = data
            .where((m) => m['sender_id'] == myId || m['receiver_id'] == myId)
            .toList();

        if (messages.isEmpty) return [];

        final otherUserIds = messages
            .map(
              (m) => m['sender_id'] == myId ? m['receiver_id'] : m['sender_id'],
            )
            .toSet()
            .toList();

        final profilesResponse = await SupabaseConfig.client
            .from('counsellors')
            .select('id, name, profile_photo_url')
            .inFilter('id', otherUserIds);

        final profiles = {for (var p in profilesResponse as List) p['id']: p};

        return messages.map((m) {
          final otherId = m['sender_id'] == myId
              ? m['receiver_id']
              : m['sender_id'];
          return {...m, 'counsellor': profiles[otherId]};
        }).toList();
      });
}

@riverpod
Stream<List<Message>> chatMessagesStream(
  ChatMessagesStreamRef ref,
  String otherUserId,
) {
  return ref.watch(chatRepositoryProvider).getChatStream(otherUserId);
}
