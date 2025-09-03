import 'package:flutter/material.dart';

class BackgroundLinesPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height * 2.5);
    
    for (int i = 1; i <= 3; i++) {
      final radius = (i * 100).toDouble();
      final rect = Rect.fromCircle(center: center, radius: radius);
      
      canvas.drawArc(
        rect,
        -3.14159,
        3.14159 * 2,
        false,
        paint,
      );
    }

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
