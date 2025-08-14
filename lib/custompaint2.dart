import 'package:flutter/material.dart';

class Custompaint2 extends StatefulWidget {
  const Custompaint2({super.key});

  @override
  State<Custompaint2> createState() => _Custompaint2State();
}

class _Custompaint2State extends State<Custompaint2> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Custom Paint 2")),
      body: Center(
        child: Container(
          color: Colors.amberAccent.shade100,
          child: CustomPaint(painter: CustomPainter2(), size: Size(300, 400)),
        ),
      ),
    );
  }
}

class CustomPainter2 extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint();
    paint.strokeWidth = 3;
    paint.color = Colors.blueAccent;
    paint.style = PaintingStyle.stroke;
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 40, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
