import 'package:flutter/material.dart';

class WalletIcon extends StatelessWidget {
  const WalletIcon({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/png/wallet.png',
      width: 110,
      height: 110,
      fit: BoxFit.contain,
    );
  }
}

class WalletPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final shadowPaint = Paint()
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14)
      ..color = Colors.black.withAlpha((0.35 * 255).round());

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.08, h * 0.18, w * 0.84, h * 0.76),
        const Radius.circular(18),
      ),
      shadowPaint,
    );

    final bodyRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.05, h * 0.22, w * 0.9, h * 0.68),
      const Radius.circular(16),
    );
    final bodyGradient = const LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [Color(0xFFFFD600), Color(0xFFE6A800)],
    ).createShader(bodyRect.outerRect);
    canvas.drawRRect(bodyRect, Paint()..shader = bodyGradient);

    final flapPath = Path();
    flapPath.moveTo(w * 0.05, h * 0.3);
    flapPath.lineTo(w * 0.95, h * 0.3);
    flapPath.lineTo(w * 0.95, h * 0.22);
    flapPath.quadraticBezierTo(w * 0.95, h * 0.08, w * 0.78, h * 0.08);
    flapPath.lineTo(w * 0.22, h * 0.08);
    flapPath.quadraticBezierTo(w * 0.05, h * 0.08, w * 0.05, h * 0.22);
    flapPath.close();
    final flapGradient = const LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF2D5A1B), Color(0xFF1A3D0A)],
    ).createShader(Rect.fromLTWH(0, 0, w, h * 0.3));
    canvas.drawPath(flapPath, Paint()..shader = flapGradient);

    final textPainter = TextPainter(
      text: const TextSpan(
        text: '₹',
        style: TextStyle(
          color: Colors.white,
          fontSize: 36,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset((w - textPainter.width) / 2, h * 0.38),
    );
  }

  @override
  bool shouldRepaint(WalletPainter oldDelegate) => false;
}
