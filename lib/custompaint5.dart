import 'package:flutter/material.dart';

class Custompaint5 extends StatelessWidget {
  const Custompaint5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          color: Colors.amberAccent.shade100,
          child: CustomPaint(size: Size(300, 300), painter: CustomPainter5()),
        ),
      ),
    );
  }
}

class CustomPainter5 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.strokeWidth = 2;
    paint.color = Colors.purple;
    paint.style = PaintingStyle.stroke;
    Rect rect1 = Rect.fromLTRB(10, 20, 100, 200);
    Rect rect2 = Rect.fromLTRB(110, 20, 200, 200);
    Rect rect3 = Rect.fromLTRB(210, 20, 300, 200);

    canvas.drawRRect(
      RRect.fromRectAndRadius(rect3, Radius.circular(16)),
      paint,
    );

    canvas.drawRRect(
      RRect.fromRectAndCorners(
        rect1,
        topLeft: Radius.circular(16),
        bottomRight: Radius.circular(16),
      ),
      paint,
    );

    canvas.drawRRect(RRect.fromRectXY(rect2, 75.0, 25.0), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
