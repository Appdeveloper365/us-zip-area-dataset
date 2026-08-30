/// FILE: lib/core/theme/app_logo.dart
import 'package:flutter/material.dart';

/// OmniToolkit logo: a woven bamboo basket carrying the app's calendar,
/// calculator, and radio tools beneath a rising sun.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 64});

  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      image: true,
      label: 'OmniToolkit',
      child: SizedBox.square(
        dimension: size,
        child: CustomPaint(
          painter: _AppLogoPainter(
            primaryColor: scheme.primary,
            surfaceColor: scheme.surface,
            onSurfaceColor: scheme.onSurface,
          ),
        ),
      ),
    );
  }
}

class _AppLogoPainter extends CustomPainter {
  _AppLogoPainter({
    required this.primaryColor,
    required this.surfaceColor,
    required this.onSurfaceColor,
  });

  final Color primaryColor;
  final Color surfaceColor;
  final Color onSurfaceColor;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final stroke = w * 0.022;
    final outlinePaint = Paint()
      ..color = onSurfaceColor.withValues(alpha: 0.78)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final sunCenter = Offset(w * 0.72, h * 0.21);
    canvas.drawCircle(
        sunCenter, w * 0.105, Paint()..color = const Color(0xFFFFC83D));
    final rayPaint = Paint()
      ..color = const Color(0xFFFFB300)
      ..strokeWidth = stroke * 1.15
      ..strokeCap = StrokeCap.round;
    for (final ray in const [
      [0.72, 0.035, 0.72, 0.085],
      [0.55, 0.085, 0.59, 0.12],
      [0.89, 0.085, 0.85, 0.12],
      [0.50, 0.21, 0.56, 0.21],
      [0.88, 0.21, 0.94, 0.21],
    ]) {
      canvas.drawLine(
        Offset(w * ray[0], h * ray[1]),
        Offset(w * ray[2], h * ray[3]),
        rayPaint,
      );
    }

    final handlePath = Path()
      ..moveTo(w * 0.22, h * 0.60)
      ..quadraticBezierTo(w * 0.50, h * 0.12, w * 0.78, h * 0.60);
    canvas.drawPath(
      handlePath,
      Paint()
        ..color = const Color(0xFF9A5A24)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.065
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      handlePath,
      Paint()
        ..color = const Color(0xFFD79B4B)
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.027
        ..strokeCap = StrokeCap.round,
    );

    _drawCalendar(canvas, size, outlinePaint);
    _drawCalculator(canvas, size, outlinePaint);
    _drawRadio(canvas, size, outlinePaint);
    _drawBasket(canvas, size, outlinePaint);
  }

  void _drawCalendar(Canvas canvas, Size size, Paint outlinePaint) {
    final w = size.width;
    final h = size.height;
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.13, h * 0.30, w * 0.27, h * 0.34),
      Radius.circular(w * 0.035),
    );
    canvas.drawRRect(rect, Paint()..color = const Color(0xFFF8F4E8));
    canvas.drawRRect(rect, outlinePaint);
    canvas.drawRect(
      Rect.fromLTWH(w * 0.13, h * 0.30, w * 0.27, h * 0.095),
      Paint()..color = primaryColor,
    );
    for (final x in [0.20, 0.33]) {
      canvas.drawLine(
        Offset(w * x, h * 0.27),
        Offset(w * x, h * 0.34),
        outlinePaint,
      );
    }
    final dayPaint = Paint()..color = primaryColor.withValues(alpha: 0.8);
    for (final point in const [
      [0.20, 0.45],
      [0.27, 0.45],
      [0.34, 0.45],
      [0.20, 0.53],
      [0.27, 0.53],
      [0.34, 0.53],
    ]) {
      canvas.drawCircle(
        Offset(w * point[0], h * point[1]),
        w * 0.014,
        dayPaint,
      );
    }
  }

  void _drawCalculator(Canvas canvas, Size size, Paint outlinePaint) {
    final w = size.width;
    final h = size.height;
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.39, h * 0.24, w * 0.24, h * 0.42),
      Radius.circular(w * 0.035),
    );
    canvas.drawRRect(rect, Paint()..color = const Color(0xFF4E7385));
    canvas.drawRRect(rect, outlinePaint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.425, h * 0.285, w * 0.17, h * 0.085),
        Radius.circular(w * 0.014),
      ),
      Paint()..color = const Color(0xFFDCE9D4),
    );
    for (var row = 0; row < 3; row++) {
      for (var column = 0; column < 3; column++) {
        canvas.drawCircle(
          Offset(w * (0.445 + column * 0.064), h * (0.43 + row * 0.07)),
          w * 0.019,
          Paint()..color = column == 2 ? const Color(0xFFFFC857) : surfaceColor,
        );
      }
    }
  }

  void _drawRadio(Canvas canvas, Size size, Paint outlinePaint) {
    final w = size.width;
    final h = size.height;
    canvas.drawLine(
      Offset(w * 0.68, h * 0.34),
      Offset(w * 0.83, h * 0.19),
      outlinePaint,
    );
    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.62, h * 0.35, w * 0.27, h * 0.29),
      Radius.circular(w * 0.035),
    );
    canvas.drawRRect(rect, Paint()..color = const Color(0xFFE66B4E));
    canvas.drawRRect(rect, outlinePaint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(w * 0.655, h * 0.40, w * 0.20, h * 0.055),
        Radius.circular(w * 0.012),
      ),
      Paint()..color = const Color(0xFFFFE6B8),
    );
    canvas.drawCircle(
      Offset(w * 0.75, h * 0.545),
      w * 0.064,
      Paint()..color = const Color(0xFF6D3D37),
    );
    canvas.drawCircle(
      Offset(w * 0.75, h * 0.545),
      w * 0.038,
      Paint()..color = const Color(0xFFD99A74),
    );
    canvas.drawCircle(
      Offset(w * 0.84, h * 0.50),
      w * 0.018,
      Paint()..color = const Color(0xFFFFD166),
    );
  }

  void _drawBasket(Canvas canvas, Size size, Paint outlinePaint) {
    final w = size.width;
    final h = size.height;
    final basketPath = Path()
      ..moveTo(w * 0.10, h * 0.58)
      ..lineTo(w * 0.90, h * 0.58)
      ..lineTo(w * 0.80, h * 0.91)
      ..quadraticBezierTo(w * 0.50, h * 0.98, w * 0.20, h * 0.91)
      ..close();
    canvas.drawPath(basketPath, Paint()..color = const Color(0xFFD79B4B));
    canvas.save();
    canvas.clipPath(basketPath);
    final weavePaint = Paint()
      ..color = const Color(0xFF9A5A24)
      ..style = PaintingStyle.stroke
      ..strokeWidth = w * 0.025;
    for (var y = 0.64; y < 0.93; y += 0.09) {
      canvas.drawLine(
        Offset(w * 0.10, h * y),
        Offset(w * 0.90, h * y),
        weavePaint,
      );
    }
    for (var x = 0.17; x < 0.90; x += 0.12) {
      canvas.drawLine(
        Offset(w * x, h * 0.56),
        Offset(w * (x + 0.06), h * 0.95),
        weavePaint,
      );
    }
    canvas.restore();
    canvas.drawPath(basketPath, outlinePaint);
    canvas.drawLine(
      Offset(w * 0.10, h * 0.59),
      Offset(w * 0.90, h * 0.59),
      Paint()
        ..color = const Color(0xFF8A4B20)
        ..strokeWidth = w * 0.055
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _AppLogoPainter oldDelegate) =>
      primaryColor != oldDelegate.primaryColor ||
      surfaceColor != oldDelegate.surfaceColor ||
      onSurfaceColor != oldDelegate.onSurfaceColor;
}
