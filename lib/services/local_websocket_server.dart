import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import '../models/chat_message.dart';
import '../models/websocket_event.dart';

class _ConnectedClient {
  final WebSocket socket;
  String? userId;
  String? role;
  String? userName;

  _ConnectedClient({
    required this.socket,
  });
}

/// An embedded in-app WebSocket server that runs locally on loopback.
/// This allows Bhumitra to deliver authentic, real-time WebSocket communication
/// (frames, typing indicators, delivery receipts, presence) without needing
/// an external server process already running, while also serving as a reference
/// for remote backend implementations.
class LocalWebSocketServer {
  static final LocalWebSocketServer _instance = LocalWebSocketServer._internal();
  factory LocalWebSocketServer() => _instance;
  LocalWebSocketServer._internal();

  HttpServer? _server;
  int _port = 0;
  final List<_ConnectedClient> _clients = [];
  Timer? _simulationTimer;

  bool get isRunning => _server != null;
  int get port => _port;
  String get url => 'ws://127.0.0.1:$_port/ws/chat';

  /// Start the WebSocket server on loopback. If [preferredPort] is busy, it falls back to any available port.
  Future<int> start({int preferredPort = 8765}) async {
    if (isRunning) return _port;

    try {
      _server = await HttpServer.bind(InternetAddress.loopbackIPv4, preferredPort);
      _port = _server!.port;
    } catch (_) {
      // Fallback to any ephemeral available port
      _server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
      _port = _server!.port;
    }

    _server!.listen(_handleHttpRequest);
    debugPrint('🌾 [Bhumitra WS Server] Running on $url');
    return _port;
  }

  void _handleHttpRequest(HttpRequest request) async {
    if (WebSocketTransformer.isUpgradeRequest(request)) {
      try {
        final socket = await WebSocketTransformer.upgrade(request);
        _handleClientConnection(socket);
      } catch (e) {
        request.response.statusCode = HttpStatus.internalServerError;
        request.response.close();
      }
    } else {
      request.response.statusCode = HttpStatus.ok;
      request.response.headers.contentType = ContentType.json;
      request.response.write(jsonEncode({
        'status': 'online',
        'service': 'Bhumitra Real-Time Chat WebSocket Server',
        'connected_clients': _clients.length,
      }));
      request.response.close();
    }
  }

  void _handleClientConnection(WebSocket socket) {
    final client = _ConnectedClient(socket: socket);
    _clients.add(client);
    debugPrint('🌾 [Bhumitra WS Server] Client connected. Active clients: ${_clients.length}');

    socket.listen(
      (data) {
        try {
          final decoded = jsonDecode(data.toString());
          if (decoded is Map<String, dynamic>) {
            final event = WsEvent.fromJson(decoded);
            _processEvent(client, event);
          }
        } catch (e) {
          debugPrint('🌾 [Bhumitra WS Server] Error decoding message: $e');
        }
      },
      onDone: () {
        _clients.remove(client);
        if (client.userId != null) {
          _broadcast(WsEvent.presence(userId: client.userId!, isOnline: false), excludeClient: client);
        }
        debugPrint('🌾 [Bhumitra WS Server] Client disconnected. Active clients: ${_clients.length}');
      },
      onError: (err) {
        _clients.remove(client);
        debugPrint('🌾 [Bhumitra WS Server] Client error: $err');
      },
    );
  }

  void _processEvent(_ConnectedClient sender, WsEvent event) {
    switch (event.type) {
      case WsEventType.auth:
        sender.userId = event.data['user_id'] as String?;
        sender.role = event.data['role'] as String?;
        sender.userName = event.data['user_name'] as String?;
        debugPrint('🌾 [Bhumitra WS Server] Client authenticated: ${sender.userName} (${sender.role})');

        // Acknowledge presence to everyone else
        if (sender.userId != null) {
          _broadcast(WsEvent.presence(userId: sender.userId!, isOnline: true), excludeClient: sender);
        }
        break;

      case WsEventType.ping:
        _sendToClient(sender, WsEvent.pong());
        break;

      case WsEventType.pong:
        // Heartbeat received
        break;

      case WsEventType.typing:
        // Relay typing status to all other clients
        _broadcast(event, excludeClient: sender);
        break;

      case WsEventType.statusUpdate:
        // Relay status update (e.g. read receipts) to sender/peers
        _broadcast(event, excludeClient: sender);
        break;

      case WsEventType.sendMessage:
        _handleSendMessage(sender, event);
        break;

      default:
        break;
    }
  }

  void _handleSendMessage(_ConnectedClient sender, WsEvent event) {
    final messageId = event.data['message_id'] as String? ?? 'msg_${DateTime.now().millisecondsSinceEpoch}';
    final conversationId = event.data['conversation_id'] as String? ?? '';
    final senderId = event.data['sender_id'] as String? ?? (sender.userId ?? 'unknown');
    final senderName = event.data['sender_name'] as String? ?? (sender.userName ?? 'User');
    final text = event.data['text'] as String? ?? '';
    final timestamp = DateTime.tryParse(event.data['timestamp'] as String? ?? '') ?? DateTime.now();

    // 1. Acknowledge delivery to the sender
    final deliveredAck = WsEvent.statusUpdate(
      messageId: messageId,
      conversationId: conversationId,
      status: MessageStatus.delivered,
    );
    _sendToClient(sender, deliveredAck);

    // 2. Construct the broadcast chat message
    final chatMsg = ChatMessage(
      id: messageId,
      conversationId: conversationId,
      senderId: senderId,
      senderName: senderName,
      text: text,
      timestamp: timestamp,
      status: MessageStatus.delivered,
    );
    final broadcastEvent = WsEvent.newMessage(chatMsg);

    // 3. Forward to other real connected clients
    bool peerConnected = false;
    for (final client in _clients) {
      if (client != sender && client.socket.readyState == WebSocket.open) {
        _sendToClient(client, broadcastEvent);
        peerConnected = true;
      }
    }

    // 4. In demo or single-client mode: synthesize real-time peer reply over WebSocket
    if (!peerConnected) {
      _simulatePeerResponseOverWebSocket(
        targetClient: sender,
        conversationId: conversationId,
        userQuery: text,
        senderRole: sender.role ?? 'farmer',
      );
    }
  }

  void _simulatePeerResponseOverWebSocket({
    required _ConnectedClient targetClient,
    required String conversationId,
    required String userQuery,
    required String senderRole,
  }) {
    _simulationTimer?.cancel();

    final isFarmerSender = senderRole.toLowerCase() == 'farmer';
    final peerId = isFarmerSender ? 'expert_amit' : 'farmer_ramesh';
    final peerName = isFarmerSender ? 'Dr. Amit Verma' : 'Ramesh Jensen';

    // 1. After 700ms, emit WebSocket typing indicator: true
    _simulationTimer = Timer(const Duration(milliseconds: 700), () {
      if (targetClient.socket.readyState != WebSocket.open) return;
      _sendToClient(
        targetClient,
        WsEvent.typing(
          conversationId: conversationId,
          senderId: peerId,
          senderName: peerName,
          isTyping: true,
        ),
      );

      // 2. After another 1800ms, stop typing and emit real-time message frame
      _simulationTimer = Timer(const Duration(milliseconds: 1800), () {
        if (targetClient.socket.readyState != WebSocket.open) return;

        // Stop typing
        _sendToClient(
          targetClient,
          WsEvent.typing(
            conversationId: conversationId,
            senderId: peerId,
            senderName: peerName,
            isTyping: false,
          ),
        );

        // Generate response
        final replyText = isFarmerSender
            ? _generateAgronomistAdvice(userQuery)
            : 'Thank you Dr. Verma, I will apply this schedule right away and monitor.';

        final replyMsg = ChatMessage(
          id: 'ws_msg_${DateTime.now().millisecondsSinceEpoch}',
          conversationId: conversationId,
          senderId: peerId,
          senderName: peerName,
          text: replyText,
          timestamp: DateTime.now(),
          status: MessageStatus.delivered,
        );

        _sendToClient(targetClient, WsEvent.newMessage(replyMsg));
      });
    });
  }

  String _generateAgronomistAdvice(String query) {
    final lower = query.toLowerCase();
    if (lower.contains('pest') || lower.contains('insect') || lower.contains('worm') || lower.contains('bug')) {
      return 'For real-time pest mitigation, apply Chlorpyrifos 20% EC (2ml/L) or neem oil spray (5ml/L) during late evening hours.';
    } else if (lower.contains('water') || lower.contains('irrigation') || lower.contains('moisture')) {
      return 'Maintain soil moisture at 45%. If dry weather persists for 48h, initiate drip cycle for 45 minutes.';
    } else if (lower.contains('yellow') || lower.contains('leaf') || lower.contains('spot') || lower.contains('rust')) {
      return 'Yellowing margins indicate early Nitrogen or Zinc deficiency. Foliar spray of Zinc Sulphate (0.5%) + 1% Urea is advised.';
    } else if (lower.contains('fertilizer') || lower.contains('urea') || lower.contains('dap')) {
      return 'Apply 45 kg/acre Urea split-dosage after light watering to maximize root uptake.';
    } else {
      return 'Received your query. I have updated your field notes. Please keep monitoring and share a leaf photo if symptoms persist.';
    }
  }

  void _sendToClient(_ConnectedClient client, WsEvent event) {
    if (client.socket.readyState == WebSocket.open) {
      try {
        client.socket.add(jsonEncode(event.toJson()));
      } catch (e) {
        debugPrint('🌾 [Bhumitra WS Server] Send error: $e');
      }
    }
  }

  void _broadcast(WsEvent event, {_ConnectedClient? excludeClient}) {
    final payload = jsonEncode(event.toJson());
    for (final client in _clients) {
      if (client != excludeClient && client.socket.readyState == WebSocket.open) {
        try {
          client.socket.add(payload);
        } catch (_) {}
      }
    }
  }

  Future<void> stop() async {
    _simulationTimer?.cancel();
    for (final client in _clients) {
      try {
        await client.socket.close();
      } catch (_) {}
    }
    _clients.clear();
    await _server?.close(force: true);
    _server = null;
    _port = 0;
    debugPrint('🌾 [Bhumitra WS Server] Stopped.');
  }
}
