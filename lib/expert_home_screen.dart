import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'expert_tasks_view.dart';
import 'expert_chat_view.dart';
import 'expert_profile_view.dart';
import 'farmer_market_view.dart';
import 'widgets/expert_connection_card.dart';
import 'widgets/notifications_sheet.dart';
import 'services/chat_connection_service.dart';
import 'chat_detail_screen.dart';

class ExpertHomeScreen extends StatefulWidget {
  const ExpertHomeScreen({super.key});

  @override
  State<ExpertHomeScreen> createState() => _ExpertHomeScreenState();
}

class _ExpertHomeScreenState extends State<ExpertHomeScreen> {
  int _selectedIndex = 0;
  
  final Map<int, Widget> _pageCache = {};

  void _onItemTapped(int index) {
    if (_selectedIndex != index) {
      setState(() => _selectedIndex = index);
    }
  }

  Widget _getPage(int index) {
    if (_pageCache.containsKey(index)) {
      return _pageCache[index]!;
    }

    Widget page;
    switch (index) {
      case 0:
        page = _ExpertDashboardView(
          onOpenTasks: () => _onItemTapped(1),
          onOpenChat: () => _onItemTapped(3),
        );
        break;
      case 1:
        page = const ExpertTasksView();
        break;
      case 2:
        page = const FarmerMarketView();
        break;
      case 3:
        page = const ExpertChatView();
        break;
      case 4:
        page = const ExpertProfileView();
        break;
      default:
        page = _ExpertDashboardView(
          onOpenTasks: () => _onItemTapped(1),
          onOpenChat: () => _onItemTapped(3),
        );
    }
    
    _pageCache[index] = page;
    return page;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF001F3F)),
          onPressed: () {
            if (Navigator.canPop(context)) {
              Navigator.pop(context);
            }
          },
        ),
        title: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                shape: BoxShape.circle,
              ),
              child: const Icon(LucideIcons.sprout, color: Colors.green, size: 20),
            ),
            const SizedBox(width: 8),
            const Text(
              'BHUMITRA',
              style: TextStyle(
                color: Color(0xFF001F3F),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.bell, color: Colors.black87, size: 20),
            onPressed: () => DemoNotificationsSheet.show(context),
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: GestureDetector(
              onTap: () => _onItemTapped(4),
              child: const CircleAvatar(
                radius: 16,
                backgroundColor: Color(0xFFE8F0FE),
                child: Icon(LucideIcons.user, color: Color(0xFF001F3F), size: 18),
              ),
            ),
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: List.generate(
          5,
          (i) => _pageCache.containsKey(i) || _selectedIndex == i
              ? _getPage(i)
              : const SizedBox.shrink(),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF001F3F),
        unselectedItemColor: Colors.grey[500],
        showSelectedLabels: true,
        showUnselectedLabels: true,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.home, size: 20),
            activeIcon: Icon(LucideIcons.home, size: 22),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.clipboardList, size: 20),
            activeIcon: Icon(LucideIcons.clipboardList, size: 22),
            label: 'Tasks',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.shoppingBag, size: 20),
            activeIcon: Icon(LucideIcons.shoppingBag, size: 22),
            label: 'Market',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.messageSquare, size: 20),
            activeIcon: Icon(LucideIcons.messageSquare, size: 22),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.user, size: 20),
            activeIcon: Icon(LucideIcons.user, size: 22),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _ExpertDashboardView extends StatelessWidget {
  final VoidCallback onOpenTasks;
  final VoidCallback onOpenChat;
  const _ExpertDashboardView({required this.onOpenTasks, required this.onOpenChat});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Dedicated Expert Connection Section
          ExpertConnectionCard(onOpenFarmersList: onOpenChat),
          const SizedBox(height: 20),

          // 2. Connected Farmers Horizontal Preview
          _buildSectionHeader('Connected Farmers', onAction: onOpenChat),
          const SizedBox(height: 14),
          _FarmerHorizontalList(onSelect: onOpenChat),
          const SizedBox(height: 32),
          _buildSectionHeader('Pending Reports', onAction: onOpenTasks),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: onOpenTasks,
            behavior: HitTestBehavior.opaque,
            child: const _PendingReportItem(
              icon: '! ',
              title: 'Soil Analysis Required: Sector B-12',
              desc: 'Low nitrogen levels detected in sensor array. Farmer awaiting recommendation.',
              time: '2h ago',
              isAlert: true,
            ),
          ),
          GestureDetector(
            onTap: onOpenTasks,
            behavior: HitTestBehavior.opaque,
            child: const _PendingReportItem(
              icon: '📄',
              title: 'Monthly Yield Forecast (May)',
              desc: 'Aggregate report for all 15 assigned farmers needs final sign-off.',
              time: 'Yesterday',
            ),
          ),
          const SizedBox(height: 32),
          _buildSectionHeader('Visit Schedule'),
          const SizedBox(height: 16),
          const _VisitScheduleCard(),
          const SizedBox(height: 32),
          const _ExpertStatCard(label: 'RESOLVED ISSUES', value: '42', trend: '+12%', trendColor: Colors.green),
          const _ExpertStatCard(label: 'AVG. RESPONSE TIME', value: '1.4h', trend: '-0.2h', trendColor: Colors.red),
          const _ExpertStatCard(label: 'FARMER TRUST SCORE', value: '98%', trend: 'Stable', trendColor: Colors.grey),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {VoidCallback? onAction}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
          ),
          if (onAction != null)
            GestureDetector(
              onTap: onAction,
              behavior: HitTestBehavior.opaque,
              child: const Text('View All', style: TextStyle(color: Colors.grey, fontSize: 12)),
            )
          else
            const Text('View All', style: TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}

class _FarmerHorizontalList extends StatelessWidget {
  final VoidCallback onSelect;
  const _FarmerHorizontalList({required this.onSelect});

  @override
  Widget build(BuildContext context) {
    final service = ChatConnectionService();
    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final convs = service.getConversationsForCurrentUser();
        if (convs.isEmpty) {
          return const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text('No connected farmers yet. Share your code above!'),
          );
        }
        return SizedBox(
          height: 180,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: convs.length,
            itemBuilder: (context, index) {
              final conv = convs[index];
              return _FarmerCard(
                name: conv.farmerName,
                sub: conv.farmerCrop,
                status: conv.unreadCountForExpert > 0
                    ? 'NEW MSG'
                    : (conv.isFarmerOnline ? 'ONLINE' : 'ACTIVE'),
                statusColor: conv.unreadCountForExpert > 0 ? Colors.orange : Colors.green,
                onTap: () {
                  service.markAsRead(conv.id);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChatDetailScreen(conversationId: conv.id),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

class _FarmerCard extends StatelessWidget {
  final String name;
  final String sub;
  final String status;
  final Color statusColor;
  final VoidCallback onTap;

  const _FarmerCard({
    required this.name,
    required this.sub,
    required this.status,
    required this.statusColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 150,
        margin: const EdgeInsets.symmetric(horizontal: 8),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFF1F1F1)),
        ),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFF8F9FA),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(LucideIcons.user, color: Colors.grey, size: 32),
            ),
            const SizedBox(height: 12),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
            Text(sub, style: const TextStyle(color: Colors.grey, fontSize: 10), maxLines: 1, overflow: TextOverflow.ellipsis),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withAlpha(20),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                status,
                style: TextStyle(color: statusColor, fontSize: 9, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PendingReportItem extends StatelessWidget {
  final String icon;
  final String title;
  final String desc;
  final String time;
  final bool isAlert;

  const _PendingReportItem({required this.icon, required this.title, required this.desc, required this.time, this.isAlert = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFF1F1F1)),
          boxShadow: [
            if (isAlert)
              const BoxShadow(color: Color(0x05000000), blurRadius: 10, offset: Offset(0, 4)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(icon, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  const SizedBox(height: 4),
                  Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 12, height: 1.4)),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(time, style: const TextStyle(color: Colors.grey, fontSize: 10)),
          ],
        ),
      ),
    );
  }
}

class _VisitScheduleCard extends StatelessWidget {
  const _VisitScheduleCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFF1F1F1)),
        ),
        child: const Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Row(
                children: [
                  Text('OCT 2023', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                  Spacer(),
                  Icon(LucideIcons.chevronLeft, size: 18, color: Colors.grey),
                  SizedBox(width: 16),
                  Icon(LucideIcons.chevronRight, size: 18, color: Colors.grey),
                ],
              ),
            ),
            Divider(height: 1),
            _VisitItem(day: '12', dayName: 'MON', title: 'On-site: Jensen Farm', desc: 'Equipment calibration & soil sampling.', time: '09:00 AM'),
            _VisitItem(day: '14', dayName: 'WED', title: 'Virtual Consultation: Chen', desc: 'Pest control strategy review.', time: '02:30 PM'),
            _VisitItem(day: '16', dayName: 'FRI', title: 'Workshop: Irrigation Hub', desc: 'Community tech training.', time: 'Community Hall'),
            Divider(height: 1),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.0),
              child: Text('Add New Visit', style: TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}

class _VisitItem extends StatelessWidget {
  final String day;
  final String dayName;
  final String title;
  final String desc;
  final String time;

  const _VisitItem({required this.day, required this.dayName, required this.title, required this.desc, required this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Text(dayName, style: const TextStyle(color: Colors.grey, fontSize: 10, fontWeight: FontWeight.bold)),
              Text(day, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
            ],
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Icon(time.contains(':') ? LucideIcons.clock : LucideIcons.mapPin, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(time, style: const TextStyle(color: Colors.grey, fontSize: 11)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpertStatCard extends StatelessWidget {
  final String label;
  final String value;
  final String trend;
  final Color trendColor;

  const _ExpertStatCard({required this.label, required this.value, required this.trend, required this.trendColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFF1F1F1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                Text(trend, style: TextStyle(color: trendColor, fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
