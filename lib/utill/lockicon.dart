import 'package:flutter/material.dart';

class LockIconPainter extends CustomPainter {
  final Color color;

  LockIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final double scaleX = size.width / 68;
    final double scaleY = size.height / 66;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4 * scaleX
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // ── Lock body (rect) ────────────────────────────────
    final RRect lockBody = RRect.fromLTRBR(
      22 * scaleX,
      36 * scaleY,
      (22 + 39) * scaleX,
      (36 + 32) * scaleY,
      Radius.circular(1.5 * scaleX),
    );
    canvas.drawRRect(lockBody, paint);

    // ── Shackle (arc) ───────────────────────────────────
    final shacklePath = Path();
    shacklePath.moveTo(30 * scaleX, 36 * scaleY);
    shacklePath.lineTo(30 * scaleX, 28 * scaleY);
    shacklePath.cubicTo(
      30 * scaleX,
      18.6 * scaleY,
      35.4 * scaleX,
      12 * scaleY,
      41.5 * scaleX,
      12 * scaleY,
    );
    shacklePath.cubicTo(
      47.6 * scaleX,
      12 * scaleY,
      53 * scaleX,
      18.6 * scaleY,
      53 * scaleX,
      28 * scaleY,
    );
    shacklePath.lineTo(53 * scaleX, 36 * scaleY);
    canvas.drawPath(shacklePath, paint);

    // ── 3 dots ──────────────────────────────────────────
    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(34 * scaleX, 52 * scaleY), 2.4 * scaleX, dotPaint);
    canvas.drawCircle(
      Offset(41.5 * scaleX, 52 * scaleY),
      2.4 * scaleX,
      dotPaint,
    );
    canvas.drawCircle(Offset(49 * scaleX, 52 * scaleY), 2.4 * scaleX, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
