import 'package:material_ui/material_ui.dart';

/// Vector reproduction of `design/myhome_app_icon.svg` (96x96 viewBox).
class MyHomeAppIcon extends StatelessWidget {
  const MyHomeAppIcon({
    super.key,
    this.size = 72,
  });

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Semantics(
        image: true,
        label: 'MY HOME app icon',
        child: CustomPaint(
          size: Size.square(size),
          painter: const _MyHomeAppIconPainter(),
        ),
      ),
    );
  }
}

class _MyHomeAppIconPainter extends CustomPainter {
  const _MyHomeAppIconPainter();

  static const Color _bgColor = Color(0xFF1B4DB1);

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 96.0;
    canvas.save();
    canvas.scale(s, size.height / 96.0);

    final bgRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(0, 0, 96, 96),
      const Radius.circular(22),
    );
    canvas.drawRRect(bgRect, Paint()..color = _bgColor);

    canvas.translate(12, 12);
    canvas.scale(1.5);

    final roofPath = Path()
      ..moveTo(8, 40)
      ..lineTo(8, 16)
      ..lineTo(16, 8)
      ..lineTo(24, 16)
      ..lineTo(32, 8)
      ..lineTo(40, 16)
      ..lineTo(40, 40)
      ..close();

    final strokePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;
    canvas.drawPath(roofPath, strokePaint);

    final doorRect = RRect.fromRectAndRadius(
      const Rect.fromLTWH(21, 28, 6, 12),
      const Radius.circular(1.5),
    );
    canvas.drawRRect(doorRect, Paint()..color = Colors.white);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MyHomeAppIconPainter oldDelegate) => false;
}

/// Vector reproduction of `design/myhome_logo_horizontal.svg` (238x64 viewBox).
class MyHomeHorizontalLogo extends StatelessWidget {
  const MyHomeHorizontalLogo({
    super.key,
    this.height = 40,
    this.wordmarkColor,
  });

  final double height;
  final Color? wordmarkColor;

  @override
  Widget build(BuildContext context) {
    final width = height * (238.0 / 64.0);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor =
        wordmarkColor ?? (isDark ? Colors.white : const Color(0xFF0F2342));

    return SizedBox(
      width: width,
      height: height,
      child: Semantics(
        image: true,
        label: 'MY HOME',
        child: CustomPaint(
          size: Size(width, height),
          painter: _MyHomeHorizontalLogoPainter(wordmarkColor: textColor),
        ),
      ),
    );
  }
}

class _MyHomeHorizontalLogoPainter extends CustomPainter {
  const _MyHomeHorizontalLogoPainter({required this.wordmarkColor});

  final Color wordmarkColor;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 238.0, size.height / 64.0);

    // Icon mark scaled 2/3 to 64x64
    canvas.save();
    canvas.scale(0.6667);
    const _MyHomeAppIconPainter().paint(canvas, const Size.square(96));
    canvas.restore();

    // Wordmark at (80, 20)
    canvas.translate(80, 20);
    final paint = Paint()
      ..color = wordmarkColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // M
    canvas.drawPath(
      Path()
        ..moveTo(0, 24)
        ..lineTo(0, 0)
        ..lineTo(9, 13)
        ..lineTo(18, 0)
        ..lineTo(18, 24),
      paint,
    );

    // Y
    canvas.save();
    canvas.translate(26, 0);
    canvas.drawPath(
      Path()
        ..moveTo(0, 0)
        ..lineTo(9, 13)
        ..lineTo(18, 0)
        ..moveTo(9, 13)
        ..lineTo(9, 24),
      paint,
    );
    canvas.restore();

    // H
    canvas.save();
    canvas.translate(60, 0);
    canvas.drawPath(
      Path()
        ..moveTo(0, 0)
        ..lineTo(0, 24)
        ..moveTo(18, 0)
        ..lineTo(18, 24)
        ..moveTo(0, 12)
        ..lineTo(18, 12),
      paint,
    );
    canvas.restore();

    // O
    canvas.save();
    canvas.translate(86, 0);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 0, 18, 24),
        const Radius.circular(9),
      ),
      paint,
    );
    canvas.restore();

    // M
    canvas.save();
    canvas.translate(112, 0);
    canvas.drawPath(
      Path()
        ..moveTo(0, 24)
        ..lineTo(0, 0)
        ..lineTo(9, 13)
        ..lineTo(18, 0)
        ..lineTo(18, 24),
      paint,
    );
    canvas.restore();

    // E
    canvas.save();
    canvas.translate(138, 0);
    canvas.drawPath(
      Path()
        ..moveTo(18, 0)
        ..lineTo(0, 0)
        ..lineTo(0, 24)
        ..lineTo(18, 24)
        ..moveTo(0, 12)
        ..lineTo(14, 12),
      paint,
    );
    canvas.restore();

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MyHomeHorizontalLogoPainter oldDelegate) =>
      oldDelegate.wordmarkColor != wordmarkColor;
}
