import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/user_profile.dart';
import '../models/chat_message.dart';
import '../models/conversation.dart';
import 'websocket_chat_service.dart';

class ConnectionResult {
  final bool isSuccess;
  final String? errorMessage;
  final UserProfile? expert;
  final Conversation? conversation;

  const ConnectionResult.success({
    required this.expert,
    required this.conversation,
  })  : isSuccess = true,
        errorMessage = null;

  const ConnectionResult.failure(this.errorMessage)
      : isSuccess = false,
        expert = null,
        conversation = null;
}

class ChatConnectionService extends ChangeNotifier {
  static final ChatConnectionService _instance = ChatConnectionService._internal();
  factory ChatConnectionService() => _instance;

  ChatConnectionService._internal() {
    _initMockData();
    _initWebSocketBridge();
  }

  // Detect if running under automated `flutter test`
  static bool get isTestEnvironment => Platform.environment.containsKey('FLUTTER_TEST');

  // --- Backend Configuration ---
  String apiBaseUrl = 'http://127.0.0.1:8000/api/v1';
  String wsUrl = 'ws://127.0.0.1:8000/ws/chat';

  final WebSocketChatService _wsService = WebSocketChatService();
  String? _authToken;

  late UserProfile _currentUser;
  final List<UserProfile> _experts = [];
  final List<UserProfile> _farmers = [];
  final List<Conversation> _conversations = [];
  final Map<String, List<ChatMessage>> _messages = {};
  final Map<String, String> _typingUsers = {}; // conversationId -> senderName

  // --- Getters ---
  UserProfile get currentUser => _currentUser;
  List<UserProfile> get availableExperts => List.unmodifiable(_experts);
  String? get authToken => _authToken;

  WebSocketConnectionState get wsState => _wsService.connectionState;
  String get wsServerUrl => _wsService.currentUrl ?? wsUrl;
  bool get isWebSocketConnected => _wsService.isConnected;

  void setBaseUrls({required String httpBase, required String wsBase}) {
    apiBaseUrl = httpBase;
    wsUrl = wsBase;
  }

  void updateCurrentUser(UserProfile updated) {
    _currentUser = updated;
    notifyListeners();

    if (!isTestEnvironment && _authToken != null) {
      http.patch(
        Uri.parse('$apiBaseUrl/users/me'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_authToken',
        },
        body: jsonEncode({
          'name': updated.name,
          'title_or_crop': updated.titleOrCrop,
          'location': updated.location,
        }),
      ).catchError((_) => http.Response('', 500));
    }
  }

  void resetForTesting() {
    _experts.clear();
    _farmers.clear();
    _conversations.clear();
    _messages.clear();
    _typingUsers.clear();
    _initMockData();
    notifyListeners();
  }

  void _initWebSocketBridge() {
    // 1. Listen for real-time incoming messages
    _wsService.onNewMessage.listen((msg) {
      final convId = msg.conversationId;
      if (!_messages.containsKey(convId)) {
        _messages[convId] = [];
      }
      final list = _messages[convId]!;
      final idx = list.indexWhere((m) => m.id == msg.id);
      if (idx == -1) {
        list.add(msg);
      } else {
        list[idx] = msg;
      }

      final convIdx = _conversations.indexWhere((c) => c.id == convId);
      if (convIdx != -1) {
        final conv = _conversations[convIdx];
        final isMe = msg.senderId == _currentUser.id;
        _conversations[convIdx] = conv.copyWith(
          lastMessage: msg.text,
          lastMessageTime: msg.timestamp,
          unreadCountForFarmer: (!isMe && _currentUser.isFarmer)
              ? conv.unreadCountForFarmer + 1
              : conv.unreadCountForFarmer,
          unreadCountForExpert: (!isMe && _currentUser.isExpert)
              ? conv.unreadCountForExpert + 1
              : conv.unreadCountForExpert,
        );
      }
      notifyListeners();
    });

    // 2. Listen for typing indicators
    _wsService.onTyping.listen((typing) {
      if (typing.senderId != _currentUser.id) {
        if (typing.isTyping) {
          _typingUsers[typing.conversationId] = typing.senderName;
        } else {
          _typingUsers.remove(typing.conversationId);
        }
        notifyListeners();
      }
    });

    // 3. Listen for message delivery / read status updates
    _wsService.onStatusUpdate.listen((status) {
      final list = _messages[status.conversationId];
      if (list != null) {
        final idx = list.indexWhere((m) => m.id == status.messageId);
        if (idx != -1) {
          list[idx] = list[idx].copyWith(status: status.status);
          notifyListeners();
        }
      }
    });

    // 4. Listen for presence events
    _wsService.onPresence.listen((presence) {
      for (int i = 0; i < _conversations.length; i++) {
        if (_conversations[i].expertId == presence.userId) {
          _conversations[i] = _conversations[i].copyWith(isExpertOnline: presence.isOnline);
        } else if (_conversations[i].farmerId == presence.userId) {
          _conversations[i] = _conversations[i].copyWith(isFarmerOnline: presence.isOnline);
        }
      }
      notifyListeners();
    });

    // 5. Connection state changes
    _wsService.onStateChanged.listen((_) {
      notifyListeners();
    });
  }

  void loginAsRole(UserRole role) {
    if (role == UserRole.expert) {
      _currentUser = _experts.firstWhere(
        (e) => e.id == 'expert_amit' || e.name.contains('Amit'),
        orElse: () => _experts.first,
      );
    } else {
      _currentUser = _farmers.firstWhere(
        (f) => f.id == 'farmer_ramesh' || f.name.contains('Ramesh'),
        orElse: () => _farmers.first,
      );
    }
    notifyListeners();

    // In live app environment, authenticate with backend & connect WebSocket
    if (!isTestEnvironment) {
      _authenticateWithBackend(role);
    }
  }

  Future<void> _authenticateWithBackend(UserRole role) async {
    try {
      final roleStr = role == UserRole.expert ? 'Expert' : 'Farmer';
      final phone = _currentUser.phone.replaceAll(' ', '');

      final response = await http
          .post(
            Uri.parse('$apiBaseUrl/auth/quick-login'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'phone_number': phone,
              'role': roleStr,
              'name': _currentUser.name,
              'title_or_crop': _currentUser.titleOrCrop,
              'location': _currentUser.location,
            }),
          )
          .timeout(const Duration(seconds: 3));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        _authToken = data['access_token'];

        // Synchronize expert code
        if (role == UserRole.expert) {
          await _fetchExpertConnectionCode();
        }

        // Fetch conversations
        await fetchConversations();

        // Connect WebSocket
        final wsFullUrl = '$wsUrl?token=$_authToken';
        _wsService.connect(wsFullUrl, user: _currentUser);
      }
    } catch (e) {
      debugPrint('[ChatConnectionService] Running in standalone/fallback mode: $e');
    }
  }

  Future<void> _fetchExpertConnectionCode() async {
    if (_authToken == null) return;
    try {
      final res = await http.get(
        Uri.parse('$apiBaseUrl/experts/connection-code'),
        headers: {'Authorization': 'Bearer $_authToken'},
      ).timeout(const Duration(seconds: 3));

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        final code = data['connection_code']?.toString();
        final count = (data['connected_farmers_count'] as num?)?.toInt() ?? 0;
        if (code != null) {
          _currentUser = _currentUser.copyWith(
            connectionCode: code,
            connectedCount: count,
          );
          notifyListeners();
        }
      }
    } catch (_) {}
  }

  Future<void> fetchConversations() async {
    if (_authToken == null) return;
    try {
      final res = await http.get(
        Uri.parse('$apiBaseUrl/conversations'),
        headers: {'Authorization': 'Bearer $_authToken'},
      ).timeout(const Duration(seconds: 4));

      if (res.statusCode == 200) {
        final List list = jsonDecode(res.body);
        _conversations.clear();
        for (final item in list) {
          if (item is Map<String, dynamic>) {
            _conversations.add(Conversation.fromJson(item));
          }
        }
        notifyListeners();
      }
    } catch (_) {}
  }

  void connectToWebSocketUrl(String url) {
    _wsService.connect(url, user: _currentUser);
  }

  void sendTypingIndicator(String conversationId, bool isTyping) {
    _wsService.sendTypingIndicator(
      conversationId: conversationId,
      senderId: _currentUser.id,
      senderName: _currentUser.name,
      isTyping: isTyping,
    );
  }

  String? getTypingUser(String conversationId) => _typingUsers[conversationId];

  void _initMockData() {
    _experts.addAll([
      const UserProfile(
        id: 'expert_amit',
        name: 'Dr. Amit Verma',
        role: UserRole.expert,
        phone: '+91 98765 43210',
        titleOrCrop: 'Senior Agronomist (Cereals & Soil)',
        location: 'ICAR Research Complex, North Zone',
        connectionCode: 'BHUMI-AMIT-9921',
        isOnline: true,
        rating: 4.9,
        experience: '12+ years',
        connectedCount: 3,
      ),
      const UserProfile(
        id: 'expert_priya',
        name: 'Dr. Priya Sharma',
        role: UserRole.expert,
        phone: '+91 98111 22334',
        titleOrCrop: 'Plant Pathologist & Disease Diagnostic Specialist',
        location: 'State Agricultural Extension Lab',
        connectionCode: 'BHUMI-PRIYA-4012',
        isOnline: true,
        rating: 4.8,
        experience: '9+ years',
        connectedCount: 2,
      ),
      const UserProfile(
        id: 'expert_sahil',
        name: 'Prof. Sahil Kumar',
        role: UserRole.expert,
        phone: '+91 94555 66778',
        titleOrCrop: 'Irrigation & Moisture Systems Engineer',
        location: 'Punjab Agricultural University',
        connectionCode: 'BHUMI-SAHIL-1104',
        isOnline: false,
        rating: 4.95,
        experience: '15+ years',
        connectedCount: 1,
      ),
      const UserProfile(
        id: 'expert_ananya',
        name: 'Ms. Ananya Iyer',
        role: UserRole.expert,
        phone: '+91 93222 88990',
        titleOrCrop: 'Organic Farming & Natural Nutrient Specialist',
        location: 'Bio-Organic Agri Guild',
        connectionCode: 'BHUMI-IYER-5530',
        isOnline: true,
        rating: 4.7,
        experience: '7+ years',
        connectedCount: 1,
      ),
    ]);

    _farmers.addAll([
      const UserProfile(
        id: 'farmer_ramesh',
        name: 'Raj',
        role: UserRole.farmer,
        phone: '+91 98765 43210',
        titleOrCrop: 'Primary Crop: Wheat (HD-2967)',
        location: 'Kalyanpur, Plot B',
        isOnline: true,
      ),
      const UserProfile(
        id: 'farmer_marcus',
        name: 'Marcus Jensen',
        role: UserRole.farmer,
        phone: '+91 92345 67890',
        titleOrCrop: 'Primary Crop: Soybean & Pulses',
        location: 'Jensen Farm, North Quad',
        isOnline: true,
      ),
      const UserProfile(
        id: 'farmer_savitri',
        name: 'Savitri Devi',
        role: UserRole.farmer,
        phone: '+91 93456 78901',
        titleOrCrop: 'Primary Crop: Paddy & Mustard',
        location: 'Northern Ridge, Ward 4',
        isOnline: false,
      ),
      const UserProfile(
        id: 'farmer_gopal',
        name: 'Gopal Krishnan',
        role: UserRole.farmer,
        phone: '+91 94567 89012',
        titleOrCrop: 'Primary Crop: Cotton & Millets',
        location: 'Village West, Plot B',
        isOnline: true,
      ),
    ]);

    _currentUser = _farmers.first;

    final now = DateTime.now();

    const conv1Id = 'conv_amit_ramesh';
    _conversations.add(
      Conversation(
        id: conv1Id,
        expertId: 'expert_amit',
        expertName: 'Dr. Amit Verma',
        expertTitle: 'Senior Agronomist (Cereals)',
        farmerId: 'farmer_ramesh',
        farmerName: 'Raj',
        farmerCrop: 'Wheat (HD-2967)',
        farmerLocation: 'Kalyanpur, Plot B',
        lastMessage: 'The soil moisture looks balanced. Proceed with urea application.',
        lastMessageTime: now.subtract(const Duration(minutes: 25)),
        unreadCountForExpert: 0,
        unreadCountForFarmer: 1,
        isExpertOnline: true,
        isFarmerOnline: true,
      ),
    );

    _messages[conv1Id] = [
      ChatMessage(
        id: 'm1_1',
        conversationId: conv1Id,
        senderId: 'farmer_ramesh',
        senderName: 'Raj',
        text: 'Hello Dr. Verma, I observed some yellowing tips on the leaves in Sector B-12.',
        timestamp: now.subtract(const Duration(hours: 3)),
        status: MessageStatus.read,
      ),
      ChatMessage(
        id: 'm1_2',
        conversationId: conv1Id,
        senderId: 'expert_amit',
        senderName: 'Dr. Amit Verma',
        text: 'Hello Raj. Did you test the soil nitrogen levels after the recent rainfall?',
        timestamp: now.subtract(const Duration(hours: 2, minutes: 40)),
        status: MessageStatus.read,
      ),
      ChatMessage(
        id: 'm1_3',
        conversationId: conv1Id,
        senderId: 'farmer_ramesh',
        senderName: 'Raj',
        text: 'Yes, the soil card indicates low nitrogen (around 210 kg/ha).',
        timestamp: now.subtract(const Duration(hours: 1, minutes: 15)),
        status: MessageStatus.read,
      ),
      ChatMessage(
        id: 'm1_4',
        conversationId: conv1Id,
        senderId: 'expert_amit',
        senderName: 'Dr. Amit Verma',
        text: 'The soil moisture looks balanced. Proceed with urea application at 45kg/acre.',
        timestamp: now.subtract(const Duration(minutes: 25)),
        status: MessageStatus.delivered,
      ),
    ];

    const conv2Id = 'conv_amit_marcus';
    _conversations.add(
      Conversation(
        id: conv2Id,
        expertId: 'expert_amit',
        expertName: 'Dr. Amit Verma',
        expertTitle: 'Senior Agronomist (Cereals)',
        farmerId: 'farmer_marcus',
        farmerName: 'Marcus Jensen',
        farmerCrop: 'Soybean',
        farmerLocation: 'North Quad',
        lastMessage: 'I have uploaded the leaf spot diagnosis report for your review.',
        lastMessageTime: now.subtract(const Duration(hours: 2)),
        unreadCountForExpert: 2,
        unreadCountForFarmer: 0,
        isExpertOnline: true,
        isFarmerOnline: true,
      ),
    );

    _messages[conv2Id] = [
      ChatMessage(
        id: 'm2_1',
        conversationId: conv2Id,
        senderId: 'farmer_marcus',
        senderName: 'Marcus Jensen',
        text: 'Dr. Verma, the soybean crop is in vegetative stage V3 now.',
        timestamp: now.subtract(const Duration(hours: 5)),
        status: MessageStatus.read,
      ),
      ChatMessage(
        id: 'm2_2',
        conversationId: conv2Id,
        senderId: 'farmer_marcus',
        senderName: 'Marcus Jensen',
        text: 'I have uploaded the leaf spot diagnosis report for your review.',
        timestamp: now.subtract(const Duration(hours: 2)),
        status: MessageStatus.delivered,
      ),
    ];
  }

  // --- QUERY APIS ---

  List<Conversation> getConversationsForCurrentUser() {
    if (_currentUser.isExpert) {
      return _conversations
          .where((c) => c.expertId == _currentUser.id || c.expertName == _currentUser.name)
          .toList()
        ..sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
    } else {
      return _conversations
          .where((c) => c.farmerId == _currentUser.id || c.farmerName == _currentUser.name)
          .toList()
        ..sort((a, b) => b.lastMessageTime.compareTo(a.lastMessageTime));
    }
  }

  Conversation? getConversationById(String conversationId) {
    try {
      return _conversations.firstWhere((c) => c.id == conversationId);
    } catch (_) {
      return null;
    }
  }

  List<ChatMessage> getMessages(String conversationId) {
    return _messages[conversationId] ?? [];
  }

  int getConnectedFarmersCount() {
    if (!_currentUser.isExpert) return 0;
    return _conversations
        .where((c) => c.expertId == _currentUser.id || c.expertName == _currentUser.name)
        .length;
  }

  String getExpertConnectionCode() {
    return _currentUser.connectionCode ?? 'BHUMI-AMIT-9921';
  }

  // --- CONNECTION LOGIC (FARMER CONNECTING WITH CODE) ---

  Future<ConnectionResult> validateAndConnectWithCode(String rawCode) async {
    final trimmed = rawCode.trim().toUpperCase();

    if (trimmed.isEmpty) {
      return const ConnectionResult.failure('Please enter an expert connection code.');
    }

    if (trimmed.length < 6) {
      return const ConnectionResult.failure(
        'Code is too short. Expert codes are in the format: BHUMI-NAME-####',
      );
    }

    // 1. Try real backend API if authenticated and not in isolated test mode
    if (!isTestEnvironment && _authToken != null) {
      try {
        final res = await http
            .post(
              Uri.parse('$apiBaseUrl/farmers/connect'),
              headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $_authToken',
              },
              body: jsonEncode({'connection_code': trimmed}),
            )
            .timeout(const Duration(seconds: 4));

        if (res.statusCode == 200) {
          final data = jsonDecode(res.body);
          final expertProfile = UserProfile.fromJson(data['expert']);
          final conv = Conversation.fromJson(data['conversation']);

          // Upsert into local lists
          _conversations.removeWhere((c) => c.id == conv.id);
          _conversations.insert(0, conv);

          if (!_messages.containsKey(conv.id)) {
            _messages[conv.id] = [
              ChatMessage(
                id: 'msg_welcome_${DateTime.now().millisecondsSinceEpoch}',
                conversationId: conv.id,
                senderId: expertProfile.id,
                senderName: expertProfile.name,
                text: conv.lastMessage,
                timestamp: conv.lastMessageTime,
                status: MessageStatus.delivered,
              ),
            ];
          }

          notifyListeners();
          return ConnectionResult.success(expert: expertProfile, conversation: conv);
        } else {
          final errData = jsonDecode(res.body);
          final detail = errData['detail']?.toString() ?? 'Failed to connect with expert code.';
          return ConnectionResult.failure(detail);
        }
      } catch (e) {
        debugPrint('[ChatConnectionService] Backend call failed, using fallback: $e');
      }
    }

    // 2. Fallback in-memory logic
    await Future.delayed(const Duration(milliseconds: 200));

    UserProfile? matchedExpert;
    for (final exp in _experts) {
      if (exp.connectionCode?.toUpperCase() == trimmed) {
        matchedExpert = exp;
        break;
      }
    }

    if (matchedExpert == null) {
      return ConnectionResult.failure(
        'Invalid connection code "$trimmed". Please confirm the code with your agronomist.',
      );
    }

    final existingIndex = _conversations.indexWhere(
      (c) =>
          (c.expertId == matchedExpert!.id || c.expertName == matchedExpert.name) &&
          (c.farmerId == _currentUser.id || c.farmerName == _currentUser.name),
    );

    if (existingIndex != -1) {
      return ConnectionResult.failure(
        'You are already connected to ${matchedExpert.name}. You can chat directly from your messages list.',
      );
    }

    final newConvId = 'conv_${matchedExpert.id}_${_currentUser.id}_${DateTime.now().millisecondsSinceEpoch}';
    final now = DateTime.now();

    final newConversation = Conversation(
      id: newConvId,
      expertId: matchedExpert.id,
      expertName: matchedExpert.name,
      expertTitle: matchedExpert.titleOrCrop,
      farmerId: _currentUser.id,
      farmerName: _currentUser.name,
      farmerCrop: _currentUser.titleOrCrop,
      farmerLocation: _currentUser.location,
      lastMessage: 'Connected! Feel free to ask your crop questions.',
      lastMessageTime: now,
      unreadCountForExpert: 1,
      unreadCountForFarmer: 0,
      isExpertOnline: matchedExpert.isOnline,
      isFarmerOnline: true,
    );

    _conversations.insert(0, newConversation);
    _messages[newConvId] = [
      ChatMessage(
        id: 'msg_init_${DateTime.now().millisecondsSinceEpoch}',
        conversationId: newConvId,
        senderId: matchedExpert.id,
        senderName: matchedExpert.name,
        text:
            'Welcome ${_currentUser.name}! You are now connected with ${matchedExpert.name} (${matchedExpert.titleOrCrop}). How can I assist your farm today?',
        timestamp: now,
        status: MessageStatus.delivered,
      ),
    ];

    notifyListeners();

    return ConnectionResult.success(
      expert: matchedExpert,
      conversation: newConversation,
    );
  }

  // --- SENDING MESSAGES ---

  Future<void> sendMessage(String conversationId, String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;

    final convIndex = _conversations.indexWhere((c) => c.id == conversationId);
    final now = DateTime.now();
    final newMsgId = 'msg_${now.millisecondsSinceEpoch}';

    final message = ChatMessage(
      id: newMsgId,
      conversationId: conversationId,
      senderId: _currentUser.id,
      senderName: _currentUser.name,
      text: trimmed,
      timestamp: now,
      status: MessageStatus.sent,
    );

    if (!_messages.containsKey(conversationId)) {
      _messages[conversationId] = [];
    }
    _messages[conversationId]!.add(message);

    if (convIndex != -1) {
      final currentConv = _conversations[convIndex];
      _conversations[convIndex] = currentConv.copyWith(
        lastMessage: trimmed,
        lastMessageTime: now,
        unreadCountForExpert: _currentUser.isFarmer
            ? currentConv.unreadCountForExpert + 1
            : currentConv.unreadCountForExpert,
        unreadCountForFarmer: _currentUser.isExpert
            ? currentConv.unreadCountForFarmer + 1
            : currentConv.unreadCountForFarmer,
      );
    }

    notifyListeners();

    // 1. Send via WebSocket if connected
    if (!isTestEnvironment && _wsService.isConnected) {
      _wsService.sendMessage(message);
    }

    // 2. Also send via REST API if authenticated
    if (!isTestEnvironment && _authToken != null) {
      try {
        await http.post(
          Uri.parse('$apiBaseUrl/conversations/$conversationId/messages'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $_authToken',
          },
          body: jsonEncode({'text': trimmed}),
        );
      } catch (_) {}
    }

    // 3. Fallback simulation if WebSocket is offline
    if (isTestEnvironment || !_wsService.isConnected) {
      Future.delayed(const Duration(milliseconds: 400), () {
        final list = _messages[conversationId];
        if (list != null) {
          final idx = list.indexWhere((m) => m.id == newMsgId);
          if (idx != -1) {
            list[idx] = list[idx].copyWith(status: MessageStatus.delivered);
            notifyListeners();
          }
        }
      });
      _triggerSimulatedReply(conversationId, trimmed);
    }
  }

  void _triggerSimulatedReply(String conversationId, String userQuestion) {
    Future.delayed(const Duration(seconds: 2), () {
      final convIndex = _conversations.indexWhere((c) => c.id == conversationId);
      if (convIndex == -1) return;

      final conv = _conversations[convIndex];
      final now = DateTime.now();

      String replyText;
      String senderId;
      String senderName;

      if (_currentUser.isFarmer) {
        senderId = conv.expertId;
        senderName = conv.expertName;
        replyText = _generateExpertReply(userQuestion);
      } else {
        senderId = conv.farmerId;
        senderName = conv.farmerName;
        replyText = 'Thank you doctor, I will follow these instructions and update you.';
      }

      final replyMsg = ChatMessage(
        id: 'msg_reply_${now.millisecondsSinceEpoch}',
        conversationId: conversationId,
        senderId: senderId,
        senderName: senderName,
        text: replyText,
        timestamp: now,
        status: MessageStatus.delivered,
      );

      _messages[conversationId]?.add(replyMsg);

      _conversations[convIndex] = conv.copyWith(
        lastMessage: replyText,
        lastMessageTime: now,
        unreadCountForFarmer: _currentUser.isFarmer ? 0 : conv.unreadCountForFarmer + 1,
        unreadCountForExpert: _currentUser.isExpert ? 0 : conv.unreadCountForExpert + 1,
      );

      notifyListeners();
    });
  }

  String _generateExpertReply(String query) {
    final lower = query.toLowerCase();
    if (lower.contains('pest') || lower.contains('insect') || lower.contains('bug')) {
      return 'For immediate pest defense, consider Chlorpyrifos 20% EC at 2ml per litre of water. Avoid spraying during midday sun.';
    } else if (lower.contains('water') || lower.contains('irrigation') || lower.contains('rain')) {
      return 'Maintain consistent 40-45% soil moisture. If rain is expected within 24h, suspend irrigation cycles to prevent root rot.';
    } else if (lower.contains('yellow') || lower.contains('leaf') || lower.contains('spot')) {
      return 'Yellowing leaves usually indicate Nitrogen or Zinc deficiency. Please apply recommended micronutrients and monitor for 48 hours.';
    } else if (lower.contains('fertilizer') || lower.contains('urea') || lower.contains('dap')) {
      return 'Apply Urea during early morning hours followed by light watering for optimal nutrient absorption.';
    } else {
      return 'Noted. I have logged this observation on your field chart. Please monitor the crop and feel free to share a photo.';
    }
  }

  void markAsRead(String conversationId) {
    final idx = _conversations.indexWhere((c) => c.id == conversationId);
    if (idx != -1) {
      final conv = _conversations[idx];
      if (_currentUser.isExpert) {
        _conversations[idx] = conv.copyWith(unreadCountForExpert: 0);
      } else {
        _conversations[idx] = conv.copyWith(unreadCountForFarmer: 0);
      }
    }

    final msgs = _messages[conversationId];
    if (msgs != null) {
      for (int i = 0; i < msgs.length; i++) {
        if (msgs[i].senderId != _currentUser.id) {
          msgs[i] = msgs[i].copyWith(status: MessageStatus.read);
        }
      }
    }

    notifyListeners();

    // 1. Notify WebSocket
    if (!isTestEnvironment && _wsService.isConnected) {
      _wsService.sendReadReceipt(
        messageId: msgs?.isNotEmpty == true ? msgs!.last.id : 'all',
        conversationId: conversationId,
      );
    }

    // 2. Notify REST API
    if (!isTestEnvironment && _authToken != null) {
      http.patch(
        Uri.parse('$apiBaseUrl/conversations/$conversationId/read'),
        headers: {'Authorization': 'Bearer $_authToken'},
      ).catchError((_) => http.Response('', 500));
    }
  }

  @override
  void dispose() {
    _wsService.dispose();
    super.dispose();
  }
}
