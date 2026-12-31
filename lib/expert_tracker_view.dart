import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class ExpertTrackerView extends StatelessWidget {
  const ExpertTrackerView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 24, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Expert Visit Tracker',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF001F3F),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Monitor and manage scheduled farmer field visits.',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
            ),

            // Visit Summary Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFEEEEEE)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'VISIT SUMMARY (WEEKLY)',
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1),
                    ),
                    const SizedBox(height: 12),
                    const Row(
                      children: [
                        Text(
                          '12 / 18',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                        ),
                        SizedBox(width: 8),
                        Text('Completed Visits', style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: 12 / 18,
                        backgroundColor: const Color(0xFFF1F1F1),
                        color: const Color(0xFF001F3F),
                        minHeight: 8,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Today's Visits
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Today's Visits",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                  ),
                  Text('Dec 12, 2023', style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                ],
              ),
            ),
            const _VisitChecklistItem(name: 'Raj', location: 'Kalyanpur, Plot B', isDone: false),
            const _VisitChecklistItem(name: 'Savitri Devi', location: 'Northern Ridge Fields', isDone: false),
            const _VisitChecklistItem(name: 'Gopal Krishnan', location: 'Village West, Plot B', isDone: true),

            // Pending Visits
            const Padding(
              padding: EdgeInsets.fromLTRB(24, 32, 24, 12),
              child: Text(
                "Pending Visits",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
              ),
            ),
            const _PendingVisitCard(
              name: 'Mohammad Arif',
              location: 'Organic Sector 12',
              status: 'OVERDUE',
              statusColor: Colors.red,
            ),
            const _PendingVisitCard(
              name: 'Anita Singh',
              location: 'River Valley Farm',
              status: 'TOMORROW',
              statusColor: Colors.grey,
            ),

            // Optimize Route Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  width: double.infinity,
                  height: 180,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                  ),
                  child: Stack(
                    children: [
                      // Network Image with Error and Loading builders
                      Image.network(
                        'https://via.placeholder.com/400x200?text=Map+Background',
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: 180,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                      loadingProgress.expectedTotalBytes!
                                  : null,
                              color: const Color(0xFF001F3F),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          // Fallback UI when the network/handshake fails
                          return Container(
                            color: const Color(0xFFEEEEEE),
                            child: Center(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(LucideIcons.map, color: Colors.grey[400], size: 40),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Map Preview Unavailable',
                                    style: TextStyle(color: Colors.grey[500], fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                      // Overlay Darkener
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withAlpha(40),
                        ),
                      ),
                      // Action Button
                      Center(
                        child: ElevatedButton.icon(
                          onPressed: () {},
                          icon: const Icon(LucideIcons.map),
                          label: const Text('OPTIMIZE ROUTE',
                              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF001F3F),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFF001F3F),
        child: const Icon(LucideIcons.plus, color: Colors.white),
      ),
    );
  }
}

class _VisitChecklistItem extends StatelessWidget {
  final String name;
  final String location;
  final bool isDone;

  const _VisitChecklistItem({required this.name, required this.location, required this.isDone});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: const Color(0xFFF1F1F1)),
        ),
        child: ListTile(
          leading: Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: isDone ? const Color(0xFF001F3F) : Colors.white,
              border: Border.all(color: const Color(0xFFBDBDBD)),
              borderRadius: BorderRadius.circular(4),
            ),
            child: isDone ? const Icon(LucideIcons.check, color: Colors.white, size: 16) : null,
          ),
          title: Text(
            name,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              decoration: isDone ? TextDecoration.lineThrough : null,
              color: isDone ? Colors.grey : const Color(0xFF001F3F),
            ),
          ),
          subtitle: Text(location, style: const TextStyle(fontSize: 12, color: Colors.grey)),
          trailing: isDone 
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: const Color(0xFFE8F0FE), borderRadius: BorderRadius.circular(4)),
                child: const Text('DONE', style: TextStyle(color: Color(0xFF001F3F), fontSize: 9, fontWeight: FontWeight.bold)),
              )
            : const Icon(LucideIcons.chevronRight, color: Colors.grey),
        ),
      ),
    );
  }
}

class _PendingVisitCard extends StatelessWidget {
  final String name;
  final String location;
  final String status;
  final Color statusColor;

  const _PendingVisitCard({required this.name, required this.location, required this.status, required this.statusColor});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: const Color(0xFFF1F1F1)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(status == 'OVERDUE' ? LucideIcons.alertTriangle : LucideIcons.calendar, color: statusColor, size: 14),
                      const SizedBox(width: 4),
                      Text(
                        status,
                        style: TextStyle(color: statusColor, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF001F3F))),
                  const SizedBox(height: 4),
                  Text(location, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                ],
              ),
            ),
            OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF001F3F),
                side: const BorderSide(color: Color(0xFFEEEEEE)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
              ),
              child: const Text('RESCHEDULE', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }
}
