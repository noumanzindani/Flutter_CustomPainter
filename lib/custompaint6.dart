import 'package:flutter/material.dart';

class Custompaint6 extends StatelessWidget {
  const Custompaint6({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          color: Colors.lightBlue.shade200,
          child: CustomPaint(painter: CustomPainter6(), size: Size(300, 400)),
        ),
      ),
    );
  }
}

class CustomPainter6 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.strokeWidth = 2;
    paint.color = Colors.brown;
    paint.style = PaintingStyle.fill;
    Rect bigRect = Rect.fromLTRB(10, 20, 100, 200);
    Rect smallRect = Rect.fromLTRB(20, 30, 100, 190);
    RRect outerRect = RRect.fromRectXY(bigRect, 75, 25);
    RRect innerRect = RRect.fromRectXY(smallRect, 75, 25);

    canvas.drawDRRect(outerRect, innerRect, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // TODO: implement shouldRepaint
    throw UnimplementedError();
  }
}
