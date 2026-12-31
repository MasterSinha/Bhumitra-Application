import 'dart:async';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'models/chat_message.dart';
import 'models/conversation.dart';
import 'models/user_profile.dart';
import 'services/chat_connection_service.dart';
import 'services/websocket_chat_service.dart';

class ChatDetailScreen extends StatefulWidget {
  final String? conversationId;
  final String? name; // For backwards compatibility
  final bool isOnline;

  const ChatDetailScreen({
    super.key,
    this.conversationId,
    this.name,
    this.isOnline = true,
  });

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  Timer? _typingDebounce;
  bool _isTypingLocally = false;
  bool _isSending = false;

  @override
  void initState() {
    super.initState();
    _setupTypingListener();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.conversationId != null) {
        ChatConnectionService().markAsRead(widget.conversationId!);
      }
    });
  }

  void _setupTypingListener() {
    _messageController.addListener(() {
      final text = _messageController.text;
      final convId = widget.conversationId;
      if (convId == null) return;

      if (text.isNotEmpty && !_isTypingLocally) {
        _isTypingLocally = true;
        ChatConnectionService().sendTypingIndicator(convId, true);
      }

      _typingDebounce?.cancel();
      _typingDebounce = Timer(const Duration(milliseconds: 1400), () {
        if (_isTypingLocally) {
          _isTypingLocally = false;
          ChatConnectionService().sendTypingIndicator(convId, false);
        }
      });
    });
  }

  @override
  void dispose() {
    _typingDebounce?.cancel();
    if (_isTypingLocally && widget.conversationId != null) {
      ChatConnectionService().sendTypingIndicator(widget.conversationId!, false);
    }
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 80,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _handleSend(ChatConnectionService service, String convId) async {
    final text = _messageController.text.trim();
    if (text.isEmpty || _isSending) return;

    _typingDebounce?.cancel();
    if (_isTypingLocally) {
      _isTypingLocally = false;
      service.sendTypingIndicator(convId, false);
    }

    _messageController.clear();
    setState(() => _isSending = true);

    await service.sendMessage(convId, text);

    if (mounted) {
      setState(() => _isSending = false);
      Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
    }
  }

  String _formatTime(DateTime time) {
    final hour = time.hour > 12 ? time.hour - 12 : (time.hour == 0 ? 12 : time.hour);
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $period';
  }

  Widget _buildStatusIndicator(MessageStatus status) {
    switch (status) {
      case MessageStatus.sending:
        return const SizedBox(
          width: 10,
          height: 10,
          child: CircularProgressIndicator(strokeWidth: 1.5, color: Colors.white70),
        );
      case MessageStatus.sent:
        return const Icon(LucideIcons.check, size: 12, color: Colors.white70);
      case MessageStatus.delivered:
        return const Icon(LucideIcons.checkCheck, size: 12, color: Colors.white70);
      case MessageStatus.read:
        return const Icon(LucideIcons.checkCheck, size: 12, color: Colors.cyanAccent);
    }
  }

  Widget _buildWsStatusBadge(ChatConnectionService service) {
    final state = service.wsState;
    Color color = const Color(0xFFEF4444);
    String label = 'Offline';
    switch (state) {
      case WebSocketConnectionState.connected:
        color = const Color(0xFF10B981);
        label = 'WS Live';
        break;
      case WebSocketConnectionState.connecting:
      case WebSocketConnectionState.reconnecting:
        color = const Color(0xFFF59E0B);
        label = 'Connecting';
        break;
      case WebSocketConnectionState.disconnected:
      case WebSocketConnectionState.error:
        color = const Color(0xFFEF4444);
        label = 'Offline';
        break;
    }

    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () => _showWebSocketConfigSheet(service),
      child: Container(
        margin: const EdgeInsets.only(right: 4),
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.4), width: 0.8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showWebSocketConfigSheet(ChatConnectionService service) {
    final urlController = TextEditingController(text: service.wsServerUrl);

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(LucideIcons.radio, size: 20, color: Color(0xFF001F3F)),
                      SizedBox(width: 8),
                      Text(
                        'WebSocket Live Status',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF001F3F),
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(LucideIcons.x, size: 18),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    _buildInfoRow('Connection State', service.wsState.name.toUpperCase()),
                    const Divider(height: 16),
                    _buildInfoRow('Server URL', service.wsServerUrl),
                    const Divider(height: 16),
                    _buildInfoRow(
                      'Live Features',
                      'Instant Chat • Typing Radar • Delivery Receipts • Presence',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Custom WebSocket URL (e.g. FastAPI backend)',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueGrey),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: urlController,
                decoration: InputDecoration(
                  hintText: 'ws://10.0.2.2:8000/ws/chat',
                  contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        service.connectToWebSocketUrl(service.wsServerUrl);
                        Navigator.pop(ctx);
                      },
                      child: const Text('Reconnect'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF001F3F),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        final newUrl = urlController.text.trim();
                        if (newUrl.isNotEmpty) {
                          service.connectToWebSocketUrl(newUrl);
                        }
                        Navigator.pop(ctx);
                      },
                      child: const Text('Save & Connect'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = ChatConnectionService();

    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        // Resolve conversation
        Conversation? conversation;
        if (widget.conversationId != null) {
          conversation = service.getConversationById(widget.conversationId!);
        }

        final currentRole = service.currentUser.role;
        final title = conversation != null
            ? conversation.getOtherParticipantName(currentRole)
            : (widget.name ?? 'Consultation');
        final subtitle = conversation != null
            ? conversation.getOtherParticipantSubtitle(currentRole)
            : (service.currentUser.isFarmer ? 'Agronomist Advisory' : 'Farmer Inquiries');
        final isOnline = conversation != null
            ? conversation.isOtherParticipantOnline(currentRole)
            : widget.isOnline;

        final convId = conversation?.id ?? widget.conversationId ?? 'default_conv';
        final messages = service.getMessages(convId);
        final typingUserName = service.getTypingUser(convId);

        return Scaffold(
          backgroundColor: const Color(0xFFF8F9FA),
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0.5,
            leading: IconButton(
              icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF001F3F)),
              onPressed: () => Navigator.pop(context),
            ),
            titleSpacing: 0,
            title: Row(
              children: [
                Stack(
                  children: [
                    CircleAvatar(
                      radius: 19,
                      backgroundColor: const Color(0xFFF0F4F8),
                      child: Text(
                        title.isNotEmpty ? title[0].toUpperCase() : '?',
                        style: const TextStyle(
                          color: Color(0xFF001F3F),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    if (isOnline)
                      Positioned(
                        right: 0,
                        bottom: 0,
                        child: Container(
                          width: 11,
                          height: 11,
                          decoration: BoxDecoration(
                            color: Colors.green,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: Color(0xFF001F3F),
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Row(
                        children: [
                          if (isOnline) ...[
                            Container(
                              width: 6,
                              height: 6,
                              decoration: const BoxDecoration(
                                color: Colors.green,
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 4),
                            const Text(
                              'Online • ',
                              style: TextStyle(color: Colors.green, fontSize: 11, fontWeight: FontWeight.w600),
                            ),
                          ],
                          Flexible(
                            child: Text(
                              subtitle,
                              style: TextStyle(color: Colors.grey[600], fontSize: 11),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            actions: [
              _buildWsStatusBadge(service),
              IconButton(
                icon: const Icon(LucideIcons.phone, color: Color(0xFF001F3F), size: 19),
                tooltip: 'Voice Call',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Starting voice consultation with $title...'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
              IconButton(
                icon: const Icon(LucideIcons.video, color: Color(0xFF001F3F), size: 19),
                tooltip: 'Video Inspection',
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Initiating video crop diagnostic with $title...'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ],
          ),
          body: Column(
            children: [
              // Chat Security Notice Banner
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                color: const Color(0xFFF0F5FA),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(LucideIcons.radio, size: 13, color: Color(0xFF10B981)),
                    const SizedBox(width: 6),
                    Text(
                      'Real-Time WebSocket Sync • Private End-to-End Advisory',
                      style: TextStyle(fontSize: 11, color: Colors.blueGrey[700], fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),

              // Message List / Empty State
              Expanded(
                child: messages.isEmpty
                    ? _buildEmptyConversationView(title, service.currentUser)
                    : ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        itemCount: messages.length,
                        itemBuilder: (context, index) {
                          final msg = messages[index];
                          final isMe = msg.senderId == service.currentUser.id;
                          return _buildMessageBubble(msg, isMe);
                        },
                      ),
              ),

              // Real-Time Typing Radar Indicator
              if (typingUserName != null)
                Padding(
                  padding: const EdgeInsets.only(left: 18, bottom: 8),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                        boxShadow: const [
                          BoxShadow(color: Color(0x06000000), blurRadius: 4, offset: Offset(0, 2)),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 10,
                            height: 10,
                            child: CircularProgressIndicator(strokeWidth: 1.5, color: Color(0xFF10B981)),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '$typingUserName is typing...',
                            style: TextStyle(
                              fontSize: 11,
                              fontStyle: FontStyle.italic,
                              color: Colors.blueGrey[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              // Input Area
              _buildInputArea(service, convId),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmptyConversationView(String participantName, UserProfile currentUser) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4F8),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFD4E3F3)),
              ),
              child: const Icon(LucideIcons.messageSquare, size: 30, color: Color(0xFF001F3F)),
            ),
            const SizedBox(height: 16),
            Text(
              'Start your consultation with $participantName',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF001F3F),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              currentUser.isFarmer
                  ? 'Ask about fertilizer dosage, pest issues, weather protection, or upload leaf symptoms.'
                  : 'You are now connected. You can prescribe nutrient schedules or request plant imagery.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 24),

            // Quick Prompt Starter Chips
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                _buildPromptChip('Hello Doctor, need advice on irrigation'),
                _buildPromptChip('How much Urea per acre is safe?'),
                _buildPromptChip('Observed pest attack on leaves'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPromptChip(String prompt) {
    return ActionChip(
      label: Text(prompt, style: const TextStyle(fontSize: 11, color: Color(0xFF001F3F))),
      backgroundColor: Colors.white,
      side: const BorderSide(color: Color(0xFFE2E8F0)),
      onPressed: () {
        _messageController.text = prompt;
      },
    );
  }

  Widget _buildMessageBubble(ChatMessage msg, bool isMe) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),
        padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
        decoration: BoxDecoration(
          color: isMe ? const Color(0xFF001F3F) : Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isMe ? 16 : 4),
            bottomRight: Radius.circular(isMe ? 4 : 16),
          ),
          border: isMe ? null : Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x06000000),
              blurRadius: 5,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            if (!isMe) ...[
              Text(
                msg.senderName,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2E7D32),
                ),
              ),
              const SizedBox(height: 3),
            ],
            Text(
              msg.text,
              style: TextStyle(
                color: isMe ? Colors.white : const Color(0xFF1F2937),
                fontSize: 14,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _formatTime(msg.timestamp),
                  style: TextStyle(
                    fontSize: 10,
                    color: isMe ? Colors.white60 : Colors.grey[500],
                  ),
                ),
                if (isMe) ...[
                  const SizedBox(width: 4),
                  _buildStatusIndicator(msg.status),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputArea(ChatConnectionService service, String convId) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
        boxShadow: [
          BoxShadow(
            color: Color(0x06000000),
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Row(
          children: [
            // Attach / Camera button
            IconButton(
              icon: const Icon(LucideIcons.camera, color: Colors.grey, size: 20),
              tooltip: 'Attach Crop Photo',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Photo attachment simulated for crop diagnostic.'),
                    duration: Duration(seconds: 1),
                  ),
                );
              },
            ),
            Expanded(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8F9FA),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: TextField(
                  controller: _messageController,
                  textCapitalization: TextCapitalization.sentences,
                  style: const TextStyle(fontSize: 14),
                  decoration: const InputDecoration(
                    hintText: 'Type your message or query...',
                    hintStyle: TextStyle(color: Colors.grey, fontSize: 13),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 11),
                  ),
                  onSubmitted: (_) => _handleSend(service, convId),
                ),
              ),
            ),
            const SizedBox(width: 10),
            GestureDetector(
              onTap: () => _handleSend(service, convId),
              child: Container(
                width: 44,
                height: 44,
                decoration: const BoxDecoration(
                  color: Color(0xFF001F3F),
                  shape: BoxShape.circle,
                ),
                child: _isSending
                    ? const Center(
                        child: SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        ),
                      )
                    : const Icon(LucideIcons.send, color: Colors.white, size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
