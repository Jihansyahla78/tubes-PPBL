import 'package:flutter/material.dart';

class TentorSummaryChart extends StatelessWidget {
  final double progress;
  final double completionRate;

  const TentorSummaryChart({
    super.key,
    required this.progress,
    required this.completionRate,
  });

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.4,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF5E35B1), Color(0xFF7E57C2)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.12),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        padding: const EdgeInsets.all(18),
        child: CustomPaint(
          painter: _SummaryPainter(progress: progress, completionRate: completionRate),
          child: Center(
            child: Text(
              '${(completionRate * 100).round()}% selesai',
              style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}

class _SummaryPainter extends CustomPainter {
  final double progress;
  final double completionRate;

  _SummaryPainter({required this.progress, required this.completionRate});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width * 0.32;
    final basePaint = Paint()
      ..color = Colors.white.withOpacity(0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18;

    final progressPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFFFFC107), Color(0xFFFB8C00)],
      ).createShader(Rect.fromCircle(center: center, radius: radius))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 18
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, basePaint);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -1.55,
      2 * 3.1415926535 * progress,
      false,
      progressPaint,
    );

    final completionPaint = Paint()
      ..color = Colors.white.withOpacity(0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;
    canvas.drawCircle(center, radius + 28, completionPaint);
  }

  @override
  bool shouldRepaint(covariant _SummaryPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.completionRate != completionRate;
  }
}
