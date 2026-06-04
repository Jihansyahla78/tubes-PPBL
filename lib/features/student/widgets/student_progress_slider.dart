import 'package:flutter/material.dart';

class StudentCustomProgressSlider extends StatefulWidget {
  final double progress; // 0.0 to 1.0
  final ValueChanged<double> onChanged;

  const StudentCustomProgressSlider({
    super.key,
    required this.progress,
    required this.onChanged,
  });

  @override
  State<StudentCustomProgressSlider> createState() => _StudentCustomProgressSliderState();
}

class _StudentCustomProgressSliderState extends State<StudentCustomProgressSlider> {
  double _currentValue = 0.0;

  @override
  void initState() {
    super.initState();
    _currentValue = widget.progress.clamp(0.0, 1.0);
  }

  @override
  void didUpdateWidget(covariant StudentCustomProgressSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.progress != widget.progress) {
      _currentValue = widget.progress.clamp(0.0, 1.0);
    }
  }

  void _updateValue(Offset localPosition, double width) {
    if (width <= 0) return;
    double newValue = (localPosition.dx / width).clamp(0.0, 1.0);
    setState(() {
      _currentValue = newValue;
    });
    widget.onChanged(newValue);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        return GestureDetector(
          onHorizontalDragStart: (details) {
            _updateValue(details.localPosition, width);
          },
          onHorizontalDragUpdate: (details) {
            _updateValue(details.localPosition, width);
          },
          onTapDown: (details) {
            _updateValue(details.localPosition, width);
          },
          child: Container(
            height: 50,
            width: double.infinity,
            color: Colors.transparent, // expand interactive hit testing
            child: CustomPaint(
              painter: ProgressSliderPainter(
                progress: _currentValue,
                activeColor: const Color(0xFF028A94),
                inactiveColor: Colors.grey.shade200,
              ),
            ),
          ),
        );
      },
    );
  }
}

class ProgressSliderPainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color inactiveColor;

  ProgressSliderPainter({
    required this.progress,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double radius = 8.0;
    final double yCenter = size.height / 2;
    
    // 1. Draw Inactive Track
    final Paint trackPaint = Paint()
      ..color = inactiveColor
      ..style = PaintingStyle.fill;
    
    final RRect trackRRect = RRect.fromLTRBR(
      0,
      yCenter - 4,
      size.width,
      yCenter + 4,
      Radius.circular(radius),
    );
    canvas.drawRRect(trackRRect, trackPaint);

    // 2. Draw Active Track (with Gradient)
    if (progress > 0) {
      final Paint activePaint = Paint()
        ..shader = LinearGradient(
          colors: [
            activeColor.withOpacity(0.6),
            activeColor,
          ],
        ).createShader(Rect.fromLTWH(0, yCenter - 4, size.width * progress, 8))
        ..style = PaintingStyle.fill;

      final RRect activeRRect = RRect.fromLTRBR(
        0,
        yCenter - 4,
        size.width * progress,
        yCenter + 4,
        Radius.circular(radius),
      );
      canvas.drawRRect(activeRRect, activePaint);
    }

    // 3. Draw Thumb Button
    final double thumbX = size.width * progress;
    
    // Outer Glow / Shadow
    final Paint glowPaint = Paint()
      ..color = activeColor.withOpacity(0.2)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(thumbX, yCenter), 14, glowPaint);

    // Subtle shadow underneath white center
    final Paint shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.15)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(thumbX, yCenter + 1), 10.5, shadowPaint);

    // White Bordered Circle
    final Paint thumbBorderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(thumbX, yCenter), 10, thumbBorderPaint);

    // Inner Active Color Circle
    final Paint thumbCenterPaint = Paint()
      ..color = activeColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(thumbX, yCenter), 6, thumbCenterPaint);

    // 4. Draw Percentage Text
    final TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: '${(progress * 100).toInt()}%',
        style: TextStyle(
          color: activeColor,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    
    // Offset above the slider track
    textPainter.paint(
      canvas, 
      Offset(
        (thumbX - textPainter.width / 2).clamp(0.0, size.width - textPainter.width),
        yCenter - 26,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant ProgressSliderPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.activeColor != activeColor ||
        oldDelegate.inactiveColor != inactiveColor;
  }
}
