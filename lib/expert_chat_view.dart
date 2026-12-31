import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:share_plus/share_plus.dart';
import 'models/conversation.dart';
import 'models/user_profile.dart';
import 'services/chat_connection_service.dart';
import 'services/websocket_chat_service.dart';
import 'widgets/conversation_tile.dart';
import 'chat_detail_screen.dart';
import 'group_chat_detail_screen.dart';

class ExpertChatView extends StatefulWidget {
  const ExpertChatView({super.key});

  @override
  State<ExpertChatView> createState() => _ExpertChatViewState();
}

class _ExpertChatViewState extends State<ExpertChatView> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String _selectedTab = 'All'; // All, Direct, Groups, Unread

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _copyCode(BuildContext context, String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            const Icon(LucideIcons.checkCheck, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Text('Connection code "$code" copied to clipboard!'),
          ],
        ),
        backgroundColor: const Color(0xFF001F3F),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _shareCode(String code, String expertName) {
    SharePlus.instance.share(
      ShareParams(
        text: 'Connect with $expertName on Bhumitra for precision crop advisory and field maintenance. Use Expert Connection Code: $code',
        subject: 'Bhumitra Expert Connection Code: $code',
      ),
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
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3.5),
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
        final code = service.getExpertConnectionCode();
        final expertName = service.currentUser.name;
        final allConversations = service.getConversationsForCurrentUser();

        return Column(
          children: [
            // Top Section
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Chats',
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
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8F0FE),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFD4E3F3)),
                            ),
                            child: Text(
                              '${allConversations.length} Active Chats',
                              style: const TextStyle(
                                color: Color(0xFF001F3F),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Connection Code Quick Bar
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF001F3F),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(LucideIcons.shieldCheck, color: Colors.greenAccent, size: 18),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'YOUR CODE',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 9,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.8,
                              ),
                            ),
                            Text(
                              code,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                fontFamily: 'monospace',
                                letterSpacing: 1.0,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(),
                        IconButton(
                          icon: const Icon(LucideIcons.copy, color: Colors.white, size: 16),
                          tooltip: 'Copy Code',
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                          onPressed: () => _copyCode(context, code),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(LucideIcons.share2, color: Colors.white, size: 16),
                          tooltip: 'Share Code',
                          constraints: const BoxConstraints(),
                          padding: const EdgeInsets.all(6),
                          onPressed: () => _shareCode(code, expertName),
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
                        hintText: 'Search chats, farmers or groups...',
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

            // WhatsApp Style Filter Chips
            Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  _buildFilterChip('All'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Direct 👤'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Groups 👥'),
                  const SizedBox(width: 8),
                  _buildFilterChip('Unread'),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Divider(height: 1, color: Color(0xFFEEEEEE)),

            // Unified WhatsApp List
            Expanded(
              child: _buildWhatsAppUnifiedList(context, allConversations, service, code, expertName),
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

  Widget _buildWhatsAppUnifiedList(
    BuildContext context,
    List<Conversation> directConvs,
    ChatConnectionService service,
    String code,
    String expertName,
  ) {
    final query = _searchQuery.toLowerCase();

    final filteredDirect = directConvs.where((c) {
      if (_selectedTab == 'Groups 👥') return false;
      if (_selectedTab == 'Unread' && c.unreadCountForExpert == 0) return false;
      return c.farmerName.toLowerCase().contains(query) ||
          c.farmerCrop.toLowerCase().contains(query) ||
          c.lastMessage.toLowerCase().contains(query);
    }).toList();

    final filteredGroups = predefinedGroupChannels.where((g) {
      if (_selectedTab == 'Direct 👤') return false;
      return g.title.toLowerCase().contains(query) ||
          g.subtitle.toLowerCase().contains(query);
    }).toList();

    if (filteredDirect.isEmpty && filteredGroups.isEmpty) {
      return _buildEmptyState(context, code, expertName);
    }

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        // SHOW GROUPS IN MAIN LIST IF "All" OR "Groups"
        if (_selectedTab == 'All' || _selectedTab == 'Groups 👥')
          ...filteredGroups.map((group) => _buildWhatsAppGroupTile(context, group)),

        // SHOW DIRECT CHATS IF "All", "Direct", OR "Unread"
        if (_selectedTab == 'All' || _selectedTab == 'Direct 👤' || _selectedTab == 'Unread')
          ...filteredDirect.map(
            (conv) => ConversationTile(
              conversation: conv,
              currentRole: UserRole.expert,
              onTap: () {
                service.markAsRead(conv.id);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ChatDetailScreen(conversationId: conv.id),
                  ),
                );
              },
            ),
          ),
      ],
    );
  }

  Widget _buildWhatsAppGroupTile(BuildContext context, GroupChannelModel group) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => GroupChatDetailScreen(group: group),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFFF1F5F9))),
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: group.themeColor.withAlpha(20),
                shape: BoxShape.circle,
                border: Border.all(color: group.themeColor.withAlpha(50)),
              ),
              child: Center(
                child: Icon(group.icon, color: group.themeColor, size: 24),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          group.title,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF001F3F),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Text(
                        '10:21 AM',
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                        margin: const EdgeInsets.only(right: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text('GROUP', style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                      ),
                      Expanded(
                        child: Text(
                          '${group.memberCount} • ${group.subtitle}',
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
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
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, String code, String expertName) {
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
              child: const Icon(LucideIcons.users, size: 36, color: Color(0xFF001F3F)),
            ),
            const SizedBox(height: 16),
            const Text(
              'No Farmer Connections Yet',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF001F3F),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Share your code "$code" with farmers so they can consult you for soil, pest, and harvest management.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600], fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => _shareCode(code, expertName),
              icon: const Icon(LucideIcons.share2, size: 16),
              label: const Text('SHARE CONNECTION CODE'),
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
