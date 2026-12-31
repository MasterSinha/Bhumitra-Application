import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:web_socket_channel/web_socket_channel.dart';
import '../models/chat_message.dart';
import '../models/user_profile.dart';
import '../models/websocket_event.dart';

enum WebSocketConnectionState {
  disconnected,
  connecting,
  connected,
  reconnecting,
  error,
}

/// Robust, real-time WebSocket client service for Bhumitra Chat.
/// Handles connection lifecycle, heartbeat ping/pong, automatic reconnection,
/// message delivery, typing broadcasts, and status/read receipt synchronization.
class WebSocketChatService {
  static final WebSocketChatService _instance = WebSocketChatService._internal();
  factory WebSocketChatService() => _instance;
  WebSocketChatService._internal();

  WebSocketChannel? _channel;
  StreamSubscription? _subscription;
  Timer? _heartbeatTimer;
  Timer? _reconnectTimer;

  WebSocketConnectionState _connectionState = WebSocketConnectionState.disconnected;
  String? _currentUrl;
  UserProfile? _authenticatedUser;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 5;

  // Stream Controllers
  final _messageController = StreamController<ChatMessage>.broadcast();
  final _typingController = StreamController<TypingEvent>.broadcast();
  final _statusController = StreamController<StatusUpdateEvent>.broadcast();
  final _presenceController = StreamController<PresenceEvent>.broadcast();
  final _stateController = StreamController<WebSocketConnectionState>.broadcast();

  // Outgoing queue for offline/reconnecting resilience
  final List<WsEvent> _offlineQueue = [];

  // Getters
  WebSocketConnectionState get connectionState => _connectionState;
  bool get isConnected => _connectionState == WebSocketConnectionState.connected;
  String? get currentUrl => _currentUrl;

  Stream<ChatMessage> get onNewMessage => _messageController.stream;
  Stream<TypingEvent> get onTyping => _typingController.stream;
  Stream<StatusUpdateEvent> get onStatusUpdate => _statusController.stream;
  Stream<PresenceEvent> get onPresence => _presenceController.stream;
  Stream<WebSocketConnectionState> get onStateChanged => _stateController.stream;

  void _updateState(WebSocketConnectionState newState) {
    if (_connectionState != newState) {
      _connectionState = newState;
      _stateController.add(newState);
      debugPrint('🌾 [Bhumitra WS Client] State changed: $newState');
    }
  }

  /// Connect to the WebSocket server at [url].
  Future<void> connect(String url, {UserProfile? user}) async {
    _currentUrl = url;
    if (user != null) _authenticatedUser = user;

    if (_connectionState == WebSocketConnectionState.connected) {
      if (_authenticatedUser != null) _sendAuth();
      return;
    }

    _updateState(
      _reconnectAttempts > 0
          ? WebSocketConnectionState.reconnecting
          : WebSocketConnectionState.connecting,
    );

    try {
      _cleanup();
      final uri = Uri.parse(url);
      _channel = WebSocketChannel.connect(uri);

      // Listen for incoming frames
      _subscription = _channel!.stream.listen(
        _onMessageReceived,
        onDone: _onDisconnected,
        onError: _onError,
        cancelOnError: true,
      );

      _updateState(WebSocketConnectionState.connected);
      _reconnectAttempts = 0;

      // Authenticate if user is available
      if (_authenticatedUser != null) {
        _sendAuth();
      }

      // Start ping heartbeat
      _startHeartbeat();

      // Flush queued offline messages
      _flushOfflineQueue();
    } catch (e) {
      debugPrint('🌾 [Bhumitra WS Client] Connection failed: $e');
      _updateState(WebSocketConnectionState.error);
      _scheduleReconnect();
    }
  }

  void _onMessageReceived(dynamic rawData) {
    try {
      final decoded = jsonDecode(rawData.toString());
      if (decoded is Map<String, dynamic>) {
        final event = WsEvent.fromJson(decoded);
        _handleIncomingEvent(event);
      }
    } catch (e) {
      debugPrint('🌾 [Bhumitra WS Client] Error parsing incoming frame: $e');
    }
  }

  void _handleIncomingEvent(WsEvent event) {
    switch (event.type) {
      case WsEventType.newMessage:
        final msgData = event.data;
        final statusStr = msgData['status'] as String? ?? 'delivered';
        final status = MessageStatus.values.firstWhere(
          (s) => s.name == statusStr,
          orElse: () => MessageStatus.delivered,
        );
        final timestamp = DateTime.tryParse(msgData['timestamp'] as String? ?? '') ?? DateTime.now();

        final message = ChatMessage(
          id: msgData['id'] as String? ?? 'msg_${DateTime.now().millisecondsSinceEpoch}',
          conversationId: msgData['conversation_id'] as String? ?? '',
          senderId: msgData['sender_id'] as String? ?? '',
          senderName: msgData['sender_name'] as String? ?? 'User',
          text: msgData['text'] as String? ?? '',
          timestamp: timestamp,
          status: status,
        );
        _messageController.add(message);
        break;

      case WsEventType.typing:
        final typing = TypingEvent.fromData(event.data);
        _typingController.add(typing);
        break;

      case WsEventType.statusUpdate:
        final update = StatusUpdateEvent.fromData(event.data);
        _statusController.add(update);
        break;

      case WsEventType.presence:
        final presence = PresenceEvent.fromData(event.data);
        _presenceController.add(presence);
        break;

      case WsEventType.pong:
        // Heartbeat acknowledged
        break;

      default:
        break;
    }
  }

  void _onDisconnected() {
    debugPrint('🌾 [Bhumitra WS Client] Disconnected from server.');
    _updateState(WebSocketConnectionState.disconnected);
    _scheduleReconnect();
  }

  void _onError(dynamic error) {
    debugPrint('🌾 [Bhumitra WS Client] Stream error: $error');
    _updateState(WebSocketConnectionState.error);
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    _heartbeatTimer?.cancel();
    if (_reconnectAttempts >= _maxReconnectAttempts) {
      debugPrint('🌾 [Bhumitra WS Client] Max reconnect attempts reached.');
      _updateState(WebSocketConnectionState.disconnected);
      return;
    }

    _reconnectAttempts++;
    final delaySeconds = (_reconnectAttempts * 2).clamp(2, 10);
    debugPrint('🌾 [Bhumitra WS Client] Reconnecting in ${delaySeconds}s (attempt $_reconnectAttempts)...');

    _reconnectTimer?.cancel();
    _reconnectTimer = Timer(Duration(seconds: delaySeconds), () {
      if (_currentUrl != null && _connectionState != WebSocketConnectionState.connected) {
        connect(_currentUrl!, user: _authenticatedUser);
      }
    });
  }

  void _startHeartbeat() {
    _heartbeatTimer?.cancel();
    _heartbeatTimer = Timer.periodic(const Duration(seconds: 25), (timer) {
      if (isConnected) {
        sendEvent(WsEvent.ping());
      }
    });
  }

  void _sendAuth() {
    if (_authenticatedUser == null) return;
    final authEvent = WsEvent.auth(
      userId: _authenticatedUser!.id,
      role: _authenticatedUser!.role.name,
      userName: _authenticatedUser!.name,
    );
    sendEvent(authEvent);
  }

  /// Sends a strongly-typed event over the WebSocket channel.
  /// If disconnected, queues the event until reconnection.
  void sendEvent(WsEvent event) {
    if (isConnected && _channel != null) {
      try {
        _channel!.sink.add(jsonEncode(event.toJson()));
      } catch (e) {
        debugPrint('🌾 [Bhumitra WS Client] Failed to sink event: $e');
        _offlineQueue.add(event);
      }
    } else {
      _offlineQueue.add(event);
    }
  }

  void _flushOfflineQueue() {
    if (_offlineQueue.isEmpty || !isConnected) return;
    debugPrint('🌾 [Bhumitra WS Client] Flushing ${_offlineQueue.length} queued events.');
    final list = List<WsEvent>.from(_offlineQueue);
    _offlineQueue.clear();
    for (final ev in list) {
      sendEvent(ev);
    }
  }

  // --- High-Level Chat Actions ---

  /// Send message over WebSocket
  void sendMessage(ChatMessage message) {
    final event = WsEvent.sendMessage(
      messageId: message.id,
      conversationId: message.conversationId,
      senderId: message.senderId,
      senderName: message.senderName,
      text: message.text,
      timestamp: message.timestamp,
    );
    sendEvent(event);
  }

  /// Broadcast typing status over WebSocket
  void sendTypingIndicator({
    required String conversationId,
    required String senderId,
    required String senderName,
    required bool isTyping,
  }) {
    final event = WsEvent.typing(
      conversationId: conversationId,
      senderId: senderId,
      senderName: senderName,
      isTyping: isTyping,
    );
    sendEvent(event);
  }

  /// Send read receipt status over WebSocket
  void sendReadReceipt({
    required String messageId,
    required String conversationId,
  }) {
    final event = WsEvent.statusUpdate(
      messageId: messageId,
      conversationId: conversationId,
      status: MessageStatus.read,
    );
    sendEvent(event);
  }

  void _cleanup() {
    _heartbeatTimer?.cancel();
    _reconnectTimer?.cancel();
    _subscription?.cancel();
    try {
      _channel?.sink.close();
    } catch (_) {}
    _channel = null;
  }

  /// Disconnect and release resources
  void disconnect() {
    _cleanup();
    _reconnectAttempts = 0;
    _updateState(WebSocketConnectionState.disconnected);
  }

  void dispose() {
    disconnect();
    _messageController.close();
    _typingController.close();
    _statusController.close();
    _presenceController.close();
    _stateController.close();
  }
}
