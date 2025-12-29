import 'package:flutter/material.dart';

class StudentFooter extends StatelessWidget {
  const StudentFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 16),
      color: const Color(0xFF13304A),
      child: const Text(
        '© 2024 Gakumonhub. Semua Hak Dilindungi.',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white70, fontSize: 12),
      ),
    );
  }
}
