// ignore_for_file: avoid_print
// Standalone Bhumitra WebSocket Chat Server (Dart)
// Run with: dart run server/chat_server.dart
import 'dart:convert';
import 'dart:io';

class ClientSession {
  final WebSocket socket;
  String? userId;
  String? userName;
  String? role;
  ClientSession({required this.socket, this.userId, this.userName, this.role});
}

final List<ClientSession> clients = [];

void main(List<String> args) async {
  final port = args.isNotEmpty ? int.tryParse(args[0]) ?? 8765 : 8765;
  final server = await HttpServer.bind(InternetAddress.anyIPv4, port);
  print('====================================================');
  print('🌾 Bhumitra Standalone WebSocket Chat Server Running');
  print('🌐 Listening on ws://0.0.0.0:$port/ws/chat');
  print('⚡ Supports: auth, send_message, typing, status_update, presence');
  print('====================================================');

  server.listen((HttpRequest request) async {
    if (WebSocketTransformer.isUpgradeRequest(request)) {
      try {
        final socket = await WebSocketTransformer.upgrade(request);
        handleClient(socket);
      } catch (e) {
        request.response.statusCode = HttpStatus.internalServerError;
        request.response.close();
      }
    } else {
      request.response.statusCode = HttpStatus.ok;
      request.response.headers.contentType = ContentType.json;
      request.response.write(jsonEncode({
        'status': 'active',
        'service': 'Bhumitra Real-Time Chat WebSocket Server',
        'connected_clients': clients.length,
      }));
      request.response.close();
    }
  });
}

void handleClient(WebSocket socket) {
  final session = ClientSession(socket: socket);
  clients.add(session);
  print('➕ Client connected. Total active clients: ${clients.length}');

  socket.listen(
    (data) {
      try {
        final Map<String, dynamic> msg = jsonDecode(data.toString());
        final String type = msg['type'] ?? '';
        final Map<String, dynamic> payload = (msg['data'] as Map<String, dynamic>?) ?? {};

        switch (type) {
          case 'auth':
            session.userId = payload['user_id'];
            session.userName = payload['user_name'];
            session.role = payload['role'];
            print('🔑 Authenticated: ${session.userName} (${session.role})');
            broadcast({
              'type': 'presence',
              'data': {'user_id': session.userId, 'is_online': true}
            }, exclude: session);
            break;

          case 'ping':
            socket.add(jsonEncode({'type': 'pong', 'data': {}}));
            break;

          case 'typing':
            broadcast(msg, exclude: session);
            break;

          case 'statusUpdate':
            broadcast(msg, exclude: session);
            break;

          case 'sendMessage':
            final convId = payload['conversation_id'];
            final msgId = payload['message_id'];
            final text = payload['text'];

            // 1. Send delivered ACK to sender
            socket.add(jsonEncode({
              'type': 'statusUpdate',
              'data': {
                'message_id': msgId,
                'conversation_id': convId,
                'status': 'delivered',
                'timestamp': DateTime.now().toIso8601String(),
              }
            }));

            // 2. Broadcast new_message to other clients
            final broadcastMsg = {
              'type': 'newMessage',
              'data': {
                'id': msgId,
                'conversation_id': convId,
                'sender_id': payload['sender_id'],
                'sender_name': payload['sender_name'],
                'text': text,
                'timestamp': DateTime.now().toIso8601String(),
                'status': 'delivered',
              }
            };
            broadcast(broadcastMsg, exclude: session);
            break;
        }
      } catch (err) {
        print('⚠️ Error processing message: $err');
      }
    },
    onDone: () {
      clients.remove(session);
      print('➖ Client disconnected. Total active clients: ${clients.length}');
      if (session.userId != null) {
        broadcast({
          'type': 'presence',
          'data': {'user_id': session.userId, 'is_online': false}
        });
      }
    },
    onError: (err) {
      clients.remove(session);
      print('❌ Client error: $err');
    },
  );
}

void broadcast(Map<String, dynamic> event, {ClientSession? exclude}) {
  final encoded = jsonEncode(event);
  for (final client in clients) {
    if (client != exclude && client.socket.readyState == WebSocket.open) {
      try {
        client.socket.add(encoded);
      } catch (_) {}
    }
  }
}
