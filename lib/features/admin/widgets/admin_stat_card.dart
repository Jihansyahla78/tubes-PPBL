import 'package:flutter/material.dart';

// Widget Custom untuk Card Statistik (Modularisasi Widget)
class AdminStatCard extends StatelessWidget {
  final String title;
  final String count;
  final IconData icon;
  final MaterialColor color;

  const AdminStatCard({
    super.key, 
    required this.title, 
    required this.count, 
    required this.icon, 
    required this.color
  });

  @override
  Widget build(BuildContext context) {
    // Layout Card
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.shade50,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 12),
          Text(
            count,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Text(
            title,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
