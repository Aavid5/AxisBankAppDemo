import 'package:flutter/material.dart';

class LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFF8B0024)
      ..style = PaintingStyle.fill;

    // Original SVG 64x36 → scale karo actual size pe
    final scaleX = size.width / 64;
    final scaleY = size.height / 36;

    final path = Path();
    path.fillType = PathFillType.evenOdd;

    // Exact SVG path points scaled
    path.moveTo(64 * scaleX, 0.0705542 * scaleY);
    path.lineTo(64 * scaleX, 0);
    path.lineTo(0, 0);
    path.lineTo(0, 35.9521 * scaleY);
    path.lineTo(30.6058 * scaleX, 35.9981 * scaleY);
    path.cubicTo(
      30.6742 * scaleX,
      35.9993 * scaleY,
      30.7425 * scaleX,
      36 * scaleY,
      30.8107 * scaleX,
      36 * scaleY,
    );
    path.cubicTo(
      30.8165 * scaleX,
      36 * scaleY,
      30.8223 * scaleX,
      36 * scaleY,
      30.8281 * scaleX,
      36 * scaleY,
    );
    path.cubicTo(
      35.218 * scaleX,
      35.9968 * scaleY,
      39.2486 * scaleX,
      33.5609 * scaleY,
      41.3236 * scaleX,
      29.6632 * scaleY,
    );
    path.lineTo(41.3236 * scaleX, 29.6632 * scaleY);
    path.cubicTo(
      41.3236 * scaleX,
      29.6632 * scaleY,
      50.0993 * scaleX,
      15.2813 * scaleY,
      55.0146 * scaleX,
      7.05722 * scaleY,
    );
    path.cubicTo(
      57.7329 * scaleX,
      2.50922 * scaleY,
      61.3286 * scaleX,
      0.741857 * scaleY,
      64 * scaleX,
      0.0705542 * scaleY,
    );
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
