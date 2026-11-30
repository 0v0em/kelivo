import 'package:flutter/material.dart';

class AppAssistantIcon extends StatelessWidget {
  const AppAssistantIcon({super.key, this.size = 24, this.color});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: _AppAssistantIconPainter(
      color ??
          IconTheme.of(context).color ??
          Theme.of(context).colorScheme.onSurface,
    ),
  );
}

class _AppAssistantIconPainter extends CustomPainter {
  const _AppAssistantIconPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 24, size.height / 24);
    final bubble = Path()
      ..moveTo(8, 4.5)
      ..lineTo(16, 4.5)
      ..cubicTo(19, 4.5, 21, 6.9, 21, 10.7)
      ..cubicTo(21, 14.5, 19, 17, 15.9, 17)
      ..lineTo(11.1, 17)
      ..lineTo(6.6, 19.7)
      ..quadraticBezierTo(6, 20, 6, 19.2)
      ..lineTo(6, 16.7)
      ..cubicTo(4.1, 15.8, 3, 13.7, 3, 10.7)
      ..cubicTo(3, 6.9, 5, 4.5, 8, 4.5)
      ..close();
    canvas.drawPath(
      bubble,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.75
        ..strokeJoin = StrokeJoin.round,
    );
    final spark = Path()
      ..moveTo(12, 7.1)
      ..quadraticBezierTo(12.8, 10, 15.7, 10.8)
      ..quadraticBezierTo(12.8, 11.6, 12, 14.5)
      ..quadraticBezierTo(11.2, 11.6, 8.3, 10.8)
      ..quadraticBezierTo(11.2, 10, 12, 7.1)
      ..close();
    canvas.drawPath(spark, Paint()..color = color);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_AppAssistantIconPainter oldDelegate) =>
      oldDelegate.color != color;
}
