import 'chat_message.dart';

/// Supported WebSocket event types for real-time chat communication.
enum WsEventType {
  auth,
  sendMessage,
  newMessage,
  typing,
  statusUpdate,
  presence,
  connectExpert,
  ping,
  pong,
  error,
}

/// Generic wrapper for WebSocket events transmitted between client and server.
class WsEvent {
  final WsEventType type;
  final Map<String, dynamic> data;

  const WsEvent({
    required this.type,
    required this.data,
  });

  Map<String, dynamic> toJson() => {
        'type': type.name,
        'data': data,
      };

  factory WsEvent.fromJson(Map<String, dynamic> json) {
    final typeStr = json['type'] as String? ?? 'error';
    final eventType = WsEventType.values.firstWhere(
      (e) => e.name == typeStr,
      orElse: () => WsEventType.error,
    );
    final dataMap = (json['data'] as Map<String, dynamic>?) ?? {};
    return WsEvent(type: eventType, data: dataMap);
  }

  // --- Factory Constructors for Common Events ---

  /// Client authentication handshake
  factory WsEvent.auth({
    required String userId,
    required String role,
    required String userName,
    String? token,
  }) {
    return WsEvent(
      type: WsEventType.auth,
      data: {
        'user_id': userId,
        'role': role,
        'user_name': userName,
        'token': token ?? 'demo_token',
      },
    );
  }

  /// Outgoing message from client
  factory WsEvent.sendMessage({
    required String messageId,
    required String conversationId,
    required String senderId,
    required String senderName,
    required String text,
    DateTime? timestamp,
  }) {
    return WsEvent(
      type: WsEventType.sendMessage,
      data: {
        'message_id': messageId,
        'conversation_id': conversationId,
        'sender_id': senderId,
        'sender_name': senderName,
        'text': text,
        'timestamp': (timestamp ?? DateTime.now()).toIso8601String(),
      },
    );
  }

  /// Incoming message broadcast from server
  factory WsEvent.newMessage(ChatMessage message) {
    return WsEvent(
      type: WsEventType.newMessage,
      data: {
        'id': message.id,
        'conversation_id': message.conversationId,
        'sender_id': message.senderId,
        'sender_name': message.senderName,
        'text': message.text,
        'timestamp': message.timestamp.toIso8601String(),
        'status': message.status.name,
      },
    );
  }

  /// Real-time typing notification
  factory WsEvent.typing({
    required String conversationId,
    required String senderId,
    required String senderName,
    required bool isTyping,
  }) {
    return WsEvent(
      type: WsEventType.typing,
      data: {
        'conversation_id': conversationId,
        'sender_id': senderId,
        'sender_name': senderName,
        'is_typing': isTyping,
      },
    );
  }

  /// Message status update (sent -> delivered -> read)
  factory WsEvent.statusUpdate({
    required String messageId,
    required String conversationId,
    required MessageStatus status,
    DateTime? timestamp,
  }) {
    return WsEvent(
      type: WsEventType.statusUpdate,
      data: {
        'message_id': messageId,
        'conversation_id': conversationId,
        'status': status.name,
        'timestamp': (timestamp ?? DateTime.now()).toIso8601String(),
      },
    );
  }

  /// Online/offline presence update
  factory WsEvent.presence({
    required String userId,
    required bool isOnline,
  }) {
    return WsEvent(
      type: WsEventType.presence,
      data: {
        'user_id': userId,
        'is_online': isOnline,
      },
    );
  }

  /// Heartbeat ping
  factory WsEvent.ping() => const WsEvent(type: WsEventType.ping, data: {});

  /// Heartbeat pong
  factory WsEvent.pong() => const WsEvent(type: WsEventType.pong, data: {});
}

/// Strongly-typed typing indicator model
class TypingEvent {
  final String conversationId;
  final String senderId;
  final String senderName;
  final bool isTyping;

  const TypingEvent({
    required this.conversationId,
    required this.senderId,
    required this.senderName,
    required this.isTyping,
  });

  factory TypingEvent.fromData(Map<String, dynamic> data) {
    return TypingEvent(
      conversationId: data['conversation_id'] as String? ?? '',
      senderId: data['sender_id'] as String? ?? '',
      senderName: data['sender_name'] as String? ?? 'User',
      isTyping: data['is_typing'] as bool? ?? false,
    );
  }
}

/// Strongly-typed status update model
class StatusUpdateEvent {
  final String messageId;
  final String conversationId;
  final MessageStatus status;
  final DateTime timestamp;

  const StatusUpdateEvent({
    required this.messageId,
    required this.conversationId,
    required this.status,
    required this.timestamp,
  });

  factory StatusUpdateEvent.fromData(Map<String, dynamic> data) {
    final statusStr = data['status'] as String? ?? 'sent';
    final status = MessageStatus.values.firstWhere(
      (s) => s.name == statusStr,
      orElse: () => MessageStatus.sent,
    );
    final timeStr = data['timestamp'] as String?;
    final timestamp = timeStr != null ? DateTime.tryParse(timeStr) ?? DateTime.now() : DateTime.now();

    return StatusUpdateEvent(
      messageId: data['message_id'] as String? ?? '',
      conversationId: data['conversation_id'] as String? ?? '',
      status: status,
      timestamp: timestamp,
    );
  }
}

/// Strongly-typed presence update model
class PresenceEvent {
  final String userId;
  final bool isOnline;

  const PresenceEvent({
    required this.userId,
    required this.isOnline,
  });

  factory PresenceEvent.fromData(Map<String, dynamic> data) {
    return PresenceEvent(
      userId: data['user_id'] as String? ?? '',
      isOnline: data['is_online'] as bool? ?? false,
    );
  }
}
