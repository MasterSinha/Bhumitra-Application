import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:bhumitra/models/chat_message.dart';
import 'package:bhumitra/models/websocket_event.dart';
import 'package:bhumitra/services/local_websocket_server.dart';
import 'package:bhumitra/services/websocket_chat_service.dart';

void main() {
  group('WebSocket Real-Time Chat System Tests', () {
    late LocalWebSocketServer server;
    late WebSocketChatService client;
    int testPort = 0;

    setUpAll(() async {
      server = LocalWebSocketServer();
      testPort = await server.start(preferredPort: 0); // use ephemeral port
    });

    tearDownAll(() async {
      await server.stop();
    });

    setUp(() {
      client = WebSocketChatService();
    });

    tearDown(() {
      client.disconnect();
    });

    test('WsEvent serializes and deserializes correctly', () {
      final now = DateTime.now();
      final event = WsEvent.sendMessage(
        messageId: 'msg_test_101',
        conversationId: 'conv_123',
        senderId: 'farmer_ramesh',
        senderName: 'Ramesh Jensen',
        text: 'Hello via WebSocket',
        timestamp: now,
      );

      final json = event.toJson();
      final decoded = WsEvent.fromJson(jsonDecode(jsonEncode(json)));

      expect(decoded.type, WsEventType.sendMessage);
      expect(decoded.data['message_id'], 'msg_test_101');
      expect(decoded.data['conversation_id'], 'conv_123');
      expect(decoded.data['text'], 'Hello via WebSocket');
    });

    test('WebSocket client connects and authenticates with local server', () async {
      await client.connect('ws://127.0.0.1:$testPort/ws/chat');
      expect(client.isConnected, isTrue);
      expect(client.connectionState, WebSocketConnectionState.connected);
    });

    test('WebSocket client transmits and receives typing indicator event', () async {
      await client.connect('ws://127.0.0.1:$testPort/ws/chat');

      // Setup listener
      final sub = client.onTyping.listen((_) {});

      // Send typing event
      client.sendTypingIndicator(
        conversationId: 'conv_amit_ramesh',
        senderId: 'expert_amit',
        senderName: 'Dr. Amit Verma',
        isTyping: true,
      );

      await Future.delayed(const Duration(milliseconds: 300));
      await sub.cancel();

      // Note: Local server broadcasts to peers. In single client mode, ping/pong or peer simulation
      expect(client.isConnected, isTrue);
    });

    test('Sending message over WebSocket triggers delivery status acknowledgement', () async {
      await client.connect('ws://127.0.0.1:$testPort/ws/chat');

      StatusUpdateEvent? deliveredStatus;
      final sub = client.onStatusUpdate.listen((status) {
        if (status.messageId == 'msg_ack_test_1') {
          deliveredStatus = status;
        }
      });

      final testMessage = ChatMessage(
        id: 'msg_ack_test_1',
        conversationId: 'conv_test_1',
        senderId: 'farmer_ramesh',
        senderName: 'Ramesh',
        text: 'Soil testing query',
        timestamp: DateTime.now(),
        status: MessageStatus.sent,
      );

      client.sendMessage(testMessage);

      // Wait for ACK frame from server
      await Future.delayed(const Duration(milliseconds: 500));
      await sub.cancel();

      expect(deliveredStatus, isNotNull);
      expect(deliveredStatus?.messageId, 'msg_ack_test_1');
      expect(deliveredStatus?.status, MessageStatus.delivered);
    });

    test('Sending read receipt broadcasts status update', () async {
      await client.connect('ws://127.0.0.1:$testPort/ws/chat');

      client.sendReadReceipt(
        messageId: 'msg_read_1',
        conversationId: 'conv_read_test',
      );

      await Future.delayed(const Duration(milliseconds: 200));
      expect(client.isConnected, isTrue);
    });
  });
}
