import 'package:flutter/material.dart';

// ── 1. Bell Icon ─────────────────────────────────────────────────────────────
class BellIconPainter extends CustomPainter {
  final Color color;
  BellIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 24;
    final double sy = size.height / 24;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6 * sx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Bell body
    final path = Path();
    path.moveTo(12 * sx, 2 * sy);
    path.cubicTo(8 * sx, 2 * sy, 5 * sx, 5 * sy, 5 * sx, 9 * sy);
    path.lineTo(5 * sx, 15 * sy);
    path.lineTo(3 * sx, 17 * sy);
    path.lineTo(21 * sx, 17 * sy);
    path.lineTo(19 * sx, 15 * sy);
    path.lineTo(19 * sx, 9 * sy);
    path.cubicTo(19 * sx, 5 * sy, 16 * sx, 2 * sy, 12 * sx, 2 * sy);
    canvas.drawPath(path, paint);

    // Bell base arc
    final basePath = Path();
    basePath.moveTo(9.5 * sx, 17 * sy);
    basePath.cubicTo(9.5 * sx, 18.7 * sy, 10.6 * sx, 20 * sy, 12 * sx, 20 * sy);
    basePath.cubicTo(
      13.4 * sx,
      20 * sy,
      14.5 * sx,
      18.7 * sy,
      14.5 * sx,
      17 * sy,
    );
    canvas.drawPath(basePath, paint);

    // Top dot
    canvas.drawCircle(
      Offset(12 * sx, 2 * sy),
      1 * sx,
      Paint()
        ..color = color
        ..style = PaintingStyle.fill,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── 2. Deposit / Card Slot Icon ───────────────────────────────────────────────
class DepositIconPainter extends CustomPainter {
  final Color color;
  DepositIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 24;
    final double sy = size.height / 24;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6 * sx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Outer rect
    final RRect outer = RRect.fromLTRBR(
      2 * sx,
      3 * sy,
      22 * sx,
      21 * sy,
      Radius.circular(2 * sx),
    );
    canvas.drawRRect(outer, paint);

    // Card slot — horizontal rectangle in center
    final RRect slot = RRect.fromLTRBR(
      6 * sx,
      9 * sy,
      18 * sx,
      15 * sy,
      Radius.circular(1 * sx),
    );
    canvas.drawRRect(slot, paint);

    // Arrow down into slot
    final arrowPath = Path();
    arrowPath.moveTo(12 * sx, 5 * sy);
    arrowPath.lineTo(12 * sx, 9 * sy);
    arrowPath.moveTo(9.5 * sx, 7 * sy);
    arrowPath.lineTo(12 * sx, 9.5 * sy);
    arrowPath.lineTo(14.5 * sx, 7 * sy);
    canvas.drawPath(arrowPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── 3. Shopping Bag Icon ──────────────────────────────────────────────────────
class BagIconPainter extends CustomPainter {
  final Color color;
  BagIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 24;
    final double sy = size.height / 24;

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6 * sx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Bag body
    final RRect body = RRect.fromLTRBR(
      3 * sx,
      8 * sy,
      21 * sx,
      21 * sy,
      Radius.circular(2 * sx),
    );
    canvas.drawRRect(body, paint);

    // Bag handle
    final handlePath = Path();
    handlePath.moveTo(8 * sx, 8 * sy);
    handlePath.cubicTo(8 * sx, 5 * sy, 9.8 * sx, 3 * sy, 12 * sx, 3 * sy);
    handlePath.cubicTo(14.2 * sx, 3 * sy, 16 * sx, 5 * sy, 16 * sx, 8 * sy);
    canvas.drawPath(handlePath, paint);

    // Center line (optional detail)
    canvas.drawLine(
      Offset(3 * sx, 13 * sy),
      Offset(21 * sx, 13 * sy),
      paint..strokeWidth = 0.8 * sx,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── 4. Axis "Afar" Box Icon ───────────────────────────────────────────────────
class AxisBoxIconPainter extends CustomPainter {
  final Color color;
  AxisBoxIconPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final double sx = size.width / 24;
    final double sy = size.height / 24;

    final borderPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4 * sx
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Outer rounded rect
    final RRect box = RRect.fromLTRBR(
      2 * sx,
      3 * sy,
      22 * sx,
      21 * sy,
      Radius.circular(3 * sx),
    );
    canvas.drawRRect(box, borderPaint);

    // "A" letter inside
    final textPainter = TextPainter(
      text: TextSpan(
        text: 'A',
        style: TextStyle(
          color: color,
          fontSize: size.width * 0.5,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        (size.height - textPainter.height) / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
