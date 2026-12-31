import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'farmer_tasks_view.dart';
import 'farmer_chat_view.dart';
import 'farmer_profile_view.dart';
import 'farmer_market_view.dart';
import 'models/conversation.dart';
import 'services/chat_connection_service.dart';
import 'widgets/farmer_connect_sheet.dart';
import 'widgets/notifications_sheet.dart';
import 'chat_detail_screen.dart';

class FarmerHomeScreen extends StatefulWidget {
  const FarmerHomeScreen({super.key});

  @override
  State<FarmerHomeScreen> createState() => _FarmerHomeScreenState();
}

class _FarmerHomeScreenState extends State<FarmerHomeScreen> {
  int _selectedIndex = 0;
  
  final Map<int, Widget> _pageCache = {};

  void _onItemTapped(int index) {
    if (_selectedIndex != index) {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  Widget _getPage(int index) {
    if (_pageCache.containsKey(index)) {
      return _pageCache[index]!;
    }

    Widget page;
    switch (index) {
      case 0:
        page = _HomeView(
          onSeeAllTasks: () => _onItemTapped(1),
          onOpenChat: () => _onItemTapped(3),
        );
        break;
      case 1:
        page = const FarmerTasksView();
        break;
      case 2:
        page = const FarmerMarketView();
        break;
      case 3:
        page = const FarmerChatView();
        break;
      case 4:
        page = const FarmerProfileView();
        break;
      default:
        page = _HomeView(
          onSeeAllTasks: () => _onItemTapped(1),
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
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: _FarmerAppBar(),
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
            icon: Icon(LucideIcons.checkSquare, size: 20),
            activeIcon: Icon(LucideIcons.checkSquare, size: 22),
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

class _FarmerAppBar extends StatelessWidget {
  const _FarmerAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0.5,
      title: const Row(
        children: [
          _AppBarLogo(),
          SizedBox(width: 8),
          Text(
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
        const _ProfileAvatar(),
      ],
    );
  }
}

class _HomeView extends StatelessWidget {
  final VoidCallback? onSeeAllTasks;
  final VoidCallback? onOpenChat;
  const _HomeView({required this.onSeeAllTasks, this.onOpenChat});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _WelcomeHeader(),
          const SizedBox(height: 16),
          const _HorizontalDashboardWidgets(),
          _TasksSection(onSeeAllTasks: onSeeAllTasks),
          _ExpertSection(onOpenChat: onOpenChat),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.fromLTRB(24, 24, 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Hello, Raj',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF001F3F),
            ),
          ),
          SizedBox(height: 4),
          Text(
            'Here is an update on your farm status today.',
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}

class _HorizontalDashboardWidgets extends StatelessWidget {
  const _HorizontalDashboardWidgets();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 160,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: const [
          _WeatherCard(),
          _CropCard(),
        ],
      ),
    );
  }
}

class _WeatherCard extends StatelessWidget {
  const _WeatherCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'WEATHER',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey,
                  letterSpacing: 1.1,
                ),
              ),
              Icon(LucideIcons.sun, color: Colors.orange[400], size: 20),
            ],
          ),
          const Spacer(),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '32°C',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF001F3F),
                ),
              ),
              SizedBox(width: 8),
              Padding(
                padding: EdgeInsets.only(bottom: 6),
                child: Text(
                  'Sunny',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Humidity: 45% | Wind: 12km/h',
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

class _CropCard extends StatelessWidget {
  const _CropCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'CURRENT CROP',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
              letterSpacing: 1.1,
            ),
          ),
          const Spacer(),
          const Text(
            'Wheat',
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Color(0xFF001F3F),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Stage: Grain Filling',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 8),
          Text(
            'Est. Harvest: 24 March',
            style: TextStyle(fontSize: 12, color: Colors.green[700], fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _TasksSection extends StatefulWidget {
  final VoidCallback? onSeeAllTasks;
  const _TasksSection({required this.onSeeAllTasks});

  @override
  State<_TasksSection> createState() => _TasksSectionState();
}

class _TasksSectionState extends State<_TasksSection> {
  final List<Map<String, dynamic>> _tasks = [
    {'title': 'Morning Irrigation - Sector B', 'time': 'Due at 08:00 AM', 'completed': false},
    {'title': 'Soil Sample Collection', 'time': 'Due at 11:30 AM', 'completed': false},
    {'title': 'Check Pest Traps', 'time': 'Due at 04:00 PM', 'completed': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: widget.onSeeAllTasks,
          behavior: HitTestBehavior.opaque,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Today's Tasks",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF001F3F),
                  ),
                ),
                Text(
                  '${_tasks.where((t) => !t['completed']).length} pending',
                  style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          itemCount: _tasks.length,
          itemBuilder: (context, index) {
            return _TaskItem(
              task: _tasks[index],
              onChanged: (val) {
                setState(() {
                  _tasks[index]['completed'] = val;
                });
              },
              onTap: widget.onSeeAllTasks ?? () {},
            );
          },
        ),
      ],
    );
  }
}

class _TaskItem extends StatelessWidget {
  final Map<String, dynamic> task;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onTap;

  const _TaskItem({
    required this.task,
    required this.onChanged,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFF1F1F1)),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          leading: Checkbox(
            value: task['completed'],
            onChanged: onChanged,
            activeColor: Colors.green,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          ),
          title: Text(
            task['title'],
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF001F3F),
              decoration: task['completed'] ? TextDecoration.lineThrough : null,
            ),
          ),
          subtitle: Text(
            task['time'],
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
          trailing: const Icon(LucideIcons.moreVertical, color: Colors.grey, size: 18),
        ),
      ),
    );
  }
}

class _ExpertSection extends StatelessWidget {
  final VoidCallback? onOpenChat;
  const _ExpertSection({this.onOpenChat});

  @override
  Widget build(BuildContext context) {
    final service = ChatConnectionService();

    return ListenableBuilder(
      listenable: service,
      builder: (context, _) {
        final convs = service.getConversationsForCurrentUser();
        final hasConnectedExpert = convs.isNotEmpty;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Connected Agronomist",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF001F3F),
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () => FarmerConnectSheet.show(context),
                    icon: const Icon(LucideIcons.plus, size: 14),
                    label: const Text(
                      'Link Code',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: hasConnectedExpert
                  ? _ExpertCard(conversation: convs.first, onOpenChat: onOpenChat)
                  : _buildNoExpertCard(context),
            ),
          ],
        );
      },
    );
  }

  Widget _buildNoExpertCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4F8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(LucideIcons.userPlus, size: 26, color: Color(0xFF001F3F)),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'No Expert Connected',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF001F3F),
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Link with your local agronomist using their code.',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              onPressed: () => FarmerConnectSheet.show(context),
              icon: const Icon(LucideIcons.link, size: 16),
              label: const Text('ENTER EXPERT CODE', style: TextStyle(fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF001F3F),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExpertCard extends StatelessWidget {
  final Conversation conversation;
  final VoidCallback? onOpenChat;

  const _ExpertCard({
    required this.conversation,
    this.onOpenChat,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: const Color(0xFFF0F4F8),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFD4E3F3)),
                ),
                child: Center(
                  child: Text(
                    conversation.expertName.isNotEmpty ? conversation.expertName[0] : 'E',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: Color(0xFF001F3F),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            conversation.expertName,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF001F3F),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const Icon(LucideIcons.checkCheck, color: Colors.green, size: 16),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(
                      conversation.expertTitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    ChatConnectionService().markAsRead(conversation.id);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ChatDetailScreen(
                          conversationId: conversation.id,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(LucideIcons.messageSquare, size: 16),
                  label: const Text('CHAT', style: TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold)),
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: Color(0xFF001F3F)),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    FarmerConnectSheet.show(context);
                  },
                  icon: const Icon(LucideIcons.plus, size: 16),
                  label: const Text('ADD CODE', style: TextStyle(fontWeight: FontWeight.bold)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF001F3F),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    elevation: 0,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _AppBarLogo extends StatelessWidget {
  const _AppBarLogo();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        shape: BoxShape.circle,
      ),
      child: const Icon(LucideIcons.sprout, color: Colors.green, size: 20),
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: const Color(0xFF001F3F),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.grey[300]!, width: 1),
        ),
        child: const Center(
          child: Text(
            'R',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
