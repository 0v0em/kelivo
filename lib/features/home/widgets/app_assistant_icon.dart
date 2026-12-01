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
    final face = Path()
      ..moveTo(13.75, 4.6)
      ..lineTo(8.6, 4.6)
      ..cubicTo(5.5, 4.6, 3.5, 7.3, 3.5, 10.65)
      ..cubicTo(3.5, 14.9, 6.5, 18.75, 11.6, 18.75)
      ..cubicTo(16.5, 18.75, 19.6, 15.5, 19.6, 11.35);
    canvas.drawPath(
      face,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.65
        ..strokeCap = StrokeCap.round,
    );
    final ink = Paint()..color = color;
    for (final x in [8.8, 14.4]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(x, 11.6), width: 1.8, height: 3.4),
          const Radius.circular(1),
        ),
        ink,
      );
    }
    final spark = Path()
      ..moveTo(19.1, 2.6)
      ..quadraticBezierTo(19.7, 5.1, 22.2, 5.7)
      ..quadraticBezierTo(19.7, 6.3, 19.1, 8.8)
      ..quadraticBezierTo(18.5, 6.3, 16, 5.7)
      ..quadraticBezierTo(18.5, 5.1, 19.1, 2.6)
      ..close();
    canvas.drawPath(spark, ink);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_AppAssistantIconPainter oldDelegate) =>
      oldDelegate.color != color;
}
