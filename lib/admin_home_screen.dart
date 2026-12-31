import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'expert_chat_view.dart';
import 'dynamic_profile_view.dart';
import 'widgets/notifications_sheet.dart';
import 'admin_regional_directory.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({super.key});

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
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
        page = const BhumitraEcosystemGatewayView();
        break;
      case 1:
        page = const AdminRegionalOverviewScreen();
        break;
      case 2:
        page = const _AdminDashboardAnalyticsView();
        break;
      case 3:
        page = const ExpertChatView();
        break;
      case 4:
        page = const DynamicProfileView();
        break;
      default:
        page = const BhumitraEcosystemGatewayView();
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
        leading: const Icon(LucideIcons.menu, color: Color(0xFF001F3F)),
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
                fontSize: 16,
              ),
            ),
            const Spacer(),
            const Text(
              'Ecosystem Access',
              style: TextStyle(color: Colors.black87, fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                icon: const Icon(LucideIcons.bell, color: Colors.black87, size: 20),
                onPressed: () => DemoNotificationsSheet.show(context),
              ),
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                ),
              ),
            ],
          ),
          const SizedBox(width: 8),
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
            icon: Icon(LucideIcons.layoutGrid, size: 20),
            activeIcon: Icon(LucideIcons.layoutGrid, size: 22),
            label: 'Gateway',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.mapPin, size: 20),
            activeIcon: Icon(LucideIcons.mapPin, size: 22),
            label: 'Regions',
          ),
          BottomNavigationBarItem(
            icon: Icon(LucideIcons.barChart2, size: 20),
            activeIcon: Icon(LucideIcons.barChart2, size: 22),
            label: 'Analytics',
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

class _AdminDashboardAnalyticsView extends StatelessWidget {
  const _AdminDashboardAnalyticsView();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Column(
        children: [
          const _AdminMetricCard(icon: LucideIcons.users, label: 'Total Farmers', value: '14,208', trend: '+12%', trendUp: true),
          const _AdminMetricCard(icon: LucideIcons.userCheck, label: 'Total Experts', value: '842', trend: 'Steady', trendUp: null),
          const _AdminMetricCard(icon: LucideIcons.wallet, label: 'Revenue', value: '\$248.5k', trend: '+8.4%', trendUp: true),
          const _AdminMetricCard(icon: LucideIcons.shoppingCart, label: 'Orders', value: '3,104', trend: '-2.7%', trendUp: false),
          const _MarketplaceAnalyticsCard(),
          const _RecentLogsCard(),
          const _PendingVerificationsCard(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _AdminMetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String trend;
  final bool? trendUp;

  const _AdminMetricCard({required this.icon, required this.label, required this.value, required this.trend, required this.trendUp});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFEEEEEE)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Icon(icon, color: Colors.grey[600], size: 24),
                Row(
                  children: [
                    Text(
                      trend,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: trendUp == null ? Colors.grey : (trendUp! ? Colors.green : Colors.red),
                      ),
                    ),
                    if (trendUp != null) Icon(trendUp! ? LucideIcons.arrowUp : LucideIcons.arrowDown, size: 10, color: trendUp! ? Colors.green : Colors.red),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 4),
            Text(value, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
          ],
        ),
      ),
    );
  }
}

class _MarketplaceAnalyticsCard extends StatelessWidget {
  const _MarketplaceAnalyticsCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFEEEEEE)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Marketplace Analytics', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
                    Text('Sales distribution per crop category', style: TextStyle(fontSize: 10, color: Colors.grey)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(color: const Color(0xFFF1F1F1), borderRadius: BorderRadius.circular(6)),
                  child: Row(
                    children: [
                      _buildTabToggle('Weekly', false),
                      _buildTabToggle('Monthly', true),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 150,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  _buildBar('Grains', 0.6),
                  _buildBar('Tubers', 0.4),
                  _buildBar('Fruits', 0.8),
                  _buildBar('Legumes', 0.3),
                  _buildBar('Others', 0.5),
                ],
              ),
            ),
            const Divider(height: 32),
            const Row(
              children: [
                Text('0', style: TextStyle(fontSize: 10, color: Colors.grey)),
                Spacer(),
                Text('25k', style: TextStyle(fontSize: 10, color: Colors.grey)),
                Spacer(),
                Text('50k', style: TextStyle(fontSize: 10, color: Colors.grey)),
                Spacer(),
                Text('75k', style: TextStyle(fontSize: 10, color: Colors.grey)),
                Spacer(),
                Text('100k', style: TextStyle(fontSize: 10, color: Colors.grey)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabToggle(String label, bool isSelected) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(color: isSelected ? Colors.black87 : Colors.transparent, borderRadius: BorderRadius.circular(4)),
      child: Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: isSelected ? Colors.white : Colors.grey)),
    );
  }

  Widget _buildBar(String label, double heightFactor) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Container(width: 30, height: 100 * heightFactor, decoration: BoxDecoration(color: const Color(0xFFF5F5F5), borderRadius: BorderRadius.circular(4))),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 9, color: Colors.grey)),
      ],
    );
  }
}

class _RecentLogsCard extends StatelessWidget {
  const _RecentLogsCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFEEEEEE)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Recent Logs', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
            const SizedBox(height: 20),
            _buildLogItem(LucideIcons.shoppingBag, 'New bulk order #8342', '2 mins ago • Market', const Color(0xFFE8F0FE)),
            _buildLogItem(LucideIcons.userCheck, 'Expert \'John Doe\' verified', '14 mins ago • Admin', const Color(0xFFF1F1F1)),
            _buildLogItem(LucideIcons.alertTriangle, 'System latency detected', '1 hour ago • Dev', const Color(0xFFFFEBEE)),
            _buildLogItem(LucideIcons.box, 'Stock update: Maize 500t', '2 hours ago • Supply', const Color(0xFFF1F1F1)),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Color(0xFF001F3F)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                ),
                child: const Text('VIEW SYSTEM LOGS', style: TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogItem(IconData icon, String title, String subtitle, Color bgColor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: bgColor, shape: BoxShape.circle), child: Icon(icon, size: 16, color: Colors.black87)),
          const SizedBox(width: 16),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black87)), Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey))]),
        ],
      ),
    );
  }
}

class _PendingVerificationsCard extends StatelessWidget {
  const _PendingVerificationsCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: const Color(0xFFEEEEEE)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Pending Farmer Verifications',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                ),
                Row(
                  children: [
                    Icon(LucideIcons.filter, color: Colors.grey[600], size: 18),
                    const SizedBox(width: 12),
                    Icon(LucideIcons.moreVertical, color: Colors.grey[600], size: 18),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Row(children: [Expanded(child: Text('Farmer\nName', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey))), Expanded(child: Text('Region', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey))), Expanded(child: Text('Status', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey))), Expanded(child: Text('Submitted', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey)))]),
            const Divider(height: 20),
            _buildTableRow('Amara\nNwosu', 'Delta\nState', 'Reviewing', const Color(0xFFF1F1F1), 'Oct 12,\n2023'),
            const Divider(height: 20),
            _buildTableRow('Samuel\nKojo', 'Ashanti\nRegion', 'Flagged', const Color(0xFFFFEBEE), 'Oct 11,\n2023', isFlagged: true),
            const Divider(height: 20),
            _buildTableRow('Grace\nMbeki', 'Free\nState', 'Draft', Colors.white, 'Oct 10,\n2023', isOutline: true),
            const SizedBox(height: 24),
            const Center(child: Text('See all pending requests (18)', style: TextStyle(color: Colors.grey, fontSize: 12, decoration: TextDecoration.underline))),
          ],
        ),
      ),
    );
  }

  Widget _buildTableRow(String name, String region, String status, Color statusBg, String date, {bool isFlagged = false, bool isOutline = false}) {
    return Row(children: [Expanded(child: Text(name, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.black87))), Expanded(child: Text(region, style: const TextStyle(fontSize: 11, color: Colors.grey))), Expanded(child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: statusBg, borderRadius: BorderRadius.circular(12), border: isOutline ? Border.all(color: Colors.grey[300]!) : null), child: Text(status, textAlign: TextAlign.center, style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: isFlagged ? Colors.red : Colors.black54)))), Expanded(child: Text(date, textAlign: TextAlign.right, style: const TextStyle(fontSize: 11, color: Colors.grey)))]);
  }
}

