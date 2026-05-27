import 'package:flutter/material.dart';

class OpenTextBannerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // No painting needed — text widget handles it
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class OpenTextBanner extends StatelessWidget {
  final double? width;
  final double? height;

  const OpenTextBanner({super.key, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width ?? double.infinity,
      // height: height ?? 175,
      color: Colors.white,
      child: ShaderMask(
        shaderCallback: (bounds) {
          return const LinearGradient(
            // x1="0" y1="35" x2="348" y2="118"
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [
              Color(0xFF9B1450), // 0%
              Color(0xFFB11258), // 45%
              Color(0xFFD11262), // 100%
            ],
            stops: [0.0, 0.45, 1.0],
          ).createShader(bounds);
        },
        blendMode: BlendMode.srcIn,
        child: Text(
          'open',
          style: const TextStyle(
            fontFamily: 'FuturaLT', // apna font
            fontSize: 32,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
            color: Colors.white, // ShaderMask ke liye white
            // letterSpacing: -7,
            height: 1,
          ),
        ),
      ),
    );
  }
}
