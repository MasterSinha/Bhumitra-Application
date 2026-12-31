import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'models/conversation.dart';
import 'models/user_profile.dart';
import 'services/chat_connection_service.dart';
import 'services/websocket_chat_service.dart';
import 'widgets/conversation_tile.dart';
import 'widgets/farmer_connect_sheet.dart';
import 'chat_detail_screen.dart';

class FarmerChatView extends StatefulWidget {
  const FarmerChatView({super.key});

  @override
  State<FarmerChatView> createState() => _FarmerChatViewState();
}

class _FarmerChatViewState extends State<FarmerChatView> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedTab = 'All'; // All, Unread

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openConnectSheet(BuildContext context) {
    FarmerConnectSheet.show(
      context,
      onConnected: (newConv) {
        setState(() {});
      },
    );
  }

  Widget _buildWsBadge(WebSocketConnectionState state) {
    Color color;
    String label;
    switch (state) {
      case WebSocketConnectionState.connected:
        color = const Color(0xFF10B981);
        label = 'WS Live';
        break;
      case WebSocketConnectionState.connecting:
      case WebSocketConnectionState.reconnecting:
        color = const Color(0xFFF59E0B);
        label = 'Syncing';
        break;
      case WebSocketConnectionState.disconnected:
      case WebSocketConnectionState.error:
        color = const Color(0xFF9CA3AF);
        label = 'Offline';
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.35), width: 0.8),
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
              fontSize: 10,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = ChatConnectionService();

    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final allConversations = service.getConversationsForCurrentUser();
        final filteredConversations = allConversations.where((c) {
          if (_selectedTab == 'Unread' && c.unreadCountForFarmer == 0) return false;
          final query = _searchQuery.toLowerCase();
          return c.expertName.toLowerCase().contains(query) ||
              c.expertTitle.toLowerCase().contains(query) ||
              c.lastMessage.toLowerCase().contains(query);
        }).toList();

        return Column(
          children: [
            // Header and Connect Action Section
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Expert Advisory',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF001F3F),
                        ),
                      ),
                      Row(
                        children: [
                          _buildWsBadge(service.wsState),
                          const SizedBox(width: 8),
                          ElevatedButton.icon(
                            onPressed: () => _openConnectSheet(context),
                            icon: const Icon(LucideIcons.userPlus, size: 15),
                            label: const Text('CONNECT CODE', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF001F3F),
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
                              elevation: 0,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Connect Invitation Card Banner
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF0F5FA),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFD4E3F3)),
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF001F3F),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(LucideIcons.shieldCheck, color: Colors.greenAccent, size: 20),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Have an Expert Code?',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: Color(0xFF001F3F),
                                ),
                              ),
                              Text(
                                'Enter an agronomist\'s code to link your field diagnostics.',
                                style: TextStyle(color: Colors.grey[700], fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                        TextButton(
                          onPressed: () => _openConnectSheet(context),
                          child: const Text(
                            'ENTER',
                            style: TextStyle(
                              color: Color(0xFF001F3F),
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Search Field
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFEEEEEE)),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x05000000),
                          blurRadius: 8,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: TextField(
                      controller: _searchController,
                      onChanged: (val) => setState(() => _searchQuery = val),
                      decoration: InputDecoration(
                        hintText: 'Search connected experts or advice...',
                        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
                        prefixIcon: Icon(LucideIcons.search, color: Colors.grey[400], size: 18),
                        suffixIcon: _searchQuery.isNotEmpty
                            ? IconButton(
                                icon: const Icon(LucideIcons.x, size: 16),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _searchQuery = '');
                                },
                              )
                            : null,
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Filter Chips (All | Unread)
            Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _buildFilterChip('All'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Unread'),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),

            // Online Experts Quick Bar
            if (allConversations.isNotEmpty) ...[
              const SizedBox(height: 8),
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: allConversations.length,
                  itemBuilder: (context, index) {
                    final conv = allConversations[index];
                    return _buildExpertAvatarBubble(context, conv, service);
                  },
                ),
              ),
              const Divider(height: 16, thickness: 1, indent: 20, endIndent: 20, color: Color(0xFFEEEEEE)),
            ],

            // 1-on-1 Direct Advisory Chat List
            Expanded(
              child: filteredConversations.isEmpty
                  ? _buildEmptyState(context)
                  : ListView.builder(
                      padding: const EdgeInsets.only(bottom: 24),
                      itemCount: filteredConversations.length,
                      itemBuilder: (context, index) {
                        final conv = filteredConversations[index];
                        return ConversationTile(
                          conversation: conv,
                          currentRole: UserRole.farmer,
                          onTap: () {
                            service.markAsRead(conv.id);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ChatDetailScreen(
                                  conversationId: conv.id,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildFilterChip(String title) {
    final isSelected = _selectedTab == title;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = title),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF001F3F) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : const Color(0xFF001F3F),
          ),
        ),
      ),
    );
  }

  Widget _buildExpertAvatarBubble(BuildContext context, Conversation conv, ChatConnectionService service) {
    return GestureDetector(
      onTap: () {
        service.markAsRead(conv.id);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ChatDetailScreen(conversationId: conv.id),
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: const Color(0xFF001F3F), width: 1.5),
                    color: const Color(0xFFF0F4F8),
                  ),
                  child: Center(
                    child: Text(
                      conv.expertName.isNotEmpty ? conv.expertName[0] : 'E',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF001F3F),
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                if (conv.isExpertOnline)
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.green,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            SizedBox(
              width: 68,
              child: Text(
                conv.expertName.split(' ').first,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFF001F3F)),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4F8),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFD4E3F3)),
              ),
              child: const Icon(LucideIcons.userCheck, size: 36, color: Color(0xFF001F3F)),
            ),
            const SizedBox(height: 16),
            const Text(
              'No Connected Experts Yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF001F3F),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Enter an agronomist\'s connection code (e.g. BHUMI-AMIT-9921) to start direct 1-on-1 consultations.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _openConnectSheet(context),
              icon: const Icon(LucideIcons.userPlus, size: 16),
              label: const Text('ENTER EXPERT CODE'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF001F3F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
