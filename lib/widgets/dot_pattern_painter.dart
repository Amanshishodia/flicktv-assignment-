import 'package:flutter/material.dart';

class DotPatternPainter extends CustomPainter {
  const DotPatternPainter();

  @override
  void paint(Canvas canvas, Size size) {
    const spacing = 14.0;
    const dotRadius = 1.8;
    final baseColor = const Color(0xFFCCA800);

    for (double x = 0; x < size.width; x += spacing) {
      for (double y = 0; y < size.height * 0.28; y += spacing) {
        final dy = y / (size.height * 0.28);
        final dx = (x - size.width / 2).abs() / (size.width / 2);

        double opacity = (1.0 - dy).clamp(0.0, 1.0);
        opacity *= (0.4 + dx * 0.6);
        opacity *= 0.7;

        if (opacity < 0.01) continue;

        final paint = Paint()
          ..style = PaintingStyle.fill
          ..color = baseColor.withAlpha((opacity.clamp(0.0, 1.0) * 255).round());

        canvas.drawCircle(Offset(x, y), dotRadius, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
