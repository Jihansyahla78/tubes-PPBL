import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TentorNotificationCard extends StatelessWidget {
  final String title;
  final String message;
  final bool enabled;
  final ValueChanged<bool> onToggle;

  const TentorNotificationCard({
    super.key,
    required this.title,
    required this.message,
    required this.enabled,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(message, style: GoogleFonts.poppins(color: Colors.grey[700], fontSize: 13)),
                ],
              ),
            ),
            Switch(value: enabled, onChanged: onToggle, activeColor: Colors.deepOrange),
          ],
        ),
      ),
    );
  }
}
