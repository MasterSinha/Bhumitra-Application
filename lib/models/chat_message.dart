enum MessageStatus {
  sending,
  sent,
  delivered,
  read,
}

class ChatMessage {
  final String id;
  final String conversationId;
  final String senderId;
  final String senderName;
  final String text;
  final DateTime timestamp;
  final MessageStatus status;

  const ChatMessage({
    required this.id,
    required this.conversationId,
    required this.senderId,
    required this.senderName,
    required this.text,
    required this.timestamp,
    this.status = MessageStatus.delivered,
  });

  factory ChatMessage.fromJson(Map<String, dynamic> json) {
    DateTime time;
    try {
      time = DateTime.parse(
        json['timestamp']?.toString() ??
            json['created_at']?.toString() ??
            DateTime.now().toIso8601String(),
      );
    } catch (_) {
      time = DateTime.now();
    }

    final statusStr = json['status']?.toString().toLowerCase() ?? 'delivered';
    MessageStatus status = MessageStatus.delivered;
    if (statusStr == 'sending') {
      status = MessageStatus.sending;
    } else if (statusStr == 'sent') {
      status = MessageStatus.sent;
    } else if (statusStr == 'read') {
      status = MessageStatus.read;
    }

    return ChatMessage(
      id: json['id']?.toString() ?? '',
      conversationId: json['conversation_id']?.toString() ?? '',
      senderId: json['sender_id']?.toString() ?? '',
      senderName: json['sender_name']?.toString() ?? 'User',
      text: json['text']?.toString() ?? json['message_content']?.toString() ?? '',
      timestamp: time,
      status: status,
    );
  }

  ChatMessage copyWith({
    String? id,
    String? conversationId,
    String? senderId,
    String? senderName,
    String? text,
    DateTime? timestamp,
    MessageStatus? status,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      conversationId: conversationId ?? this.conversationId,
      senderId: senderId ?? this.senderId,
      senderName: senderName ?? this.senderName,
      text: text ?? this.text,
      timestamp: timestamp ?? this.timestamp,
      status: status ?? this.status,
    );
  }
}
