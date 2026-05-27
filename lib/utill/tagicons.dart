import 'package:flutter/material.dart';

class TagIconPainter extends CustomPainter {
  final Color color;

  TagIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final double scaleX = size.width / 68;
    final double scaleY = size.height / 60;

    // ── Tag shape ───────────────────────────────────────
    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4 * scaleX
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final tagPath = Path();
    tagPath.moveTo(24 * scaleX, 39 * scaleY);
    tagPath.lineTo(40 * scaleX, 23 * scaleY);
    tagPath.lineTo(58 * scaleX, 26 * scaleY);
    tagPath.lineTo(61 * scaleX, 46 * scaleY);
    tagPath.lineTo(42 * scaleX, 65 * scaleY);
    tagPath.close();

    canvas.drawPath(tagPath, strokePaint);

    // ── Small hole (filled circle) ──────────────────────
    final fillPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      Offset(47.5 * scaleX, 34 * scaleY),
      3.8 * scaleX,
      fillPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
