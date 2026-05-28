import 'package:flutter/material.dart';
import 'dart:math';

class ConfettiPiece {
  double x;
  double y;
  double vx;
  double vy;
  double rotation;
  double rotationSpeed;
  Color color;
  double width;
  double height;

  ConfettiPiece({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.rotation,
    required this.rotationSpeed,
    required this.color,
    required this.width,
    required this.height,
  });
}

class ConfettiPainter extends CustomPainter {
  final List<ConfettiPiece> pieces;

  ConfettiPainter({required this.pieces});

  @override
  void paint(Canvas canvas, Size size) {
    for (final piece in pieces) {
      final paint = Paint()..color = piece.color;
      canvas.save();
      canvas.translate(piece.x, piece.y);
      canvas.rotate(piece.rotation);
      canvas.drawRect(
        Rect.fromCenter(
          center: Offset.zero,
          width: piece.width,
          height: piece.height,
        ),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(ConfettiPainter oldDelegate) => true;
}