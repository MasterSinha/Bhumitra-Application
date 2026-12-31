import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../models/conversation.dart';
import '../models/user_profile.dart';

class ConversationTile extends StatelessWidget {
  final Conversation conversation;
  final UserRole currentRole;
  final VoidCallback onTap;

  const ConversationTile({
    super.key,
    required this.conversation,
    required this.currentRole,
    required this.onTap,
  });

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final difference = now.difference(time);

    if (difference.inDays == 0) {
      final hour = time.hour > 12 ? time.hour - 12 : (time.hour == 0 ? 12 : time.hour);
      final minute = time.minute.toString().padLeft(2, '0');
      final period = time.hour >= 12 ? 'PM' : 'AM';
      return '$hour:$minute $period';
    } else if (difference.inDays == 1) {
      return 'Yesterday';
    } else {
      return '${time.day}/${time.month}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final participantName = conversation.getOtherParticipantName(currentRole);
    final participantSubtitle = conversation.getOtherParticipantSubtitle(currentRole);
    final isOnline = conversation.isOtherParticipantOnline(currentRole);
    final unreadCount = conversation.getUnreadCount(currentRole);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: unreadCount > 0 ? const Color(0xFFF0F5FA) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: unreadCount > 0 ? const Color(0xFFD4E3F3) : const Color(0xFFEEEEEE),
        ),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        leading: Stack(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4F8),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFE0E0E0)),
              ),
              child: Center(
                child: Text(
                  participantName.isNotEmpty ? participantName[0].toUpperCase() : '?',
                  style: const TextStyle(
                    color: Color(0xFF001F3F),
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            if (isOnline)
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 13,
                  height: 13,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                ),
              ),
          ],
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                participantName,
                style: TextStyle(
                  fontWeight: unreadCount > 0 ? FontWeight.bold : FontWeight.w600,
                  fontSize: 15,
                  color: const Color(0xFF001F3F),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              _formatTime(conversation.lastMessageTime),
              style: TextStyle(
                fontSize: 11,
                fontWeight: unreadCount > 0 ? FontWeight.bold : FontWeight.normal,
                color: unreadCount > 0 ? const Color(0xFF001F3F) : Colors.grey[500],
              ),
            ),
          ],
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text(
              participantSubtitle,
              style: TextStyle(
                fontSize: 11,
                color: Colors.blueGrey[400],
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                Expanded(
                  child: Text(
                    conversation.lastMessage,
                    style: TextStyle(
                      fontSize: 13,
                      color: unreadCount > 0 ? const Color(0xFF001F3F) : Colors.grey[600],
                      fontWeight: unreadCount > 0 ? FontWeight.w600 : FontWeight.normal,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (unreadCount > 0)
                  Container(
                    margin: const EdgeInsets.only(left: 8),
                    padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFF001F3F),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$unreadCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
        trailing: const Icon(LucideIcons.chevronRight, size: 16, color: Colors.grey),
      ),
    );
  }
}
