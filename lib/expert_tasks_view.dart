import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'chat_detail_screen.dart';
import 'services/chat_connection_service.dart';

class ExpertTasksView extends StatefulWidget {
  const ExpertTasksView({super.key});

  @override
  State<ExpertTasksView> createState() => _ExpertTasksViewState();
}

class _ExpertTasksViewState extends State<ExpertTasksView> {
  final TextEditingController _solutionController = TextEditingController();
  int _selectedImageIndex = 0;

  final List<Map<String, String>> _submittedLeafImages = const [
    {
      'farmer': 'Raj',
      'crop': 'Wheat - Sector B',
      'issue': 'Yellow spots on leaf margins (Suspected Septoria)',
      'time': '10 mins ago',
      'status': 'PENDING REVIEW',
    },
    {
      'farmer': 'Marcus Jensen',
      'crop': 'Soy - Sector A',
      'issue': 'Nitrogen deficiency & leaf curl',
      'time': '2 hours ago',
      'status': 'PENDING REVIEW',
    },
    {
      'farmer': 'Sara Chen',
      'crop': 'Wheat - Sector C',
      'issue': 'Rust fungal infection detected',
      'time': 'Yesterday',
      'status': 'RESOLVED',
    },
  ];

  @override
  void dispose() {
    _solutionController.dispose();
    super.dispose();
  }

  void _sendSolution() {
    if (_solutionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a diagnosis or prescription before sending.'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final farmerName = _submittedLeafImages[_selectedImageIndex]['farmer']!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Solution & prescription sent to $farmerName!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );

    setState(() {
      _solutionController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final activeSubmission = _submittedLeafImages[_selectedImageIndex];

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Section
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Farmer Detail: Raj',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF001F3F),
                  ),
                ),
                Text(
                  'Lead Agriculturist View',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),

          // 1. Farmer Submitted Leaf Images Carousel
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
            child: Text(
              'FARMER SUBMITTED CROP PHOTOS',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
            ),
          ),
          SizedBox(
            height: 150,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _submittedLeafImages.length,
              itemBuilder: (context, index) {
                final item = _submittedLeafImages[index];
                final isSelected = _selectedImageIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedImageIndex = index),
                  child: Container(
                    width: 220,
                    margin: const EdgeInsets.symmetric(horizontal: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: isSelected ? const Color(0xFF001F3F) : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isSelected ? const Color(0xFF001F3F) : const Color(0xFFEEEEEE),
                        width: 2,
                      ),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x0A000000),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              LucideIcons.sprout,
                              color: isSelected ? Colors.greenAccent : Colors.green,
                              size: 18,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                item['farmer']!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  color: isSelected ? Colors.white : const Color(0xFF001F3F),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item['crop']!,
                          style: TextStyle(
                            fontSize: 11,
                            color: isSelected ? Colors.white70 : Colors.grey[600],
                          ),
                        ),
                        const Spacer(),
                        Text(
                          item['issue']!,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: isSelected ? Colors.white : Colors.black87,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // 2. Leaf Photo Inspection Box
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFEEEEEE)),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x0A000000),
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
                      Text(
                        'Inspection: ${activeSubmission['farmer']}',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: activeSubmission['status'] == 'PENDING REVIEW'
                              ? Colors.orange.withAlpha(30)
                              : Colors.green.withAlpha(30),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          activeSubmission['status']!,
                          style: TextStyle(
                            color: activeSubmission['status'] == 'PENDING REVIEW' ? Colors.orange[800] : Colors.green[800],
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Leaf Image Inspection Canvas
                  Container(
                    height: 160,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8F9FA),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFEEEEEE)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(LucideIcons.scan, size: 48, color: Colors.green),
                        const SizedBox(height: 8),
                        Text(
                          'Leaf Image: ${activeSubmission['crop']}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF001F3F)),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          activeSubmission['issue']!,
                          style: TextStyle(color: Colors.grey[600], fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'EXPERT DIAGNOSIS & PRESCRIPTION',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _solutionController,
                    maxLines: 3,
                    style: const TextStyle(fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Enter recommended chemical treatment, urea dosage, or watering schedule for ${activeSubmission['farmer']}...',
                      hintStyle: TextStyle(color: Colors.grey[400], fontSize: 12),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFEEEEEE))),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: Color(0xFFEEEEEE))),
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      onPressed: _sendSolution,
                      icon: const Icon(LucideIcons.send, size: 18),
                      label: const Text('SEND SOLUTION TO FARMER', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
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
            ),
          ),

          // 3. Farmer Detail Info (Marcus Jensen)
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 16, 24, 12),
            child: Text(
              'ASSIGNED FARMER METRICS',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
            ),
          ),
          const _FarmerDetailCard(),

          // Field Data Summary
          const Padding(
            padding: EdgeInsets.fromLTRB(24, 24, 24, 16),
            child: Text(
              'FIELD DATA SUMMARY',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.1),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Expanded(child: _DataMetricCard(icon: LucideIcons.droplets, label: 'Soil Moisture', value: '42%')),
                SizedBox(width: 16),
                Expanded(child: _DataMetricCard(icon: LucideIcons.flaskConical, label: 'PH Level', value: '6.8')),
              ],
            ),
          ),

          const SizedBox(height: 40),
        ],
      ),
    );
  }
}

class _FarmerDetailCard extends StatelessWidget {
  const _FarmerDetailCard();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFF1F1F1)),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(LucideIcons.user, size: 50, color: Colors.grey),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Raj',
                            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF001F3F),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'ACTIVE',
                              style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Row(
                        children: [
                          Icon(LucideIcons.mapPin, size: 14, color: Colors.grey),
                          SizedBox(width: 4),
                          Text('Kalyanpur Farm, Plot B', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Row(
                        children: [
                          Icon(LucideIcons.sprout, size: 14, color: Colors.grey),
                          SizedBox(width: 4),
                          Text('Primary Crop: Wheat (HD-2967)', style: TextStyle(color: Colors.grey, fontSize: 12)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(LucideIcons.phone, size: 18),
                    label: const Text('CALL'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF001F3F),
                      side: const BorderSide(color: Color(0xFF001F3F), width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      ChatConnectionService().markAsRead('conv_amit_ramesh');
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ChatDetailScreen(conversationId: 'conv_amit_ramesh'),
                        ),
                      );
                    },
                    icon: const Icon(LucideIcons.messageSquare, size: 18),
                    label: const Text('MESSAGE'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF001F3F),
                      side: const BorderSide(color: Color(0xFF001F3F), width: 1.5),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _DataMetricCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DataMetricCard({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFFEEEEEE)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blue[300], size: 30),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF001F3F))),
        ],
      ),
    );
  }
}
