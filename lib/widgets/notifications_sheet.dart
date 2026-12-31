import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../services/chat_connection_service.dart';

class DemoNotificationItem {
  final String id;
  final String title;
  final String body;
  final String time;
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  bool isRead;

  DemoNotificationItem({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    this.isRead = false,
  });
}

class DemoNotificationsSheet extends StatefulWidget {
  const DemoNotificationsSheet({super.key});

  static void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => const DemoNotificationsSheet(),
    );
  }

  @override
  State<DemoNotificationsSheet> createState() => _DemoNotificationsSheetState();
}

class _DemoNotificationsSheetState extends State<DemoNotificationsSheet> {
  late List<DemoNotificationItem> _notifications;

  @override
  void initState() {
    super.initState();
    final user = ChatConnectionService().currentUser;

    if (user.isExpert) {
      // Expert Side Notifications (Dr. Amit Verma)
      _notifications = [
        DemoNotificationItem(
          id: 'ex1',
          title: 'Help Requested: Farmer Raj Submitted Crop Leaf Photo',
          body: 'Raj from Kalyanpur Farm submitted a high-res photo for Wheat Sector B (Yellow spots on leaf margins). Awaiting your diagnosis.',
          time: '5 mins ago',
          icon: LucideIcons.fileText,
          iconBg: const Color(0xFFF0FDF4),
          iconColor: const Color(0xFF15803D),
          isRead: false,
        ),
        DemoNotificationItem(
          id: 'ex2',
          title: 'Soil Document Uploaded by Farmer Raj',
          body: 'Raj attached the ICAR Soil Test Card for Kalyanpur Plot B showing Low Nitrogen (210 kg/ha).',
          time: '20 mins ago',
          icon: LucideIcons.flaskConical,
          iconBg: const Color(0xFFFFFBEB),
          iconColor: const Color(0xFFB45309),
          isRead: false,
        ),
        DemoNotificationItem(
          id: 'ex3',
          title: 'Field Visit Schedule Confirmed with Raj',
          body: 'On-site consultation and urea calibration confirmed for today at 09:00 AM on Kalyanpur Plot B.',
          time: '1 hour ago',
          icon: LucideIcons.mapPin,
          iconBg: const Color(0xFFEFF6FF),
          iconColor: const Color(0xFF1D4ED8),
          isRead: false,
        ),
        DemoNotificationItem(
          id: 'ex4',
          title: 'Advisory Chat Message from Sara Chen',
          body: '"Doctor, the wheat crop in Sector C shows recovery after following your fungicide spray guide."',
          time: '2 hours ago',
          icon: LucideIcons.messageSquare,
          iconBg: const Color(0xFFF3E8FF),
          iconColor: const Color(0xFF6B21A8),
          isRead: true,
        ),
      ];
    } else if (user.isAdmin) {
      // Admin Side Notifications
      _notifications = [
        DemoNotificationItem(
          id: 'ad1',
          title: 'Farmer Document Verification Pending',
          body: 'Amara Nwosu submitted government land proof & Aadhaar for Delta State verification.',
          time: '12 mins ago',
          icon: LucideIcons.userCheck,
          iconBg: const Color(0xFFEFF6FF),
          iconColor: const Color(0xFF1D4ED8),
          isRead: false,
        ),
        DemoNotificationItem(
          id: 'ad2',
          title: 'Bulk Fertilizer Order Placed (#8342)',
          body: 'Order of 500 Bags IFFCO Urea placed by Kalyanpur Cooperative Market.',
          time: '45 mins ago',
          icon: LucideIcons.shoppingBag,
          iconBg: const Color(0xFFF0FDF4),
          iconColor: const Color(0xFF15803D),
          isRead: false,
        ),
        DemoNotificationItem(
          id: 'ad3',
          title: 'System Activity Log Alert',
          body: '14 new expert registrations approved across Northern Zone today.',
          time: '3 hours ago',
          icon: LucideIcons.shieldCheck,
          iconBg: const Color(0xFFFFFBEB),
          iconColor: const Color(0xFFB45309),
          isRead: true,
        ),
      ];
    } else {
      // Farmer Side Notifications (Raj)
      _notifications = [
        DemoNotificationItem(
          id: 'f1',
          title: 'Prescription Received from Dr. Amit Verma',
          body: 'Dr. Amit Verma reviewed your leaf photo: Apply Copper Oxychloride 50% WP @ 2.5g/L for Wheat Sector B.',
          time: '10 mins ago',
          icon: LucideIcons.stethoscope,
          iconBg: const Color(0xFFF0FDF4),
          iconColor: const Color(0xFF15803D),
          isRead: false,
        ),
        DemoNotificationItem(
          id: 'f2',
          title: 'Leaf Scan Document Under Expert Review',
          body: 'Your submitted leaf scan for Wheat Sector B was successfully sent to Dr. Amit Verma.',
          time: '25 mins ago',
          icon: LucideIcons.fileCheck,
          iconBg: const Color(0xFFF0F5FA),
          iconColor: const Color(0xFF001F3F),
          isRead: false,
        ),
        DemoNotificationItem(
          id: 'f3',
          title: 'Monsoon Rain Alert: Kalyanpur Zone',
          body: 'Precipitation expected in 48h (+12mm). Suspend active irrigation cycles to prevent root rot.',
          time: '1 hour ago',
          icon: LucideIcons.cloudRain,
          iconBg: const Color(0xFFEFF6FF),
          iconColor: const Color(0xFF1D4ED8),
          isRead: false,
        ),
        DemoNotificationItem(
          id: 'f4',
          title: 'Subsidized Fertilizer Stock Available',
          body: 'IFFCO Neem Coated Urea & NPK stock now available at Kalyanpur Hub.',
          time: '3 hours ago',
          icon: LucideIcons.shoppingBag,
          iconBg: const Color(0xFFFFFBEB),
          iconColor: const Color(0xFFB45309),
          isRead: true,
        ),
      ];
    }
  }

  void _markAllAsRead() {
    setState(() {
      for (var item in _notifications) {
        item.isRead = true;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All notifications marked as read.'),
        duration: Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = _notifications.where((n) => !n.isRead).length;

    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Drag Handle
          const SizedBox(height: 12),
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text(
                      'Notifications',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF001F3F),
                      ),
                    ),
                    if (unreadCount > 0) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFF001F3F),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '$unreadCount NEW',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                TextButton(
                  onPressed: _markAllAsRead,
                  child: const Text(
                    'Mark All Read',
                    style: TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 16),

          // List of Notifications
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: _notifications.length,
              separatorBuilder: (context, index) => const Divider(height: 16),
              itemBuilder: (context, index) {
                final item = _notifications[index];
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      item.isRead = true;
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: item.isRead ? Colors.white : const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: item.isRead ? const Color(0xFFF1F5F9) : const Color(0xFFCBD5E1),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: item.iconBg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(item.icon, size: 20, color: item.iconColor),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.title,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: item.isRead ? FontWeight.w600 : FontWeight.bold,
                                        color: const Color(0xFF001F3F),
                                      ),
                                    ),
                                  ),
                                  if (!item.isRead)
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: Colors.blue,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                item.body,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey[700],
                                  height: 1.35,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.time,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey[500],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
