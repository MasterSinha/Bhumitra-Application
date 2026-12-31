import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class GroupChannelModel {
  final String id;
  final String title;
  final String subtitle;
  final String memberCount;
  final String activeDepts;
  final IconData icon;
  final Color themeColor;

  const GroupChannelModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.memberCount,
    required this.activeDepts,
    required this.icon,
    required this.themeColor,
  });
}

final List<GroupChannelModel> predefinedGroupChannels = const [
  GroupChannelModel(
    id: 'group_entomology',
    title: 'Entomology Group',
    subtitle: 'Entomology Experts & Pest Control Specialists',
    memberCount: '1,280 Members',
    activeDepts: '4 Depts Active',
    icon: LucideIcons.bug,
    themeColor: Color(0xFF1D4ED8),
  ),
  GroupChannelModel(
    id: 'group_pathology',
    title: 'Pathology & Disease Diagnostics',
    subtitle: 'Fungal rust, bacterial blight & leaf spot analysis',
    memberCount: '950 Members',
    activeDepts: '5 Depts Active',
    icon: LucideIcons.stethoscope,
    themeColor: Color(0xFF15803D),
  ),
  GroupChannelModel(
    id: 'group_soil',
    title: 'Soil Science & Irrigation Engineering',
    subtitle: 'pH correction, N-P-K nutrient balancing & drip systems',
    memberCount: '1,420 Members',
    activeDepts: '3 Depts Active',
    icon: LucideIcons.flaskConical,
    themeColor: Color(0xFFB45309),
  ),
  GroupChannelModel(
    id: 'group_organic',
    title: 'Organic Farming & Bio-Nutrients',
    subtitle: 'Vermicomposting, bio-pesticides & ZBNF natural inputs',
    memberCount: '810 Members',
    activeDepts: '4 Depts Active',
    icon: LucideIcons.leaf,
    themeColor: Color(0xFF0F766E),
  ),
  GroupChannelModel(
    id: 'group_agritech',
    title: 'Farm Mechanization & Drones',
    subtitle: 'Solar pump automation, drone spraying & telemetry',
    memberCount: '640 Members',
    activeDepts: '3 Depts Active',
    icon: LucideIcons.wrench,
    themeColor: Color(0xFF6B21A8),
  ),
];

class GroupMessageItem {
  final String id;
  final String senderName;
  final String deptBadge;
  final String text;
  final String time;

  GroupMessageItem({
    required this.id,
    required this.senderName,
    required this.deptBadge,
    required this.text,
    required this.time,
  });
}

class GroupChatDetailScreen extends StatefulWidget {
  final GroupChannelModel group;

  const GroupChatDetailScreen({super.key, required this.group});

  @override
  State<GroupChatDetailScreen> createState() => _GroupChatDetailScreenState();
}

class _GroupChatDetailScreenState extends State<GroupChatDetailScreen> {
  final TextEditingController _msgCtrl = TextEditingController();
  final ScrollController _scrollCtrl = ScrollController();

  late List<GroupMessageItem> _messages;

  @override
  void initState() {
    super.initState();
    _messages = _loadMessagesForGroup(widget.group.id);
  }

  List<GroupMessageItem> _loadMessagesForGroup(String groupId) {
    if (groupId == 'group_pathology') {
      return [
        GroupMessageItem(
          id: 'p1',
          senderName: 'Dr. Priya Sharma',
          deptBadge: 'Pathology',
          text: 'Attention Pathology Team: Yellow leaf rust (Puccinia striiformis) lesions have been confirmed in Wheat Sector B fields across Kalyanpur and Rahuri. Moisture levels from recent evening dew are accelerating fungal spore germination. Please review soil moisture telemetry and fungicide stocks.',
          time: '09:30 AM',
        ),
        GroupMessageItem(
          id: 'p2',
          senderName: 'Dr. Arvind Bhosale',
          deptBadge: 'Microbiology',
          text: 'Confirmed @Dr. Priya. Farmers should immediately initiate a prophylactic spray of Propiconazole 25% EC @ 1ml per Litre of water (200ml in 200L water per acre). Repeat spray after 12-14 days if cloud cover persists. Ensure high-pressure knapsack spraying on lower leaf surfaces.',
          time: '09:38 AM',
        ),
        GroupMessageItem(
          id: 'p3',
          senderName: 'Dr. Sunita Deshmukh',
          deptBadge: 'Agronomy',
          text: 'Also recommend withholding excess flood irrigation for the next 5 days. High humidity at canopy level increases urediniospores spread rate by 40%. Drip fertigation should be restricted to early morning hours.',
          time: '09:45 AM',
        ),
      ];
    } else if (groupId == 'group_soil') {
      return [
        GroupMessageItem(
          id: 's1',
          senderName: 'Prof. Sahil Kumar',
          deptBadge: 'Soil Science',
          text: 'Telemetry Alert: Wireless soil moisture sensors in Plot B-12 indicate a sharp drop in soil Nitrogen availability (N < 110 kg/ha) following heavy rainfall. pH levels remain balanced at 6.8, but leaching has occurred in shallow sandy loam layers.',
          time: '08:15 AM',
        ),
        GroupMessageItem(
          id: 's2',
          senderName: 'Dr. Dattatray Shinde',
          deptBadge: 'Irrigation Eng.',
          text: 'To offset Nitrogen leaching, advise split application of Neem-Coated Urea @ 35kg/acre combined with 1kg/acre Water Soluble NPK 19:19:19 via drip fertigation. Drip run time should be set to 45 minutes at 1.2 bar pressure.',
          time: '08:22 AM',
        ),
      ];
    } else {
      // Default Entomology Group (Detailed In-Depth Advisory)
      return [
        GroupMessageItem(
          id: 'gm1',
          senderName: 'Dr. Vikram Joshi',
          deptBadge: 'Agronomy',
          text: 'Hi Entomology & Plant Protection team, urgent advisory needed! We are recording early pink bollworm (Pectinophora gossypiella) moth catches in Bt Cotton across Wardha, Yavatmal, and Amravati districts during our weekly pheromone trap monitoring. The current boll formation stage is critical (55-70 days post-sowing). What are the exact ETL (Economic Threshold Level) parameters, delta traps deployment density, and recommended chemical rotation schedule before flower-bud rosette formation advances?',
          time: '10:14 AM',
        ),
        GroupMessageItem(
          id: 'gm2',
          senderName: 'Dr. Anjali Patil',
          deptBadge: 'Entomology',
          text: 'Good catch @Dr. Vikram. Here is the revised ICAR-CICR Management Protocol for Wardha district:\n\n1) Deploy 5 Funnel Pheromone Traps per acre at crop canopy height for continuous monitoring.\n2) The Economic Threshold Level (ETL) is reached if catches exceed 8 moths/trap/night for 3 consecutive nights OR if 10% rosette flowers / small green boll damage is observed upon random 20-plant sampling.\n3) Immediate intervention: Spray Profenofos 50% EC @ 2ml/Ltr or Emamectin Benzoate 5% SG @ 0.4g/Ltr of water. Ensure thorough canopy coverage using a hollow cone nozzle at 150-200 Ltr water/acre. Avoid synthetic pyrethroids at this stage to preserve native ladybird beetle predators.',
          time: '10:17 AM',
        ),
        GroupMessageItem(
          id: 'gm3',
          senderName: 'Dr. Kavita Rao',
          deptBadge: 'Horticulture',
          text: 'Adding to Dr. Anjali\'s notes: We are also noticing early whitefly (Bemisia tabaci) nymph clusters on the lower leaf surface of Bt Cotton intercropped with brinjal/chilli near Wardha. If whitefly density exceeds 6-8 adults/leaf, mix Diafenthiuron 50% WP @ 1.25g/Ltr or Pyriproxyfen 10% EC @ 2ml/Ltr alongside yellow sticky traps (10 traps/acre) to halt honeydew soot formation and leaf curl virus vectoring.',
          time: '10:21 AM',
        ),
        GroupMessageItem(
          id: 'gm4',
          senderName: 'Dr. Amit Verma',
          deptBadge: 'Senior Agronomist',
          text: 'Thank you Dr. Anjali and Dr. Kavita. I have broadcasted this detailed pink bollworm & whitefly protocol to all 1,280 registered cotton farmers in the Western & Vidarbha zones. Farmers are instructed to conduct evening pheromone checks and log damage photos via the Bhumitra AI Scan module.',
          time: '10:28 AM',
        ),
      ];
    }
  }

  @override
  void dispose() {
    _msgCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty) return;

    final now = DateTime.now();
    final timeStr = '${now.hour > 12 ? now.hour - 12 : (now.hour == 0 ? 12 : now.hour)}:${now.minute.toString().padLeft(2, '0')} ${now.hour >= 12 ? 'PM' : 'AM'}';

    setState(() {
      _messages.add(
        GroupMessageItem(
          id: 'gm_${now.millisecondsSinceEpoch}',
          senderName: 'You (Expert / Admin)',
          deptBadge: 'Senior Agronomist',
          text: text,
          time: timeStr,
        ),
      );
      _msgCtrl.clear();
    });

    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollCtrl.hasClients) {
        _scrollCtrl.animateTo(
          _scrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Color _getBadgeColor(String badge) {
    switch (badge.toLowerCase()) {
      case 'agronomy':
      case 'senior agronomist':
        return const Color(0xFF15803D);
      case 'entomology':
        return const Color(0xFF1D4ED8);
      case 'horticulture':
        return const Color(0xFFB45309);
      case 'pathology':
      case 'microbiology':
        return const Color(0xFF0F766E);
      default:
        return const Color(0xFF001F3F);
    }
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
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: widget.group.themeColor.withAlpha(20),
                shape: BoxShape.circle,
              ),
              child: Icon(widget.group.icon, size: 18, color: widget.group.themeColor),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.group.title,
                    style: const TextStyle(color: Color(0xFF001F3F), fontWeight: FontWeight.bold, fontSize: 15),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    '${widget.group.subtitle} • ${widget.group.memberCount}',
                    style: TextStyle(color: Colors.grey[600], fontSize: 10.5),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            margin: const EdgeInsets.only(right: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFF1F5F9),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              widget.group.activeDepts,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Group Messages List
          Expanded(
            child: ListView.builder(
              controller: _scrollCtrl,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final badgeColor = _getBadgeColor(msg.deptBadge);

                return Padding(
                  padding: const EdgeInsets.only(bottom: 14.0),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                      boxShadow: const [
                        BoxShadow(color: Color(0x06000000), blurRadius: 8, offset: Offset(0, 2)),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Sender Header with Badge
                        Row(
                          children: [
                            Text(
                              msg.senderName,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color: Color(0xFF001F3F),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: badgeColor.withAlpha(20),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(color: badgeColor.withAlpha(50)),
                              ),
                              child: Text(
                                msg.deptBadge,
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.bold,
                                  color: badgeColor,
                                ),
                              ),
                            ),
                            const Spacer(),
                            Text(
                              msg.time,
                              style: TextStyle(fontSize: 10, color: Colors.grey[500]),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          msg.text,
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[850],
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Message Input Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFE2E8F0))),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: const Icon(LucideIcons.camera, color: Colors.grey, size: 20),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Field diagnosis photo attached to group discussion.')),
                    );
                  },
                ),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F9FA),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: TextField(
                      controller: _msgCtrl,
                      style: const TextStyle(fontSize: 13),
                      decoration: InputDecoration(
                        hintText: 'Ask in ${widget.group.title}...',
                        hintStyle: TextStyle(color: Colors.grey[400], fontSize: 12.5),
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => _sendMessage(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: const BoxDecoration(
                    color: Color(0xFF001F3F),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(LucideIcons.send, color: Colors.white, size: 18),
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
