import 'package:flutter/material.dart';

class Custompaint4 extends StatelessWidget {
  const Custompaint4({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: Container(
        color: Colors.grey.shade300,
        child: CustomPaint(
          size: Size(300, 300),
          painter:CumstomPainter4() ,
        ),
      ),),
    );
  }
}

class CumstomPainter4 extends CustomPainter{
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint =Paint();
    paint.strokeWidth=2;
    paint.color=Colors.pink;
    paint.style=PaintingStyle.fill;
    canvas.drawOval(Rect.fromLTWH(0, 20, 100, 200), paint);
    canvas.drawOval(Rect.fromLTWH(350, 20, 100, 200), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
   return false;
  }

}