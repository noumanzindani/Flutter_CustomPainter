import 'package:flutter/material.dart';

class Custompaint1 extends StatefulWidget {
  const Custompaint1({super.key});

  @override
  State<Custompaint1> createState() => _Custompaint1State();
}

class _Custompaint1State extends State<Custompaint1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Custom Paint")),
      body: Center(
        child: Container(
          color: Colors.grey.shade100,
          child: CustomPaint(
            painter: CustomPainterExample1(),
            size: Size(300, 400),
          ),
        ),
      ),
    );
  }
}

class CustomPainterExample1 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.strokeWidth = 5;
    paint.color = Colors.red;
    canvas.drawLine(Offset.zero, Offset(size.width, 0), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    // throw UnimplementedError();
    return false;
  }
}
