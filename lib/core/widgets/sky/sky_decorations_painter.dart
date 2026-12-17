import 'dart:math';

import 'package:flutter/widgets.dart';

class SkyDecorationsPainter extends CustomPainter {
  const SkyDecorationsPainter({required this.isDark});

  final bool isDark;

  static const int _starCount = 90;

  @override
  void paint(Canvas canvas, Size size) {
    isDark ? _paintStars(canvas, size) : _paintLightDots(canvas, size);
    _paintSmallClouds(canvas, size);
  }

  void _paintStars(Canvas canvas, Size size) {
    final Random random = Random(7);
    final Paint paint = Paint();
    for (int index = 0; index < _starCount; index++) {
      final Offset position = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height * 0.85,
      );
      final double radius = 0.5 + random.nextDouble() * 1.1;
      paint.color = _starColor(
        random,
      ).withValues(alpha: 0.35 + random.nextDouble() * 0.5);
      canvas.drawCircle(position, radius, paint);
    }
    for (int index = 0; index < 7; index++) {
      _paintSparkle(
        canvas,
        Offset(
          random.nextDouble() * size.width,
          random.nextDouble() * size.height * 0.6,
        ),
        4 + random.nextDouble() * 4,
      );
    }
  }

  Color _starColor(Random random) {
    const List<Color> colors = [
      Color(0xFFFFFFFF),
      Color(0xFFD8C8FF),
      Color(0xFFFFC27A),
    ];
    return colors[random.nextInt(colors.length)];
  }

  void _paintSparkle(Canvas canvas, Offset center, double arm) {
    final Paint paint = Paint()
      ..color = const Color(0x66FFFFFF)
      ..strokeWidth = 1
      ..strokeCap = StrokeCap.round;
    canvas
      ..drawLine(center.translate(-arm, 0), center.translate(arm, 0), paint)
      ..drawLine(center.translate(0, -arm), center.translate(0, arm), paint);
  }

  void _paintLightDots(Canvas canvas, Size size) {
    const List<(double, double, Color)> dots = [
      (0.24, 0.17, Color(0xFFB67FCB)),
      (0.9, 0.12, Color(0xFFFFD27A)),
      (0.78, 0.47, Color(0xFFFFC9A0)),
      (0.08, 0.4, Color(0xFFE7B6F0)),
    ];
    final Paint paint = Paint();
    for (final (double dx, double dy, Color color) in dots) {
      paint.color = color.withValues(alpha: 0.7);
      canvas.drawCircle(Offset(size.width * dx, size.height * dy), 2, paint);
    }
  }

  void _paintSmallClouds(Canvas canvas, Size size) {
    final double unit = min(size.width, 520);
    final Paint paint = Paint()
      ..color = isDark ? const Color(0x2EB08C6B) : const Color(0xFFFFFFFF)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 0.6);
    final List<(double, double, double)> clouds = isDark
        ? const [(0.05, 0.3, 0.2), (0.0, 0.56, 0.22), (0.62, 0.27, 0.16)]
        : const [(0.18, 0.21, 0.14), (0.7, 0.25, 0.14), (0.3, 0.74, 0.18)];
    for (final (double dx, double dy, double widthFactor) in clouds) {
      _paintCloud(
        canvas,
        Offset(size.width * dx, size.height * dy),
        unit * widthFactor,
        paint,
      );
    }
  }

  void _paintCloud(Canvas canvas, Offset origin, double width, Paint paint) {
    final double height = width * 0.34;
    canvas
      ..drawOval(
        Rect.fromLTWH(origin.dx, origin.dy + height * 0.3, width, height * 0.7),
        paint,
      )
      ..drawOval(
        Rect.fromLTWH(
          origin.dx + width * 0.22,
          origin.dy,
          width * 0.4,
          height * 0.8,
        ),
        paint,
      )
      ..drawOval(
        Rect.fromLTWH(
          origin.dx + width * 0.5,
          origin.dy + height * 0.15,
          width * 0.34,
          height * 0.6,
        ),
        paint,
      );
  }

  @override
  bool shouldRepaint(SkyDecorationsPainter oldDelegate) =>
      oldDelegate.isDark != isDark;
}
