




import 'dart:ui';

import 'package:flutter/material.dart';

import '../utils/constants.dart';

class DottedLine extends StatelessWidget{
  double height;
  Color color;

  DottedLine({this.height=1, this.color=Colors.black26});

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(double.infinity, height), // Adjust the height if needed
      painter: DottedHorizontalLinePainter(color),
    );
  }
}

class DottedHorizontalLinePainter extends CustomPainter {
  Color color;

  DottedHorizontalLinePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color // Set the dot color
      ..strokeCap = StrokeCap.square // Makes the dots circular
      ..strokeWidth = 2; // Set the size of the dots

    final double gap = 5; // Gap between dots
    double startX = 0;

    while (startX < size.width) {
      // Draw dots
      canvas.drawPoints(
        PointMode.points,
        [Offset(startX, size.height / 2)], // Dots along the centerline
        paint,
      );
      startX += gap; // Move to the next dot position
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}