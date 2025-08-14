import 'package:flutter/material.dart';

class Custompaint3 extends StatelessWidget {
  const Custompaint3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Custom Paint 3")),
      body: Center(
        child: Container(
          color: Colors.blueAccent,
          child: CustomPaint(size: Size(300, 400), painter: CustomPainter3()),
        ),
      ),
    );
  }
}

class CustomPainter3 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.strokeWidth = 5;
    paint.color = Colors.black;
    paint.style = PaintingStyle.stroke;
    Offset center = Offset(size.width / 2, size.height / 2);

    //Draw rectangle
    // canvas.drawRect(
    //   Rect.fromCenter(center: center, width: 100, height: 200),
    //   paint,
    // );

    //Draw square
    // canvas.drawRect(Rect.fromCircle(center: center, radius: 70), paint);

    // canvas.drawRect(Rect.fromLTWH(20, 20, size.width, size.height), paint);

    canvas.drawRect(Rect.fromLTRB(10, 10, 100, 100), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
