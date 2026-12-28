import 'package:material_ui/material_ui.dart';

class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 68});

  final double size;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: const _LogoPainter());
}

class _LogoPainter extends CustomPainter {
  const _LogoPainter();

  static const _designSize = 68.0;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / _designSize);
    const bounds = Rect.fromLTWH(0, 0, _designSize, _designSize);

    void box(Rect rect, double radius, Color color) => canvas.drawRRect(
      RRect.fromRectAndRadius(rect, Radius.circular(radius)),
      Paint()..color = color,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(bounds, const Radius.circular(22)),
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF008392), Color(0xFF004F58)],
        ).createShader(bounds),
    );
    box(const Rect.fromLTWH(19, 15, 30, 38), 7, const Color(0xF5FFFFFF));
    for (final top in [22.0, 32.25, 42.5]) {
      box(Rect.fromLTWH(16, top, 6, 3.5), 1.75, const Color(0xFF97F0FF));
    }
    box(const Rect.fromLTWH(26, 22, 16, 3), 1.5, const Color(0xFFBFC8CA));
    box(const Rect.fromLTWH(26, 28, 11, 3), 1.5, const Color(0xFFDBE4E6));
    canvas.drawPath(
      Path()
        ..moveTo(26.5, 39.5)
        ..lineTo(31.5, 44.5)
        ..lineTo(42.5, 33.5),
      Paint()
        ..color = const Color(0xFF006874)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_LogoPainter oldDelegate) => false;
}
