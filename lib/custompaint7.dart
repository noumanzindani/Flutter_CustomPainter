import 'package:flutter/material.dart';

class Custompaint7 extends StatelessWidget {
  const Custompaint7({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          color: Colors.purpleAccent,
          child: CustomPaint(size: Size(300, 500), painter: CustomPainter7()),
        ),
      ),
    );
  }
}

class CustomPainter7 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.strokeWidth = 2;
    paint.color = Colors.white;
    paint.style = PaintingStyle.fill;
    Rect bigRect = Rect.fromLTRB(10, 20, 100, 200);
    Rect smallRect = Rect.fromLTRB(20, 30, 100, 200);
    RRect bigRRect = RRect.fromRectXY(bigRect, 75, 25);
    RRect small = RRect.fromRectXY(smallRect, 75, 25);
    canvas.drawColor(Colors.indigo, BlendMode.src);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
