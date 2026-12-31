import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'services/chat_connection_service.dart';
import 'widgets/farmer_connect_sheet.dart';
import 'chat_detail_screen.dart';
import 'signin_screen.dart';

class FarmerProfileView extends StatefulWidget {
  const FarmerProfileView({super.key});

  @override
  State<FarmerProfileView> createState() => _FarmerProfileViewState();
}

class _FarmerProfileViewState extends State<FarmerProfileView> {
  void _openConnectSheet(BuildContext context) {
    FarmerConnectSheet.show(
      context,
      onConnected: (newConv) {
        setState(() {});
      },
    );
  }

  void _showEditProfileDialog(BuildContext context, ChatConnectionService service) {
    final user = service.currentUser;
    final nameCtrl = TextEditingController(text: user.name);
    final phoneCtrl = TextEditingController(text: user.phone);
    final cropCtrl = TextEditingController(text: user.titleOrCrop);
    final locCtrl = TextEditingController(text: user.location);
    final farmSizeCtrl = TextEditingController(text: user.farmSize);
    final bioCtrl = TextEditingController(text: user.bio ?? '');

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Row(
          children: [
            Icon(LucideIcons.edit3, color: Color(0xFF001F3F), size: 20),
            SizedBox(width: 8),
            Text('Edit Farmer Profile', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Farmer Name', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: cropCtrl,
                decoration: const InputDecoration(labelText: 'Primary Crop & Variety', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: farmSizeCtrl,
                decoration: const InputDecoration(labelText: 'Total Land Holding (Acres)', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: locCtrl,
                decoration: const InputDecoration(labelText: 'Farm Village & Sector', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: phoneCtrl,
                decoration: const InputDecoration(labelText: 'Phone Number', border: OutlineInputBorder()),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: bioCtrl,
                maxLines: 2,
                decoration: const InputDecoration(labelText: 'Farm Bio / Cultivation Details', border: OutlineInputBorder()),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF001F3F), foregroundColor: Colors.white),
            onPressed: () {
              final updated = user.copyWith(
                name: nameCtrl.text.trim().isNotEmpty ? nameCtrl.text.trim() : user.name,
                titleOrCrop: cropCtrl.text.trim().isNotEmpty ? cropCtrl.text.trim() : user.titleOrCrop,
                farmSize: farmSizeCtrl.text.trim().isNotEmpty ? farmSizeCtrl.text.trim() : user.farmSize,
                location: locCtrl.text.trim().isNotEmpty ? locCtrl.text.trim() : user.location,
                phone: phoneCtrl.text.trim().isNotEmpty ? phoneCtrl.text.trim() : user.phone,
                bio: bioCtrl.text.trim().isNotEmpty ? bioCtrl.text.trim() : user.bio,
              );
              service.updateCurrentUser(updated);
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Farmer profile updated successfully!')),
              );
            },
            child: const Text('Save Changes'),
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
        final user = service.currentUser;
        final conversations = service.getConversationsForCurrentUser();
        final hasConnectedExpert = conversations.isNotEmpty;
        final primaryConv = hasConnectedExpert ? conversations.first : null;

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Farmer: ${user.name}',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF001F3F),
                          ),
                        ),
                        Text(
                          'Kisan Digital Passbook & Advisory Profile',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      icon: const Icon(LucideIcons.edit3, color: Color(0xFF001F3F), size: 20),
                      tooltip: 'Edit Profile',
                      onPressed: () => _showEditProfileDialog(context, service),
                    ),
                  ],
                ),
              ),

              // Farmer Profile Card
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                    boxShadow: const [
                      BoxShadow(color: Color(0x06000000), blurRadius: 10, offset: Offset(0, 4)),
                    ],
                  ),
                  child: Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 76,
                            height: 76,
                            decoration: BoxDecoration(
                              color: const Color(0xFFF0FDF4),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: const Color(0xFFBBF7D0)),
                            ),
                            child: Center(
                              child: Text(
                                user.name.isNotEmpty ? user.name[0].toUpperCase() : 'F',
                                style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF15803D)),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Flexible(
                                      child: Text(
                                        user.name,
                                        style: const TextStyle(
                                          fontSize: 19,
                                          fontWeight: FontWeight.bold,
                                          color: Color(0xFF001F3F),
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0FDF4),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(color: const Color(0xFF86EFAC)),
                                      ),
                                      child: const Text(
                                        'ACTIVE KISAN',
                                        style: TextStyle(color: Color(0xFF15803D), fontSize: 10, fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(LucideIcons.mapPin, size: 13, color: Colors.grey),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        user.location,
                                        style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(LucideIcons.sprout, size: 13, color: Color(0xFF15803D)),
                                    const SizedBox(width: 4),
                                    Expanded(
                                      child: Text(
                                        user.titleOrCrop,
                                        style: const TextStyle(color: Color(0xFF15803D), fontSize: 12, fontWeight: FontWeight.w600),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Row(
                                  children: [
                                    const Icon(LucideIcons.phone, size: 13, color: Colors.grey),
                                    const SizedBox(width: 4),
                                    Text(
                                      user.phone,
                                      style: TextStyle(color: Colors.grey[600], fontSize: 12),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (user.bio != null && user.bio!.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF8F9FA),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: const Color(0xFFEEEEEE)),
                          ),
                          child: Text(
                            user.bio!,
                            style: TextStyle(fontSize: 12, color: Colors.grey[700], height: 1.35),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              // Connected Agronomist Advisory Card
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'ASSIGNED AGRI-EXPERT',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
                    ),
                    InkWell(
                      onTap: () => _openConnectSheet(context),
                      child: const Text(
                        '+ Connect Code',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF0F5FA),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFD4E3F3)),
                  ),
                  child: hasConnectedExpert && primaryConv != null
                      ? Column(
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundColor: const Color(0xFF001F3F),
                                  child: Text(
                                    primaryConv.expertName.isNotEmpty ? primaryConv.expertName[0] : 'E',
                                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            primaryConv.expertName,
                                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF001F3F)),
                                          ),
                                          const SizedBox(width: 6),
                                          const Icon(LucideIcons.checkCircle, size: 14, color: Colors.green),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        primaryConv.expertTitle,
                                        style: TextStyle(color: Colors.grey[700], fontSize: 12),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        'Active Consultation: "${primaryConv.lastMessage}"',
                                        style: const TextStyle(color: Color(0xFF2E7D32), fontSize: 11, fontStyle: FontStyle.italic),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              children: [
                                Expanded(
                                  child: ElevatedButton.icon(
                                    icon: const Icon(LucideIcons.messageSquare, size: 16),
                                    label: const Text('Open Advisory Chat'),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF001F3F),
                                      foregroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                    ),
                                    onPressed: () {
                                      service.markAsRead(primaryConv.id);
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ChatDetailScreen(conversationId: primaryConv.id),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ],
                        )
                      : Row(
                          children: [
                            const Icon(LucideIcons.shieldAlert, color: Colors.amber, size: 28),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('No Expert Linked Yet', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                                  Text('Enter your agronomist\'s connection code to link your field diagnostics.', style: TextStyle(color: Colors.grey[600], fontSize: 11.5)),
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () => _openConnectSheet(context),
                              child: const Text('ENTER CODE', style: TextStyle(fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ),
                ),
              ),

              // Farm Land & Field Data Summary
              const Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: Text(
                  'FARM HOLDING & FIELD DATA',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Expanded(child: _buildDataCard(LucideIcons.map, 'Land Size', user.farmSize, const Color(0xFF001F3F))),
                    const SizedBox(width: 12),
                    Expanded(child: _buildDataCard(LucideIcons.droplets, 'Soil Moisture', '42% Balanced', Colors.blue[600]!)),
                    const SizedBox(width: 12),
                    Expanded(child: _buildDataCard(LucideIcons.flaskConical, 'Soil pH', '6.8 Optimal', Colors.teal[600]!)),
                  ],
                ),
              ),

              // Nitrogen Alert
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 4,
                        height: 72,
                        decoration: const BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(12), bottomLeft: Radius.circular(12)),
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Icon(LucideIcons.alertTriangle, color: Colors.amber, size: 24),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Crop Diagnostic Radar', style: TextStyle(fontSize: 11, color: Colors.grey)),
                            const Text('Nitrogen Low in Sector B-12', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
                            Text('Urea spray advised by ${primaryConv?.expertName ?? "Expert"}', style: TextStyle(fontSize: 11, color: Colors.grey[600])),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Farm Operations Quick Links
              const Padding(
                padding: EdgeInsets.fromLTRB(24, 28, 24, 12),
                child: Text(
                  'FARMING UTILITIES & PREFERENCES',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                  ),
                  child: Column(
                    children: [
                      _buildSettingsTile(
                        icon: LucideIcons.fileText,
                        title: 'Soil Health Card (ICAR-SHC)',
                        subtitle: 'Last updated 3 days ago',
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 56),
                      _buildSettingsTile(
                        icon: LucideIcons.cloudRain,
                        title: 'Agri-Weather & Monsoon Alert',
                        subtitle: 'Rain expected in 48h (+12mm)',
                        onTap: () {},
                      ),
                      const Divider(height: 1, indent: 56),
                      _buildSettingsTile(
                        icon: LucideIcons.languages,
                        title: 'App Language',
                        subtitle: 'English (India) • हिन्दी • ਪੰਜਾਬੀ',
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),

              // Logout Button
              Padding(
                padding: const EdgeInsets.all(24.0),
                child: SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (context) => const SignInScreen()),
                        (route) => false,
                      );
                    },
                    icon: const Icon(LucideIcons.logOut, color: Colors.red, size: 18),
                    label: const Text(
                      'LOGOUT / SWITCH ROLE',
                      style: TextStyle(
                        color: Colors.red,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.red, width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDataCard(IconData icon, String label, String value, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          const SizedBox(height: 2),
          Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)), maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFF0F4F8),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: const Color(0xFF001F3F), size: 18),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
      subtitle: Text(subtitle, style: TextStyle(color: Colors.grey[600], fontSize: 11)),
      trailing: const Icon(LucideIcons.chevronRight, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}
