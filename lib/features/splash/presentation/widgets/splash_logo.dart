import 'package:flutter/material.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      padding: const EdgeInsets.all(4),
      child: CustomPaint(
        painter: StarPainter(),
      ),
    );
  }
}

class StarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // 8-pointed star (4 main + 4 diagonal)
    canvas.drawLine(Offset(center.dx, 0), Offset(center.dx, size.height), paint);
    canvas.drawLine(Offset(0, center.dy), Offset(size.width, center.dy), paint);
    
    final diagOffset = radius * 0.7;
    canvas.drawLine(Offset(center.dx - diagOffset, center.dy - diagOffset), Offset(center.dx + diagOffset, center.dy + diagOffset), paint);
    canvas.drawLine(Offset(center.dx + diagOffset, center.dy - diagOffset), Offset(center.dx - diagOffset, center.dy + diagOffset), paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
