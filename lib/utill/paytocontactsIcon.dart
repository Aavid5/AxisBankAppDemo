import 'package:flutter/material.dart';

class ContactIconPainter extends CustomPainter {
  final Color color;

  ContactIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final double scaleX = size.width / 80;
    final double scaleY = size.height / 80;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4 * scaleX
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // ── Head circle ──────────────────────────────────────
    canvas.drawCircle(Offset(41.5 * scaleX, 27 * scaleY), 10 * scaleX, paint);

    // ── Body arc ─────────────────────────────────────────
    final bodyPath = Path();
    bodyPath.moveTo(24 * scaleX, 62 * scaleY);
    bodyPath.cubicTo(
      24 * scaleX,
      51.5 * scaleY,
      32 * scaleX,
      44 * scaleY,
      41.5 * scaleX,
      44 * scaleY,
    );
    bodyPath.cubicTo(
      51 * scaleX,
      44 * scaleY,
      59 * scaleX,
      51.5 * scaleY,
      59 * scaleX,
      62 * scaleY,
    );
    canvas.drawPath(bodyPath, paint);

    // ── Line 1 ───────────────────────────────────────────
    canvas.drawLine(
      Offset(62 * scaleX, 30 * scaleY),
      Offset(72 * scaleX, 30 * scaleY),
      paint,
    );

    // ── Line 2 (longest) ─────────────────────────────────
    canvas.drawLine(
      Offset(62 * scaleX, 41 * scaleY),
      Offset(76 * scaleX, 41 * scaleY),
      paint,
    );

    // ── Line 3 ───────────────────────────────────────────
    canvas.drawLine(
      Offset(62 * scaleX, 52 * scaleY),
      Offset(72 * scaleX, 52 * scaleY),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
